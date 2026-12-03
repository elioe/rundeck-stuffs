# Rundeck API: token authentication

Scripts that authenticate with an **API token** (`X-Rundeck-Auth-Token`). Each one prompts for the server URL and token; to run unattended, comment the prompts and fill the variables below them.

| File | Description |
|---|---|
| [`export-projects-yaml.sh`](export-projects-yaml.sh) | Exports every project's configuration and each of its jobs as YAML into `./exported_projects/<project>/`. |
| [`export-tokens.sh`](export-tokens.sh) | Exports the metadata of every API token into `./tokens/<id>.token`. |
| [`get-key-storage.sh`](get-key-storage.sh) | Lists the URLs of the entries at the root of Key Storage (`keys/`). |
| [`get-last-execution.sh`](get-last-execution.sh) | For each project, prints its running executions and the ID of its most recent execution.<br>**Note:** Bug: the URLs use the literal `rundeckServer` instead of `$rundeckServer`, so it fails until that is fixed. |
| [`import-projects-zip.sh`](import-projects-zip.sh) | Creates a project named after the archive (text before the first `-`) and imports the project archive into it. Usage: `./import-projects-zip.sh path/MyProject-export.jar`. |
