#!/bin/bash
# Runs the SCM "import-jobs" action for every pending item of a project's Git import.
# Requires: curl, xmllint (libxml2-utils).
# usage: RD_URL=http://localhost:4440 RD_TOKEN=... ./scm-import-all.sh <project>
rd_url="${RD_URL:-http://localhost:4440}"
token="${RD_TOKEN:-CHANGE_ME_API_TOKEN}"
project="${1:-git_import}"
api=32

curl -s --location --request GET "$rd_url/api/$api/project/$project/scm/import/status" \
  --header "X-Rundeck-Auth-Token: $token" -o step1.xml

action=$(xmllint --xpath "string(scmProjectStatus/actions/string)" step1.xml)

if [ "$action" = "import-jobs" ]; then
  echo "performing: $action"

  curl -s --location --request GET "$rd_url/api/$api/project/$project/scm/import/action/import-jobs/input" \
    --header "X-Rundeck-Auth-Token: $token" -o step2.xml

  {
    echo '<scmAction>'
    echo '<items>'
    itemCount=$(xmllint --xpath "count(//scmActionInput/importItems/scmImportActionItem/itemId)" step2.xml)
    for ((i=1; i<=itemCount; i++)); do
      scmItem=$(xmllint --xpath '//scmActionInput/importItems/scmImportActionItem['"$i"']/itemId/text()' step2.xml)
      printf '<item itemId="%s"/>\n' "$scmItem"
    done
    echo '</items>'
    echo '</scmAction>'
  } > step3.xml
  echo "items: $itemCount"

  curl -s --location --request POST "$rd_url/api/$api/project/$project/scm/import/action/import-jobs" \
    --header "X-Rundeck-Auth-Token: $token" --header 'Content-Type: application/xml' \
    --data "@step3.xml" -o result.xml
  cat result.xml; echo
else
  echo "Nothing to do."
fi
