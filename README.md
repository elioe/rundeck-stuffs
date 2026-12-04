# rundeck-stuffs

A curated collection of [Rundeck](https://www.rundeck.com/) resources: job definitions, ready-to-run Docker and Kubernetes environments, and scripts for the Rundeck API. Everything is organized by topic and documented, so you can see what each file does, what it needs, and what to watch out for before using it.

Part of the content comes from two public repositories and the rest from the owner's own Rundeck labs (see [Sources and attribution](#sources-and-attribution)). Third-party files were copied rather than forked, files were renamed to be readable, every job's description was filled in, and tokens, credentials and customer references were replaced with placeholders.

## Layout

```
jobs/               Rundeck job definitions, by category
rundeck-infra/      Docker Compose and Kubernetes environments to run Rundeck
scripts/            Standalone scripts for the Rundeck API and related tooling
config-examples/    Node definitions, ACL policies, email templates and other snippets
catalog.json        Machine-readable index of jobs/ (file, job name, description, source)
```

| Folder | Contents |
|---|---|
| [`jobs/`](jobs/) | Job definitions (XML/YAML/JSON) you can import into a Rundeck project. |
| [`rundeck-infra/`](rundeck-infra/) | Ready-to-run environments: single node, cluster with load balancer and S3 log storage, Oracle backend, HTTPS, Enterprise Runner, SSH bastion HA, Vault, test nodes, and Kubernetes and OpenShift manifests. |
| [`config-examples/`](config-examples/) | Node definitions (SSH/sudo passwords from options or Key Storage), an ACL policy, HTML email templates and a sample playbook. |
| [`scripts/`](scripts/) | Bash, Python and PowerShell scripts that call the Rundeck API (export/import, tokens, metrics, ACLs) plus bulk-test and ops helpers. |

Each folder and sub-folder has its own `README.md` with a description of every file.

### Job categories

```
jobs/
├── basics/         Basics
├── data-passing/   Data passing
├── http-api/       HTTP & API
├── rundeck-admin/  Rundeck administration
├── scheduling/     Scheduling
├── orchestration/  Multi-site orchestration
├── error-handling/ Error handling
├── incident-response/Incident response
├── file-transfer/  File transfer
├── security/       Security
├── networking/     Networking
├── integrations/   Integrations
└── content-library/ Runbook Automation content library (JSON, by job group)
```

## Job index

| Category | File | Description |
|---|---|---|
| [Basics](jobs/basics/) | [`example-job.xml`](jobs/basics/example-job.xml) | Minimal job that runs `echo hi`. |
| [Basics](jobs/basics/) | [`export-example.xml`](jobs/basics/export-example.xml) | Single-step job (`echo`) used as a sample of exporting job definitions. |
| [Basics](jobs/basics/) | [`get-hostname.xml`](jobs/basics/get-hostname.xml) | Runs `hostname -a` (host aliases) on node `dbhost`. |
| [Basics](jobs/basics/) | [`hello-world.xml`](jobs/basics/hello-world.xml) | Runs `echo "Hello, world!"` on the selected nodes. |
| [Basics](jobs/basics/) | [`job1-hostname.xml`](jobs/basics/job1-hostname.xml) | Runs `hostname`. |
| [Basics](jobs/basics/) | [`job2-hostname.xml`](jobs/basics/job2-hostname.xml) | Runs `hostname`. |
| [Basics](jobs/basics/) | [`report-external-ip.xml`](jobs/basics/report-external-ip.xml) | Lists the working directory (`ls -la`). |
| [Basics](jobs/basics/) | [`log-output-stress.yaml`](jobs/basics/log-output-stress.yaml) | Prints `netstat -alv` in an endless loop and allows multiple concurrent executions, to stress log streaming, log storage, log filters (for example mask-passwords) and the UI. |
| [Basics](jobs/basics/) | [`long-running-counter.yaml`](jobs/basics/long-running-counter.yaml) | Counts from 1 to 180, one number per second (3 minutes). |
| [Basics](jobs/basics/) | [`markdown-download-link.yaml`](jobs/basics/markdown-download-link.yaml) | Creates a file and prints an HTML link to download it; the render-datatype log filter renders the output as Markdown, so the link is clickable in the execution log. |
| [Basics](jobs/basics/) | [`windows-powershell-inline.yaml`](jobs/basics/windows-powershell-inline.yaml) | Runs a command and an inline **PowerShell** script (`scriptInterpreter: powershell`, `.ps1` extension) on a Windows node through the Py-WinRM node executor. |
| [Data passing](jobs/data-passing/) | [`capture-external-ip.xml`](jobs/data-passing/capture-external-ip.xml) | Gets the public IPv4 with `curl ifconfig.co`, captures it as `data.MYIPV4` (key-value-data log filter), reuses it in an inline script (`@data.MYIPV4@`) with a progress badge, and ends with an `echo`. |
| [Data passing](jobs/data-passing/) | [`variable-demo-child.xml`](jobs/data-passing/variable-demo-child.xml) | Child job of VariableDemo: prints the `hostname` option, generates `data.newvar=foo` with the `RUNDECK:DATA:` pattern and exports it as `export.newvar` for the parent job. |
| [Data passing](jobs/data-passing/) | [`variable-demo.xml`](jobs/data-passing/variable-demo.xml) | Parent job: captures the node hostname as data, uses it in a script, exports it (`export.hostname`), passes it to the child job VariableDemoChild as `-hostname`, then prints `export.newvar`, the value returned by the child. |
| [Data passing](jobs/data-passing/) | [`child-job.yaml`](jobs/data-passing/child-job.yaml) | Child job that prints the `nombre` option it receives from `Job reference with imported options`. |
| [Data passing](jobs/data-passing/) | [`export-var-in-email-subject.yaml`](jobs/data-passing/export-var-in-email-subject.yaml) | Captures a script's output line, exports it with `export-var`, and uses `${export.message}` in the subject of the success email, so the notification carries data produced by the job. |
| [Data passing](jobs/data-passing/) | [`file-upload-option.yaml`](jobs/data-passing/file-upload-option.yaml) | Shows every way to read a **file option**: `$RD_OPTION_UPLOAD`, `$RD_FILE_UPLOAD`, and the `@file.upload@`, `@file.upload.fileName@` and `@file.upload.sha@` script tokens. |
| [Data passing](jobs/data-passing/) | [`grails-url-api-call.yaml`](jobs/data-passing/grails-url-api-call.yaml) | Reads `grails.serverURL` from `rundeck-config.properties`, exports it as `export.grail`, and uses it to call the API (`/executions/running`) with a token from a secure option. |
| [Data passing](jobs/data-passing/) | [`job-reference-import-options.yaml`](jobs/data-passing/job-reference-import-options.yaml) | Prints the `nombre` option, then calls `child-job` as a node step with **import options**, so the child receives the same option value without passing arguments. |
| [Data passing](jobs/data-passing/) | [`key-value-capture-disk-usage.yaml`](jobs/data-passing/key-value-capture-disk-usage.yaml) | Runs `df -h` and captures the line of one mount point (`/loop4`) with a key-value log filter, then prints it as `${data./loop4}`. |
| [Data passing](jobs/data-passing/) | [`key-value-capture-listening-port.yaml`](jobs/data-passing/key-value-capture-listening-port.yaml) | Runs `netstat -tl | grep 9000` and captures the listening socket with a key-value log filter (`data.LISTEN`). |
| [HTTP & API](jobs/http-api/) | [`http-request-node-step.xml`](jobs/http-api/http-request-node-step.xml) | Chains HTTP calls: stores `originUrl` as data with a node script, GETs `/json` (httpbin), maps `.slideshow` into variables with json-mapper and POSTs to `targetUrl/post` with a body built from them. |
| [HTTP & API](jobs/http-api/) | [`http-request-workflow-step.xml`](jobs/http-api/http-request-workflow-step.xml) | Same as HttpRequest_NodeStep, but captures `originUrl` with a local script (workflow step), so the data is referenced without a node suffix. |
| [HTTP & API](jobs/http-api/) | [`json-to-csv.xml`](jobs/http-api/json-to-csv.xml) | GETs `httpbin.org/json`, converts `.slideshow` to CSV with json-mapper (`@csv`) and writes the header and row to `$HOME/output.csv` with CRLF line endings. |
| [HTTP & API](jobs/http-api/) | [`remote-multivalue-option.xml`](jobs/http-api/remote-multivalue-option.xml) | Shows a multi-valued option with remote values (`valuesUrl`), enforced values and a `,` delimiter. |
| [HTTP & API](jobs/http-api/) | [`run-job-via-api.xml`](jobs/http-api/run-job-via-api.xml) | Triggers another job (option `jobUUID`) with `POST /api/<v>/job/<id>/run` using the HTTP Request plugin and an API token. |
| [HTTP & API](jobs/http-api/) | [`user-password-login.xml`](jobs/http-api/user-password-login.xml) | Tests Rundeck username/password login by POSTing to `/j_security_check` (sample credentials `user1`/`user`). |
| [Rundeck administration](jobs/rundeck-admin/) | [`acl-perf-create-global-original.xml`](jobs/rundeck-admin/acl-perf-create-global-original.xml) | ACL performance test: creates N projects `project-<i>` via the API, imports a sample job into each, uploads a full system ACL per project (nodes, jobs, project and Key Storage) and appends users `user<i>` to `/etc/rundeck/realm.properties` after backing it up. |
| [Rundeck administration](jobs/rundeck-admin/) | [`acl-perf-create-global-simplified.xml`](jobs/rundeck-admin/acl-perf-create-global-simplified.xml) | Same as the original variant, but the shared rules (nodes, jobs, shared keys) go into a single `global.aclpolicy` with `group: [.*]`. |
| [Rundeck administration](jobs/rundeck-admin/) | [`acl-perf-create-on-project.xml`](jobs/rundeck-admin/acl-perf-create-on-project.xml) | Variant that loads node and job rules as project ACLs (`/project/<p>/acl`), project read and key access as a per-project system ACL, and the shared keys in a global `keys.aclpolicy`. |
| [Rundeck administration](jobs/rundeck-admin/) | [`acl-perf-destroy-everything.xml`](jobs/rundeck-admin/acl-perf-destroy-everything.xml) | Cleanup for the ACL tests: deletes all system ACLs, removes the `project-*` projects and restores `realm.properties` from the backup. |
| [Rundeck administration](jobs/rundeck-admin/) | [`download-acl-policies.xml`](jobs/rundeck-admin/download-acl-policies.xml) | Backup: lists the system ACLs via the API and downloads each one as YAML into `$HOME/ACL` on the Rundeck server. |
| [Rundeck administration](jobs/rundeck-admin/) | [`remove-all-jobs-from-a-project.xml`](jobs/rundeck-admin/remove-all-jobs-from-a-project.xml) | Despite the name, it does not delete jobs: using the `rd` CLI it disables the project's jobs whose name contains the word given in option `contains`, and kills their running executions. |
| [Rundeck administration](jobs/rundeck-admin/) | [`acl-migrate-between-servers.yaml`](jobs/rundeck-admin/acl-migrate-between-servers.yaml) | Downloads every system ACL policy from a source Rundeck server (API v24) into a temporary folder and uploads each one to a target server (API v40), then removes the folder. |
| [Rundeck administration](jobs/rundeck-admin/) | [`executions-report-sql.yaml`](jobs/rundeck-admin/executions-report-sql.yaml) | Queries the Rundeck database directly with SQL Runner and renders a Markdown table of executions (project, job, status, who killed it, start/end, user, arguments, ID) filtered by project, status and a date range. |
| [Rundeck administration](jobs/rundeck-admin/) | [`generate-test-nodes.yaml`](jobs/rundeck-admin/generate-test-nodes.yaml) | Python script that writes a YAML resource file with `node_num` × 3 fake Windows nodes tagged `<project>_test`, `<project>_dev` and `<project>_env`, to load-test node filters and the node list. |
| [Rundeck administration](jobs/rundeck-admin/) | [`job-history-report.yaml`](jobs/rundeck-admin/job-history-report.yaml) | Builds a Markdown table of the project's job executions that match a status (default `succeeded`) in a time window (default `15d`), with links to each execution and the first characters of its log. |
| [Rundeck administration](jobs/rundeck-admin/) | [`keystorage-export.yaml`](jobs/rundeck-admin/keystorage-export.yaml) | Exports every password under a Key Storage path to a local file (`path:value` per line, mode 600), for migrations between Rundeck servers. |
| [Rundeck administration](jobs/rundeck-admin/) | [`keystorage-import.yaml`](jobs/rundeck-admin/keystorage-import.yaml) | Reads the file written by Key Storage export and creates each password in this server's Key Storage through the API. |
| [Rundeck administration](jobs/rundeck-admin/) | [`keystorage-migrate.yaml`](jobs/rundeck-admin/keystorage-migrate.yaml) | Copies every password under a Key Storage path straight to another Rundeck server through both APIs, without writing the secrets to disk. |
| [Rundeck administration](jobs/rundeck-admin/) | [`project-migrate-between-servers.yaml`](jobs/rundeck-admin/project-migrate-between-servers.yaml) | Exports the selected projects from a source Rundeck server (API v24) without executions (jobs, configs, readmes, ACLs, SCM) and imports each one into a target server (API v40), creating the project first and keeping job UUIDs. |
| [Rundeck administration](jobs/rundeck-admin/) | [`purge-old-executions.yaml`](jobs/rundeck-admin/purge-old-executions.yaml) | Scheduled on day 21 of each month at 21:00: deletes executions older than 18 months with the Delete Executions step (keeping job and ad-hoc filters off). |
| [Rundeck administration](jobs/rundeck-admin/) | [`refresh-node-sources.yaml`](jobs/rundeck-admin/refresh-node-sources.yaml) | Forces the project's node sources (for example the AWS EC2 resource model) to refresh, waiting up to 60 s. |
| [Scheduling](jobs/scheduling/) | [`conditional-cron-main-job.xml`](jobs/scheduling/conditional-cron-main-job.xml) | Target job whose schedule is rewritten by `conditional-cron-updater`. |
| [Scheduling](jobs/scheduling/) | [`conditional-cron-updater.xml`](jobs/scheduling/conditional-cron-updater.xml) | Runs on day 1 of each month at 00:00, downloads MainJob's definition via the API and rewrites its schedule: if day 1 is a Sunday, it moves it to day 8; otherwise to the first Sunday (`1#1`). |
| [Scheduling](jobs/scheduling/) | [`every-5-minutes.yaml`](jobs/scheduling/every-5-minutes.yaml) | Runs every 5 minutes (cron `0 0/5 * 1/1 * ? *`) on the Linux nodes. |
| [Scheduling](jobs/scheduling/) | [`nightly-backup.yaml`](jobs/scheduling/nightly-backup.yaml) | Runs a backup script on every node (except an excluded list) every night at 00:05, in parallel, with a 12 h timeout, 2 retries, and an email on failure that includes the retry attempt. |
| [Multi-site orchestration](jobs/orchestration/) | [`site-execution-globals.xml`](jobs/orchestration/site-execution-globals.xml) | Filters nodes by tag with the global variable `${globals.site}` and prints it. |
| [Multi-site orchestration](jobs/orchestration/) | [`site-execution-job1.xml`](jobs/orchestration/site-execution-job1.xml) | Sample target job (`echo JOB1`) that allows multiple executions and runs on all nodes. |
| [Multi-site orchestration](jobs/orchestration/) | [`site-execution-job2.xml`](jobs/orchestration/site-execution-job2.xml) | Sample target job (`echo JOB2`), same as site-execution-job1. |
| [Multi-site orchestration](jobs/orchestration/) | [`site-execution-main.xml`](jobs/orchestration/site-execution-main.xml) | Multi-site execution: based on option `region` (us/uk/cn) it picks the remote Rundeck server (node01/02/03), triggers the chosen job there via the API filtering nodes by the region tag, waits for the result (`result-executions`) and shows its output. |
| [Multi-site orchestration](jobs/orchestration/) | [`resume-on-retry.yaml`](jobs/orchestration/resume-on-retry.yaml) | Five-step job with one retry and the Enterprise Resume execution lifecycle plugin (`onRetry: true`): step 4 (`ll`) fails, and the retry resumes from the failed step instead of starting over. |
| [Multi-site orchestration](jobs/orchestration/) | [`retry-failed-nodes.yaml`](jobs/orchestration/retry-failed-nodes.yaml) | Runs on all nodes in parallel (10 threads, keep going) with job retry set to 2 and the Enterprise **Retry Failed Nodes** execution lifecycle plugin, so retries only target the nodes that failed. |
| [Multi-site orchestration](jobs/orchestration/) | [`ruleset-branch-on-exported-value.yaml`](jobs/orchestration/ruleset-branch-on-exported-value.yaml) | Exports the `rule` option with `export-var` and runs step 4 when it equals `ready`, or step 5 otherwise. |
| [Multi-site orchestration](jobs/orchestration/) | [`ruleset-global-variable.yaml`](jobs/orchestration/ruleset-global-variable.yaml) | Runs four steps in sequence, but step 3 only when the project global variable `globals.number` equals 1 (defined as `project.globals.number=1` in the project configuration). |
| [Multi-site orchestration](jobs/orchestration/) | [`ruleset-option-tree.yaml`](jobs/orchestration/ruleset-option-tree.yaml) | Ice-cream example of AND/OR conditions in a ruleset: two enforced options (Flavor and Topping) decide which of the serve steps run, with repeated rules acting as OR and multiple `if:` in one rule as AND. |
| [Multi-site orchestration](jobs/orchestration/) | [`ruleset-skip-steps-by-option.yaml`](jobs/orchestration/ruleset-skip-steps-by-option.yaml) | Ruleset workflow with seven steps where steps 2-4 only run when the `env` option is not `QA`; the rest always run in order. |
| [Multi-site orchestration](jobs/orchestration/) | [`wait-for-job-target.yaml`](jobs/orchestration/wait-for-job-target.yaml) | Target job for `Wait for job`: prints a message. |
| [Multi-site orchestration](jobs/orchestration/) | [`wait-for-job.yaml`](jobs/orchestration/wait-for-job.yaml) | Waits until `job1` has a **Succeeded** execution (checks every 10 s, up to 10 times) and halts otherwise, then continues. |
| [Error handling](jobs/error-handling/) | [`capture-error-log-and-fail.xml`](jobs/error-handling/capture-error-log-and-fail.xml) | Detects the string `ERROR` in a script's output, exports it as `export.ERROR` and, with the ruleset strategy, forces the job to fail (flow-control). |
| [Error handling](jobs/error-handling/) | [`error-handler-keepgoing-false.xml`](jobs/error-handling/error-handler-keepgoing-false.xml) | Same job with `keepgoing=false`: after step 1 fails and the handler runs, the job stops and step 2 never runs. |
| [Error handling](jobs/error-handling/) | [`error-handler-keepgoing-true.xml`](jobs/error-handling/error-handler-keepgoing-true.xml) | With `keepgoing=true`: step 1 fails (`exit 1`), the error handler runs and the workflow continues to step 2. |
| [Error handling](jobs/error-handling/) | [`capture-error-string-ruleset.yaml`](jobs/error-handling/capture-error-string-ruleset.yaml) | Fuller version of `capture-error-log-and-fail`: a script prints an `ERROR` line, a key-value log filter captures it, `export-var` makes it global (its error handler reports when nothing was captured), a step prints the values, and a ruleset runs `flow-control` to fail the job only if an error was found. |
| [Incident response](jobs/incident-response/) | [`pagerduty-alert-notification.yaml`](jobs/incident-response/pagerduty-alert-notification.yaml) | Sends a PagerDuty event (trigger, severity critical, dedupe key `Platform`) through a job notification, with the integration key read from Key Storage. |
| [Incident response](jobs/incident-response/) | [`performance-stats.yaml`](jobs/incident-response/performance-stats.yaml) | Collects performance data from every node (`vmstat`, `mpstat`, `free`, `sar -u`, `sar -n DEV`) and posts a link to the execution as a note on the PagerDuty incident. |
| [Incident response](jobs/incident-response/) | [`restart-platform-services.yaml`](jobs/incident-response/restart-platform-services.yaml) | Repair runbook that PagerDuty can trigger: notes the start on the incident, restarts Tomcat (`Restart_Service`), re-checks with `Service Status` and notes the result. |
| [Incident response](jobs/incident-response/) | [`service-diagnostics.yaml`](jobs/incident-response/service-diagnostics.yaml) | L2 diagnostics runbook: adds a note to the PagerDuty incident, then runs `Service Status` against the MySQL, Tomcat and SSH nodes (filtered by the `service` node attribute). |
| [Incident response](jobs/incident-response/) | [`service-status.yaml`](jobs/incident-response/service-status.yaml) | Checks a service on every node with `sudo service <name> status`, where the service name comes from the node attribute `service`. |
| [Incident response](jobs/incident-response/) | [`tomcat-restart-service.yaml`](jobs/incident-response/tomcat-restart-service.yaml) | Restarts Tomcat by calling `Stop_Service` and `Start_Service`, with an optional PagerDuty note. |
| [Incident response](jobs/incident-response/) | [`tomcat-start-service.yaml`](jobs/incident-response/tomcat-start-service.yaml) | Starts the service named in the node attribute `service` on the nodes tagged `service: tomcat`, in the background. |
| [Incident response](jobs/incident-response/) | [`tomcat-stop-service.yaml`](jobs/incident-response/tomcat-stop-service.yaml) | Stops the service named in the node attribute `service` on the nodes tagged `service: tomcat`. |
| [File transfer](jobs/file-transfer/) | [`check-remote-file-exists.yaml`](jobs/file-transfer/check-remote-file-exists.yaml) | Checks over SSH (`sshpass`) whether a file exists on a remote host, captures the result with a key-value log filter and exports it; the error handler reports a missing file. |
| [File transfer](jobs/file-transfer/) | [`copy-files-by-pattern.yaml`](jobs/file-transfer/copy-files-by-pattern.yaml) | Copies the files that match a pattern (`file_*.txt` by default) from a source folder to a destination folder on the node. |
| [File transfer](jobs/file-transfer/) | [`copy-files-plugin.yaml`](jobs/file-transfer/copy-files-plugin.yaml) | Copies a folder from the Rundeck server to the nodes recursively with the built-in `copyfile` node step. |
| [File transfer](jobs/file-transfer/) | [`file-transfer-plugin-ftp.yaml`](jobs/file-transfer/file-transfer-plugin-ftp.yaml) | Transfers a file between two FTP endpoints with the Enterprise File Transfer step, using passwords from Key Storage for source and destination. |
| [File transfer](jobs/file-transfer/) | [`file-transfer-plugin-http.yaml`](jobs/file-transfer/file-transfer-plugin-http.yaml) | Downloads a file from an HTTP server to a local folder on the node with the Enterprise File Transfer step (source authenticated with a private key, destination with a password, both from Key Storage). |
| [File transfer](jobs/file-transfer/) | [`s3-copy-file.yaml`](jobs/file-transfer/s3-copy-file.yaml) | Copies a local file from the node to two S3 buckets with the AWS CLI S3 `cp` node step. |
| [File transfer](jobs/file-transfer/) | [`s3-move-file.yaml`](jobs/file-transfer/s3-move-file.yaml) | Moves a local file from the node to an S3 bucket with the AWS CLI S3 `mv` node step. |
| [File transfer](jobs/file-transfer/) | [`smb-get-file.yaml`](jobs/file-transfer/smb-get-file.yaml) | Downloads a file from an SMB share to each node with `smbclient`. |
| [File transfer](jobs/file-transfer/) | [`smb-transfer-with-md5-check.yaml`](jobs/file-transfer/smb-transfer-with-md5-check.yaml) | Ruleset workflow that checks a file exists on the node, records its MD5, verifies it, downloads it from an SMB share to the Rundeck server, and verifies the copy's MD5. |
| [Security](jobs/security/) | [`mask-passwords-api-call.yaml`](jobs/security/mask-passwords-api-call.yaml) | Calls the Rundeck API with a token from a secure option inside a `set -x` script, and uses the global `mask-passwords` log filter to replace the token with `[SECURE]` in the output. |
| [Security](jobs/security/) | [`mask-passwords-secure-option.yaml`](jobs/security/mask-passwords-secure-option.yaml) | Echoes a secure option read from Key Storage; the `mask-passwords` log filter prints `[SECURE]` instead of the value. |
| [Security](jobs/security/) | [`run-as-user-inline-script.xml`](jobs/security/run-as-user-inline-script.xml) | Runs an inline script on the Rundeck server node as another OS user and prints the RD_* environment, the option value and the effective user. |
| [Security](jobs/security/) | [`run-as-user-local-command-step.xml`](jobs/security/run-as-user-local-command-step.xml) | Runs a local command as another user in the middle of a workflow dispatched to other nodes, with the Sudo Local Command workflow step. |
| [Security](jobs/security/) | [`run-as-user-local-command.xml`](jobs/security/run-as-user-local-command.xml) | Runs commands on the Rundeck server node (env, whoami) through the project's sudo local node executor, so they run as another OS user. |
| [Security](jobs/security/) | [`run-as-user-local-script-step.xml`](jobs/security/run-as-user-local-script-step.xml) | Runs a local script as another user with the Sudo Local Script workflow step. |
| [Security](jobs/security/) | [`su-secondary-auth.yaml`](jobs/security/su-secondary-auth.yaml) | Logs in over SSH with a password, then runs commands through `su - <user>`; Rundeck answers the su password prompt with a second secure option, as configured in the node (see config-examples/nodes/sudo-su-with-password-options.xml). |
| [Networking](jobs/networking/) | [`check-port-from-bastion.yaml`](jobs/networking/check-port-from-bastion.yaml) | From a bastion node, checks with `nc -z` (10 s timeout) whether a Windows server answers on the given port (for example 5985/5986 for WinRM). |
| [Networking](jobs/networking/) | [`ssh-tunnel-check.yaml`](jobs/networking/ssh-tunnel-check.yaml) | Checks through the SSH control socket that the tunnel opened by `Start SSH tunnel` is still up. |
| [Networking](jobs/networking/) | [`ssh-tunnel-start.yaml`](jobs/networking/ssh-tunnel-start.yaml) | Opens a background SOCKS proxy (`-D 127.0.0.1:1234`) through a bastion host with an SSH control master (`ControlPath`), so other jobs can reuse it. |
| [Networking](jobs/networking/) | [`ssh-tunnel-stop.yaml`](jobs/networking/ssh-tunnel-stop.yaml) | Closes the tunnel through its SSH control socket. |
| [Integrations](jobs/integrations/) | [`ansible-sample.xml`](jobs/integrations/ansible-sample.xml) | Runs playbook `sample.yaml` from `/var/lib/rundeck/ansible` with the Ansible workflow step, without `become` and without limiting to the job's nodes. |
| [Integrations](jobs/integrations/) | [`db-select.xml`](jobs/integrations/db-select.xml) | Runs `select * from jimmy;` against MariaDB database `testing` with the SQL Runner plugin. |
| [Integrations](jobs/integrations/) | [`kubernetes-pi-job.xml`](jobs/integrations/kubernetes-pi-job.xml) | Creates a Kubernetes Job (`batch/v1`, `perl` image) in namespace `rundeck` that computes π to 2000 digits, waits for it to finish while streaming its log, then deletes it. |
| [Integrations](jobs/integrations/) | [`safe-database-restart.xml`](jobs/integrations/safe-database-restart.xml) | MariaDB remediation runbook with PagerDuty: checks the service, fetches the incident and adds notes, restarts only if the service is not `active`, waits for port 3306, validates with a SQL query and resolves the incident. |
| [Integrations](jobs/integrations/) | [`ansible-inline-hello.yaml`](jobs/integrations/ansible-inline-hello.yaml) | Runs an inline Ansible playbook against localhost that prints a debug message, with no inventory or SSH needed. |
| [Integrations](jobs/integrations/) | [`ansible-module-ping.yaml`](jobs/integrations/ansible-module-ping.yaml) | Runs a single Ansible module (`ping`) with the Ansible Module workflow step. |
| [Integrations](jobs/integrations/) | [`ansible-playbook-file.yaml`](jobs/integrations/ansible-playbook-file.yaml) | Runs an Ansible playbook file from the Rundeck server with the Ansible Playbook workflow step, without `become` and without limiting to the job's nodes. |
| [Integrations](jobs/integrations/) | [`ansible-playbook-inline.yaml`](jobs/integrations/ansible-playbook-inline.yaml) | Runs an inline Ansible playbook (`ping` on the `centos` hosts) written directly in the step configuration. |
| [Integrations](jobs/integrations/) | [`ansible-playbook-node-step.yaml`](jobs/integrations/ansible-playbook-node-step.yaml) | Runs a playbook (`/etc/ansible/date.yml`) per node with the Ansible Playbook **node** step, for projects that use the Ansible resource model. |
| [Integrations](jobs/integrations/) | [`ansible-playbook-password-auth.yaml`](jobs/integrations/ansible-playbook-password-auth.yaml) | Runs a playbook file and an inline `ping` playbook per node with the Ansible node steps, authenticating over SSH with a user and a password from Key Storage. |
| [Integrations](jobs/integrations/) | [`email-notification-globals.yaml`](jobs/integrations/email-notification-globals.yaml) | Sends an email on success and failure whose subject combines the project global `globals.env` with the execution status, so one job template can notify per environment. |
| [Integrations](jobs/integrations/) | [`email-notification-with-log.yaml`](jobs/integrations/email-notification-with-log.yaml) | Runs a command on the nodes and sends an email on success and on failure with the execution log attached and inline. |
| [Integrations](jobs/integrations/) | [`jenkins-trigger-and-wait.yaml`](jobs/integrations/jenkins-trigger-and-wait.yaml) | Triggers two parameterized Jenkins jobs in order (Stage, then Deploy) through the Jenkins REST API, waits for each new build number, polls until the build finishes, and fails the Rundeck job if a build does not succeed or does not carry the Stage ID that Rundeck generated. |
| [Integrations](jobs/integrations/) | [`jira-assigned-issue-step.yaml`](jobs/integrations/jira-assigned-issue-step.yaml) | Checks the issues assigned to a user from a workflow step, without failing the job when there are none (`fail: false`). |
| [Integrations](jobs/integrations/) | [`jira-check-issue-step.yaml`](jobs/integrations/jira-check-issue-step.yaml) | Checks that a Jira issue exists from a workflow step. |
| [Integrations](jobs/integrations/) | [`jira-comment-issue-notification.yaml`](jobs/integrations/jira-comment-issue-notification.yaml) | Adds a comment to an existing Jira issue when the job succeeds, through the Jira *comment issue* notification. |
| [Integrations](jobs/integrations/) | [`jira-comment-issue-step.yaml`](jobs/integrations/jira-comment-issue-step.yaml) | Comments on a Jira issue from a workflow step, with the job ID and name, using its own Jira URL, login and token from Key Storage. |
| [Integrations](jobs/integrations/) | [`jira-create-issue-notification.yaml`](jobs/integrations/jira-create-issue-notification.yaml) | Creates a Jira issue (Task) when the job succeeds, through the Jira *create issue* notification. |
| [Integrations](jobs/integrations/) | [`jira-create-issue-step.yaml`](jobs/integrations/jira-create-issue-step.yaml) | Creates a Jira issue from a workflow step. |
| [Integrations](jobs/integrations/) | [`jira-get-issue-step.yaml`](jobs/integrations/jira-get-issue-step.yaml) | Reads a Jira issue and prints it as JSON from a workflow step. |
| [Integrations](jobs/integrations/) | [`jira-update-issue-step.yaml`](jobs/integrations/jira-update-issue-step.yaml) | Moves a Jira issue to another status (transition) and sets a resolution from a workflow step. |
| [Integrations](jobs/integrations/) | [`nixy-steps-showcase.yaml`](jobs/integrations/nixy-steps-showcase.yaml) | Exercises the node steps of the Nixy plugin suites in one job: command try-until, file contains / exists / not exists, dos2unix, rotate and truncate, local node step, and the wait-for steps (directory, file, HTTP URL, ping, port open). |
| [Integrations](jobs/integrations/) | [`puppet-apply.yaml`](jobs/integrations/puppet-apply.yaml) | Applies a Puppet manifest (`/etc/puppet/manifests/site.pp`) on each node with sudo, using the Puppet Apply node step. |
| [Integrations](jobs/integrations/) | [`servicenow-incident-view.yaml`](jobs/integrations/servicenow-incident-view.yaml) | Reads a ServiceNow incident by number with the Enterprise ServiceNow *Incident View* step. |
| [Integrations](jobs/integrations/) | [`sql-runner-mssql.yaml`](jobs/integrations/sql-runner-mssql.yaml) | Runs a query against Microsoft SQL Server with the SQL Runner step (here: counting rows of Rundeck's execution table). |
| [Integrations](jobs/integrations/) | [`sql-runner-oracle-tls-check.yaml`](jobs/integrations/sql-runner-oracle-tls-check.yaml) | Connects to Oracle over TCPS (port 2484) with the SQL Runner step and returns the session network protocol (`sys_context('USERENV','network_protocol')`), to confirm the connection really uses TLS. |
| [Integrations](jobs/integrations/) | [`sql-runner-query.yaml`](jobs/integrations/sql-runner-query.yaml) | Runs `show status;` against a MySQL database with the SQL Runner node step, without committing. |
| [Integrations](jobs/integrations/) | [`vmware-vm-create.yaml`](jobs/integrations/vmware-vm-create.yaml) | Creates an Ubuntu 64-bit VM (1 vCPU, 1 GB RAM, 10 GB disk) in a datacenter and datastore given as options, through the VMware plugin, without powering it on. |
| [Integrations](jobs/integrations/) | [`vmware-vm-edit-settings.yaml`](jobs/integrations/vmware-vm-edit-settings.yaml) | Reconfigures a VM (CPU, memory and other settings) with the VMware reconfigure step. |
| [Integrations](jobs/integrations/) | [`vmware-vm-power-off.yaml`](jobs/integrations/vmware-vm-power-off.yaml) | Powers off the VMs that match the node filter. |
| [Integrations](jobs/integrations/) | [`vmware-vm-power-on.yaml`](jobs/integrations/vmware-vm-power-on.yaml) | Powers on the VMs that match the node filter with the VMware power-operations node step. |
| [Integrations](jobs/integrations/) | [`waitfor-ping.yaml`](jobs/integrations/waitfor-ping.yaml) | Lists the working directory, then pings a host from the node until it answers (every 5 s, up to 3 tries) with the WaitFor plugin's ping step. |

### Content library

[`jobs/content-library/`](jobs/content-library/) holds 89 JSON jobs from a Runbook Automation (Rundeck Enterprise) content library, kept in their original job groups: cloud operations (AWS, Azure, EKS/AKS), PagerDuty and ServiceNow integrations, Confluence, reusable functions, Runner management, Rundeck administration and monitoring, and GenAI jobs that use Claude on AWS Bedrock to document jobs. Its [README](jobs/content-library/README.md) lists every job by group.

| Group | Jobs |
|---|---|
| [`atlassian/`](jobs/content-library/atlassian/) | 2 |
| [`aws/`](jobs/content-library/aws/) | 11 |
| [`azure/`](jobs/content-library/azure/) | 3 |
| [`database/`](jobs/content-library/database/) | 1 |
| [`examples/`](jobs/content-library/examples/) | 2 |
| [`functions/`](jobs/content-library/functions/) | 9 |
| [`genai/`](jobs/content-library/genai/) | 9 |
| [`github/`](jobs/content-library/github/) | 1 |
| [`pagerduty/`](jobs/content-library/pagerduty/) | 17 |
| [`runbook-automation/`](jobs/content-library/runbook-automation/) | 22 |
| [`runner/`](jobs/content-library/runner/) | 6 |
| [`servicenow/`](jobs/content-library/servicenow/) | 3 |
| [`use-case/`](jobs/content-library/use-case/) | 2 |
| [`windows/`](jobs/content-library/windows/) | 1 |

## Importing a job

From the UI: **Jobs → Upload Definition**, pick the file and the format (XML, YAML or JSON).

With the [`rd` CLI](https://docs.rundeck.com/docs/rd-cli/):

```bash
rd jobs load -p <project> -F xml -f jobs/basics/hello-world.xml
```

Before importing:

- Replace `CHANGE_ME_API_TOKEN` with a real token, or better, store it in **Key Storage** and reference it from a secure option.
- Review the sample hosts (`node01.rundeck.local`, `dbhost`, `db.example.local`, `localhost:4440`) and adapt them to your environment.
- Jobs keep their original UUIDs, so importing overwrites any existing job with the same UUID. Use `dupeOption=create` or `uuidOption=remove` for a fresh copy, but note that `variable-demo` and `conditional-cron-updater` reference another job by UUID.
- The jobs in `rundeck-admin/` change ACLs, projects and `realm.properties`. Use them only in a test environment.

## Sources and attribution

| Source | Author | Commit | License |
|---|---|---|---|
| [khudgins/rundeckplayground](https://github.com/khudgins/rundeckplayground) | Keith Hudgins | `6444dcb` | None declared |
| [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts) | g3nsvrv | `1cd8ffd` | GPL-3.0 |
| Own labs: local Rundeck instances and Vagrant VMs (2019–2022) | Elio Espinel | — | GPL-3.0 |
| Runbook Automation content library (`jobs/content-library/`) | Elio Espinel and former colleagues | — | GPL-3.0 |

Each category README links to the exact upstream file. Changes from the originals (renames, sanitized values, skipped files) are listed in [NOTICE.md](NOTICE.md).

## License

This repository is distributed under the [GNU General Public License v3.0](LICENSE) (GPL-3.0). This covers the documentation, the catalog and the files derived from **Rundeck-Scripts**, which was already GPL-3.0.

The Oracle Database Dockerfile and helper scripts in `rundeck-infra/docker/rundeck-oracle/oracle/` come from [oracle/docker-images](https://github.com/oracle/docker-images) and keep their original **UPL 1.0** license header.

Files from **rundeckplayground** have no license in their source repository, so their author retains all rights. They are included for reference and documentation purposes, with attribution.
