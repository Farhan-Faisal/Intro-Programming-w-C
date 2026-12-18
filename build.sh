#!/usr/bin/env bash
# Build script for Vercel: downloads Zola and builds the site into public/.
set -euo pipefail

ZOLA_VERSION="${ZOLA_VERSION:-0.23.0}"

if ! command -v zola >/dev/null 2>&1; then
  curl -sSfL "https://github.com/getzola/zola/releases/download/v${ZOLA_VERSION}/zola-v${ZOLA_VERSION}-x86_64-unknown-linux-musl.tar.gz" | tar xz
  ZOLA=./zola
else
  ZOLA=zola
fi

HOST="${VERCEL_PROJECT_PRODUCTION_URL:-${VERCEL_URL:-}}"
if [ -n "$HOST" ]; then
  "$ZOLA" build --base-url "https://${HOST}"
else
  "$ZOLA" build
fi
