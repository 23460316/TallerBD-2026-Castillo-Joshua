<?php
// Copia esta plantilla a conexion.php y escribe tus credenciales en la copia.
$usuario = 'TU_USUARIO';
$contrasena = 'TU_CONTRASENA';

$pdo = new PDO(
    'mysql:host=localhost;dbname=db_inventario;charset=utf8mb4',
    $usuario,
    $contrasena,
    [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES => false,
    ]
);