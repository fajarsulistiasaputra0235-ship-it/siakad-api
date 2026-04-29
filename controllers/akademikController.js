const db = require("../config/db");

exports.getAkademikData = async (req, res) => {
  const { nim, semester, tipe } = req.query;

  try {
    let query = "";
    let params = [];

    if (tipe === "Jadwal" || tipe === "UTS" || tipe === "UAS") {
      const filterTipe = tipe === "Jadwal" ? "Kuliah" : tipe;
      query = `SELECT 
                j.*, 
                m.nama_mk, 
                m.sks,
                u.path_file,
                u.nama_file
               FROM jadwal j 
               LEFT JOIN matakuliah m ON j.kode_mk = m.kode_mk 
               LEFT JOIN jawaban_ujian u ON j.kode_mk = u.kode_mk 
                AND u.nim = ? 
                AND u.tipe_ujian = ?
               WHERE j.semester = ? 
               AND j.tipe_jadwal = ? 
               ORDER BY 
                CASE j.hari 
                  WHEN 'SENIN' THEN 1 
                  WHEN 'SELASA' THEN 2 
                  WHEN 'RABU' THEN 3 
                  WHEN 'KAMIS' THEN 4 
                  WHEN 'JUMAT' THEN 5 
                  WHEN 'SABTU' THEN 6 
                END ASC, j.jam ASC`;
      params = [nim, filterTipe, semester, filterTipe];
    } else if (tipe === "Kehadiran") {
      query = `SELECT k.*, m.nama_mk 
           FROM kehadiran k 
           JOIN matakuliah m ON k.kode_mk = m.kode_mk 
           WHERE k.nim = ? AND k.semester = ?`;
      params = [nim, semester];
    } else if (tipe === "Nilai" || tipe === "History") {
      query = `SELECT n.*, m.nama_mk, m.sks 
               FROM nilai n 
               JOIN matakuliah m ON n.kode_mk = m.kode_mk 
               WHERE n.nim = ? AND n.semester = ?`;
      params = [nim, semester];
    }

    if (!query) return res.status(400).json({ message: "Tipe tidak valid" });

    const [rows] = await db.execute(query, params);
    res.json(rows);
  } catch (err) {
    console.error("Error di Backend:", err.message);
    res.status(500).json({ message: "Server Error: " + err.message });
  }
};

exports.uploadJawaban = async (req, res) => {
  const { nim, kode_mk, semester, tipe_ujian } = req.body;

  if (!req.file) {
    return res.status(400).json({ message: "File tidak ditemukan!" });
  }

  const nama_file = req.file.originalname;
  const path_file = req.file.filename;

  try {
    const query = `
      INSERT INTO jawaban_ujian (nim, kode_mk, semester, tipe_ujian, nama_file, path_file)
      VALUES (?, ?, ?, ?, ?, ?)
      ON DUPLICATE KEY UPDATE 
      nama_file = VALUES(nama_file), 
      path_file = VALUES(path_file),
      tgl_upload = CURRENT_TIMESTAMP
    `;
    await db.execute(query, [
      nim,
      kode_mk,
      semester,
      tipe_ujian,
      nama_file,
      path_file,
    ]);
    res.json({ message: "Berhasil upload jawaban!", filename: path_file });
  } catch (err) {
    console.error("Error Upload:", err.message);
    res.status(500).json({ message: "Gagal simpan ke database" });
  }
};

// --- IKM ---
exports.getIKM = async (req, res) => {
  const { nim } = req.params;
  try {
    const [rows] = await db.execute(
      "SELECT * FROM ikm WHERE nim = ? ORDER BY tanggal DESC",
      [nim],
    );
    res.json(rows);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};

exports.ajukanIKM = async (req, res) => {
  const {
    nim,
    nama,
    tanggal,
    semester,
    kategori,
    kegiatan,
    deskripsi,
    peringkat,
  } = req.body;

  const lampiran_pdf = req.files?.lampiran_pdf?.[0]?.filename || null;
  const lampiran_foto = req.files?.lampiran_foto
    ? req.files.lampiran_foto.map((f) => f.filename).join(",")
    : null;

  try {
    await db.execute(
      `INSERT INTO ikm (nim, nama, tanggal, semester, kategori, kegiatan, deskripsi, peringkat, lampiran_pdf, lampiran_foto, status)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'Proses')`,
      [
        nim,
        nama,
        tanggal,
        semester,
        kategori,
        kegiatan,
        deskripsi,
        peringkat,
        lampiran_pdf,
        lampiran_foto,
      ],
    );
    res.json({ message: "Kegiatan berhasil diajukan!" });
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: err.message });
  }
};
