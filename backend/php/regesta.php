<?php
header("Content-Type: application/json");

$conn = new mysqli("localhost", "root", "", "apes_db");

$data = json_decode(file_get_contents("php://input"), true);

$nombre = $data["nombre"];
$password = $data["password"];

$sql = "INSERT INTO usuarios (nombre, password) VALUES (?, ?)";

$stmt = $conn->prepare($sql);
$stmt->bind_param("ss", $nombre, $password);

if ($stmt->execute()) {
    echo json_encode(["success" => "ok"]);
} else {
    echo json_encode(["success" => "no"]);
}
?>