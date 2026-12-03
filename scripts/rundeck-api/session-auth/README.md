# Rundeck API: username/password session

Scripts that log in with **username and password** (`/j_security_check`) and reuse the session cookie. Most prompt for the server and credentials; `get-tokens.sh` and `username-login.sh` read `rundeckServer`, `rundeckUser` and `rundeckPass` from the environment when set.

| File | Description |
|---|---|
| [`check-job-definition-attributes.sh`](check-job-definition-attributes.sh) | Searches every job in every project for a term in its YAML definition and prints the IDs of the jobs that match. |
| [`create-runner.sh`](create-runner.sh) | Regenerates the credentials of an existing Enterprise Runner (`runnerID`). The block that creates a new runner is included but commented out.<br>**Note:** Set `runnerID` before running. |
| [`disable-scm.sh`](disable-scm.sh) | Reports, per project, whether the SCM import and export plugins are enabled.<br>**Note:** Despite the name, it does not disable anything. Server and `admin/admin` credentials are hardcoded. |
| [`export-projects-yaml.sh`](export-projects-yaml.sh) | Same as the token version: exports project configs and jobs as YAML into `./exported_projects/`. |
| [`export-projects-zip.sh`](export-projects-zip.sh) | Exports every project as an archive (`./exported_projects/<project>.jar`) with jobs, configs, readmes, ACLs, SCM, webhooks, calendars and schedule definitions, but no executions.<br>**Note:** Includes webhook auth tokens (`whkIncludeAuthTokens=true`); keep the archives private. |
| [`get-last-failed-n-time.sh`](get-last-failed-n-time.sh) | For each job in a project, shows the latest failed execution inside a time window (`recentFilter`, e.g. `1d`, `12h`).<br>**Note:** Uses `$curlOption` (undefined) instead of `$curlOptions`, so curl runs without `-s`. |
| [`get-server-metrics.sh`](get-server-metrics.sh) | Dumps `/metrics/metrics` and `/system/info`. |
| [`get-tokens.sh`](get-tokens.sh) | Lists all API tokens with their details. |
| [`get-user-classes.sh`](get-user-classes.sh) | Shows the Enterprise user-class allocations. |
| [`remove-user-classes.sh`](remove-user-classes.sh) | Removes **all** user-class allocations in one bulk call.<br>**Note:** Destructive. |
| [`test-endpoints.sh`](test-endpoints.sh) | Scratch script to call an endpoint with a session; currently queries user-class allocations. |
| [`username-login.sh`](username-login.sh) | Only logs in and discards the cookie. Use it as a template or to check credentials. |
