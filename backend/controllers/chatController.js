
// import ChatMessage from "../models/ChatMessage.js";
// import { GoogleGenerativeAI } from "@google/generative-ai";

// // Initialize Gemini AI
// const genAI = new GoogleGenerativeAI(process.env.GEMINI_API_KEY);

// // SEND MESSAGE & GET REPLY
// export const sendMessage = async (req, res) => {
//   try {
//     const { userId, message } = req.body;

//     if (!userId || !message) {
//       return res.status(400).json({ message: "userId and message are required" });
//     }

//     // Initialize Gemini model
//     const model = genAI.getGenerativeModel({ model: "gemini-1.5-flash" });

//     // Get chat history for context (optional - last 10 messages)
//     const chatHistory = await ChatMessage.find({ userId })
//       .sort({ createdAt: -1 })
//       .limit(10)
//       .select("message reply");

//     // Build context from previous conversations
//     let conversationContext = "";
//     if (chatHistory.length > 0) {
//       conversationContext = chatHistory.reverse().map(chat => 
//         `User: ${chat.message}\nBot: ${chat.reply}`
//       ).join("\n");
//       conversationContext += "\n";
//     }

//     // Generate response from Gemini
//     const prompt = conversationContext + `User: ${message}\nBot:`;
//     const result = await model.generateContent(prompt);
//     const reply = result.response.text();

//     // Save message and reply to database
//     const chatMessage = await ChatMessage.create({
//       userId,
//       message,
//       reply,
//     });

//     res.status(200).json({
//       message: "Message sent successfully",
//       data: {
//         id: chatMessage._id,
//         userId: chatMessage.userId,
//         message: chatMessage.message,
//         reply: chatMessage.reply,
//         timestamp: chatMessage.createdAt,
//       },
//     });
//   } catch (err) {
//     console.error("Error in sendMessage:", err);
//     res.status(500).json({ 
//       message: "Server error", 
//       error: err.message 
//     });
//   }
// };

// // GET CHAT HISTORY
// export const getChatHistory = async (req, res) => {
//   try {
//     const { userId } = req.params;
//     const { limit = 50, skip = 0 } = req.query;

//     if (!userId) {
//       return res.status(400).json({ message: "userId is required" });
//     }

//     const chatHistory = await ChatMessage.find({ userId })
//       .sort({ createdAt: -1 })
//       .limit(parseInt(limit))
//       .skip(parseInt(skip));

//     const totalMessages = await ChatMessage.countDocuments({ userId });

//     res.status(200).json({
//       message: "Chat history retrieved successfully",
//       data: chatHistory.reverse(), // Reverse to show oldest first
//       pagination: {
//         total: totalMessages,
//         limit: parseInt(limit),
//         skip: parseInt(skip),
//         hasMore: totalMessages > (parseInt(skip) + parseInt(limit)),
//       },
//     });
//   } catch (err) {
//     console.error("Error in getChatHistory:", err);
//     res.status(500).json({ 
//       message: "Server error", 
//       error: err.message 
//     });
//   }
// };

// // DELETE CHAT HISTORY (Optional - you can add this route)
// export const deleteChatHistory = async (req, res) => {
//   try {
//     const { userId } = req.params;

//     if (!userId) {
//       return res.status(400).json({ message: "userId is required" });
//     }

//     await ChatMessage.deleteMany({ userId });

//     res.status(200).json({
//       message: "Chat history deleted successfully",
//     });
//   } catch (err) {
//     console.error("Error in deleteChatHistory:", err);
//     res.status(500).json({ 
//       message: "Server error", 
//       error: err.message 
//     });
//   }
// };







// import ChatMessage from "../models/ChatMessage.js";
// import { GoogleGenerativeAI } from "@google/generative-ai";

// // SEND MESSAGE & GET REPLY
// export const sendMessage = async (req, res) => {
//   try {
//     const { userId, message } = req.body;

//     if (!userId || !message) {
//       return res.status(400).json({ message: "userId and message are required" });
//     }

//     // Check if API key exists
//     if (!process.env.GEMINI_API_KEY) {
//       return res.status(500).json({ 
//         message: "Gemini API key not configured",
//         error: "GEMINI_API_KEY is missing from environment variables"
//       });
//     }

//     // Initialize Gemini AI with API key
//     const genAI = new GoogleGenerativeAI(process.env.GEMINI_API_KEY);
    
//     // Initialize Gemini model - use gemini-pro instead
//     const model = genAI.getGenerativeModel({ model: "gemini-pro" });

//     // Get chat history for context (optional - last 10 messages)
//     const chatHistory = await ChatMessage.find({ userId })
//       .sort({ createdAt: -1 })
//       .limit(10)
//       .select("message reply");

