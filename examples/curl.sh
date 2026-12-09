#!/usr/bin/env bash
# Seattle New Business Licenses - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~seattle-new-business-licenses"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. New businesses in the latest 30 days (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "startedWithinDays": 30,
    "maxResults": 500
  }'

# 2. New restaurants and bars with a Seattle address (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "startedWithinDays": 90,
    "naicsCodes": [
      "722"
    ],
    "seattleAddressOnly": true,
    "maxResults": 200
  }'

# 3. New LLC contractors and remodelers (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "startedWithinDays": 60,
    "naicsCodes": [
      "236",
      "238"
    ],
    "ownershipTypes": [
      "LLC"
    ],
    "maxResults": 100
  }'
