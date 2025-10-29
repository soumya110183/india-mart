<?php
header("Content-Type: application/json");
include "auth.php";

$user = authUser($db);
$input = json_decode(file_get_contents("php://input"), true);

$coupon_code = $input['coupon_code'] ?? null;
$address = mysqli_real_escape_string($db, $input['address'] ?? '');
$payment_method = mysqli_real_escape_string($db, $input['payment_method'] ?? 'Cash on Delivery'); // Default COD

// ---- Validate required fields ----
if (empty($address)) {
    echo json_encode(["status" => "error", "message" => "Delivery address is required"]);
    exit;
}
if (empty($payment_method)) {
    echo json_encode(["status" => "error", "message" => "Payment method is required"]);
    exit;
}

// ---- Fetch cart items ----
$sql = "SELECT c.product_id, p.new_price, c.quantity, p.stock
        FROM cart c
        JOIN products p ON c.product_id = p.id
        WHERE c.user_id = {$user['id']}";
$res = mysqli_query($db, $sql);

$total = 0;
$items = [];
while ($row = mysqli_fetch_assoc($res)) {
    if ($row['stock'] < $row['quantity']) {
        echo json_encode(["status" => "error", "message" => "Not enough stock for product ID {$row['product_id']}"]);
        exit;
    }

    $subtotal = $row['new_price'] * $row['quantity'];
    $total += $subtotal;
    $items[] = $row;
}

if (count($items) == 0) {
    echo json_encode(["status" => "error", "message" => "Cart is empty"]);
    exit;
}

// ---- Coupon validation ----
$discount = 0;
$coupon_id = null;

if ($coupon_code) {
    $coupon_sql = "SELECT * FROM coupons 
                   WHERE code='$coupon_code' 
                   AND status='active'
                   AND (expiry_date IS NULL OR expiry_date >= CURDATE())";
    $coupon_res = mysqli_query($db, $coupon_sql);
    $coupon = mysqli_fetch_assoc($coupon_res);

    if ($coupon) {
        $coupon_id = $coupon['id'];

        // ✅ Check if coupon is restricted to one user
        if ($coupon['restricted_to_user_id'] && $coupon['restricted_to_user_id'] != $user['id']) {
            echo json_encode(["status" => "error", "message" => "This coupon is not valid for your account"]);
            exit;
        }

        // ✅ Global usage limit
        if ($coupon['usage_limit'] > 0 && $coupon['used_count'] >= $coupon['usage_limit']) {
            echo json_encode(["status" => "error", "message" => "Coupon usage limit reached"]);
            exit;
        }

        // ✅ Per-user usage limit
        $per_user_limit = $coupon['per_user_limit'] ?? 1;
        $check_user = mysqli_query($db, "SELECT * FROM coupon_user_usage 
                                         WHERE coupon_id={$coupon_id} 
                                         AND user_id={$user['id']}");
        $user_usage = mysqli_fetch_assoc($check_user);

        if ($user_usage && $user_usage['used_count'] >= $per_user_limit) {
            echo json_encode(["status" => "error", "message" => "You have already used this coupon"]);
            exit;
        }

        // ✅ Apply discount
        if ($coupon['discount_type'] == 'percent') {
            $discount = ($total * $coupon['discount_value']) / 100;
        } else {
            $discount = $coupon['discount_value'];
        }

        if ($discount > $total) $discount = $total;

    } else {
        echo json_encode(["status" => "error", "message" => "Invalid or expired coupon"]);
        exit;
    }
}

$final_total = $total - $discount;

// ---- Create order (added address & payment_method columns) ----
$insert_order = "INSERT INTO orders 
    (user_id,  address, payment_method, total_amount, discount, final_amount, coupon_id, created_at) 
    VALUES 
    ({$user['id']}, $total, $discount, $final_total, " . ($coupon_id ?: "NULL") . ", '$address', '$payment_method', NOW())";

mysqli_query($db, $insert_order);
$order_id = mysqli_insert_id($db);

// ---- Insert order items & update stock ----
foreach ($items as $it) {
    mysqli_query($db, "INSERT INTO order_items (order_id, product_id, quantity, price) 
                       VALUES ($order_id, {$it['product_id']}, {$it['quantity']}, {$it['new_price']})");

    mysqli_query($db, "UPDATE products SET stock = stock - {$it['quantity']} WHERE id={$it['product_id']}");
}

// ---- Clear cart ----
mysqli_query($db, "DELETE FROM cart WHERE user_id={$user['id']}");

// ---- Update coupon usage ----
if ($coupon_id) {
    mysqli_query($db, "UPDATE coupons SET used_count = used_count + 1 WHERE id=$coupon_id");

    $check_user = mysqli_query($db, "SELECT * FROM coupon_user_usage WHERE coupon_id=$coupon_id AND user_id={$user['id']}");
    if (mysqli_num_rows($check_user) > 0) {
        mysqli_query($db, "UPDATE coupon_user_usage 
                           SET used_count = used_count + 1 
                           WHERE coupon_id=$coupon_id AND user_id={$user['id']}");
    } else {
        mysqli_query($db, "INSERT INTO coupon_user_usage (coupon_id, user_id, used_count) 
                           VALUES ($coupon_id, {$user['id']}, 1)");
    }
}

// ---- Response ----
echo json_encode([
    "status" => "success",
    "message" => "Checkout successful",
    "order_id" => $order_id,
    "total" => $total,
    "discount" => $discount,
    "final_total" => $final_total,
    "coupon_code" => $coupon_code,
    "address" => $address,
    "payment_method" => $payment_method
]);
?>
