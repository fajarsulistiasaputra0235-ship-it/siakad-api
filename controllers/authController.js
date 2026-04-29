const db = require("../config/db");
const jwt = require("jsonwebtoken");
const multer = require("multer");
const path = require("path");

// --- KONFIGURASI STORAGE MULTER ---
const storage = multer.diskStorage({
  destination: (req, file, cb) => {
    cb(null, "uploads/");
  },
  filename: (req, file, cb) => {
    cb(null, Date.now() + path.extname(file.originalname));
  },
});

const upload = multer({ storage: storage });

// --- EXPORT MIDDLEWARE UPLOAD ---
exports.uploadMiddleware = upload.single("image");

// --- FUNGSI LOGIN ---
exports.login = async (req, res) => {
  const { nim, password } = req.body;

  try {
    const [rows] = await db.execute("SELECT * FROM users WHERE nim = ?", [nim]);

    if (rows.length === 0) {
      return res.status(401).json({ message: "NIM tidak terdaftar!" });
    }

    const user = rows[0];

    if (password !== user.password) {
      return res.status(401).json({ message: "Password salah!" });
    }

    const token = jwt.sign(
      { id: user.id, nim: user.nim, role: user.role },
      process.env.JWT_SECRET,
      { expiresIn: "1d" },
    );

    res.json({
      message: "Login Berhasil!",
      token,
      user: {
        nim: user.nim,
        nama: user.nama || "Mahasiswa",
        prodi: user.prodi || "Manajemen Informatika",
        semester: user.semester || "4",
        foto: user.foto,
        // Tambahan data biodata agar muncul saat login
        nik: user.nik,
        alamat: user.alamat,
        noHp: user.noHp,
        email: user.email,
      },
    });
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: "Server error" });
  }
};

// --- FUNGSI UPLOAD FOTO KE DATABASE ---
exports.uploadImage = async (req, res) => {
  const { nim } = req.body;

  if (!req.file) {
    return res.status(400).json({ message: "Tidak ada file yang diunggah" });
  }

  const foto = req.file.filename;

  try {
    await db.execute("UPDATE users SET foto = ? WHERE nim = ?", [foto, nim]);
    res.json({
      message: "Foto berhasil diunggah!",
      foto: foto,
    });
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: "Gagal menyimpan ke database" });
  }
};

// --- FUNGSI UPDATE PROFIL (NIK, ALAMAT, DLL) ---
exports.updateProfile = async (req, res) => {
  const { nim, nik, alamat, noHp, email } = req.body;

  try {
    await db.execute(
      "UPDATE users SET nik = ?, alamat = ?, noHp = ?, email = ? WHERE nim = ?",
      [nik || null, alamat || null, noHp || null, email || null, nim],
    );
    res.json({ message: "Profil berhasil diperbarui!" });
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: "Gagal update profil ke database" });
  }
};
