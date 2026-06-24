<?php
header("Content-Type: application/json");

require_once "../config/db.php";

$data = json_decode(file_get_contents("php://input"), true);

$id = $data["id"];

$sql = "SELECT pregunta, a, b, c, correcto FROM tests WHERE leccion_id = ?";
$stmt = $conn->prepare($sql);
$stmt->bind_param("i", $id);
$stmt->execute();

$result = $stmt->get_result();

$output = [];

while ($row = $result->fetch_assoc()) {
    $output[] = $row;
}

echo json_encode($output);