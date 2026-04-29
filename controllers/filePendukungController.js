const db = require("../config/db");

exports.getFilePendukung = async (req, res) => {
  const { nim } = req.params;
  try {
    const [rows] = await db.execute(
      "SELECT * FROM file_pendukung WHERE nim = ? ORDER BY id ASC",
      [nim],
    );
    res.json(rows);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};

exports.uploadFilePendukung = async (req, res) => {
  const { nim, id } = req.body;
  if (!req.file)
    return res.status(400).json({ message: "File tidak ditemukan!" });

  const nama_file = req.file.filename;
  const tgl_upload = new Date().toISOString().slice(0, 10);

  try {
    await db.execute(
      `UPDATE file_pendukung SET nama_file = ?, status = 'Sudah Upload', tgl_upload = ? WHERE id = ? AND nim = ?`,
      [nama_file, tgl_upload, id, nim],
    );
    res.json({ message: "File berhasil diupload!", nama_file });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};
