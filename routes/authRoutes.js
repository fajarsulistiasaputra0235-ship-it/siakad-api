const express = require("express");
const router = express.Router();
const authController = require("../controllers/authController");

// --- ENDPOINT LOGIN ---
// POST /api/auth/login
router.post("/login", authController.login);

// --- ENDPOINT UPLOAD FOTO ---
// POST /api/auth/upload-foto
// Menggunakan middleware Multer sebelum masuk ke fungsi controller
router.post(
  "/upload-foto",
  authController.uploadMiddleware,
  authController.uploadImage,
);

// --- ENDPOINT UPDATE PROFIL ---
// PUT /api/auth/update-profile
// Digunakan untuk menyimpan NIK, Alamat, No HP, dan Email ke database
router.put("/update-profile", authController.updateProfile);

module.exports = router;
