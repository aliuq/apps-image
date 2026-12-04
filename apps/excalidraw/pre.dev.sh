#!/bin/bash

set -euxo pipefail

VERSION="4372494"

# Clone the repository
mkdir -p app && cd app
git clone https://github.com/excalidraw/excalidraw . && git checkout $VERSION

# Install the toolchain required by the upstream package metadata
mise use node@22 pnpm@11.28.12 -g

pnpm install --frozen-lockfile

NODE_ENV=production pnpm build:app:docker

# Clear files that are not needed in the Docker build context
rm -rf .git
rm -rf node_modules
pnpm store prune || true
