#!/usr/bin/env bash
# Load test: creates many empty projects named <prefix>0001, <prefix>0002, ...
# Usage: RD_TOKEN=... ./create-projects.sh [first] [last] [prefix]   (default 0001 0100 Project)
set -euo pipefail
# Connection: set RD_URL and RD_TOKEN in the environment (never hardcode the token).
: "${RD_URL:=http://localhost:4440}"
: "${RD_TOKEN:?Set RD_TOKEN to an API token}"
CURL_OPTS=(-s ${RD_INSECURE:+--insecure})   # RD_INSECURE=1 to accept self-signed certificates
FIRST=${1:-0001}; LAST=${2:-0100}; PREFIX=${3:-Project}

for i in $(seq -w "$FIRST" "$LAST"); do
  curl "${CURL_OPTS[@]}" -X POST "$RD_URL/api/11/projects" \
    -H "X-Rundeck-Auth-Token: $RD_TOKEN" -H 'Content-Type: application/json' \
    --data-raw '{ "name": "'"$PREFIX$i"'", "config": { "propname": "propvalue" } }'
  echo
done
