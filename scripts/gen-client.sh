#!/usr/bin/env bash
# Generate a typed Swift client from the shared OpenAPI contract.
#
# Two common options — pick one and delete the other:
#
# 1) swift-openapi-generator (Apple, recommended for SwiftPM apps)
#    Add the plugin to app/Package.swift and it generates at build time from
#    shared/openapi.yaml. See: https://github.com/apple/swift-openapi-generator
#    With the plugin configured, no manual command is needed — just build in Xcode.
#
# 2) openapi-generator (language-agnostic CLI, generates a standalone client)
#    Requires: brew install openapi-generator
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SPEC="$ROOT/shared/openapi.yaml"
OUT="$ROOT/app/Generated"

if ! command -v openapi-generator >/dev/null 2>&1; then
  echo "openapi-generator not found. Install it with: brew install openapi-generator"
  echo "Or use Apple's swift-openapi-generator SwiftPM plugin (see comments in this file)."
  exit 1
fi

echo "Generating Swift client from $SPEC -> $OUT"
openapi-generator generate \
  -i "$SPEC" \
  -g swift5 \
  -o "$OUT"

echo "Done."
