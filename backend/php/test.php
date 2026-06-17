<?php
header("Content-Type: application/json");

$conn = new mysqli("localhost","root","","apes_db");

$data = json_decode(file_get_contents("php://input"), true);

$id = $data["id"];

$sql = "SELECT pregunta,a,b,c,correcto FROM lecciones WHERE leccion_id = ?";
$stmt = $conn->prepare($sql);

$stmt->bind_param("i", $id);

$stmt->execute();

$result = $stmt->get_result();

$preguntas = [];

while($row = $result->fetch_assoc()){
    $preguntas[] = $row;
}

echo json_encode($preguntas);
?>