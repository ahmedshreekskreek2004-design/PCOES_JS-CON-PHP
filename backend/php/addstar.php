<?php
session_start();
header("Content-Type: application/json");

require_once "../config/db.php";

$nombre = $_SESSION["nombre"];
$password = $_SESSION["password"];

// زيادة نجمة
$sql = "UPDATE usuarios SET estrella = estrella + 1 WHERE nombre = ? AND password = ?";
$stmt = $conn->prepare($sql);
$stmt->bind_param("ss", $nombre, $password);
$stmt->execute();

// جلب النتيجة
$sql2 = "SELECT estrella FROM usuarios WHERE nombre = ? AND password = ?";
$stmt2 = $conn->prepare($sql2);
$stmt2->bind_param("ss", $nombre, $password);
$stmt2->execute();

$result = $stmt2->get_result();
$row = $result->fetch_assoc();

echo json_encode([
    "success" => "ok",
    "estrella" => $row["estrella"]
]);