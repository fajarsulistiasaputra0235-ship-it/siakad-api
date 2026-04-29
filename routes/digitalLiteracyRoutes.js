const express = require("express");
const router = express.Router();
const dlController = require("../controllers/digitalLiteracyController");
const upload = require("../middleware/uploadMiddleware"); // pastiin middleware multer lo udah bener

router.post("/upload", upload.single("file"), dlController.uploadSertifikat);
router.get("/:nim", dlController.getSertifikatByNim);

module.exports = router;
