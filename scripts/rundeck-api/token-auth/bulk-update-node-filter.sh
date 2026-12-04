#!/bin/bash
# Export -> edit -> import: rewrites the node filter of every job in a project.
# Each job is exported as YAML, its "filter:" line is replaced, and it is imported
# back with dupeOption=update (same UUID, so the job is updated in place).
# Requires: curl, jq.
# usage: RD_URL=https://host:4443 RD_TOKEN=... ./bulk-update-node-filter.sh <project> '<new node filter>'
RDURL="${RD_URL:-http://localhost:4440}/api/36"
TOKEN="${RD_TOKEN:-CHANGE_ME_API_TOKEN}"
PROJECTNAME="${1:?usage: $0 <project> '<new node filter>'}"
NEWNODEFILTER="${2:?usage: $0 <project> '<new node filter>'}"
CURL="curl -k -s"

mkdir -p jobs-export

# job ids of the project
for job in $($CURL "$RDURL/project/$PROJECTNAME/jobs" -H "X-Rundeck-Auth-Token: $TOKEN" -H "Accept: application/json" | jq -r '.[].id'); do
  # EXPORT
  $CURL "$RDURL/project/$PROJECTNAME/jobs/export?idlist=$job&format=yaml" \
    -H "X-Rundeck-Auth-Token: $TOKEN" -H "Accept: application/yaml" > "jobs-export/$job.yaml"

  # EDIT (keep a backup of the original)
  cp "jobs-export/$job.yaml" "jobs-export/$job.yaml.orig"
  sed -i "s|^\(\s*filter:\).*|\1 $NEWNODEFILTER|" "jobs-export/$job.yaml"

  # IMPORT
  $CURL -X POST "$RDURL/project/$PROJECTNAME/jobs/import?dupeOption=update&fileformat=yaml" \
    -H "X-Rundeck-Auth-Token: $TOKEN" -H "Content-Type: application/yaml" -H "Accept: application/json" \
    --data-binary "@jobs-export/$job.yaml"
  echo
done
