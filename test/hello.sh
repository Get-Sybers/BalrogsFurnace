#!/usr/bin/env bash
# The test of the image: it greets.
set -euo pipefail

: "${IMAGE:?the reference of the image that is tested}"
said="$(docker run --rm "$IMAGE")"
if [[ "$said" != "Hello, world" ]]; then
  echo "::error::$IMAGE says: $said"
  exit 1
fi
