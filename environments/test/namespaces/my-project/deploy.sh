#!/usr/bin/env bash
set -euo pipefail

echo "Deploying NGINX to Kubernetes..."

NAMESPACE="${NAMESPACE:-my-project}"

# Ensure helm repo present and updated
helm repo add bitnami https://charts.bitnami.com/bitnami >/dev/null 2>&1 || true
helm repo update >/dev/null

# Deploy or upgrade NGINX
helm upgrade --install nginx bitnami/nginx --namespace "$NAMESPACE" --create-namespace
helm upgrade --install nginx2 bitnami/nginx --namespace "$NAMESPACE" --create-namespace

echo "Done."