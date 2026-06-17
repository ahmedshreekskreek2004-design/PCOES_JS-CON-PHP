<?php
session_start();

$conn = new mysqli("localhost", "root", "", "apes_db");

$data = json_decode(file_get_contents("php://input"), true);

$score = $data["score"];

$nombre = $_SESSION["nombre"];
$password = $_SESSION["password"];

if ($score > 0) {

    $sql = "UPDATE usuarios 
            SET estrella = estrella + ? 
            WHERE nombre = ? AND password = ?";

    $stmt = $conn->prepare($sql);
    $stmt->bind_param("iss", $score, $nombre, $password);
    $stmt->execute();

    $sql = "SELECT estrella FROM usuarios WHERE nombre=? AND password=?";
    $stmt = $conn->prepare($sql);
    $stmt->bind_param("ss", $nombre, $password);
    $stmt->execute();

    $result = $stmt->get_result();
    $row = $result->fetch_assoc();

    echo json_encode([
        "success" => "ok",
        "estrella" => $row["estrella"]
    ]);

} else {

    echo json_encode([
        "success" => "error",
        "message" => "No ganaste estrellas"
    ]);
}