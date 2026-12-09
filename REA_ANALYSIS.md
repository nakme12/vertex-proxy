# REA Analysis Summary: `https://token.lk999.ai`

Complete static analysis of `https://token.lk999.ai` performed using `rea analyze-javascript-application` (v6.7.0) and bundle inspection in `/root/token_lk999` (full JSON output saved at `/root/token_lk999/rea_analysis.json`).

## 1. Target Overview
- **URL:** `https://token.lk999.ai`
- **Hosting / Edge:** Cloudflare (`server: cloudflare`)
- **Frontend Stack:** Vue.js SPA (`lang="zh-CN"`, title `用户界面`), built with Vite / Rolldown (`<div id="app"></div>`)
- **API Base URL:** `/api/v1` (Axios client with `timeout: 15000`, `X-Background` header support)
- **Session Storage:** `localStorage` (`portal.session.v1.portal`, `locale`)

## 2. Downloaded JS Bundles (`/root/token_lk999/assets/`)
- `index-DB9YGGoL.js` (1.2 MB)
- `ContentTop-CyEq6y1o.js` (560 KB)
- `feedback-DbnwIiw2.js` (19 KB)
- `rolldown-runtime-hePW80VL.js` (716 B)
- `password-Da9UIBvE.js` (603 B)

## 3. How the Portal Works (Architecture & Routes)

### A. Authentication & User Profile
- `/auth/login`, `/auth/captcha`, `/auth/impersonate`
- `/me`, `/me/locale`, `/me/currency`, `/me/password`, `/me/time-mode`
- `/me/withdraw-password`, `/me/withdraw-password/change`
- `/login`, `/change-password`, `/impersonate`

### B. Account / Token Supply Pool
- `/accounts`, `/sub-accounts` — Manage upstream AI accounts/tokens
- `/supply` — Supply accounts/tokens into the platform pool
- `/demands`, `/resource-demands` — View and fulfill resource demands
- `/proxy-options`, `/catalog/providers`, `/catalog/provider-names` — Supported upstream providers & proxy settings

### C. Billing, Metrics & Withdrawals
- `/balance`, `/bills`, `/bill/query`, `/statements` — Balance and billing statements
- `/income`, `/settlements`, `/withdrawals` — Supplier earnings, settlements, and payouts
- `/price-list`, `/my-price-list` — Pricing tiers
- `/metrics`, `/metrics/query`, `/metrics/query-keys`, `/request-logs` — Usage metrics and request logs

### D. Programmatic / OpenAPI Access & Notices
- `/openapi-keys`, `/api/v1/openapi`, `/api/v1/openapi/` — Programmatic API keys and OpenAPI endpoints
- `/api/v1/health/` — Health check
- `/announcements`, `/notices/model-changes`, `/notices/model-changes/read` — Platform announcements and model change notices
- `/home`, `/board`, `/site`, `/screen/` — Portal UI views

## 4. Upstream Provider References Found in Bundles
- **Google OAuth2:** `https://oauth2.googleapis.com/token`
- **Azure OpenAI:** `https://example.cognitiveservices.azure.com/openai/responses`
- **Azure Anthropic:** `https://example.services.ai.azure.com/anthropic/v1/messages`
