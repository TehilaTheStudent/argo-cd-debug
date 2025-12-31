#!/bin/bash
# Run Redis for local Argo CD development
cd "$(dirname "$0")/.."
./hack/start-redis-with-password.sh
