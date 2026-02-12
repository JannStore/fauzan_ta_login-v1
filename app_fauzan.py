from flask import Flask, render_template, request, redirect, flash, session, url_for, make_response
import mysql.connector

app_fauzan = Flask(__name__)
app_fauzan.secret_key = 'fauzan_aby_pratama_king_key'

# Fungsi Koneksi Database
def get_koneksi_fauzan():
    return mysql.connector.connect(
        host="localhost", 
        user="root", 
        password="", 
        database="jadwal_fauzan"
    )

# --- PROTEKSI ANTI-BACK (PENTING!) ---
@app_fauzan.after_request
def add_header_fauzan(response):
    response.headers['Cache-Control'] = 'no-cache, no-store, must-revalidate'
    response.headers['Pragma'] = 'no-cache'
    response.headers['Expires'] = '0'
    return response

@app_fauzan.route('/login_fauzan', methods=['GET', 'POST'])
def login_fauzan():
    if 'user_id_fauzan' in session:
        return redirect(url_for('index_fauzan'))
        
    if request.method == 'POST':
        username_fauzan = request.form['username_fauzan']
        password_fauzan = request.form['password_fauzan']
        
        conn_fauzan = get_koneksi_fauzan()
        cursor_fauzan = conn_fauzan.cursor(dictionary=True)
        cursor_fauzan.execute("SELECT * FROM user_fauzan WHERE username_fauzan = %s AND password_fauzan = %s", 
                              (username_fauzan, password_fauzan))
        user_fauzan = cursor_fauzan.fetchone()
        
        if user_fauzan:
            session['user_id_fauzan'] = user_fauzan['id_user_fauzan']
            session['nama_fauzan'] = user_fauzan['nama_lengkap']
            return redirect(url_for('index_fauzan'))
        else:
            flash("Username atau Password salah!")
    return render_template('login_fauzan.html')

@app_fauzan.route('/')
def index_fauzan():
    if 'user_id_fauzan' not in session:
        return redirect(url_for('login_fauzan'))
        
    conn_fauzan = get_koneksi_fauzan()
    cursor_fauzan = conn_fauzan.cursor()
    
    query_tampil_fauzan = """
        SELECT j.id_jadwal_fauzan, j.hari_fauzan, j.jam_mulai_fauzan, j.jam_selesai_fauzan, 
               m.nama_fauzan, g.nama_fauzan, k.nama_fauzan, r.nama_ruangan
        FROM jadwal_fauzan j
        JOIN mapel_fauzan m ON j.id_mapel_fauzan = m.id_mapel_fauzan
        JOIN guru_fauzan g ON j.id_guru_fauzan = g.id_guru_fauzan
        JOIN kelas_fauzan k ON j.id_kelas_fauzan = k.id_kelas_fauzan
        JOIN ruangan_fauzan r ON j.id_ruangan_fauzan = r.id_ruangan_fauzan
    """
    cursor_fauzan.execute(query_tampil_fauzan)
    data_jadwal_fauzan = cursor_fauzan.fetchall()
    
    cursor_fauzan.execute("SELECT id_guru_fauzan, nama_fauzan FROM guru_fauzan")
    gurus_fauzan = cursor_fauzan.fetchall()
    cursor_fauzan.execute("SELECT id_mapel_fauzan, nama_fauzan FROM mapel_fauzan")
    mapels_fauzan = cursor_fauzan.fetchall()
    cursor_fauzan.execute("SELECT id_kelas_fauzan, nama_fauzan FROM kelas_fauzan")
    kelas_fauzan = cursor_fauzan.fetchall()
    cursor_fauzan.execute("SELECT id_ruangan_fauzan, nama_ruangan FROM ruangan_fauzan")
    ruangans_fauzan = cursor_fauzan.fetchall()
    
    cursor_fauzan.close()
    conn_fauzan.close()
    return render_template('index_fauzan.html', 
                           jadwal_fauzan=data_jadwal_fauzan, 
                           gurus_fauzan=gurus_fauzan,
                           mapels_fauzan=mapels_fauzan,
                           kelas_fauzan=kelas_fauzan,
                           ruangans_fauzan=ruangans_fauzan)

@app_fauzan.route('/simpan_jadwal_fauzan', methods=['POST'])
def simpan_jadwal_fauzan():
    if 'user_id_fauzan' not in session:
        return redirect(url_for('login_fauzan'))

    hari_fauzan = request.form['hari_fauzan']
    mulai_fauzan = request.form['jam_mulai_fauzan']
    selesai_fauzan = request.form['jam_selesai_fauzan']
    id_mapel_fauzan = request.form['id_mapel_fauzan']
    id_guru_fauzan = request.form['id_guru_fauzan']
    id_kelas_fauzan = request.form['id_kelas_fauzan']
    id_ruangan_fauzan = request.form['id_ruangan_fauzan']
    
    conn_fauzan = get_koneksi_fauzan()
    cursor_fauzan = conn_fauzan.cursor()
    
    query_cek = "SELECT * FROM jadwal_fauzan WHERE hari_fauzan=%s AND (jam_mulai_fauzan < %s AND jam_selesai_fauzan > %s) AND (id_guru_fauzan=%s OR id_ruangan_fauzan=%s)"
    cursor_fauzan.execute(query_cek, (hari_fauzan, selesai_fauzan, mulai_fauzan, id_guru_fauzan, id_ruangan_fauzan))
    
    if cursor_fauzan.fetchone():
        flash("Gagal! Jadwal Bentrok (Guru/Ruangan sudah terisi).")
    else:
        query_ins = "INSERT INTO jadwal_fauzan (hari_fauzan, jam_mulai_fauzan, jam_selesai_fauzan, id_mapel_fauzan, id_guru_fauzan, id_kelas_fauzan, id_ruangan_fauzan) VALUES (%s, %s, %s, %s, %s, %s, %s)"
        cursor_fauzan.execute(query_ins, (hari_fauzan, mulai_fauzan, selesai_fauzan, id_mapel_fauzan, id_guru_fauzan, id_kelas_fauzan, id_ruangan_fauzan))
        conn_fauzan.commit()
        flash("Berhasil! Jadwal baru Fauzan Aby Pratama telah disimpan.")
        
    cursor_fauzan.close()
    conn_fauzan.close()
    return redirect(url_for('index_fauzan'))

@app_fauzan.route('/hapus_jadwal_fauzan/<int:id_fauzan>')
def hapus_jadwal_fauzan(id_fauzan):
    if 'user_id_fauzan' not in session:
        return redirect(url_for('login_fauzan'))
    conn_fauzan = get_koneksi_fauzan()
    cursor_fauzan = conn_fauzan.cursor()
    cursor_fauzan.execute("DELETE FROM jadwal_fauzan WHERE id_jadwal_fauzan = %s", (id_fauzan,))
    conn_fauzan.commit()
    cursor_fauzan.close()
    conn_fauzan.close()
    flash("Jadwal Berhasil Dihapus!")
    return redirect(url_for('index_fauzan'))

@app_fauzan.route('/logout_fauzan')
def logout_fauzan():
    session.clear()
    flash("Logout Berhasil. Sesi Aman!")
    return redirect(url_for('login_fauzan'))

if __name__ == '__main__':
    app_fauzan.run(debug=True)