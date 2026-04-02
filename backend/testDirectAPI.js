import dotenv from "dotenv";

dotenv.config();

async function testDirectAPI() {
  console.log("=== Testing Gemini API with Direct HTTP Request ===\n");
  
  if (!process.env.GEMINI_API_KEY) {
    console.error("❌ ERROR: GEMINI_API_KEY not found");
    return;
  }

  const apiKey = process.env.GEMINI_API_KEY;
  console.log("API Key found:", apiKey.substring(0, 10) + "...");
  
  // Try the new API endpoint (v1 instead of v1beta)
  const url = `https://generativelanguage.googleapis.com/v1/models/gemini-pro:generateContent?key=${apiKey}`;
  
  const requestBody = {
    contents: [{
      parts: [{
        text: "Say hello in one sentence"
      }]
    }]
  };

  console.log("\nTrying v1 endpoint with gemini-pro...");
  console.log("URL:", url.replace(apiKey, "API_KEY"));
  
  try {
    const response = await fetch(url, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
      },
      body: JSON.stringify(requestBody)
    });

    console.log("Status:", response.status, response.statusText);
    
    const data = await response.json();
    
    if (response.ok) {
      console.log("\n✅ SUCCESS!");
      console.log("Response:", JSON.stringify(data, null, 2));
      
      if (data.candidates && data.candidates[0]?.content?.parts?.[0]?.text) {
        console.log("\nBot says:", data.candidates[0].content.parts[0].text);
        console.log("\n🎉 Your API key works! Use 'gemini-pro' with v1 endpoint");
      }
    } else {
      console.log("\n❌ Error response:");
      console.log(JSON.stringify(data, null, 2));
      
      // Try v1beta endpoint
      console.log("\n\nTrying v1beta endpoint...");
      await testV1Beta(apiKey);
    }
    
  } catch (error) {
    console.error("\n❌ Request failed:");
    console.error(error.message);
  }
}

async function testV1Beta(apiKey) {
  const url = `https://generativelanguage.googleapis.com/v1beta/models/gemini-pro:generateContent?key=${apiKey}`;
  
  const requestBody = {
    contents: [{
      parts: [{
        text: "Say hello"
      }]
    }]
  };

  try {
    const response = await fetch(url, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
      },
      body: JSON.stringify(requestBody)
    });

    console.log("Status:", response.status, response.statusText);
    const data = await response.json();
    
    if (response.ok) {
      console.log("\n✅ v1beta works!");
      console.log(JSON.stringify(data, null, 2));
    } else {
      console.log("\n❌ v1beta also failed:");
      console.log(JSON.stringify(data, null, 2));
      
      console.log("\n🔍 Possible issues:");
      console.log("1. Your API key might be restricted to specific APIs");
      console.log("2. Gemini API might not be available in your region");
      console.log("3. You might need to accept terms at: https://makersuite.google.com/");
      console.log("4. Try creating API key directly from: https://aistudio.google.com/app/apikey");
    }
    
  } catch (error) {
    console.error("Error:", error.message);
  }
}

testDirectAPI();