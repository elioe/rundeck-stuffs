#!/usr/bin/env bash
# ------------------------------------------------------------------
# Export Projects: lists every project with the rd CLI and exports
# each one (jobs only) to <project>.jar in the current folder.
# Requires: rd CLI configured with RD_URL and RD_TOKEN (or RD_USER/RD_PASSWORD).
# ------------------------------------------------------------------
USAGE="Usage: ./export_projects.sh"

set -ea

export RD_COLOR=0
declare -a projects_all
projects_all=( $(rd projects list -% %name) )

for proj_name in "${projects_all[@]-}"
do
    printf "INFO: Exporting project: %s ...\n" "$proj_name"
    rd projects archives export -i jobs -p "$proj_name" -f "$proj_name".jar
done

echo "INFO: Done."
