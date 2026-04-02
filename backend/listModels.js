import { GoogleGenerativeAI } from "@google/generative-ai";
import dotenv from "dotenv";

dotenv.config();

async function listAvailableModels() {
  console.log("=== Listing Available Gemini Models ===\n");
  
  if (!process.env.GEMINI_API_KEY) {
    console.error("❌ ERROR: GEMINI_API_KEY not found in .env file");
    return;
  }

  try {
    const genAI = new GoogleGenerativeAI(process.env.GEMINI_API_KEY);
    
    console.log("Fetching available models...\n");
    
    // List all available models
    const models = await genAI.listModels();
    
    console.log(`Found ${models.length} available models:\n`);
    
    models.forEach((model, index) => {
      console.log(`${index + 1}. Model Name: ${model.name}`);
      console.log(`   Display Name: ${model.displayName}`);
      console.log(`   Description: ${model.description}`);
      console.log(`   Supported Methods: ${model.supportedGenerationMethods?.join(', ')}`);
      console.log('');
    });
    
    // Find models that support generateContent
    const contentModels = models.filter(m => 
      m.supportedGenerationMethods?.includes('generateContent')
    );
    
    console.log("\n=== Models that support generateContent ===");
    contentModels.forEach(model => {
      console.log(`✓ ${model.name}`);
    });
    
    if (contentModels.length > 0) {
      console.log(`\n✅ Use this model name in your code: "${contentModels[0].name}"`);
    }
    
  } catch (error) {
    console.error("\n❌ ERROR occurred:");
    console.error("Error message:", error.message);
    console.error("\nFull error:", error);
  }
}

listAvailableModels();