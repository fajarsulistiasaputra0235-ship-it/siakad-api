const express = require("express");
const router = express.Router();
const akademikController = require("../controllers/akademikController");
const multer = require("multer");
const path = require("path");

// --- KONFIGURASI STORAGE MULTER ---
const storage = multer.diskStorage({
  destination: (req, file, cb) => {
    cb(null, "uploads/jawaban/");
  },
  filename: (req, file, cb) => {
    const uniqueName = `${Date.now()}-${Math.round(Math.random() * 1e9)}${path.extname(file.originalname)}`;
    cb(null, uniqueName);
  },
});

const upload = multer({
  storage: storage,
  limits: { fileSize: 5 * 1024 * 1024 },
});

// --- ROUTES ---
router.get("/data", akademikController.getAkademikData);
router.post(
  "/upload-jawaban",
  upload.single("file"),
  akademikController.uploadJawaban,
);

// IKM Routes
router.get("/ikm/:nim", akademikController.getIKM);
router.post(
  "/ikm",
  upload.fields([
    { name: "lampiran_pdf", maxCount: 1 },
    { name: "lampiran_foto", maxCount: 10 },
  ]),
  akademikController.ajukanIKM,
);

module.exports = router;
