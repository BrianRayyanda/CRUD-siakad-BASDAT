<?php
include 'koneksi.php';

$nim = $_GET['nim'];

try {
    $stmt = $conn->prepare("DELETE FROM mahasiswa WHERE nim = ?");
    $stmt->bind_param("s", $nim);
    $stmt->execute();
    header("Location: index.php");
    exit;
} catch (mysqli_sql_exception $e) {
    echo "<script>
            alert('Gagal menghapus! Mahasiswa ini masih memiliki riwayat KRS di database.');
            window.location.href = 'index.php';
          </script>";
}
?>