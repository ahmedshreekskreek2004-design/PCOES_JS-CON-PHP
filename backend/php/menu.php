<?php
header("Content-Type: application/json");

$conn = new mysqli("localhost","root","","apes_db");

$data = json_decode(file_get_contents("php://input"), true);
$category=$data["category"];

$sql = "SELECT title FROM lecciones WHERE category = ? ORDER BY id";
$stmt = $conn->prepare($sql);
$stmt->bind_param("s", $category);
$stmt->execute();

    $result = $stmt->get_result();// يعطينا النتائج كلها مع بعض كمثل صندوق

$data = [];

while($row = $result->fetch_assoc()){//هين يمر على كل سطر ويضعه داخل مصفوفة
    $data[] = $row;
}

echo json_encode($data);
?>