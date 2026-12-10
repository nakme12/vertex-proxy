#!/usr/bin/env bash
set -euo pipefail

PROJECT_ID="${1:-$(gcloud config get-value project 2>/dev/null)}"
if [ -z "$PROJECT_ID" ]; then
  echo "Usage: $0 <GCP_PROJECT_ID>"
  exit 1
fi

echo "Enabling Cloud Functions, Pub/Sub, Cloud Build, and Billing APIs..."
gcloud services enable cloudfunctions.googleapis.com pubsub.googleapis.com cloudbuild.googleapis.com cloudbilling.googleapis.com run.googleapis.com eventarc.googleapis.com --project="$PROJECT_ID" --quiet

echo "Creating Pub/Sub topic billing-alerts..."
gcloud pubsub topics create billing-alerts --project="$PROJECT_ID" --quiet 2>/dev/null || true

echo "Deploying stopBilling Cloud Function (HARD_CAP_INR=26500)..."
gcloud functions deploy stopBilling \
  --project="$PROJECT_ID" \
  --region=us-central1 \
  --runtime=nodejs22 \
  --trigger-topic=billing-alerts \
  --entry-point=stopBilling \
  --set-env-vars="GCP_PROJECT=$PROJECT_ID,HARD_CAP_INR=26500" \
  --quiet

echo "Done! Now in Billing -> Budgets & caps, create a ₹26,500 budget and connect Pub/Sub topic: projects/$PROJECT_ID/topics/billing-alerts"
