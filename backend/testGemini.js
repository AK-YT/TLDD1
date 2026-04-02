// import { GoogleGenerativeAI } from "@google/generative-ai";
// import dotenv from "dotenv";

// dotenv.config();

// async function testGeminiAPI() {
//   console.log("=== Testing Gemini API ===");
  
//   // Check if API key is loaded
//   console.log("1. Checking API Key:");
//   console.log("   - API Key exists:", !!process.env.GEMINI_API_KEY);
//   console.log("   - API Key length:", process.env.GEMINI_API_KEY?.length);
//   console.log("   - First 10 chars:", process.env.GEMINI_API_KEY?.substring(0, 10));
//   console.log("   - Last 5 chars:", process.env.GEMINI_API_KEY?.substring(process.env.GEMINI_API_KEY.length - 5));
  
//   if (!process.env.GEMINI_API_KEY) {
//     console.error("❌ ERROR: GEMINI_API_KEY not found in .env file");
//     return;
//   }

//   try {
//     console.log("\n2. Initializing Gemini AI...");
//     const genAI = new GoogleGenerativeAI(process.env.GEMINI_API_KEY);
    
//     console.log("\n3. Getting model...");
//     const model = genAI.getGenerativeModel({ model: "gemini-1.5-flash" });
    
//     console.log("\n4. Sending test prompt...");
//     const result = await model.generateContent("Say hello in one sentence");
//     const response = result.response.text();
    
//     console.log("\n✅ SUCCESS!");
//     console.log("Response from Gemini:", response);
//     console.log("\n=== Test Completed Successfully ===");
    
//   } catch (error) {
//     console.error("\n❌ ERROR occurred:");
//     console.error("Error message:", error.message);
//     console.error("\nFull error:", error);
    
//     if (error.message.includes("API_KEY_INVALID")) {
//       console.error("\n🔍 Troubleshooting steps:");
//       console.error("1. Verify your API key is correct at: https://aistudio.google.com/app/apikey");
//       console.error("2. Make sure you copied the entire key without spaces");
//       console.error("3. Check if Generative Language API is enabled:");
//       console.error("   https://console.cloud.google.com/apis/library/generativelanguage.googleapis.com");
//       console.error("4. Try creating a NEW API key");
//       console.error("5. Make sure the API key has no restrictions that block the Generative Language API");
//     }
//   }
// }

// testGeminiAPI();



import { GoogleGenerativeAI } from "@google/generative-ai";
import dotenv from "dotenv";

dotenv.config();

async function testGeminiAPI() {
  console.log("=== Testing Gemini API with Different Model Names ===\n");
  
  // Check if API key is loaded
  console.log("1. Checking API Key:");
  console.log("   - API Key exists:", !!process.env.GEMINI_API_KEY);
  console.log("   - API Key length:", process.env.GEMINI_API_KEY?.length);
  console.log("   - First 10 chars:", process.env.GEMINI_API_KEY?.substring(0, 10));
  
  if (!process.env.GEMINI_API_KEY) {
    console.error("❌ ERROR: GEMINI_API_KEY not found in .env file");
    return;
  }

  const genAI = new GoogleGenerativeAI(process.env.GEMINI_API_KEY);
  
  // List of model names to try
  const modelsToTry = [
    "gemini-1.5-pro-latest",
    "gemini-1.5-flash-latest",
    "gemini-1.5-pro",
    "gemini-1.5-flash",
    "gemini-pro",
    "gemini-pro-vision",
    "models/gemini-1.5-pro-latest",
    "models/gemini-1.5-flash-latest",
    "models/gemini-pro",
  ];

  console.log("\n2. Testing different model names...\n");
  
  for (const modelName of modelsToTry) {
    try {
      console.log(`Testing: ${modelName}...`);
      const model = genAI.getGenerativeModel({ model: modelName });
      const result = await model.generateContent("Say hello in one sentence");
      const response = result.response.text();
      
      console.log(`✅ SUCCESS with model: ${modelName}`);
      console.log(`Response: ${response}\n`);
      console.log(`\n🎉 USE THIS MODEL NAME: "${modelName}"\n`);
      return modelName; // Return the working model name
      
    } catch (error) {
      console.log(`❌ Failed: ${error.message.substring(0, 100)}...\n`);
    }
  }
  
  console.log("\n❌ None of the models worked. This might be a regional or API limitation issue.");
  console.log("\n🔍 Troubleshooting:");
  console.log("1. Check if you're in a supported region");
  console.log("2. Try creating a new API key at: https://aistudio.google.com/app/apikey");
  console.log("3. Make sure billing is enabled if required");
}

testGeminiAPI();