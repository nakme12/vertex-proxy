#!/usr/bin/env bash
set -euo pipefail

PROJECT_ID="${1:-${GCP_PROJECT_ID:-}}"
SA_NAME="${2:-vertex-sa-$(date +%s | tail -c 5)}"

if [ -z "$PROJECT_ID" ]; then
  echo "Usage: $0 <GCP_PROJECT_ID> [SA_NAME]"
  exit 1
fi

SA_EMAIL="${SA_NAME}@${PROJECT_ID}.iam.gserviceaccount.com"

echo "Enabling Vertex AI, Gemini, IAM, and Org Policy APIs on $PROJECT_ID..."
gcloud services enable aiplatform.googleapis.com generativelanguage.googleapis.com iam.googleapis.com orgpolicy.googleapis.com cloudresourcemanager.googleapis.com --project="$PROJECT_ID" --quiet

echo "Setting quota project and granting orgpolicy.policyAdmin to active user..."
ACTIVE_USER=$(gcloud config get-value account 2>/dev/null || true)
gcloud config set billing/quota_project "$PROJECT_ID" --quiet
if [ -n "$ACTIVE_USER" ]; then
  gcloud projects add-iam-policy-binding "$PROJECT_ID" --member="user:$ACTIVE_USER" --role="roles/orgpolicy.policyAdmin" --quiet >/dev/null 2>&1 || true
fi

echo "Disabling SA/API key creation org policy restrictions..."
gcloud org-policies set-policy <(printf "name: projects/%s/policies/iam.disableServiceAccountKeyCreation\nspec:\n  rules:\n  - enforce: false\n" "$PROJECT_ID") --quiet 2>/dev/null || true
gcloud org-policies set-policy <(printf "name: projects/%s/policies/iam.managed.disableServiceAccountApiKeyCreation\nspec:\n  rules:\n  - enforce: false\n" "$PROJECT_ID") --quiet 2>/dev/null || true

echo "Creating service account $SA_EMAIL..."
gcloud iam service-accounts create "$SA_NAME" --display-name="$SA_NAME" --project="$PROJECT_ID" --quiet

echo "Binding Service Usage Consumer, Service Account User, and Agent Platform Administrator..."
gcloud projects add-iam-policy-binding "$PROJECT_ID" --member="serviceAccount:$SA_EMAIL" --role="roles/serviceusage.serviceUsageConsumer" --quiet
gcloud projects add-iam-policy-binding "$PROJECT_ID" --member="serviceAccount:$SA_EMAIL" --role="roles/iam.serviceAccountUser" --quiet
gcloud projects add-iam-policy-binding "$PROJECT_ID" --member="serviceAccount:$SA_EMAIL" --role="roles/aiplatform.admin" --quiet

OUT_FILE="${SA_NAME}.json"
echo "Creating key $OUT_FILE..."
gcloud iam service-accounts keys create "$OUT_FILE" --iam-account="$SA_EMAIL" --project="$PROJECT_ID" --quiet

echo "Done!"
if command -v cloudshell >/dev/null 2>&1; then
  echo "Downloading $OUT_FILE..."
  cloudshell download "$OUT_FILE"
else
  echo "Saved to $(pwd)/$OUT_FILE"
fi
