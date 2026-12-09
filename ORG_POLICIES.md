# GCP Organization Policies & SA Key Setup

## Projects Checked
- `project-d4166541-928b-4565-ac5` (My First Project)
- `emerald-energy-517207-v9` (My Project 57641)

## Org Policy Status
- **Baseline:** 24 default Google Cloud Security baseline policies (`Inherit parent's policy`), 0 dry-run policies.
- **Inactivated / Not Enforced (2 policies):**
  1. `iam.disableServiceAccountKeyCreation` (Disable service account key creation) — **Not enforced / Inactive**
  2. API key creation restriction — **Not enforced / Inactive**

## SA Key Generation
Use `create-sa-key.sh` in Cloud Shell to enable APIs, create a Service Account with `roles/aiplatform.user` and `roles/serviceusage.serviceUsageConsumer`, generate the JSON key, and auto-download it:

```bash
bash create-sa-key.sh <GCP_PROJECT_ID> [SA_NAME]
```
