// import express from "express";
// import { authMiddleware } from "../controllers/authController.js";
// import { createScan, getMyScanHistory } from "../controllers/scanController.js";

// const router = express.Router();

// router.post("/", authMiddleware, createScan);          // POST /scan
// router.get("/history", authMiddleware, getMyScanHistory); // GET /scan/history

// export default router;






import express from "express";
import { saveScanResult, getScanHistory } from "../controllers/scanController.js";

const router = express.Router();

router.post("/save", saveScanResult);
router.get("/history/:userId", getScanHistory);

export default router;