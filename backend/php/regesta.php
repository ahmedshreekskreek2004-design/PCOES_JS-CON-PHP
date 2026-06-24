<?php
header("Content-Type: application/json");

require_once "../config/db.php";

$data = json_decode(file_get_contents("php://input"), true);

$nombre = $data["nombre"];
$password = $data["password"];

$sql = "INSERT INTO usuarios (nombre, password, estrella) VALUES (?, ?, 0)";
$stmt = $conn->prepare($sql);
$stmt->bind_param("ss", $nombre, $password);

if ($stmt->execute()) {
    echo json_encode(["success" => "ok"]);
} else {
    echo json_encode(["success" => "no"]);
}