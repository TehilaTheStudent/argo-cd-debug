#!/bin/bash
# Run application-controller for local Argo CD development
cd "$(dirname "$0")/.."

export FORCE_LOG_COLORS=1
export ARGOCD_FAKE_IN_CLUSTER=true
export ARGOCD_TLS_DATA_PATH=/tmp/argocd-local/tls
export ARGOCD_SSH_DATA_PATH=/tmp/argocd-local/ssh
export ARGOCD_BINARY_NAME=argocd-application-controller
export HOSTNAME=testappcontroller-1

go run ./cmd/main.go --loglevel debug --redis localhost:6379 --repo-server localhost:8081 --commit-server localhost:8086
