#!/bin/bash
#############################################
echo "Insert the Rundeck Server hostname:"; read -r serverHost
echo -e "\nWhich port?:"; read -r serverPort
echo -e "\nCopy and Paste the Rundeck API Token:"; read -rs token
#############################################
# to run unattended, comment the prompts above, uncomment the lines below and set your values
#############################################
# serverHost="localhost"
# serverPort="4440"
# token="CHANGE_ME_API_TOKEN"
apiVersion=17
options="exportAll=true"
# options="exportJobs=true"
# options="$options&exportExecutions=true"
# options="$options&exportConfigs=true"
# options="$options&exportReadmes=true"
# options="$options&exportAcls=true"
#############################################
mkdir -p exported_projects
for projectName in $(curl -s -X "GET" -H "Accept: application/json" -H "X-Rundeck-Auth-Token: $token" http://"$serverHost":"$serverPort"/api/"$apiVersion"/projects | sed 's/,/\n/g' | grep name | cut -d ":" -f2 | tr -d '"')
do
  curl -s -X "GET" -H "Accept: application/zip" -H "X-Rundeck-Auth-Token: $token" \
    http://"$serverHost":"$serverPort"/api/"$apiVersion"/project/"$projectName"/export?"$options" > exported_projects/"$projectName".jar
done
echo -e "\n[ Please go to the \"exported_projects\" folder ]"
