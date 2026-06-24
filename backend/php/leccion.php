<?php
header("Content-Type: application/json");

require_once "../config/db.php";

$data = json_decode(file_get_contents("php://input"), true);

$id = $data["id"];
$category = $data["category"];

$sql = "SELECT type, content FROM lecciones WHERE id = ? AND category = ?";
$stmt = $conn->prepare($sql);
$stmt->bind_param("is", $id, $category);
$stmt->execute();

$result = $stmt->get_result();

echo json_encode($result->fetch_assoc());