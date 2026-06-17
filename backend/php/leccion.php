<?php
header("Content-Type: application/json");

$conn = new mysqli("localhost","root","","apes_db");

$data = json_decode(file_get_contents("php://input"), true);

$category = $data["category"];
$id = $data["id"];

$sql = "SELECT type,content FROM lecciones WHERE category = ? AND id = ?";
$stmt = $conn->prepare($sql);

$stmt->bind_param("si", $category, $id);

$stmt->execute();

$result = $stmt->get_result();

$row = $result->fetch_assoc(); // سطر واحد فقط

echo json_encode($row);
?>