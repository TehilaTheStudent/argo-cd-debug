#!/bin/bash
# Run applicationset-controller for local Argo CD development
cd "$(dirname "$0")/.."

export FORCE_LOG_COLORS=4
export ARGOCD_FAKE_IN_CLUSTER=true
export ARGOCD_TLS_DATA_PATH=/tmp/argocd-local/tls
export ARGOCD_SSH_DATA_PATH=/tmp/argocd-local/ssh
export ARGOCD_BINARY_NAME=argocd-applicationset-controller

go run ./cmd/main.go --loglevel debug --metrics-addr localhost:12345 --probe-addr localhost:12346 --argocd-repo-server localhost:8081
