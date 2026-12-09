# vertex-proxy

Zero-dependency OpenAI-compatible proxy for **Google Cloud Vertex AI** using a Service Account JSON key.

## Setup

1. Set environment variables (or export them in your shell):
   ```bash
   export GOOGLE_APPLICATION_CREDENTIALS=/path/to/your-service-account.json
   export GCP_LOCATION=us-central1
   export PORT=3000
   # Optional (defaults to project_id inside the JSON):
   # export GCP_PROJECT_ID=your-project-id
   ```

2. Start the server:
   ```bash
   npm start
   ```

3. Use with any OpenAI-compatible client:
   - **Base URL:** `http://127.0.0.1:3000/v1`
   - **API Key:** `any-string`
   - **Model:** e.g. `google/gemini-2.5-flash` or `google/gemini-2.5-pro`

## Deploy on Google Cloud Run (Uses $300 GCP Credit)

```bash
gcloud run deploy vertex-proxy \
  --source . \
  --region us-central1 \
  --allow-unauthenticated \
  --set-env-vars GCP_LOCATION=us-central1
```

## Safe Usage & Quota Guidelines
- **Respect Free Trial Quotas:** Use sequential, rate-limited requests (e.g. `COUNT=10 DELAY_MS=2000 npm run batch`) instead of large parallel bursts to avoid `429` errors or abuse flags.
- **Legitimate Workloads:** Use real coding, summarization, or document-analysis prompts (e.g. with `google/gemini-2.5-pro`), or host `vertex-proxy` on Cloud Run.
- **Avoid TOS Violations:** Do not use GCP credits for crypto mining, network scanning, or automated multi-account abuse.

```bash
TOKEN=$(gcloud auth print-access-token)
curl -X POST \
  "https://us-central1-aiplatform.googleapis.com/v1/projects/YOUR_PROJECT_ID/locations/us-central1/endpoints/openapi/chat/completions" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"model":"google/gemini-2.5-flash","messages":[{"role":"user","content":"Hello"}]}'
```
