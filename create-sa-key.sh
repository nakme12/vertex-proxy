#!/usr/bin/env bash
set -euo pipefail

PROJECT_ID="${1:-${GCP_PROJECT_ID:-}}"
SA_NAME="${2:-vertex-sa-$(date +%s | tail -c 5)}"

if [ -z "$PROJECT_ID" ]; then
  echo "Usage: $0 <GCP_PROJECT_ID> [SA_NAME]"
  exit 1
fi

SA_EMAIL="${SA_NAME}@${PROJECT_ID}.iam.gserviceaccount.com"

echo "Enabling Vertex AI & Gemini APIs on $PROJECT_ID..."
gcloud services enable aiplatform.googleapis.com generativelanguage.googleapis.com orgpolicy.googleapis.com --project="$PROJECT_ID" --quiet

echo "Disabling SA key creation org policy restriction (if enforced)..."
gcloud org-policies delete iam.disableServiceAccountKeyCreation --project="$PROJECT_ID" --quiet 2>/dev/null || true
gcloud org-policies delete iam.managed.disableApiKeyCreation --project="$PROJECT_ID" --quiet 2>/dev/null || true
gcloud org-policies delete iam.managed.disableServiceAccountApiKeyCreation --project="$PROJECT_ID" --quiet 2>/dev/null || true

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
