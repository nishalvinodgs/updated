<?php
session_start();
include 'db_connect.php';

// Check seller session
$sellerEmail = $_SESSION['seller_email'] ?? null;

if (!$sellerEmail) {
    echo json_encode(['error' => 'Not logged in']);
    exit;
}

// Find seller ID
$stmt = $conn->prepare("SELECT id FROM sellers WHERE email = ?");
$stmt->bind_param("s", $sellerEmail);
$stmt->execute();
$result = $stmt->get_result();
$seller = $result->fetch_assoc();
$sellerId = $seller['id'] ?? 0;

if (!$sellerId) {
    echo json_encode(['error' => 'Invalid seller']);
    exit;
}

// Simplified query to match your database structure
$query = "
    SELECT 
        o.id as order_id,
        p.title as product_name,
        o.total_price as price,
        o.quantity,
        o.status as order_status,
        u.email as buyer_email
    FROM orders o
    JOIN products p ON o.product_id = p.id
    JOIN users u ON o.user_id = u.id
    WHERE p.seller_id = ?
    ORDER BY o.order_date DESC
";

$stmt = $conn->prepare($query);
$stmt->bind_param("i", $sellerId);
$stmt->execute();
$result = $stmt->get_result();

$orders = [];
while ($row = $result->fetch_assoc()) {
    $orders[] = [
        'order_id' => $row['order_id'],
        'product_name' => htmlspecialchars($row['product_name']),
        'price' => number_format($row['price'], 2),
        'quantity' => $row['quantity'],
        'order_status' => $row['order_status'],
        'buyer_email' => htmlspecialchars($row['buyer_email'])
    ];
}

echo json_encode($orders);
$conn->close();
?>