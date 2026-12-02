<?php
include 'koneksi.php';

$query = "SELECT m.nim, m.nama, p.nama_prodi, m.angkatan 
          FROM mahasiswa m 
          JOIN prodi p ON m.id_prodi = p.id_prodi 
          ORDER BY m.nim ASC";
$result = $conn->query($query);
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>CRUD SIAKAD - PHP Native</title>
</head>
<body>
    <h2>Data Mahasiswa (PHP Native)</h2>
    <a href="tambah.php">+ Tambah Mahasiswa</a>
    <br><br>
    <table border="1" cellpadding="8" cellspacing="0">
        <tr>
            <th>NIM</th>
            <th>Nama</th>
            <th>Prodi</th>
            <th>Angkatan</th>
            <th>Aksi</th>
        </tr>
        <?php while ($row = $result->fetch_assoc()): ?>
        <tr>
            <td><?= htmlspecialchars($row['nim']) ?></td>
            <td><?= htmlspecialchars($row['nama']) ?></td>
            <td><?= htmlspecialchars($row['nama_prodi']) ?></td>
            <td><?= htmlspecialchars($row['angkatan']) ?></td>
            <td>
                <a href="edit.php?nim=<?= urlencode($row['nim']) ?>">Edit</a> | 
                <a href="hapus.php?nim=<?= urlencode($row['nim']) ?>" onclick="return confirm('Yakin ingin menghapus data ini?')">Hapus</a>
            </td>
        </tr>
        <?php endwhile; ?>
    </table>
</body>
</html>