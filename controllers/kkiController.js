const db = require("../config/db");

// 1. Simpan atau Update Data Perusahaan
exports.simpanPerusahaan = (req, res) => {
  const { nim, nama_perusahaan, alamat_perusahaan, pembimbing_lapangan, no_hp_wa, posisi_magang, tanggal_mulai } = req.body;

  const sql = `
    INSERT INTO kki_reports 
    (nim, nama_perusahaan, alamat_perusahaan, pembimbing_lapangan, no_hp_wa, posisi_magang, tanggal_mulai) 
    VALUES (?, ?, ?, ?, ?, ?, ?)
    ON DUPLICATE KEY UPDATE 
    nama_perusahaan=?, alamat_perusahaan=?, pembimbing_lapangan=?, no_hp_wa=?, posisi_magang=?, tanggal_mulai=?
  `;

  const values = [nim, nama_perusahaan, alamat_perusahaan, pembimbing_lapangan, no_hp_wa, posisi_magang, tanggal_mulai];

  db.query(sql, [...values, ...values.slice(1)], (err, result) => {
    if (err) {
      console.error("❌ DB Error:", err);
      return res.status(500).json({ success: false, message: "Gagal simpan data perusahaan" });
    }
    res.status(200).json({ success: true, message: "Data Perusahaan berhasil diperbarui! ✅" });
  });
};

// 2. Upload Berkas Laporan (kki1 - kki6 & laporan akhir)
exports.uploadBerkasKKI = (req, res) => {
  const { nim, tipe_berkas } = req.body; 
  const filename = req.file?.filename;

  if (!filename) {
    return res.status(400).json({ success: false, message: "File tidak terdeteksi!" });
  }

  // Nama kolom dinamis sesuai tipe yang dikirim (misal tipe_berkas = kki1 -> file_kki1)
  const columnName = `file_${tipe_berkas}`;
  const sql = `UPDATE kki_reports SET ${columnName} = ? WHERE nim = ?`;

  db.query(sql, [filename, nim], (err, result) => {
    if (err) {
      console.error("❌ Upload DB Error:", err);
      return res.status(500).json({ success: false, message: "Gagal update berkas di database" });
    }
    res.status(200).json({ 
      success: true, 
      message: `Berkas ${tipe_berkas.toUpperCase()} berhasil diupload! ✅`,
      filename: filename
    });
  });
};

// 3. Ambil Status KKI (Untuk nampilin data yang sudah ada di Form)
exports.getStatusKKI = (req, res) => {
  const { nim } = req.params;
  const sql = "SELECT * FROM kki_reports WHERE nim = ?";

  db.query(sql, [nim], (err, result) => {
    if (err) return res.status(500).json({ success: false, error: err.message });
    res.status(200).json(result[0] || { message: "Belum ada data" });
  });
};