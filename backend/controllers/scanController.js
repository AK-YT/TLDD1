// import ScanResult from "../models/ScanResult.js";

// // helper: categorize disease label
// const categorize = (label) => {
//   const l = (label || "").toLowerCase();

//   if (l.includes("healthy")) return "HEALTHY";
//   if (l.includes("bacterial")) return "BACTERIAL";
//   if (l.includes("virus")) return "VIRAL";
//   if (l.includes("mite") || l.includes("pest")) return "PEST";

//   // many labels are fungal: blight, mold, mildew, septoria, target spot etc.
//   if (
//     l.includes("blight") ||
//     l.includes("mold") ||
//     l.includes("mildew") ||
//     l.includes("septoria") ||
//     l.includes("spot")
//   ) {
//     // bacterial spot already caught above
//     return "FUNGAL";
//   }

//   return "OTHER";
// };

// const severityFromConfidence = (category, confidence) => {
//   // healthy has NONE severity
//   if (category === "HEALTHY") return "NONE";

//   // simple mapping (you can tweak)
//   if (confidence >= 90) return "HIGH";
//   if (confidence >= 75) return "MEDIUM";
//   if (confidence >= 60) return "LOW";
//   return "LOW";
// };

// // ✅ POST /scan (save scan)
// export const createScan = async (req, res) => {
//   try {
//     const { disease, confidence, imagePath = "", allScores = {} } = req.body;

//     if (!disease || typeof confidence !== "number") {
//       return res
//         .status(400)
//         .json({ message: "disease and confidence(number) are required" });
//     }

//     const category = categorize(disease);
//     const severity = severityFromConfidence(category, confidence);

//     const scan = await ScanResult.create({
//       userId: req.userId,
//       disease,
//       confidence,
//       category,
//       severity,
//       imagePath,
//       allScores,
//     });

//     return res.status(201).json({
//       message: "Scan saved",
//       data: scan,
//     });
//   } catch (err) {
//     console.error("createScan error:", err);
//     return res.status(500).json({ message: "Server error" });
//   }
// };

// // ✅ GET /scan/history (get user history)
// export const getMyScanHistory = async (req, res) => {
//   try {
//     const { limit = 100 } = req.query;

//     const scans = await ScanResult.find({ userId: req.userId })
//       .sort({ createdAt: -1 })
//       .limit(parseInt(limit))
//       .lean();

//     return res.json({
//       message: "History fetched",
//       data: scans,
//     });
//   } catch (err) {
//     console.error("getMyScanHistory error:", err);
//     return res.status(500).json({ message: "Server error" });
//   }
// };
















import ScanResult from "../models/ScanResult.js";

// Save scan result
export const saveScanResult = async (req, res) => {
  try {
    const { userId, disease, confidence, type, severity } = req.body;

    if (!userId || !disease || confidence === undefined) {
      return res.status(400).json({ message: "Missing fields" });
    }

    const scan = await ScanResult.create({
      userId,
      disease,
      confidence,
      type,
      severity,
    });

    res.status(201).json({
      message: "Scan saved",
      data: scan,
    });
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: "Server error" });
  }
  console.log("✅ Save scan hit", req.body);
};

// Get scan history by user
export const getScanHistory = async (req, res) => {
  try {
    const { userId } = req.params;

    const history = await ScanResult.find({ userId }).sort({ createdAt: -1 });

    res.json({ data: history });
  } catch (err) {
    res.status(500).json({ message: "Server error" });
  }
};




