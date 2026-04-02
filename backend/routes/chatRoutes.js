// import express from "express";
// import { sendMessage, getChatHistory } from "../controllers/chatController.js";

// const router = express.Router();

// // Send a message
// router.post("/message", sendMessage);

// // Get all chat history for a user
// router.get("/history/:userId", getChatHistory);

// export default router;





66

import express from "express";
import { sendMessage } from "../controllers/chatController.js";

const router = express.Router();

// Send a message
router.post("/message", sendMessage);

export default router;

3