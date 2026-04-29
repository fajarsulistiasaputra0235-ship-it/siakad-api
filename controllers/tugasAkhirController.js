const db = require("../config/db");

// 1. FUNGSI SUBMIT (Daftar Sidang)
exports.daftarSidang = (req, res) => {
  const { nim, nama, prodi, dosen_pembimbing, judul_ta, no_hp, asal_sekolah, perusahaan, jabatan, alamat_sekarang, alamat_orang_tua } = req.body;
  const f = (name) => req.files?.[name]?.[0]?.filename || null;

  const sql = `INSERT INTO daftar_sidang (
    nim, nama, prodi, dosen_pembimbing, judul_ta, no_hp, asal_sekolah, perusahaan, jabatan, 
    alamat_sekarang, alamat_orang_tua, file_ijazah, file_transkip, file_akte, file_kk, 
    file_kkn, file_seminar, file_pkkmb, status_sidang
  ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'Pending')`;

  const values = [
    nim, nama, prodi, dosen_pembimbing || "-", judul_ta, no_hp, asal_sekolah, perusahaan, jabatan, 
    alamat_sekarang, alamat_orang_tua, f("ijazah"), f("transkip"), f("akte"), f("kk"), f("kkn"), f("seminar"), f("pkkmb")
  ];

  db.query(sql, values, (err, result) => {
    if (err) {
      console.error("Database Error:", err);
      return res.status(500).json({ success: false, message: "Gagal simpan data" });
    }
    return res.status(200).json({ success: true, message: "Berhasil mendaftar!" });
  });
};

// 2. FUNGSI CEK STATUS (WAJIB ADA agar Routes tidak Error)
exports.getStatusSidang = (req, res) => {
  const { nim } = req.params;
  const sql = "SELECT * FROM daftar_sidang WHERE nim = ? ORDER BY id_daftar DESC LIMIT 1";

  db.query(sql, [nim], (err, result) => {
    if (err) {
      console.error("Database Error:", err);
      return res.status(500).json({ success: false, error: err.message });
    }
    if (result.length > 0) {
      return res.status(200).json({ success: true, data: result[0] });
    } else {
      return res.status(200).json({ success: false, message: "Belum ada pendaftaran" });
    }
  });
};