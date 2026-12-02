const express = require('express');
const mysql = require('mysql2/promise');
const app = express();

app.set('view engine', 'ejs');
app.use(express.urlencoded({ extended: true }));

const pool = mysql.createPool({
    host: '127.0.0.1',
    user: 'root',
    password: '',
    database: 'siakad'
});

// READ - Menampilkan data mahasiswa
app.get('/', async (req, res) => {
    const [rows] = await pool.query(`
        SELECT m.nim, m.nama, p.nama_prodi, m.angkatan 
        FROM mahasiswa m 
        JOIN prodi p ON m.id_prodi = p.id_prodi 
        ORDER BY m.nim ASC
    `);
    res.render('index', { mahasiswa: rows });
});

// CREATE - Menampilkan form & menyimpan data baru
app.get('/tambah', async (req, res) => {
    const [prodi] = await pool.query('SELECT * FROM prodi ORDER BY id_prodi ASC');
    res.render('tambah', { prodi });
});

app.post('/tambah', async (req, res) => {
    const { nim, nama, id_prodi, angkatan } = req.body;
    await pool.query(
        'INSERT INTO mahasiswa (nim, nama, id_prodi, angkatan) VALUES (?, ?, ?, ?)',
        [nim, nama, id_prodi, angkatan]
    );
    res.redirect('/');
});

// UPDATE - Menampilkan form & menyimpan perubahan data
app.get('/edit/:nim', async (req, res) => {
    const [[mhs]] = await pool.query('SELECT * FROM mahasiswa WHERE nim = ?', [req.params.nim]);
    const [prodi] = await pool.query('SELECT * FROM prodi ORDER BY id_prodi ASC');
    res.render('edit', { mhs, prodi });
});

app.post('/edit/:nim', async (req, res) => {
    const { nama, id_prodi, angkatan } = req.body;
    await pool.query(
        'UPDATE mahasiswa SET nama = ?, id_prodi = ?, angkatan = ? WHERE nim = ?',
        [nama, id_prodi, angkatan, req.params.nim]
    );
    res.redirect('/');
});

// DELETE - Menghapus data mahasiswa
app.get('/hapus/:nim', async (req, res) => {
    try {
        await pool.query('DELETE FROM mahasiswa WHERE nim = ?', [req.params.nim]);
        res.redirect('/');
    } catch (err) {
        res.send(`
            <script>
                alert('Gagal menghapus! Mahasiswa ini masih memiliki riwayat KRS di database.');
                window.location.href = '/';
            </script>
        `);
    }
});

app.listen(3000, () => {
    console.log('Server Express berjalan di http://localhost:3000');
});