#!/usr/bin/env bash
# ------------------------------------------------------------------
# Turns job scheduling (and optionally job execution) on or off for
# every project, or for the projects given, by setting the project
# properties project.disable.schedule / project.disable.executions.
# Useful before and after a maintenance window or a server migration.
#
# Requires: rd CLI configured with RD_URL and RD_TOKEN (or RD_USER/RD_PASSWORD).
#
# usage: ./set-project-schedules.sh enable|disable [--executions] [--dry-run] [project ...]
#   --executions  also enable/disable job executions, not only schedules
#   --dry-run     print what would change without changing it
# ------------------------------------------------------------------
set -euo pipefail

usage() { sed -n 's/^# usage: //p; s/^#   //p' "$0"; exit 1; }

[ $# -ge 1 ] || usage
case "$1" in
  enable)  disable=false ;;
  disable) disable=true ;;
  *) usage ;;
esac
shift

executions=false
dryrun=false
projects=()
for arg in "$@"; do
  case "$arg" in
    --executions) executions=true ;;
    --dry-run)    dryrun=true ;;
    -h|--help)    usage ;;
    *)            projects+=("$arg") ;;
  esac
done

export RD_COLOR=0
if [ ${#projects[@]} -eq 0 ]; then
  mapfile -t projects < <(rd projects list -% %name)
fi

props=(--project.disable.schedule="$disable")
$executions && props+=(--project.disable.executions="$disable")

for p in "${projects[@]}"; do
  if $dryrun; then
    printf 'DRYRUN: rd projects configure update -p %s -- %s\n' "$p" "${props[*]}"
  else
    rd projects configure update -p "$p" -- "${props[@]}" > /dev/null
    printf 'INFO: %s: %s\n' "$p" "${props[*]}"
  fi
done
echo "INFO: Done (${#projects[@]} projects)."
