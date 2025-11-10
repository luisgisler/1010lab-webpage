#!/bin/bash
set -e

HUGO_VERSION="${HUGO_VERSION:-0.146.5}"
HUGO_DOWNLOAD_URL="https://github.com/gohugoio/hugo/releases/download/v${HUGO_VERSION}/hugo_extended_${HUGO_VERSION}_Linux-64bit.tar.gz"

echo "Installing Hugo ${HUGO_VERSION}..."

if ! command -v hugo &> /dev/null; then
    mkdir -p /tmp/hugo
    cd /tmp/hugo
    wget -q "${HUGO_DOWNLOAD_URL}"
    tar -xzf "hugo_extended_${HUGO_VERSION}_Linux-64bit.tar.gz"
    chmod +x hugo
    export PATH="/tmp/hugo:$PATH"
    cd -
fi

echo "Building site with Hugo..."
/tmp/hugo/hugo
