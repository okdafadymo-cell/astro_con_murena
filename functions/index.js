const functions = require("firebase-functions");
const {onSchedule} = require("firebase-functions/v2/scheduler");
const admin = require("firebase-admin");
const OpenAI = require("openai");

admin.initializeApp();

const db = admin.firestore();

/**
 * Server-side premium gate.
 * Call with { userId: string }.
 * Returns { hasAccess: boolean, accessType: "premium" | "single" | "none" }.
 * When accessType is "single", decrements singleReadingsLeft by 1.
 */
exports.checkUserAccess = functions.https.onCall(async (data, context) => {
  if (!context.auth) {
    throw new functions.https.HttpsError("unauthenticated", "Must be logged in");
  }
  const userId = data?.userId ?? context.auth.uid;
  if (userId !== context.auth.uid) {
    throw new functions.https.HttpsError("permission-denied", "Can only check own access");
  }

  const userRef = db.collection("users").doc(userId);
  const doc = await userRef.get();
  if (!doc.exists) {
    return {hasAccess: false, accessType: "none"};
  }

  const d = doc.data();
  const isPremium = !!d?.isPremium;
  const premiumExpiry = d?.premiumExpiry?.toDate?.() ?? null;
  let singleReadingsLeft =
    typeof d?.singleReadingsLeft === "number" ? d.singleReadingsLeft : 0;

  if (isPremium && premiumExpiry && premiumExpiry > new Date()) {
    return {hasAccess: true, accessType: "premium"};
  }
  if (singleReadingsLeft > 0) {
    await userRef.update({
      singleReadingsLeft: admin.firestore.FieldValue.increment(-1),
    });
    return {hasAccess: true, accessType: "single"};
  }
  return {hasAccess: false, accessType: "none"};
});

const ZODIAC_SIGNS = [
  "aries",
  "taurus",
  "gemini",
  "cancer",
  "leo",
  "virgo",
  "libra",
  "scorpio",
  "sagittarius",
  "capricorn",
  "aquarius",
  "pisces",
];

function formatDateYMD(date) {
  const y = date.getFullYear();
  const m = String(date.getMonth() + 1).padStart(2, "0");
  const d = String(date.getDate()).padStart(2, "0");
  return `${y}-${m}-${d}`;
}

async function generateHoroscopeForSign(client, sign, todayStr) {
  const prompt = `
Write a daily horoscope for ${sign}.

Rules:
- Create 2 outputs:
1. Short preview (1 sentence, curiosity-driven)
2. Full reading (3 sentences, emotional and engaging)
- Tone: mystical, attractive, slightly mysterious
- Encourage user to want more
- Avoid generic boring phrases

Return the result as strict JSON:
{
  "preview": "...",
  "full": "..."
}
`;

  const response = await client.chat.completions.create({
    model: "gpt-4o-mini",
    messages: [{role: "user", content: prompt}],
    temperature: 0.9,
  });

  const text =
    response.choices?.[0]?.message?.content?.trim?.() ?? "";

  let json;
  try {
    json = JSON.parse(text);
  } catch (e) {
    json = {preview: text.slice(0, 180), full: text};
  }

  const preview = String(json.preview ?? "").trim();
  const full = String(json.full ?? "").trim();

  const docRef = db.collection("daily_horoscopes").doc(sign);
  await docRef.set(
    {
      date: todayStr,
      preview,
      full,
      updatedAt: admin.firestore.FieldValue.serverTimestamp(),
    },
    {merge: true},
  );
}

exports.generateDailyHoroscopes = onSchedule("every 24 hours", async (event) => {
  const apiKey = process.env.OPENAI_API_KEY;
  if (!apiKey) {
    console.error("OPENAI_API_KEY is not set; skipping daily horoscopes generation.");
    return;
  }

  const client = new OpenAI({apiKey});
  const todayStr = formatDateYMD(new Date());

  for (const sign of ZODIAC_SIGNS) {
    try {
      await generateHoroscopeForSign(client, sign, todayStr);
      console.log(`Generated horoscope for ${sign} (${todayStr})`);
    } catch (err) {
      console.error(`Failed to generate horoscope for ${sign}`, err);
    }
  }
});

