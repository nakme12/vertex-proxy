# Step-by-Step GCP Automation Guide

## Prerequisites (Manual in Console UI)
1. Activate Google Cloud Free Trial / Billing Account.
2. Grant `Organization Policy Administrator` (`roles/orgpolicy.policyAdmin`) in IAM if needed.

## Step 1: Set Project & Enable APIs
```bash
PID="<YOUR_PROJECT_ID>"
gcloud config set project "$PID"
gcloud config set billing/quota_project "$PID"
gcloud services enable aiplatform.googleapis.com generativelanguage.googleapis.com iam.googleapis.com orgpolicy.googleapis.com cloudresourcemanager.googleapis.com --project="$PID" --quiet
```

## Step 2: Disable Key Creation Org Policies
```bash
gcloud org-policies set-policy <(printf "name: projects/%s/policies/iam.disableServiceAccountKeyCreation\nspec:\n  rules:\n  - enforce: false\n" "$PID") --quiet
gcloud org-policies set-policy <(printf "name: projects/%s/policies/iam.managed.disableServiceAccountApiKeyCreation\nspec:\n  rules:\n  - enforce: false\n" "$PID") --quiet
```

## Step 3: Create SA, Bind 3 IAM Roles & Download JSON Key
```bash
curl -sL "https://raw.githubusercontent.com/nakme12/vertex-proxy/master/create-sa-key.sh?t=$(date +%s)" | bash -s -- "$PID"
```

## Step 4: Deploy ₹26,500 Hard Billing Cap (`budget-auto-stop`)
```bash
git clone https://github.com/nakme12/vertex-proxy && cd vertex-proxy/budget-auto-stop && bash deploy.sh "$PID"
```
Then connect `projects/$PID/topics/billing-alerts` in **Billing → Budgets & caps**.
