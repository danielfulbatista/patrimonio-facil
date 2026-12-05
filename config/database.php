<?php
date_default_timezone_set('America/Sao_Paulo');
$host = 'localhost';
$db   = 'patrimonio_facil';
$user = 'root';
$pass = '';
$charset = 'utf8mb4';
$dsn = "mysql:host=$host;dbname=$db;charset=$charset";
$options = [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION, PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC, PDO::ATTR_EMULATE_PREPARES => false];
try { $pdo = new PDO($dsn, $user, $pass, $options); }
catch (PDOException $e) { http_response_code(500); exit('Não foi possível conectar ao banco. Confira o XAMPP e importe database/patrimonio.sql.'); }
