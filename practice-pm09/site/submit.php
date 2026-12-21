<?php
$pdo = new PDO('mysql:host=localhost;dbname=practice_db;charset=utf8mb4', 'root', '');
$stmt = $pdo->prepare("INSERT INTO requests (client_name, phone, service_id, message) VALUES (?, ?, ?, ?)");
$stmt->execute([$_POST['name'], $_POST['phone'], $_POST['service_id'], $_POST['message']]);
header('Location: /index.html');