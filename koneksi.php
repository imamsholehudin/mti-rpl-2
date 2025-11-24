<?php
$host = "localhost";
$user = "root";
$pass = "";
$db   = "ui"; // GANTI SESUAI NAMA DATABASE LO

try {
    $koneksi = new mysqli($host, $user, $pass, $db);
    if ($koneksi->connect_errno) {
        throw new Exception("Koneksi gagal: " . $koneksi->connect_error);
    }
} catch (Exception $e) {
    die($e->getMessage());
}
