import dotenv from "dotenv";

dotenv.config();

async function listAvailableModels() {
  console.log("=== Listing Available Models via API ===\n");
  
  if (!process.env.GEMINI_API_KEY) {
    console.error("❌ ERROR: GEMINI_API_KEY not found");
    return;
  }

  const apiKey = process.env.GEMINI_API_KEY;
  console.log("API Key found:", apiKey.substring(0, 10) + "...\n");
  
  // Try v1 endpoint
  console.log("Trying v1 endpoint...");
  let url = `https://generativelanguage.googleapis.com/v1/models?key=${apiKey}`;
  
  try {
    let response = await fetch(url);
    console.log("v1 Status:", response.status);
    
    if (response.status === 404) {
      console.log("v1 not available, trying v1beta...\n");
      url = `https://generativelanguage.googleapis.com/v1beta/models?key=${apiKey}`;
      response = await fetch(url);
      console.log("v1beta Status:", response.status);
    }
    
    const data = await response.json();
    
    if (response.ok && data.models) {
      console.log(`\n✅ Found ${data.models.length} models:\n`);
      
      data.models.forEach((model, index) => {
        console.log(`${index + 1}. ${model.name}`);
        console.log(`   Display Name: ${model.displayName || 'N/A'}`);
        console.log(`   Description: ${model.description || 'N/A'}`);
        console.log(`   Supported Methods: ${model.supportedGenerationMethods?.join(', ') || 'N/A'}`);
        console.log('');
      });
      
      // Find models that support generateContent
      const contentModels = data.models.filter(m => 
        m.supportedGenerationMethods?.includes('generateContent')
      );
      
      if (contentModels.length > 0) {
        console.log("\n✅ Models that support generateContent:");
        contentModels.forEach(model => {
          console.log(`   ${model.name}`);
        });
        
        // Extract just the model ID (without "models/" prefix)
        const modelId = contentModels[0].name.replace('models/', '');
        console.log(`\n🎉 USE THIS IN YOUR CODE: "${modelId}"`);
      } else {
        console.log("\n❌ No models support generateContent");
      }
      
    } else {
      console.log("\n❌ Error:");
      console.log(JSON.stringify(data, null, 2));
      
      console.log("\n🔍 This means:");
      console.log("1. Your API key has NO models available");
      console.log("2. Gemini API is NOT enabled for your project/region");
      console.log("\n📝 Solutions:");
      console.log("1. Create a NEW API key from Google AI Studio:");
      console.log("   https://aistudio.google.com/app/apikey");
      console.log("2. Make sure you're in a supported region:");
      console.log("   https://ai.google.dev/available_regions");
      console.log("3. Try accessing Google AI Studio first to accept terms:");
      console.log("   https://aistudio.google.com/");
    }
    
  } catch (error) {
    console.error("\n❌ Request failed:");
    console.error(error.message);
  }
}

listAvailableModels();