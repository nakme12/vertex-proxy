# REA Analysis Summary: `https://token.lk999.ai`

Summary of static analysis performed using `rea analyze-javascript-application` (v6.7.0) on the downloaded frontend bundles in `/root/token_lk999` (full JSON output saved at `/root/token_lk999/rea_analysis.json`).

## Target Overview
- **URL:** `https://token.lk999.ai`
- **Hosting / Edge:** Cloudflare (`server: cloudflare`)
- **Frontend Stack:** Vue.js SPA (`lang="zh-CN"`, title `用户界面`), built with Vite / Rolldown (`<div id="app"></div>`)

## Downloaded Bundles (`/root/token_lk999/assets/`)
- `index-DB9YGGoL.js` (1.2 MB)
- `ContentTop-CyEq6y1o.js` (560 KB)
- `feedback-DbnwIiw2.js` (19 KB)
- `rolldown-runtime-hePW80VL.js` (716 B)
- `password-Da9UIBvE.js` (603 B)

## Extracted Endpoints & Provider References
- **Gateway API paths:**
  - `/api/v1`
  - `/api/v1/health/`
  - `/api/v1/openapi`
- **Upstream Provider / Auth References:**
  - Google OAuth2: `https://oauth2.googleapis.com/token`
  - Azure OpenAI: `https://example.cognitiveservices.azure.com/openai/responses`
  - Azure Anthropic: `https://example.services.ai.azure.com/anthropic/v1/messages`
