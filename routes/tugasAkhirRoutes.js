const express = require("express");
const router = express.Router();
const tugasAkhirController = require("../controllers/tugasAkhirController");
const upload = require("../middleware/uploadMiddleware");

router.post(
  "/daftar-sidang",
  upload.fields([
    { name: "ijazah", maxCount: 1 },
    { name: "transkip", maxCount: 1 },
    { name: "akte", maxCount: 1 },
    { name: "kk", maxCount: 1 },
    { name: "kkn", maxCount: 1 },
    { name: "seminar", maxCount: 1 },
    { name: "pkkmb", maxCount: 1 },
  ]),
  tugasAkhirController.daftarSidang
);

// Ini baris 18 yang tadi bikin server mati
router.get("/status/:nim", tugasAkhirController.getStatusSidang);

module.exports = router;