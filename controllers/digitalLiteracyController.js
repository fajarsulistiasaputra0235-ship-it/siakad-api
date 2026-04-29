const db = require("../config/db");

// 1. FUNGSI UPLOAD SERTIFIKAT
exports.uploadSertifikat = (req, res) => {
  const { nim, nama_sertifikat } = req.body;
  
  // Cek apakah file ada, biar gak error "filename of undefined"
  if (!req.file) {
    return res.status(400).json({ success: false, message: "File sertifikat wajib diunggah!" });
  }

  const path_file = req.file.filename;
  const status = "Pending"; // Default status sesuai struktur lo

  // Ganti nama tabel ke sertifikat_digital agar tidak bentrok dengan error tablespace sebelumnya
  const query = "INSERT INTO sertifikat_digital (nim, nama_sertifikat, file_sertifikat, status) VALUES (?, ?, ?, ?)";
  
  db.query(query, [nim, nama_sertifikat, path_file, status], (err, result) => {
    if (err) {
      console.error("❌ Database Error (Upload DL):", err);
      return res.status(500).json({ success: false, error: err.message });
    }
    res.status(200).json({ 
      success: true, 
      message: "Sertifikat berhasil diupload! ✅", 
      id: result.insertId 
    });
  });
};

// 2. FUNGSI AMBIL DATA BERDASARKAN NIM
exports.getSertifikatByNim = (req, res) => {
  const { nim } = req.params;
  
  // Menggunakan nama tabel baru: sertifikat_digital
  const query = "SELECT * FROM sertifikat_digital WHERE nim = ? ORDER BY tgl_upload DESC";
  
  db.query(query, [nim], (err, result) => {
    if (err) {
      console.error("❌ Database Error (Get DL):", err);
      return res.status(500).json({ success: false, error: err.message });
    }
    
    // Kirim data dalam bentuk array (kosong jika tidak ada data)
    res.status(200).json(result);
  });
};