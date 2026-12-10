# GCP Organization Policies & SA Key Setup

## Projects Checked
- `project-d4166541-928b-4565-ac5` (My First Project)
- `emerald-energy-517207-v9` (My Project 57641)

## Org Policy Search Filters (Inactivated / Not Enforced)
- `apikey` (API key creation restriction) — **Not enforced / Inactive**
- `DisableServiceAccountKeyCreation` (`iam.disableServiceAccountKeyCreation`) — **Not enforced / Inactive**

## Required IAM Roles
- **Service Usage Consumer** (`roles/serviceusage.serviceUsageConsumer`)
- **Service Account User** (`roles/iam.serviceAccountUser`)
- **Agent Platform Administrator** (`roles/aiplatform.admin`)

## SA Key Generation
Use `create-sa-key.sh` in Cloud Shell to enable APIs, create a Service Account with `roles/aiplatform.user` and `roles/serviceusage.serviceUsageConsumer`, generate the JSON key, and auto-download it:

```bash
bash create-sa-key.sh <GCP_PROJECT_ID> [SA_NAME]
```
