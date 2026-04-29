const express = require("express");
const router = express.Router();
const kkiController = require("../controllers/kkiController");
const upload = require("../middleware/uploadMiddleware");

router.post("/simpan-perusahaan", kkiController.simpanPerusahaan);
router.post("/upload-berkas", upload.single("berkas"), kkiController.uploadBerkasKKI);

module.exports = router;