const express = require("express");
const router = express.Router();
const panduanController = require("../controllers/panduanController");
const multer = require("multer");

const storage = multer.diskStorage({
  destination: (req, file, cb) => {
    cb(null, "uploads/panduan/");
  },
  filename: (req, file, cb) => {
    cb(null, file.originalname);
  },
});

const upload = multer({ storage });

router.get("/", panduanController.getPanduan);
router.post("/upload", upload.single("file"), panduanController.uploadPanduan);

module.exports = router;
