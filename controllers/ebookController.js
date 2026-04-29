const db = require("../config/db");

exports.getEbook = async (req, res) => {
  try {
    const [rows] = await db.execute(
      "SELECT * FROM ebook ORDER BY semester ASC, no ASC",
    );
    res.json(rows);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};

exports.uploadEbook = async (req, res) => {
  const { id } = req.body;
  if (!req.file)
    return res.status(400).json({ message: "File tidak ditemukan!" });
  try {
    await db.execute("UPDATE ebook SET nama_file = ? WHERE id = ?", [
      req.file.originalname,
      id,
    ]);
    res.json({ message: "E-Book berhasil diupdate!" });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};
