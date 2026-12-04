# Rundeck CLI (`rd`)

Scripts built on the [Rundeck CLI](https://docs.rundeck.com/docs/rd-cli/). `rd` reads the server and credentials from `RD_URL` plus `RD_TOKEN` (or `RD_USER` / `RD_PASSWORD`).

| File | Description |
|---|---|
| [`export-projects.sh`](export-projects.sh) | Lists every project and exports each one, jobs only, as `<project>.jar` in the current folder (`rd projects archives export -i jobs`).<br>**Note:** Own script. Remove `-i jobs` to export everything (executions, configs, ACLs, readmes). |
| [`set-project-schedules.sh`](set-project-schedules.sh) | Enables or disables job schedules (`project.disable.schedule`) on every project, or on the projects given, and with `--executions` also job executions (`project.disable.executions`). Use before and after a maintenance window or a migration. Usage: `./set-project-schedules.sh enable\|disable [--executions] [--dry-run] [project ...]`.<br>**Note:** Own script, inspired by a colleague's pair of enable/disable scripts. Uses `rd projects configure update`, so other project properties are left untouched. |
