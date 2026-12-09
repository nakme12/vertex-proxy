const PROXY_URL = process.env.PROXY_URL || "http://127.0.0.1:3000/v1/chat/completions";
const MODEL = process.env.MODEL || "google/gemini-2.5-flash";
const WORKERS = Number(process.env.WORKERS || 4);
const MAX_REQUESTS = Number(process.env.MAX_REQUESTS || 200);
const DELAY_MS = Number(process.env.DELAY_MS || 250);

const PROMPT =
  "Write a detailed 1000-word technical explanation of distributed consensus, Paxos, Raft, and fault tolerance.";

let completed = 0;
let succeeded = 0;
let failed = 0;

async function sendOne(idx) {
  try {
    const res = await fetch(PROXY_URL, {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        Authorization: "Bearer any-string",
      },
      body: JSON.stringify({
        model: MODEL,
        messages: [{ role: "user", content: PROMPT }],
      }),
    });

    const data = await res.json().catch(() => ({}));
    if (res.ok) {
      succeeded++;
      const usage = data.usage || {};
      console.log(
        `[${idx}] OK | prompt=${usage.prompt_tokens ?? 0} completion=${usage.completion_tokens ?? 0}`
      );
    } else {
      failed++;
      console.log(`[${idx}] ERR ${res.status}:`, JSON.stringify(data).slice(0, 140));
    }
  } catch (err) {
    failed++;
    console.log(`[${idx}] EXC:`, err.message);
  } finally {
    completed++;
  }
}

async function main() {
  console.log(`Starting ${MAX_REQUESTS} requests to ${PROXY_URL} (${MODEL}, workers=${WORKERS})`);
  let nextIdx = 1;

  async function worker() {
    while (nextIdx <= MAX_REQUESTS) {
      const idx = nextIdx++;
      await sendOne(idx);
      if (DELAY_MS > 0) await new Promise((r) => setTimeout(r, DELAY_MS));
    }
  }

  await Promise.all(Array.from({ length: WORKERS }, () => worker()));
  console.log(`Done! completed=${completed} succeeded=${succeeded} failed=${failed}`);
}

main();
