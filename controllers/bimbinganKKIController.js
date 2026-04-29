const db = require("../config/db");

exports.tambahBimbingan = (req, res) => {
  const { nim, tanggal_bimbingan, catatan } = req.body;

  if (!nim || !tanggal_bimbingan || !catatan) {
    return res.status(400).json({ success: false, message: "Semua field wajib diisi!" });
  }

  const sql = `INSERT INTO bimbingan_kki (nim, tanggal_bimbingan, catatan) VALUES (?, ?, ?)`;
  db.query(sql, [nim, tanggal_bimbingan, catatan], (err, result) => {
    if (err) {
      console.error("DB Error:", err);
      return res.status(500).json({ success: false, message: "Database error" });
    }
    return res.status(200).json({ success: true, message: "Catatan berhasil disimpan!", id: result.insertId });
  });
};

exports.getBimbinganByNim = (req, res) => {
  const { nim } = req.params;
  const sql = `SELECT * FROM bimbingan_kki WHERE nim = ? ORDER BY tanggal_bimbingan DESC`;
  db.query(sql, [nim], (err, results) => {
    if (err) {
      console.error("DB Error:", err);
      return res.status(500).json({ success: false, message: "Database error" });
    }
    return res.status(200).json({ success: true, data: results });
  });
};