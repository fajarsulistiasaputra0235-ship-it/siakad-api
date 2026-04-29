const express = require("express");
const router = express.Router();
const filePendukungController = require("../controllers/filePendukungController");
const multer = require("multer");
const path = require("path");

const storage = multer.diskStorage({
  destination: (req, file, cb) => {
    cb(null, "uploads/pendukung/");
  },
  filename: (req, file, cb) => {
    const uniqueName = `${Date.now()}-${Math.round(Math.random() * 1e9)}${path.extname(file.originalname)}`;
    cb(null, uniqueName);
  },
});

const upload = multer({
  storage,
  limits: { fileSize: 5 * 1024 * 1024 },
});

router.get("/:nim", filePendukungController.getFilePendukung);
router.post(
  "/upload",
  upload.single("file"),
  filePendukungController.uploadFilePendukung,
);

module.exports = router;
