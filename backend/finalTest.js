import { GoogleGenerativeAI } from "@google/generative-ai";
import dotenv from "dotenv";

dotenv.config();

async function finalTest() {
  console.log("=== Final Test with gemini-2.5-flash ===\n");
  
  if (!process.env.GEMINI_API_KEY) {
    console.error("❌ ERROR: GEMINI_API_KEY not found");
    return;
  }

  try {
    console.log("1. Initializing Gemini AI...");
    const genAI = new GoogleGenerativeAI(process.env.GEMINI_API_KEY);
    
    console.log("2. Getting gemini-2.5-flash model...");
    const model = genAI.getGenerativeModel({ model: "gemini-2.5-flash" });
    
    console.log("3. Sending test message...\n");
    const result = await model.generateContent("Say hello and introduce yourself as a helpful chatbot");
    const response = result.response.text();
    
    console.log("✅ SUCCESS! Bot Response:");
    console.log("─".repeat(50));
    console.log(response);
    console.log("─".repeat(50));
    console.log("\n🎉 Your chatbot is ready to use!");
    
  } catch (error) {
    console.error("\n❌ ERROR:", error.message);
  }
}

finalTest();