<?php
include 'koneksi.php';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $nim      = $_POST['nim'];
    $nama     = $_POST['nama'];
    $id_prodi = $_POST['id_prodi'];
    $angkatan = $_POST['angkatan'];

    $stmt = $conn->prepare("INSERT INTO mahasiswa (nim, nama, id_prodi, angkatan) VALUES (?, ?, ?, ?)");
    $stmt->bind_param("ssii", $nim, $nama, $id_prodi, $angkatan);
    $stmt->execute();

    header("Location: index.php");
    exit;
}

$prodi = $conn->query("SELECT * FROM prodi ORDER BY id_prodi ASC");
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Tambah Mahasiswa</title>
</head>
<body>
    <h2>Tambah Data Mahasiswa</h2>
    <form method="POST">
        <label>NIM:</label><br>
        <input type="text" name="nim" placeholder="Contoh: M07" required><br><br>

        <label>Nama:</label><br>
        <input type="text" name="nama" required><br><br>

        <label>Program Studi:</label><br>
        <select name="id_prodi" required>
            <?php while ($p = $prodi->fetch_assoc()): ?>
                <option value="<?= $p['id_prodi'] ?>"><?= htmlspecialchars($p['nama_prodi']) ?></option>
            <?php endwhile; ?>
        </select><br><br>

        <label>Angkatan:</label><br>
        <input type="number" name="angkatan" value="2025" required><br><br>

        <button type="submit">Simpan</button>
        <a href="index.php">Batal</a>
    </form>
</body>
</html>