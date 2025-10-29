<?php
header("Content-Type: application/json");
include "auth.php";

$user = authUser($db);

// ✅ Fetch cart items along with product image and weight
$sql = "SELECT 
            c.id AS cart_id, 
            p.id AS product_id,
            p.name, 
            p.new_price, 
            p.img, 
            c.quantity, 
            (p.new_price * c.quantity) AS subtotal,
            w.t1 AS weight_name
        FROM cart c
        JOIN products p ON c.product_id = p.id
        LEFT JOIN weight w ON p.wid = w.id
        WHERE c.user_id = {$user['id']}";

$res = mysqli_query($db, $sql);

if (!$res) {
    echo json_encode(["status" => "error", "message" => "Database query failed"]);
    exit;
}

$cart = [];
$total = 0;

while ($row = mysqli_fetch_assoc($res)) {
    $subtotal = (float)$row['subtotal'];
    $total += $subtotal;

    $cart[] = [
        "cart_id"     => (int)$row['cart_id'],
        "product_id"  => (int)$row['product_id'],
        "name"        => $row['name'],
        "price"       => (float)$row['new_price'],
        "quantity"    => (int)$row['quantity'],
        "subtotal"    => $subtotal,
        "weight"      => $row['weight_name'] ?? null,
        "image"       => "https://design-pods.com/indiamart/admin/assets/images/products/" . $row['img']
    ];
}

// ✅ Return JSON response
echo json_encode([
    "status" => "success",
    "cart"   => $cart,
    "total"  => $total
]);
exit;
?>
