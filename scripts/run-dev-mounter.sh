#!/bin/bash
# Run dev-mounter for local Argo CD development
cd "$(dirname "$0")/.."

go run hack/dev-mounter/main.go \
    --configmap argocd-ssh-known-hosts-cm=/tmp/argocd-local/ssh \
    --configmap argocd-tls-certs-cm=/tmp/argocd-local/tls \
    --configmap argocd-gpg-keys-cm=/tmp/argocd-local/gpg/source
