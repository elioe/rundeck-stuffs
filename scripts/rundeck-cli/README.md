# Rundeck CLI (`rd`)

Scripts built on the [Rundeck CLI](https://docs.rundeck.com/docs/rd-cli/). `rd` reads the server and credentials from `RD_URL` plus `RD_TOKEN` (or `RD_USER` / `RD_PASSWORD`).

| File | Description |
|---|---|
| [`export-projects.sh`](export-projects.sh) | Lists every project and exports each one, jobs only, as `<project>.jar` in the current folder (`rd projects archives export -i jobs`).<br>**Note:** Own script. Remove `-i jobs` to export everything (executions, configs, ACLs, readmes). |
