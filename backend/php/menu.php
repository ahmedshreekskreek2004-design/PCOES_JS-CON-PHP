<?php
header("Content-Type: application/json");

require_once "../config/db.php";

$data = json_decode(file_get_contents("php://input"), true);

$category = $data["category"];

$sql = "SELECT id, title FROM lecciones WHERE category = ? ORDER BY id";
$stmt = $conn->prepare($sql);
$stmt->bind_param("s", $category);
$stmt->execute();

$result = $stmt->get_result();

$output = [];

while ($row = $result->fetch_assoc()) {
    $output[] = $row;
}

echo json_encode($output);