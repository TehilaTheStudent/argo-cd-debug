#!/bin/bash
# Run dex for local Argo CD development
cd "$(dirname "$0")/.."

export ARGOCD_BINARY_NAME=argocd-dex

# Generate dex config
go run github.com/argoproj/argo-cd/v3/cmd gendexcfg -o ./dist/dex.yaml

if [ ! -f dist/dex.yaml ]; then
    echo "Failed to generate dex configuration"
    exit 1
fi

# Get dex version from manifests
DEX_VERSION=$(grep "image: ghcr.io/dexidp/dex" manifests/base/dex/argocd-dex-server-deployment.yaml | cut -d':' -f3)

docker run --rm -p 5556:5556 -v "$(pwd)/dist/dex.yaml:/dex.yaml" "ghcr.io/dexidp/dex:${DEX_VERSION}" dex serve /dex.yaml
