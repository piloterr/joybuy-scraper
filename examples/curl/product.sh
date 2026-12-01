#!/usr/bin/env bash
# Joybuy Product API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./product.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/joybuy/product" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.joybuy.fr/dp/lattafa-khamrah-dukhan-eau-de-parfum/100732399
