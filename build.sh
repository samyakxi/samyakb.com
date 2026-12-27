#!/usr/bin/env bash
set -euo pipefail

HUGO_VERSION="${HUGO_VERSION:-0.173.2}"
TZ="Asia/Kolkata"
export TZ

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT SIGINT SIGTERM

echo "Installing Hugo Extended ${HUGO_VERSION}..."
curl -sfL -o "${tmp_dir}/hugo.tar.gz" \
  "https://github.com/gohugoio/hugo/releases/download/v${HUGO_VERSION}/hugo_extended_${HUGO_VERSION}_linux-amd64.tar.gz"
mkdir -p "${HOME}/.local/hugo"
tar -C "${HOME}/.local/hugo" -xf "${tmp_dir}/hugo.tar.gz"
export PATH="${HOME}/.local/hugo:${PATH}"

hugo version
echo "Building site..."
hugo --minify --cleanDestinationDir
