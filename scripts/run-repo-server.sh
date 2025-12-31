#!/bin/bash
# Run repo-server for local Argo CD development
cd "$(dirname "$0")/.."

export FORCE_LOG_COLORS=1
export ARGOCD_FAKE_IN_CLUSTER=true
export ARGOCD_GNUPGHOME=/tmp/argocd-local/gpg/keys
export ARGOCD_GPG_DATA_PATH=/tmp/argocd-local/gpg/source
export ARGOCD_TLS_DATA_PATH=/tmp/argocd-local/tls
export ARGOCD_SSH_DATA_PATH=/tmp/argocd-local/ssh
export ARGOCD_BINARY_NAME=argocd-repo-server
export ARGOCD_GPG_ENABLED=false
export ARGOCD_PLUGINSOCKFILEPATH=./test/cmp

go run ./cmd/main.go --loglevel debug --port 8081 --redis localhost:6379
