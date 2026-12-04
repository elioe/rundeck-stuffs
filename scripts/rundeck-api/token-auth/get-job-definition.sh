#!/bin/bash
# Prints the definition of one job (GET /api/<v>/job/<id>).
# usage: RD_TOKEN=... ./get-job-definition.sh <job-id> [xml|yaml|json]
rundeckServer="${RD_SERVER:-localhost}"
rundeckPort="${RD_PORT:-4440}"
rundeckProtocol="${RD_PROTOCOL:-http}"
rundeckApitoken="${RD_TOKEN:-CHANGE_ME_API_TOKEN}"
rundeckApiversion="${RD_API_VERSION:-17}"
rundeckJobid="${1:?usage: $0 <job-id> [xml|yaml|json]}"
rundeckApiformat="${2:-xml}"

curl -s -X "GET" \
  -H "Accept: application/$rundeckApiformat" \
  -H "X-Rundeck-Auth-Token: $rundeckApitoken" \
  "$rundeckProtocol://$rundeckServer:$rundeckPort/api/$rundeckApiversion/job/$rundeckJobid"
echo
