#!/usr/bin/env bash
# DESTRUCTIVE: deletes EVERY system ACL policy stored through the API (not only the
# ones created by create-acls.sh). Policies in /etc/rundeck/*.aclpolicy are not affected.
# Usage: RD_TOKEN=... ./delete-all-acls.sh
set -euo pipefail
# Connection: set RD_URL and RD_TOKEN in the environment (never hardcode the token).
: "${RD_URL:=http://localhost:4440}"
: "${RD_TOKEN:?Set RD_TOKEN to an API token}"
CURL_OPTS=(-s ${RD_INSECURE:+--insecure})   # RD_INSECURE=1 to accept self-signed certificates

read -r -p "Delete ALL system ACL policies on $RD_URL? Type yes: " ok
[ "$ok" = "yes" ] || exit 1

for name in $(curl "${CURL_OPTS[@]}" "$RD_URL/api/14/system/acl/" -H 'Accept: application/json' \
                -H "X-Rundeck-Auth-Token: $RD_TOKEN" | jq -r '.resources[].name'); do
  curl "${CURL_OPTS[@]}" -X DELETE "$RD_URL/api/14/system/acl/$name" -H "X-Rundeck-Auth-Token: $RD_TOKEN"
  echo "deleted $name"
done
