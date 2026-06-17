<?php
session_start();
header("Content-Type: application/json");

$conn = new mysqli("localhost", "root", "", "apes_db");

$data = json_decode(file_get_contents("php://input"), true);

$nombre = $data["nombre"];
$password = $data["password"];

$sql = "SELECT * FROM usuarios WHERE nombre = ? AND password = ?";

$stmt = $conn->prepare($sql);
$stmt->bind_param("ss", $nombre, $password);
$stmt->execute();

$result = $stmt->get_result();

if ($result->num_rows > 0) {

    $_SESSION["nombre"] = $nombre;
    $_SESSION["password"] = $password;

    echo json_encode(["success" => "ok"]);
} else {
    echo json_encode(["success" => "no"]);
}
?>