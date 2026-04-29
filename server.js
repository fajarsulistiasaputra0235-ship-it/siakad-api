require("dotenv").config();
const express = require("express");
const cors = require("cors");
const path = require("path");
const fs = require("fs");
const db = require("./config/db");

const app = express();

app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));
app.use("/uploads", express.static(path.join(__dirname, "uploads")));

const folders = [
  "./uploads",
  "./uploads/ebook",
  "./uploads/panduan",
  "./uploads/pendukung",
  "./uploads/surat",
  "./uploads/jawaban",
  "./uploads/kki",
];
folders.forEach((dir) => {
  if (!fs.existsSync(dir)) {
    fs.mkdirSync(dir, { recursive: true });
  }
});

const authRoutes = require("./routes/authRoutes");
const akademikRoutes = require("./routes/akademikRoutes");
const digitalLiteracyRoutes = require("./routes/digitalLiteracyRoutes");
const ebookRoutes = require("./routes/ebookRoutes");
const panduanRoutes = require("./routes/panduanRoutes");
const filePendukungRoutes = require("./routes/filePendukungRoutes");
const suratRoutes = require("./routes/suratRoutes");
const bimbinganKKIRoutes = require("./routes/bimbinganKKIRoutes");

// --- TUGAS AKHIR DIMATIKAN SEMENTARA AGAR TIDAK CRASH ---
// const taRoutes = require("./routes/tugasAkhirRoutes"); 

app.get("/", (req, res) => res.send("API SIAKAD LP3I sudah aktif! 🚀"));

app.use("/api/auth", authRoutes);
app.use("/api/akademik", akademikRoutes);
app.use("/api/digital-literacy", digitalLiteracyRoutes);
app.use("/api/ebook", ebookRoutes);
app.use("/api/panduan", panduanRoutes);
app.use("/api/file-pendukung", filePendukungRoutes);
app.use("/api/surat", suratRoutes);
app.use("/api/bimbingan-kki", bimbinganKKIRoutes);

// app.use("/api/ta", taRoutes); // Matikan baris ini juga

db.getConnection()
  .then((connection) => {
    console.log("Database MySQL terhubung! 🚀");
    connection.release();
    const PORT = process.env.PORT || 5000;
    app.listen(PORT, () => {
      console.log(`Server Backend jalan di: http://localhost:${PORT}`);
    });
  })
  .catch((err) => {
    console.error("Koneksi Database Gagal: ", err.message);
  });