const express = require("express");
const router = express.Router();
const ebookController = require("../controllers/ebookController");
const multer = require("multer");
const path = require("path");

const storage = multer.diskStorage({
  destination: (req, file, cb) => {
    cb(null, "uploads/ebook/");
  },
  filename: (req, file, cb) => {
    cb(null, file.originalname);
  },
});

const upload = multer({ storage });

router.get("/", ebookController.getEbook);
router.post("/upload", upload.single("file"), ebookController.uploadEbook);

module.exports = router;
