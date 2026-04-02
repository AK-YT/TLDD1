// import express from "express";
// import { register, login } from "../controllers/authController.js";

// const router = express.Router();

// router.post("/register", register);
// router.post("/login", login);

// export default router;







// import express from "express";
// import { register, login, protect, updateProfile, changePassword } from "../controllers/authController.js";

// const router = express.Router();

// router.post("/register", register);
// router.post("/login", login);

// // ✅ new protected routes
// router.put("/profile", protect, updateProfile);
// router.put("/password", protect, changePassword);

// export default router;











import express from "express";
import {
  register,
  login,
  authMiddleware,
  updatePassword,
  updateProfile,
} from "../controllers/authController.js";

const router = express.Router();

router.post("/register", register);
router.post("/login", login);

// ✅ protected routes
router.put("/profile", authMiddleware, updateProfile);
router.put("/password", authMiddleware, updatePassword);

export default router;