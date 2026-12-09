const BASE_URL = process.env.PROXY_URL || "http://127.0.0.1:3000/v1";
const MODEL = process.env.MODEL || "google/gemini-2.5-flash";
const COUNT = Number(process.env.COUNT || 5);
const DELAY_MS = Number(process.env.DELAY_MS || 2000);
const PROMPT =
  process.env.PROMPT ||
  "Summarize the key architectural differences between REST, GraphQL, and gRPC in 3 bullet points.";

function sleep(ms) {
  return new Promise((resolve) => setTimeout(resolve, ms));
}

async function runOne(index) {
  const res = await fetch(`${BASE_URL}/chat/completions`, {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
      Authorization: "Bearer local",
    },
    body: JSON.stringify({
      model: MODEL,
      messages: [{ role: "user", content: PROMPT }],
    }),
  });

  if (!res.ok) {
    const text = await res.text();
    throw new Error(`[${index}] HTTP ${res.status}: ${text}`);
  }

  const data = await res.json();
  const usage = data.usage ? JSON.stringify(data.usage) : "n/a";
  console.log(`[${index}/${COUNT}] ok | usage: ${usage}`);
}

async function main() {
  console.log(`Running ${COUNT} sequential requests against ${BASE_URL} (model=${MODEL}, delay=${DELAY_MS}ms)`);
  for (let i = 1; i <= COUNT; i++) {
    try {
      await runOne(i);
    } catch (err) {
      console.error(err.message);
    }
    if (i < COUNT) {
      await sleep(DELAY_MS);
    }
  }
}

main();
