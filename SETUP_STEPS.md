# Step-by-Step GCP Automation Guide

## Step 0: Payment & Free Trial Activation (Manual in Console UI)
1. Activate Google Cloud Free Trial / Billing Account (complete ₹1,000 prepayment or card verification).
2. In **Billing → Budgets & caps**, set a budget alert (e.g. ₹26,500).

## Step 1: Set Project & Enable APIs (Cloud Shell)
```bash
P="<YOUR_PROJECT_ID>"
gcloud config set project "$P"
gcloud config set billing/quota_project "$P"
gcloud services enable aiplatform.googleapis.com generativelanguage.googleapis.com iam.googleapis.com orgpolicy.googleapis.com cloudresourcemanager.googleapis.com --project="$P" --quiet
```

## Step 2: Disable Key Creation Org Policies
```bash
gcloud org-policies set-policy <(printf "name: projects/%s/policies/iam.disableServiceAccountKeyCreation\nspec:\n  rules:\n  - enforce: false\n" "$P") --quiet
gcloud org-policies set-policy <(printf "name: projects/%s/policies/iam.managed.disableServiceAccountApiKeyCreation\nspec:\n  rules:\n  - enforce: false\n" "$P") --quiet
```

## Step 3A: Create NEW Service Account + 3 IAM Roles + Download JSON
```bash
E="vertex-sa-1@$P.iam.gserviceaccount.com"
gcloud iam service-accounts create vertex-sa-1 --project="$P" --quiet
gcloud projects add-iam-policy-binding "$P" --member="serviceAccount:$E" --role="roles/serviceusage.serviceUsageConsumer" --quiet
gcloud projects add-iam-policy-binding "$P" --member="serviceAccount:$E" --role="roles/iam.serviceAccountUser" --quiet
gcloud projects add-iam-policy-binding "$P" --member="serviceAccount:$E" --role="roles/aiplatform.admin" --quiet
gcloud iam service-accounts keys create vertex-sa-1.json --iam-account="$E" --project="$P" --quiet && cloudshell download vertex-sa-1.json
```

## Step 3B: Use EXISTING Service Account + 3 IAM Roles + Download JSON
*(Skip `create`, just set `E` to your existing SA email)*
```bash
E="<EXISTING_SA_EMAIL>"
gcloud projects add-iam-policy-binding "$P" --member="serviceAccount:$E" --role="roles/serviceusage.serviceUsageConsumer" --quiet
gcloud projects add-iam-policy-binding "$P" --member="serviceAccount:$E" --role="roles/iam.serviceAccountUser" --quiet
gcloud projects add-iam-policy-binding "$P" --member="serviceAccount:$E" --role="roles/aiplatform.admin" --quiet
gcloud iam service-accounts keys create sa-key.json --iam-account="$E" --project="$P" --quiet && cloudshell download sa-key.json
```

## Step 4: Deploy ₹26,500 Hard Billing Cap (`budget-auto-stop`)
```bash
git clone https://github.com/nakme12/vertex-proxy && cd vertex-proxy/budget-auto-stop && bash deploy.sh "$P"
```
Then connect `projects/$P/topics/billing-alerts` in **Billing → Budgets & caps**.
