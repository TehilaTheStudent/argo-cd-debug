#!/bin/bash
# Run commit-server for local Argo CD development
cd "$(dirname "$0")/.."

export FORCE_LOG_COLORS=1
export ARGOCD_BINARY_NAME=argocd-commit-server

go run ./cmd/main.go --loglevel debug --port 8086
