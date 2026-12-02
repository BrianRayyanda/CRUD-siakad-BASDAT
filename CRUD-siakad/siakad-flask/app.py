from flask import Flask, render_template, request, redirect, url_for
import mysql.connector

app = Flask(__name__)

def get_db():
    return mysql.connector.connect(
        host="127.0.0.1",
        user="root",
        password="",
        database="siakad"
    )

# READ - Menampilkan data mahasiswa
@app.route('/')
def index():
    conn = get_db()
    cursor = conn.cursor(dictionary=True)
    cursor.execute("""
        SELECT m.nim, m.nama, p.nama_prodi, m.angkatan 
        FROM mahasiswa m 
        JOIN prodi p ON m.id_prodi = p.id_prodi 
        ORDER BY m.nim ASC
    """)
    data = cursor.fetchall()
    cursor.close()
    conn.close()
    return render_template('index.html', mahasiswa=data)

# CREATE - Tambah data mahasiswa
@app.route('/tambah', methods=['GET', 'POST'])
def tambah():
    conn = get_db()
    cursor = conn.cursor(dictionary=True)
    if request.method == 'POST':
        nim = request.form['nim']
        nama = request.form['nama']
        id_prodi = request.form['id_prodi']
        angkatan = request.form['angkatan']

        cursor.execute(
            "INSERT INTO mahasiswa (nim, nama, id_prodi, angkatan) VALUES (%s, %s, %s, %s)",
            (nim, nama, id_prodi, angkatan)
        )
        conn.commit()
        cursor.close()
        conn.close()
        return redirect(url_for('index'))

    cursor.execute("SELECT * FROM prodi ORDER BY id_prodi ASC")
    prodi = cursor.fetchall()
    cursor.close()
    conn.close()
    return render_template('tambah.html', prodi=prodi)

# UPDATE - Edit data mahasiswa
@app.route('/edit/<nim>', methods=['GET', 'POST'])
def edit(nim):
    conn = get_db()
    cursor = conn.cursor(dictionary=True)
    if request.method == 'POST':
        nama = request.form['nama']
        id_prodi = request.form['id_prodi']
        angkatan = request.form['angkatan']

        cursor.execute(
            "UPDATE mahasiswa SET nama=%s, id_prodi=%s, angkatan=%s WHERE nim=%s",
            (nama, id_prodi, angkatan, nim)
        )
        conn.commit()
        cursor.close()
        conn.close()
        return redirect(url_for('index'))

    cursor.execute("SELECT * FROM mahasiswa WHERE nim=%s", (nim,))
    mhs = cursor.fetchone()
    cursor.execute("SELECT * FROM prodi ORDER BY id_prodi ASC")
    prodi = cursor.fetchall()
    cursor.close()
    conn.close()
    return render_template('edit.html', mhs=mhs, prodi=prodi)

# DELETE - Hapus data mahasiswa
@app.route('/hapus/<nim>')
def hapus(nim):
    conn = get_db()
    cursor = conn.cursor()
    try:
        cursor.execute("DELETE FROM mahasiswa WHERE nim=%s", (nim,))
        conn.commit()
        cursor.close()
        conn.close()
        return redirect(url_for('index'))
    except mysql.connector.Error:
        cursor.close()
        conn.close()
        return """
        <script>
            alert('Gagal menghapus! Mahasiswa ini masih memiliki riwayat KRS di database.');
            window.location.href = '/';
        </script>
        """

if __name__ == '__main__':
    app.run(debug=True, port=5000)