#!/usr/bin/env bash
set -euo pipefail

PROJECT_ID="${1:-${GCP_PROJECT_ID:-}}"
REGION="${GCP_LOCATION:-us-central1}"

if [ -z "$PROJECT_ID" ]; then
  echo "Usage: $0 <GCP_PROJECT_ID>"
  exit 1
fi

echo "Setting project to $PROJECT_ID..."
gcloud config set project "$PROJECT_ID"

echo "Enabling Cloud Run and Compute Engine APIs..."
gcloud services enable run.googleapis.com compute.googleapis.com

echo "Deploying vertex-proxy to Cloud Run ($REGION)..."
gcloud run deploy vertex-proxy \
  --source . \
  --region "$REGION" \
  --allow-unauthenticated \
  --set-env-vars "GCP_LOCATION=$REGION"

echo "Done! To also spin up an e2-standard-4 VM:"
echo "  gcloud compute instances create dev-vm --zone=${REGION}-a --machine-type=e2-standard-4"