//     // Build context from previous conversations
//     let conversationContext = "";
//     if (chatHistory.length > 0) {
//       conversationContext = chatHistory.reverse().map(chat => 
//         `User: ${chat.message}\nBot: ${chat.reply}`
//       ).join("\n");
//       conversationContext += "\n";
//     }

//     // Generate response from Gemini
//     const prompt = conversationContext + `User: ${message}\nBot:`;
//     const result = await model.generateContent(prompt);
//     const reply = result.response.text();

//     // Save message and reply to database
//     const chatMessage = await ChatMessage.create({
//       userId,
//       message,
//       reply,
//     });

//     res.status(200).json({
//       message: "Message sent successfully",
//       data: {
//         id: chatMessage._id,
//         userId: chatMessage.userId,
//         message: chatMessage.message,
//         reply: chatMessage.reply,
//         timestamp: chatMessage.createdAt,
//       },
//     });
//   } catch (err) {
//     console.error("Error in sendMessage:", err);
//     res.status(500).json({ 
//       message: "Server error", 
//       error: err.message 
//     });
//   }
// };

// // GET CHAT HISTORY
// export const getChatHistory = async (req, res) => {
//   try {
//     const { userId } = req.params;
//     const { limit = 50, skip = 0 } = req.query;

//     if (!userId) {
//       return res.status(400).json({ message: "userId is required" });
//     }

//     const chatHistory = await ChatMessage.find({ userId })
//       .sort({ createdAt: -1 })
//       .limit(parseInt(limit))
//       .skip(parseInt(skip));

//     const totalMessages = await ChatMessage.countDocuments({ userId });

//     res.status(200).json({
//       message: "Chat history retrieved successfully",
//       data: chatHistory.reverse(), // Reverse to show oldest first
//       pagination: {
//         total: totalMessages,
//         limit: parseInt(limit),
//         skip: parseInt(skip),
//         hasMore: totalMessages > (parseInt(skip) + parseInt(limit)),
//       },
//     });
//   } catch (err) {
//     console.error("Error in getChatHistory:", err);
//     res.status(500).json({ 
//       message: "Server error", 
//       error: err.message 
//     });
//   }
// };

// // DELETE CHAT HISTORY (Optional - you can add this route)
// export const deleteChatHistory = async (req, res) => {
//   try {
//     const { userId } = req.params;

//     if (!userId) {
//       return res.status(400).json({ message: "userId is required" });
//     }

//     await ChatMessage.deleteMany({ userId });

//     res.status(200).json({
//       message: "Chat history deleted successfully",
//     });
//   } catch (err) {
//     console.error("Error in deleteChatHistory:", err);
//     res.status(500).json({ 
//       message: "Server error", 
//       error: err.message 
//     });
//   }
// };










// import ChatMessage from "../models/ChatMessage.js";
// import { GoogleGenerativeAI } from "@google/generative-ai";

// // SEND MESSAGE & GET REPLY
// export const sendMessage = async (req, res) => {
//   try {
//     const { userId, message } = req.body;

//     if (!userId || !message) {
//       return res.status(400).json({ message: "userId and message are required" });
//     }

//     // Check if API key exists
//     if (!process.env.GEMINI_API_KEY) {
//       return res.status(500).json({ 
//         message: "Gemini API key not configured",
//         error: "GEMINI_API_KEY is missing from environment variables"
//       });
//     }

//     // Initialize Gemini AI with API key
//     const genAI = new GoogleGenerativeAI(process.env.GEMINI_API_KEY);
    
//     // Initialize Gemini model - using gemini-2.5-flash (fast and efficient)
//     const model = genAI.getGenerativeModel({ model: "gemini-2.5-flash" });

//     // Get chat history for context (optional - last 10 messages)
//     const chatHistory = await ChatMessage.find({ userId })
//       .sort({ createdAt: -1 })
//       .limit(10)
//       .select("message reply");

//     // Build context from previous conversations
//     let conversationContext = "";
//     if (chatHistory.length > 0) {
//       conversationContext = chatHistory.reverse().map(chat => 
//         `User: ${chat.message}\nBot: ${chat.reply}`
//       ).join("\n");
//       conversationContext += "\n";
//     }

//     // Generate response from Gemini
//     const prompt = conversationContext + `User: ${message}\nBot:`;
//     const result = await model.generateContent(prompt);
//     const reply = result.response.text();

//     // Save message and reply to database
//     const chatMessage = await ChatMessage.create({
//       userId,
//       message,
//       reply,
//     });

//     res.status(200).json({
//       message: "Message sent successfully",
//       data: {
//         id: chatMessage._id,
//         userId: chatMessage.userId,
//         message: chatMessage.message,
//         reply: chatMessage.reply,
//         timestamp: chatMessage.createdAt,
//       },
//     });
//   } catch (err) {
//     console.error("Error in sendMessage:", err);
//     res.status(500).json({ 
//       message: "Server error", 
//       error: err.message 
//     });
//   }
// };

