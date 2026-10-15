#!/usr/bin/env bash
# Build (and optionally run) the HTI IG image. Copies the host corporate CA bundle into ./certs if present.
set -euo pipefail
cd "$(dirname "$0")"
for f in /usr/local/share/ca-certificates/*.crt; do [ -f "$f" ] && cp "$f" certs/; done
docker build -t hti-fhir-ig "$@" .
echo "Run: docker run --rm -p 8080:8080 hti-fhir-ig  ->  http://localhost:8080"
