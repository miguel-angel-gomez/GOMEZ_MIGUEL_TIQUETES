<?php

$host = "localhost";
$dbname = "aereocolombia";
$usuario = "root";
$password = "";


try {

    $pdo = new PDO(
        "mysql:host=$host;dbname=$dbname;charset=utf8",
        $usuario,
        $password
    );


    $pdo->setAttribute(
        PDO::ATTR_ERRMODE,
        PDO::ERRMODE_EXCEPTION
    );


} catch(PDOException $e){

    die("Error conexión: ".$e->getMessage());

}

?>