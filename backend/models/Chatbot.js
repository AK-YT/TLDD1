// import mongoose from "mongoose";

// const chatMessageSchema = new mongoose.Schema(
//   {
//     userId: { type: mongoose.Schema.Types.ObjectId, ref: "User", required: true },
//     // userId: { type: String, required: true },
//     message: { type: String, required: true },
//     reply: { type: String }, // Bot reply
//   },
//   { timestamps: true }
// );

// export default mongoose.model("ChatMessage", chatMessageSchema);





import mongoose from "mongoose";

const chatbotSchema = new mongoose.Schema(
  {
    userId: { 
      type: mongoose.Schema.Types.ObjectId, 
      ref: "User", 
      required: true 
    },
    message: { type: String, required: true },
    reply: { type: String }, // Bot reply
  },
  { timestamps: true }
);

export default mongoose.model("Chatbot", chatbotSchema);