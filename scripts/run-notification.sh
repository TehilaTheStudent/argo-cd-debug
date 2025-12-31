#!/bin/bash
# Run notification controller for local Argo CD development
cd "$(dirname "$0")/.."

export FORCE_LOG_COLORS=4
export ARGOCD_FAKE_IN_CLUSTER=true
export ARGOCD_TLS_DATA_PATH=/tmp/argocd-local/tls
export ARGOCD_BINARY_NAME=argocd-notifications

go run -mod=mod ./cmd/main.go --loglevel debug
