const express = require("express");
const router = express.Router();
const kkiController = require("../controllers/kkiController");
const upload = require("../middleware/uploadMiddleware");

// Route simpan data perusahaan
router.post("/simpan-perusahaan", kkiController.simpanPerusahaan);

// Route upload berkas (satu per satu file)
router.post("/upload-berkas", upload.single("berkas"), kkiController.uploadBerkasKKI);

// Route get data berdasarkan NIM
router.get("/status/:nim", kkiController.getStatusKKI);

module.exports = router;