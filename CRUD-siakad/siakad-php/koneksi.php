<?php
$host = "127.0.0.1";
$user = "root";
$pass = ""; // Password default MySQL di Laragon adalah kosong
$db   = "siakad";

$conn = new mysqli($host, $user, $pass, $db);

if ($conn->connect_error) {
    die("Koneksi database gagal: " . $conn->connect_error);
}
?>