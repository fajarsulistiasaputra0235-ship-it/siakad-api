const db = require("../config/db");

exports.getPanduan = async (req, res) => {
  try {
    const [rows] = await db.execute("SELECT * FROM panduan ORDER BY id ASC");
    res.json(rows);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};

exports.uploadPanduan = async (req, res) => {
  const { id } = req.body;
  if (!req.file)
    return res.status(400).json({ message: "File tidak ditemukan!" });
  try {
    await db.execute("UPDATE panduan SET nama_file = ? WHERE id = ?", [
      req.file.originalname,
      id,
    ]);
    res.json({ message: "Panduan berhasil diupdate!" });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};