// // GET CHAT HISTORY
// export const getChatHistory = async (req, res) => {
//   try {
//     const { userId } = req.params;
//     const { limit = 50, skip = 0 } = req.query;

//     if (!userId) {
//       return res.status(400).json({ message: "userId is required" });
//     }

//     const chatHistory = await ChatMessage.find({ userId })
//       .sort({ createdAt: -1 })
//       .limit(parseInt(limit))
//       .skip(parseInt(skip));

//     const totalMessages = await ChatMessage.countDocuments({ userId });

//     res.status(200).json({
//       message: "Chat history retrieved successfully",
//       data: chatHistory.reverse(), // Reverse to show oldest first
//       pagination: {
//         total: totalMessages,
//         limit: parseInt(limit),
//         skip: parseInt(skip),
//         hasMore: totalMessages > (parseInt(skip) + parseInt(limit)),
//       },
//     });
//   } catch (err) {
//     console.error("Error in getChatHistory:", err);
//     res.status(500).json({ 
//       message: "Server error", 
//       error: err.message 
//     });
//   }
// };





















// import ChatMessage from "../models/Chatbot.js";
// import { GoogleGenerativeAI } from "@google/generative-ai";
// import jwt from "jsonwebtoken";

// function getUserIdFromToken(req) {
//   const auth = req.headers.authorization || "";
//   const token = auth.startsWith("Bearer ") ? auth.split(" ")[1] : null;
//   if (!token) return null;

//   try {
//     const decoded = jwt.verify(token, process.env.JWT_SECRET);
//     return decoded.id; // ✅ user._id
//   } catch (_) {
//     return null;
//   }
// }

// export const sendMessage = async (req, res) => {
//   try {
//     const { message } = req.body;

//     if (!message || !message.trim()) {
//       return res.status(400).json({ message: "message is required" });
//     }

//     if (!process.env.GEMINI_API_KEY) {
//       return res.status(500).json({
//         message: "Gemini API key not configured",
//       });
//     }

//     const userId = getUserIdFromToken(req); // ✅ may be null if not logged in

//     const genAI = new GoogleGenerativeAI(process.env.GEMINI_API_KEY);
//     const model = genAI.getGenerativeModel({ model: "gemini-2.5-flash" });

//     const prompt = `User: ${message}\nBot:`;
//     const result = await model.generateContent(prompt);
//     const reply = result.response.text();

//     // ✅ Save only if logged in (optional)
//     let saved = null;
//     if (userId) {
//       saved = await ChatMessage.create({
//         userId,
//         message,
//         reply,
//       });
//     }

//     return res.status(200).json({
//       message: "Message sent successfully",
//       data: {
//         reply,
//         saved: !!saved,
//       },
//     });
//   } catch (err) {
//     console.error("Error in sendMessage:", err);
//     return res.status(500).json({
//       message: "Server error",
//       error: err.message,
//     });
//   }
// };















import Chatbot from "../models/Chatbot.js";
import { GoogleGenerativeAI } from "@google/generative-ai";
import jwt from "jsonwebtoken";

// Extract user ID from JWT token
function getUserIdFromToken(req) {
  const auth = req.headers.authorization || "";
  const token = auth.startsWith("Bearer ") ? auth.split(" ")[1] : null;

  if (!token) return null;

  try {
    const decoded = jwt.verify(token, process.env.JWT_SECRET);
    return decoded.id;
  } catch (err) {
    return null;
  }
}

// Send Chat Message
export const sendMessage = async (req, res) => {
  try {
    const { message } = req.body;

    if (!message || !message.trim()) {
      return res.status(400).json({ message: "Message is required" });
    }

    if (!process.env.GEMINI_API_KEY) {
      return res.status(500).json({
        message: "Gemini API key not configured",
      });
    }

    const userId = getUserIdFromToken(req); // Optional (can be null)

    // Initialize Gemini
    const genAI = new GoogleGenerativeAI(process.env.GEMINI_API_KEY);
    const model = genAI.getGenerativeModel({
      model: "gemini-2.5-flash",
    });

    const prompt = `User: ${message}\nBot:`;

    const result = await model.generateContent(prompt);
    const reply = result.response.text();

    let saved = null;

    // Save chat only if user is logged in
    if (userId) {
      saved = await Chatbot.create({
        userId,
        message,
        reply,
      });
    }

    return res.status(200).json({
      message: "Message sent successfully",
      data: {
        reply,
        saved: !!saved,
      },
    });
  } catch (err) {
    console.error("Chat error:", err);
    return res.status(500).json({
      message: "Server error",
      error: err.message,
    });
  }
};
