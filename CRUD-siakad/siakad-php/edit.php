<?php
include 'koneksi.php';

$nim = $_GET['nim'];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $nama     = $_POST['nama'];
    $id_prodi = $_POST['id_prodi'];
    $angkatan = $_POST['angkatan'];

    $stmt = $conn->prepare("UPDATE mahasiswa SET nama = ?, id_prodi = ?, angkatan = ? WHERE nim = ?");
    $stmt->bind_param("siis", $nama, $id_prodi, $angkatan, $nim);
    $stmt->execute();

    header("Location: index.php");
    exit;
}

$stmt_mhs = $conn->prepare("SELECT * FROM mahasiswa WHERE nim = ?");
$stmt_mhs->bind_param("s", $nim);
$stmt_mhs->execute();
$mhs = $stmt_mhs->get_result()->fetch_assoc();

$prodi = $conn->query("SELECT * FROM prodi ORDER BY id_prodi ASC");
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Edit Mahasiswa</title>
</head>
<body>
    <h2>Edit Data Mahasiswa (<?= htmlspecialchars($mhs['nim']) ?>)</h2>
    <form method="POST">
        <label>Nama:</label><br>
        <input type="text" name="nama" value="<?= htmlspecialchars($mhs['nama']) ?>" required><br><br>

        <label>Program Studi:</label><br>
        <select name="id_prodi" required>
            <?php while ($p = $prodi->fetch_assoc()): ?>
                <option value="<?= $p['id_prodi'] ?>" <?= $p['id_prodi'] == $mhs['id_prodi'] ? 'selected' : '' ?>>
                    <?= htmlspecialchars($p['nama_prodi']) ?>
                </option>
            <?php endwhile; ?>
        </select><br><br>

        <label>Angkatan:</label><br>
        <input type="number" name="angkatan" value="<?= htmlspecialchars($mhs['angkatan']) ?>" required><br><br>

        <button type="submit">Update</button>
        <a href="index.php">Batal</a>
    </form>
</body>
</html>