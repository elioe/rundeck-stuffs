#!/usr/bin/env bash
# Load test: creates many system ACL policies (name0001.aclpolicy, name0002.aclpolicy, ...)
# with the same admin rules, to measure how Rundeck behaves with a large number of ACLs.
# Usage: RD_TOKEN=... ./create-acls.sh [first] [last]     (default 0001 0100)
set -euo pipefail
# Connection: set RD_URL and RD_TOKEN in the environment (never hardcode the token).
: "${RD_URL:=http://localhost:4440}"
: "${RD_TOKEN:?Set RD_TOKEN to an API token}"
CURL_OPTS=(-s ${RD_INSECURE:+--insecure})   # RD_INSECURE=1 to accept self-signed certificates
FIRST=${1:-0001}; LAST=${2:-0100}

for i in $(seq -w "$FIRST" "$LAST"); do
  curl "${CURL_OPTS[@]}" -X POST "$RD_URL/api/21/system/acl/name$i.aclpolicy" \
    -H 'Accept: application/xml' -H 'Content-Type: application/xml' \
    -H "X-Rundeck-Auth-Token: $RD_TOKEN" \
    -d '<contents><![CDATA[description: Admin, all access.
context:
  project: '"'"'.*'"'"'
for:
  resource:
    - allow: [read,create]
  adhoc:
    - allow: [read,run,kill]
  job:
    - allow: [read,write,delete,run,kill]
  node:
    - allow: [read,run]
by:
  group: admin
---
description: Admin, all access.
context:
  application: rundeck
for:
  resource:
    - allow: [create]
  project:
    - allow: [view,admin]
  project_acl:
    - allow: [admin]
  storage:
    - allow: [read,create,update,delete]
by:
  group: admin]]></contents>'
  echo
done
