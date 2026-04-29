const express = require("express");
const router = express.Router();
const suratController = require("../controllers/suratController");
const multer = require("multer");
const path = require("path");

const storage = multer.diskStorage({
  destination: (req, file, cb) => {
    cb(null, "uploads/surat/");
  },
  filename: (req, file, cb) => {
    const uniqueName = `${Date.now()}-${Math.round(Math.random() * 1e9)}${path.extname(file.originalname)}`;
    cb(null, uniqueName);
  },
});

const upload = multer({ storage });

router.get("/:nim", suratController.getSurat);
router.post("/", suratController.ajukanSurat);
router.get("/download/:id", suratController.downloadSurat);

module.exports = router;
