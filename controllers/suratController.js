const db = require("../config/db");

exports.getSurat = async (req, res) => {
  const { nim } = req.params;
  try {
    const [rows] = await db.execute(
      "SELECT * FROM surat_mahasiswa WHERE nim = ? ORDER BY tgl_pengajuan DESC",
      [nim],
    );
    res.json(rows);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};

exports.ajukanSurat = async (req, res) => {
  const { nim, jenis_surat, alasan } = req.body;
  if (!nim || !jenis_surat) {
    return res.status(400).json({ message: "Data tidak lengkap!" });
  }
  const tgl_pengajuan = new Date().toISOString().slice(0, 10);
  try {
    await db.execute(
      `INSERT INTO surat_mahasiswa (nim, jenis_surat, alasan, status, tgl_pengajuan)
       VALUES (?, ?, ?, 'Proses', ?)`,
      [nim, jenis_surat, alasan, tgl_pengajuan],
    );
    res.json({ message: "Pengajuan surat berhasil dikirim!" });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};

exports.downloadSurat = async (req, res) => {
  const { id } = req.params;
  try {
    const [rows] = await db.execute(
      "SELECT * FROM surat_mahasiswa WHERE id = ?",
      [id],
    );
    if (!rows[0] || !rows[0].nama_file) {
      return res.status(404).json({ message: "File tidak tersedia!" });
    }
    const filePath = `uploads/surat/${rows[0].nama_file}`;
    res.download(filePath);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};
