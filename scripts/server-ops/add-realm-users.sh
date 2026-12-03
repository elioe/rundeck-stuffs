#!/usr/bin/env bash
# Appends test users user0001..userNNNN (password = user name, roles groupNNNN and user)
# to realm.properties, after backing it up. Restart Rundeck or wait for the file to reload.
# Usage: RDECK_BASE=/var/lib/rundeck ./add-realm-users.sh [count]   (default 5)
set -euo pipefail
: "${RDECK_BASE:?Set RDECK_BASE to the Rundeck base directory}"
REALM="${REALM_FILE:-$RDECK_BASE/server/config/realm.properties}"
COUNT=${1:-5}

cp -p "$REALM" "$REALM.bak.$(date +%Y%m%d%H%M%S)"
for i in $(seq -w 0001 "$(printf '%04d' "$COUNT")"); do
  echo "user$i:user$i,group$i,user" >> "$REALM"
done
echo "Added $COUNT users to $REALM"
