// import mongoose from "mongoose";

// const scanResultSchema = new mongoose.Schema(
//   {
//     userId: { type: mongoose.Schema.Types.ObjectId, ref: "User", required: true },

//     disease: { type: String, required: true },
//     confidence: { type: Number, required: true }, // store 0-100

//     category: {
//       type: String,
//       enum: ["HEALTHY", "FUNGAL", "BACTERIAL", "VIRAL", "PEST", "OTHER"],
//       default: "OTHER",
//     },

//     severity: {
//       type: String,
//       enum: ["NONE", "LOW", "MEDIUM", "HIGH"],
//       default: "NONE",
//     },

//     // optional: store local image path (from phone) or a filename if you upload later
//     imagePath: { type: String, default: "" },

//     // optional: store allScores if you want to show breakdown later
//     allScores: { type: Object, default: {} },
//   },
//   { timestamps: true }
// );

// export default mongoose.model("ScanResult", scanResultSchema);

















import mongoose from "mongoose";

const scanResultSchema = new mongoose.Schema(
  {
    userId: { type: mongoose.Schema.Types.ObjectId, ref: "User", required: true },
    disease: { type: String, required: true },
    confidence: { type: Number, required: true },
    imagePath: { type: String }, // optional (if you store image url later)
    type: { type: String }, // HEALTHY / FUNGAL / BACTERIAL
    severity: { type: String }, // LOW / MEDIUM / HIGH / NONE
  },
  { timestamps: true }
);

export default mongoose.model("ScanResult", scanResultSchema);