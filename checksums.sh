#!/bin/sh
# Writes models/SHA256SUMS, the SHA-256 of each model, and prints it.
# Run it after adding a model; check the files with: cd models && sha256sum -c SHA256SUMS
set -eu
cd "$(dirname "$0")/models"
if command -v sha256sum >/dev/null 2>&1; then
  sha256sum -- *.onnx > SHA256SUMS
else
  shasum -a 256 -- *.onnx > SHA256SUMS
fi
cat SHA256SUMS
