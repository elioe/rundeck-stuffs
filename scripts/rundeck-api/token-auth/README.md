# Rundeck API: token authentication

Scripts that authenticate with an **API token** (`X-Rundeck-Auth-Token`). Each one prompts for the server URL and token; to run unattended, comment the prompts and fill the variables below them.

| File | Description |
|---|---|
| [`export-projects-yaml.sh`](export-projects-yaml.sh) | Exports every project's configuration and each of its jobs as YAML into `./exported_projects/<project>/`. |
| [`export-tokens.sh`](export-tokens.sh) | Exports the metadata of every API token into `./tokens/<id>.token`. |
| [`get-key-storage.sh`](get-key-storage.sh) | Lists the URLs of the entries at the root of Key Storage (`keys/`). |
| [`get-last-execution.sh`](get-last-execution.sh) | For each project, prints its running executions and the ID of its most recent execution.<br>**Note:** Bug: the URLs use the literal `rundeckServer` instead of `$rundeckServer`, so it fails until that is fixed. |
| [`import-projects-zip.sh`](import-projects-zip.sh) | Creates a project named after the archive (text before the first `-`) and imports the project archive into it. Usage: `./import-projects-zip.sh path/MyProject-export.jar`. |

### Own scripts

These read `RD_URL` / `RD_SERVER`, `RD_PORT` and `RD_TOKEN` from the environment (or prompt), instead of the variables-at-the-top convention.

| File | Description |
|---|---|
| [`get-job-definition.sh`](get-job-definition.sh) | Prints one job's definition. Usage: `RD_TOKEN=… ./get-job-definition.sh <job-id> [xml\|yaml\|json]`. |
| [`export-projects-zip.sh`](export-projects-zip.sh) | Token version of `session-auth/export-projects-zip.sh`: exports every project archive (`exportAll=true` by default; commented lines select jobs, executions, configs, readmes or ACLs only) into `./exported_projects/<project>.jar`. |
| [`scm-import-all.sh`](scm-import-all.sh) | If a project's Git import reports `import-jobs` as the pending action, builds the list of every pending item and runs the import for all of them. Usage: `RD_URL=… RD_TOKEN=… ./scm-import-all.sh <project>`.<br>**Note:** Requires `xmllint` (`libxml2-utils`). Leaves `step1-3.xml` and `result.xml` in the current folder. |
| [`bulk-update-node-filter.sh`](bulk-update-node-filter.sh) | Export → edit → import: exports every job of a project as YAML, replaces its `filter:` line with a new node filter and re-imports it with `dupeOption=update`. Usage: `./bulk-update-node-filter.sh <project> '<filter>'`.<br>**Note:** Originals are kept as `jobs-export/<id>.yaml.orig`. Replaces *every* `filter:` line, including node filters inside job-reference steps. |
