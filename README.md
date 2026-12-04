# rundeck-stuffs

A curated collection of [Rundeck](https://www.rundeck.com/) resources: job definitions, ready-to-run Docker and Kubernetes environments, and scripts for the Rundeck API. Everything is organized by topic and documented, so you can see what each file does, what it needs, and what to watch out for before using it.

Part of the content comes from two public repositories and the rest from the owner's own Rundeck labs (see [Sources and attribution](#sources-and-attribution)). Third-party files were copied rather than forked, files were renamed to be readable, every job carries full documentation in its description (summary, prerequisites, options, endpoints, steps and technical details, written with the prompt in [`jobs/content-library/genai/prompts/job-documentation-v2.md`](jobs/content-library/genai/prompts/job-documentation-v2.md)), and tokens, credentials and customer references were replaced with placeholders.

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
| [Basics](jobs/basics/) | [`example-job.xml`](jobs/basics/example-job.xml) | Minimal job that runs `echo hi` on the selected nodes. |
| [Basics](jobs/basics/) | [`export-example.xml`](jobs/basics/export-example.xml) | Single-step job that echoes a message, used as a sample job definition export. |
| [Basics](jobs/basics/) | [`get-hostname.xml`](jobs/basics/get-hostname.xml) | Runs `hostname -a` on the node named dbhost to list its host aliases. |
| [Basics](jobs/basics/) | [`hello-world.xml`](jobs/basics/hello-world.xml) | Prints "Hello, world!" on the selected nodes as a minimal execution smoke test. |
| [Basics](jobs/basics/) | [`job1-hostname.xml`](jobs/basics/job1-hostname.xml) | Runs `hostname`; a filler job (twin of Job2) for import and job-reference tests. |
| [Basics](jobs/basics/) | [`job2-hostname.xml`](jobs/basics/job2-hostname.xml) | Runs `hostname`; a filler job (twin of Job1) for import and job-reference tests. |
| [Basics](jobs/basics/) | [`report-external-ip.xml`](jobs/basics/report-external-ip.xml) | Lists the working directory with `ls -la`; the external-IP report its name promises is not implemented. |
| [Basics](jobs/basics/) | [`log-output-stress.yaml`](jobs/basics/log-output-stress.yaml) | Prints `netstat -alv` in an endless loop to stress log streaming, log storage and log filters. |
| [Basics](jobs/basics/) | [`long-running-counter.yaml`](jobs/basics/long-running-counter.yaml) | Counts from 1 to 180, one number per second, to test kills, timeouts and live log streaming. |
| [Basics](jobs/basics/) | [`markdown-download-link.yaml`](jobs/basics/markdown-download-link.yaml) | Creates a file and prints a download link that the render-datatype filter turns into a clickable link. |
| [Basics](jobs/basics/) | [`windows-powershell-inline.yaml`](jobs/basics/windows-powershell-inline.yaml) | Runs a command and an inline PowerShell script on Windows nodes through the WinRM node executor. |
| [Data passing](jobs/data-passing/) | [`capture-external-ip.xml`](jobs/data-passing/capture-external-ip.xml) | Gets the node's public IPv4 from ifconfig.co, captures it as job data and reuses it in a later script step. |
| [Data passing](jobs/data-passing/) | [`variable-demo-child.xml`](jobs/data-passing/variable-demo-child.xml) | Child of VariableDemo: prints the hostname it receives, generates `data.newvar` and exports it back to the parent. |
| [Data passing](jobs/data-passing/) | [`variable-demo.xml`](jobs/data-passing/variable-demo.xml) | Parent job: captures the node hostname, passes it to VariableDemoChild and prints the value the child exports back. |
| [Data passing](jobs/data-passing/) | [`child-job.yaml`](jobs/data-passing/child-job.yaml) | Child job that prints the `nombre` option it receives from a parent job with imported options. |
| [Data passing](jobs/data-passing/) | [`export-var-in-email-subject.yaml`](jobs/data-passing/export-var-in-email-subject.yaml) | Builds a message from an option, exports it and uses it in the subject of the success email. |
| [Data passing](jobs/data-passing/) | [`file-upload-option.yaml`](jobs/data-passing/file-upload-option.yaml) | Shows every way to read a file-type option: environment variables, `@file.*@` tokens and `${file.*}` references. |
| [Data passing](jobs/data-passing/) | [`grails-url-api-call.yaml`](jobs/data-passing/grails-url-api-call.yaml) | Reads the server URL from rundeck-config.properties and calls the API with a Key Storage token. |
| [Data passing](jobs/data-passing/) | [`job-reference-import-options.yaml`](jobs/data-passing/job-reference-import-options.yaml) | Prints an option and calls child-job as a node step with imported options, so the child gets the same value. |
| [Data passing](jobs/data-passing/) | [`key-value-capture-disk-usage.yaml`](jobs/data-passing/key-value-capture-disk-usage.yaml) | Runs `df -h` and captures the line of one mount point as job data with a key-value log filter. |
| [Data passing](jobs/data-passing/) | [`key-value-capture-listening-port.yaml`](jobs/data-passing/key-value-capture-listening-port.yaml) | Checks whether port 9000 is listening and captures the netstat line as job data. |
| [HTTP & API](jobs/http-api/) | [`http-request-node-step.xml`](jobs/http-api/http-request-node-step.xml) | Chains HTTP calls: captures a URL as node data, GETs JSON, maps fields with json-mapper and POSTs a body built from them. |
| [HTTP & API](jobs/http-api/) | [`http-request-workflow-step.xml`](jobs/http-api/http-request-workflow-step.xml) | Same HTTP chain as HttpRequest_NodeStep, but captures the URL with a local workflow step, so no node suffix is needed. |
| [HTTP & API](jobs/http-api/) | [`json-to-csv.xml`](jobs/http-api/json-to-csv.xml) | GETs JSON from httpbin, converts it to CSV with json-mapper and writes `$HOME/output.csv` with CRLF line endings. |
| [HTTP & API](jobs/http-api/) | [`remote-multivalue-option.xml`](jobs/http-api/remote-multivalue-option.xml) | Shows a multi-valued option whose allowed values come from a remote URL, with enforced values and a comma delimiter. |
| [HTTP & API](jobs/http-api/) | [`run-job-via-api.xml`](jobs/http-api/run-job-via-api.xml) | Triggers another job through the Rundeck API (`POST /job/{id}/run`) with the HTTP Request step and an API token. |
| [HTTP & API](jobs/http-api/) | [`user-password-login.xml`](jobs/http-api/user-password-login.xml) | Tests Rundeck username/password login by POSTing sample credentials to `/j_security_check`. |
| [Rundeck administration](jobs/rundeck-admin/) | [`acl-perf-create-global-original.xml`](jobs/rundeck-admin/acl-perf-create-global-original.xml) | ACL performance test: creates N projects with a sample job, a full system ACL per project and one user per project. |
| [Rundeck administration](jobs/rundeck-admin/) | [`acl-perf-create-global-simplified.xml`](jobs/rundeck-admin/acl-perf-create-global-simplified.xml) | ACL performance test variant: shared rules in one global ACL with `group: [.*]`, and only project access per project. |
| [Rundeck administration](jobs/rundeck-admin/) | [`acl-perf-create-on-project.xml`](jobs/rundeck-admin/acl-perf-create-on-project.xml) | ACL performance test variant: node and job rules as project ACLs, plus a small system ACL per project. |
| [Rundeck administration](jobs/rundeck-admin/) | [`acl-perf-destroy-everything.xml`](jobs/rundeck-admin/acl-perf-destroy-everything.xml) | Cleanup for the ACL performance tests: deletes all system ACLs and project-* projects and restores realm.properties. |
| [Rundeck administration](jobs/rundeck-admin/) | [`download-acl-policies.xml`](jobs/rundeck-admin/download-acl-policies.xml) | Backs up every system ACL policy as YAML into `$HOME/ACL` on the Rundeck server. |
| [Rundeck administration](jobs/rundeck-admin/) | [`remove-all-jobs-from-a-project.xml`](jobs/rundeck-admin/remove-all-jobs-from-a-project.xml) | Disables the jobs of a project whose names contain a word and kills their running executions (it does not delete them). |
| [Rundeck administration](jobs/rundeck-admin/) | [`acl-migrate-between-servers.yaml`](jobs/rundeck-admin/acl-migrate-between-servers.yaml) | Copies every system ACL policy from a source Rundeck server to a target server through both APIs. |
| [Rundeck administration](jobs/rundeck-admin/) | [`executions-report-sql.yaml`](jobs/rundeck-admin/executions-report-sql.yaml) | Queries the Rundeck database with SQL Runner and renders a Markdown table of executions by project, status and date range. |
| [Rundeck administration](jobs/rundeck-admin/) | [`generate-test-nodes.yaml`](jobs/rundeck-admin/generate-test-nodes.yaml) | Writes a YAML resource file with fake Windows nodes for the current project, to load-test node filters and the node list. |
| [Rundeck administration](jobs/rundeck-admin/) | [`job-history-report.yaml`](jobs/rundeck-admin/job-history-report.yaml) | Builds a Markdown table of the project's job executions by status and age, with links and the start of each log. |
| [Rundeck administration](jobs/rundeck-admin/) | [`keystorage-export.yaml`](jobs/rundeck-admin/keystorage-export.yaml) | Exports every password under a Key Storage path to a local file (`path:value`, mode 600) for migrations. |
| [Rundeck administration](jobs/rundeck-admin/) | [`keystorage-import.yaml`](jobs/rundeck-admin/keystorage-import.yaml) | Reads the Key Storage export file and creates each password on this server through the API. |
| [Rundeck administration](jobs/rundeck-admin/) | [`keystorage-migrate.yaml`](jobs/rundeck-admin/keystorage-migrate.yaml) | Copies every password under a Key Storage path directly to another Rundeck server, without writing secrets to disk. |
| [Rundeck administration](jobs/rundeck-admin/) | [`project-migrate-between-servers.yaml`](jobs/rundeck-admin/project-migrate-between-servers.yaml) | Migrates selected projects (without executions) from a source Rundeck server to a target server, keeping job UUIDs. |
| [Rundeck administration](jobs/rundeck-admin/) | [`purge-old-executions.yaml`](jobs/rundeck-admin/purge-old-executions.yaml) | On day 21 of each month at 21:00, deletes job executions older than 18 months. |
| [Rundeck administration](jobs/rundeck-admin/) | [`refresh-node-sources.yaml`](jobs/rundeck-admin/refresh-node-sources.yaml) | Forces the project's node sources (for example the AWS EC2 model) to refresh, waiting up to 60 seconds. |
| [Scheduling](jobs/scheduling/) | [`conditional-cron-main-job.xml`](jobs/scheduling/conditional-cron-main-job.xml) | Target job of the conditional-cron pattern: runs on the first Sunday of the month at 00:30 and prints the date. |
| [Scheduling](jobs/scheduling/) | [`conditional-cron-updater.xml`](jobs/scheduling/conditional-cron-updater.xml) | On day 1 of each month, rewrites MainJob's schedule to the first Sunday, or to day 8 when day 1 is a Sunday. |
| [Scheduling](jobs/scheduling/) | [`every-5-minutes.yaml`](jobs/scheduling/every-5-minutes.yaml) | Prints a test message every 5 minutes on the Linux nodes, as a minimal scheduled job. |
| [Scheduling](jobs/scheduling/) | [`nightly-backup.yaml`](jobs/scheduling/nightly-backup.yaml) | Runs the backup script on every node every night at 00:05, in parallel, with a timeout, retries and a failure email. |
| [Multi-site orchestration](jobs/orchestration/) | [`site-execution-globals.xml`](jobs/orchestration/site-execution-globals.xml) | Targets the nodes of one site through a project global variable used in the node filter. |
| [Multi-site orchestration](jobs/orchestration/) | [`site-execution-job1.xml`](jobs/orchestration/site-execution-job1.xml) | Sample target job for multi-site execution: prints JOB1 on all nodes and allows concurrent runs. |
| [Multi-site orchestration](jobs/orchestration/) | [`site-execution-job2.xml`](jobs/orchestration/site-execution-job2.xml) | Sample target job for multi-site execution: prints JOB2 on all nodes and allows concurrent runs. |
| [Multi-site orchestration](jobs/orchestration/) | [`site-execution-main.xml`](jobs/orchestration/site-execution-main.xml) | Multi-site orchestration: picks the Rundeck server for a region, runs a job there via the API, waits and shows its output. |
| [Multi-site orchestration](jobs/orchestration/) | [`resume-on-retry.yaml`](jobs/orchestration/resume-on-retry.yaml) | Shows the Resume plugin: a retried execution continues from the failed step instead of starting over. |
| [Multi-site orchestration](jobs/orchestration/) | [`retry-failed-nodes.yaml`](jobs/orchestration/retry-failed-nodes.yaml) | Runs on all nodes in parallel and, on retry, targets only the nodes that failed (Retry Failed Nodes plugin). |
| [Multi-site orchestration](jobs/orchestration/) | [`ruleset-branch-on-exported-value.yaml`](jobs/orchestration/ruleset-branch-on-exported-value.yaml) | Ruleset branching: exports an option value and runs step 4 if it equals `ready`, otherwise step 5. |
| [Multi-site orchestration](jobs/orchestration/) | [`ruleset-global-variable.yaml`](jobs/orchestration/ruleset-global-variable.yaml) | Ruleset that runs step 3 only when the project global variable `number` equals 1. |
| [Multi-site orchestration](jobs/orchestration/) | [`ruleset-option-tree.yaml`](jobs/orchestration/ruleset-option-tree.yaml) | Ice-cream example of AND/OR ruleset conditions: two options decide which serve and topping steps run. |
| [Multi-site orchestration](jobs/orchestration/) | [`ruleset-skip-steps-by-option.yaml`](jobs/orchestration/ruleset-skip-steps-by-option.yaml) | Ruleset that skips steps 2–4 when the environment option is QA and runs the rest in order. |
| [Multi-site orchestration](jobs/orchestration/) | [`wait-for-job-target.yaml`](jobs/orchestration/wait-for-job-target.yaml) | Target job for "Wait for job": prints a test message every minute. |
| [Multi-site orchestration](jobs/orchestration/) | [`wait-for-job.yaml`](jobs/orchestration/wait-for-job.yaml) | Waits until job1 has a succeeded execution, checking every 10 s up to 10 times, then continues or halts. |
| [Error handling](jobs/error-handling/) | [`capture-error-log-and-fail.xml`](jobs/error-handling/capture-error-log-and-fail.xml) | Fails the job when a script prints ERROR, even if the script exits 0, using key-value data, export-var and a ruleset. |
| [Error handling](jobs/error-handling/) | [`error-handler-keepgoing-false.xml`](jobs/error-handling/error-handler-keepgoing-false.xml) | Baseline for error handlers with keepgoing=false: step 1 fails, its handler runs and the job stops. |
| [Error handling](jobs/error-handling/) | [`error-handler-keepgoing-true.xml`](jobs/error-handling/error-handler-keepgoing-true.xml) | Error handler with keepgoing=true: step 1 fails, its handler runs and the workflow continues to step 2. |
| [Error handling](jobs/error-handling/) | [`capture-error-string-ruleset.yaml`](jobs/error-handling/capture-error-string-ruleset.yaml) | Captures an ERROR line from a script, exports it and uses a ruleset to fail the job only when an error was found. |
| [Incident response](jobs/incident-response/) | [`pagerduty-alert-notification.yaml`](jobs/incident-response/pagerduty-alert-notification.yaml) | Sends a critical PagerDuty event through a job notification, to simulate a platform incident. |
| [Incident response](jobs/incident-response/) | [`performance-stats.yaml`](jobs/incident-response/performance-stats.yaml) | Collects CPU, memory and network statistics from every node and links the execution on the PagerDuty incident. |
| [Incident response](jobs/incident-response/) | [`restart-platform-services.yaml`](jobs/incident-response/restart-platform-services.yaml) | Repair runbook: notes the start on the PagerDuty incident, restarts Tomcat, checks the service and notes the result. |
| [Incident response](jobs/incident-response/) | [`service-diagnostics.yaml`](jobs/incident-response/service-diagnostics.yaml) | L2 diagnostics runbook: notes the PagerDuty incident, then checks the MySQL, Tomcat and SSH services on their nodes. |
| [Incident response](jobs/incident-response/) | [`service-status.yaml`](jobs/incident-response/service-status.yaml) | Checks the service named in each node's `service` attribute and highlights whether it is running. |
| [Incident response](jobs/incident-response/) | [`tomcat-restart-service.yaml`](jobs/incident-response/tomcat-restart-service.yaml) | Restarts Tomcat by calling Stop_Service and Start_Service, with an optional PagerDuty note. |
| [Incident response](jobs/incident-response/) | [`tomcat-start-service.yaml`](jobs/incident-response/tomcat-start-service.yaml) | Starts the service named in the node's `service` attribute on the Tomcat nodes, in the background. |
| [Incident response](jobs/incident-response/) | [`tomcat-stop-service.yaml`](jobs/incident-response/tomcat-stop-service.yaml) | Stops the service named in the node's `service` attribute on the Tomcat nodes. |
| [File transfer](jobs/file-transfer/) | [`check-remote-file-exists.yaml`](jobs/file-transfer/check-remote-file-exists.yaml) | Checks over SSH whether a file exists on a remote host and exports the result for later steps. |
| [File transfer](jobs/file-transfer/) | [`copy-files-by-pattern.yaml`](jobs/file-transfer/copy-files-by-pattern.yaml) | Copies the files that match a pattern from a source folder to a destination folder on the Linux nodes. |
| [File transfer](jobs/file-transfer/) | [`copy-files-plugin.yaml`](jobs/file-transfer/copy-files-plugin.yaml) | Copies `/var/rundeck/files/*` from the Rundeck server to `/tmp/copied_files/` on the Linux nodes with the Copy File step. |
| [File transfer](jobs/file-transfer/) | [`file-transfer-plugin-ftp.yaml`](jobs/file-transfer/file-transfer-plugin-ftp.yaml) | Transfers a file between two FTP servers with the Enterprise File Transfer step and Key Storage passwords. |
| [File transfer](jobs/file-transfer/) | [`file-transfer-plugin-http.yaml`](jobs/file-transfer/file-transfer-plugin-http.yaml) | Downloads a file over HTTP to a local folder on the node with the Enterprise File Transfer step. |
| [File transfer](jobs/file-transfer/) | [`s3-copy-file.yaml`](jobs/file-transfer/s3-copy-file.yaml) | Copies `/tmp/report.html` from the node to two S3 buckets with the AWS CLI S3 cp step. |
| [File transfer](jobs/file-transfer/) | [`s3-move-file.yaml`](jobs/file-transfer/s3-move-file.yaml) | Moves a local file from the node to an S3 bucket with the AWS CLI S3 mv step. |
| [File transfer](jobs/file-transfer/) | [`smb-get-file.yaml`](jobs/file-transfer/smb-get-file.yaml) | Downloads a file from an SMB share to each node with smbclient, using a Key Storage password. |
| [File transfer](jobs/file-transfer/) | [`smb-transfer-with-md5-check.yaml`](jobs/file-transfer/smb-transfer-with-md5-check.yaml) | Checks a file, verifies its MD5, downloads it from SMB to the Rundeck server and verifies the copy, with ruleset branches. |
| [Security](jobs/security/) | [`mask-passwords-api-call.yaml`](jobs/security/mask-passwords-api-call.yaml) | Calls the Rundeck API with a secure token inside a `set -x` script while the mask-passwords filter hides the token. |
| [Security](jobs/security/) | [`mask-passwords-secure-option.yaml`](jobs/security/mask-passwords-secure-option.yaml) | Echoes a secure Key Storage option; the mask-passwords filter prints [SECURE] instead of the value. |
| [Security](jobs/security/) | [`run-as-user-inline-script.xml`](jobs/security/run-as-user-inline-script.xml) | Runs an inline script on the Rundeck server as another OS user and prints the RD_* environment and effective user. |
| [Security](jobs/security/) | [`run-as-user-local-command-step.xml`](jobs/security/run-as-user-local-command-step.xml) | Runs a command on the Rundeck server as another user, from a workflow step, while the job targets other nodes. |
| [Security](jobs/security/) | [`run-as-user-local-command.xml`](jobs/security/run-as-user-local-command.xml) | Runs `env` and `whoami` on the Rundeck server through a sudo local node executor, so they run as another OS user. |
| [Security](jobs/security/) | [`run-as-user-local-script-step.xml`](jobs/security/run-as-user-local-script-step.xml) | Runs a script on the Rundeck server as another user with the Sudo Local Script workflow step. |
| [Security](jobs/security/) | [`su-secondary-auth.yaml`](jobs/security/su-secondary-auth.yaml) | Logs in over SSH with a password and runs commands through `su - appuser`, answering the su prompt from a secure option. |
| [Networking](jobs/networking/) | [`check-port-from-bastion.yaml`](jobs/networking/check-port-from-bastion.yaml) | From the bastion node, checks with `nc -z` whether a Windows server answers on a given port. |
| [Networking](jobs/networking/) | [`ssh-tunnel-check.yaml`](jobs/networking/ssh-tunnel-check.yaml) | Checks through the SSH control socket that the tunnel opened by "Start SSH tunnel" is still up. |
| [Networking](jobs/networking/) | [`ssh-tunnel-start.yaml`](jobs/networking/ssh-tunnel-start.yaml) | Opens a background SOCKS proxy on 127.0.0.1:1234 through a bastion host, with an SSH control master for reuse. |
| [Networking](jobs/networking/) | [`ssh-tunnel-stop.yaml`](jobs/networking/ssh-tunnel-stop.yaml) | Closes the SSH tunnel opened by "Start SSH tunnel" through its control socket. |
| [Integrations](jobs/integrations/) | [`ansible-sample.xml`](jobs/integrations/ansible-sample.xml) | Runs the playbook `sample.yaml` from `/var/lib/rundeck/ansible` with the Ansible workflow step. |
| [Integrations](jobs/integrations/) | [`db-select.xml`](jobs/integrations/db-select.xml) | Runs a SELECT against a MariaDB/MySQL database with the SQL Runner step and a Key Storage password. |
| [Integrations](jobs/integrations/) | [`kubernetes-pi-job.xml`](jobs/integrations/kubernetes-pi-job.xml) | Creates a Kubernetes Job that computes π to 2000 digits, waits for it while streaming its log, then deletes it. |
| [Integrations](jobs/integrations/) | [`safe-database-restart.xml`](jobs/integrations/safe-database-restart.xml) | MariaDB remediation runbook: checks the service, restarts it only if needed, validates with SQL and resolves the PagerDuty incident. |
| [Integrations](jobs/integrations/) | [`ansible-inline-hello.yaml`](jobs/integrations/ansible-inline-hello.yaml) | Runs an inline Ansible playbook against localhost that prints "Hello RunDeck!", as an Ansible plugin smoke test. |
| [Integrations](jobs/integrations/) | [`ansible-module-ping.yaml`](jobs/integrations/ansible-module-ping.yaml) | Runs the Ansible `ping` module against the job's Linux nodes. |
| [Integrations](jobs/integrations/) | [`ansible-playbook-file.yaml`](jobs/integrations/ansible-playbook-file.yaml) | Runs the playbook `/etc/ansible/playbooks/play-test.yaml` with the Ansible workflow step, without limiting it to the job's nodes. |
| [Integrations](jobs/integrations/) | [`ansible-playbook-inline.yaml`](jobs/integrations/ansible-playbook-inline.yaml) | Runs an inline playbook that pings the `centos` inventory group with the Ansible workflow step. |
| [Integrations](jobs/integrations/) | [`ansible-playbook-node-step.yaml`](jobs/integrations/ansible-playbook-node-step.yaml) | Runs the playbook `/etc/ansible/date.yml` once per Linux node with the Ansible playbook node step. |
| [Integrations](jobs/integrations/) | [`ansible-playbook-password-auth.yaml`](jobs/integrations/ansible-playbook-password-auth.yaml) | Runs a playbook file and an inline ping playbook with Ansible SSH password authentication from Key Storage. |
| [Integrations](jobs/integrations/) | [`email-notification-globals.yaml`](jobs/integrations/email-notification-globals.yaml) | Sends success and failure emails whose subject includes a project global variable and the execution status. |
| [Integrations](jobs/integrations/) | [`email-notification-with-log.yaml`](jobs/integrations/email-notification-with-log.yaml) | Lists a folder on the Linux nodes and emails the result with the execution log attached and inline. |
| [Integrations](jobs/integrations/) | [`jenkins-trigger-and-wait.yaml`](jobs/integrations/jenkins-trigger-and-wait.yaml) | Every day at 04:00, triggers the Jenkins Stage and Deploy jobs of a pipeline and waits for each to succeed. |
| [Integrations](jobs/integrations/) | [`jira-assigned-issue-step.yaml`](jobs/integrations/jira-assigned-issue-step.yaml) | Lists the Jira issues assigned to a user with the Jira "assigned issues" workflow step. |
| [Integrations](jobs/integrations/) | [`jira-check-issue-step.yaml`](jobs/integrations/jira-check-issue-step.yaml) | Checks that the Jira issue OPS-1 exists with the Jira "check issue" workflow step. |
| [Integrations](jobs/integrations/) | [`jira-comment-issue-notification.yaml`](jobs/integrations/jira-comment-issue-notification.yaml) | Comments on Jira issue OPS-1 when the job succeeds, through the Jira comment notification. |
| [Integrations](jobs/integrations/) | [`jira-comment-issue-step.yaml`](jobs/integrations/jira-comment-issue-step.yaml) | Adds a comment with the job ID and name to Jira issue OPS-1, authenticating with a Key Storage token. |
| [Integrations](jobs/integrations/) | [`jira-create-issue-notification.yaml`](jobs/integrations/jira-create-issue-notification.yaml) | Creates a Jira task in project OPS when the job succeeds, through the Jira create-issue notification. |
| [Integrations](jobs/integrations/) | [`jira-create-issue-step.yaml`](jobs/integrations/jira-create-issue-step.yaml) | Creates a Jira task in project OPS with the Jira "create issue" workflow step. |
| [Integrations](jobs/integrations/) | [`jira-get-issue-step.yaml`](jobs/integrations/jira-get-issue-step.yaml) | Gets Jira issue OPS-1 and shows it as JSON with the Jira "get issue" workflow step. |
| [Integrations](jobs/integrations/) | [`jira-update-issue-step.yaml`](jobs/integrations/jira-update-issue-step.yaml) | Transitions Jira issue OPS-1 to "Pending" with a resolution, using the Jira "update issue" workflow step. |
| [Integrations](jobs/integrations/) | [`nixy-steps-showcase.yaml`](jobs/integrations/nixy-steps-showcase.yaml) | Runs one example of each nixy plugin step: retries, file checks and edits, local scripts and wait-for conditions. |
| [Integrations](jobs/integrations/) | [`puppet-apply.yaml`](jobs/integrations/puppet-apply.yaml) | Applies the Puppet manifest `/etc/puppet/manifests/site.pp` on the node with sudo. |
| [Integrations](jobs/integrations/) | [`servicenow-incident-view.yaml`](jobs/integrations/servicenow-incident-view.yaml) | Shows ServiceNow incident INC0010002 with the ServiceNow incident view step. |
| [Integrations](jobs/integrations/) | [`sql-runner-mssql.yaml`](jobs/integrations/sql-runner-mssql.yaml) | Counts the rows of the Rundeck `execution` table in SQL Server with the SQL Runner step. |
| [Integrations](jobs/integrations/) | [`sql-runner-oracle-tls-check.yaml`](jobs/integrations/sql-runner-oracle-tls-check.yaml) | Confirms that an Oracle connection uses TLS (TCPS) by querying the session's network protocol. |
| [Integrations](jobs/integrations/) | [`sql-runner-query.yaml`](jobs/integrations/sql-runner-query.yaml) | Runs `show status;` against a MySQL database with the SQL Runner step, without committing. |
| [Integrations](jobs/integrations/) | [`vmware-vm-create.yaml`](jobs/integrations/vmware-vm-create.yaml) | Creates an Ubuntu VM (1 vCPU, 1 GB RAM, 10 GB disk) on ESXi/vCenter with the VMware plugin, without powering it on. |
| [Integrations](jobs/integrations/) | [`vmware-vm-edit-settings.yaml`](jobs/integrations/vmware-vm-edit-settings.yaml) | Reconfigures the CPU, memory and network of the VM "VM1" with the VMware reconfigure step. |
| [Integrations](jobs/integrations/) | [`vmware-vm-power-off.yaml`](jobs/integrations/vmware-vm-power-off.yaml) | Powers off the VMs that match the node filter (VM1) with the VMware power-operations node step. |
| [Integrations](jobs/integrations/) | [`vmware-vm-power-on.yaml`](jobs/integrations/vmware-vm-power-on.yaml) | Powers on the VMs that match the node filter (VM2) with the VMware power-operations node step. |
| [Integrations](jobs/integrations/) | [`waitfor-ping.yaml`](jobs/integrations/waitfor-ping.yaml) | Lists the working directory, then pings a host from each node until it answers, with the nixy wait-for-ping step. |

### Content library

[`jobs/content-library/`](jobs/content-library/) holds 90 JSON jobs from a Runbook Automation (Rundeck Enterprise) content library, kept in their original job groups: cloud operations (AWS, Azure, EKS/AKS), PagerDuty and ServiceNow integrations, Confluence, reusable functions, Runner management, Rundeck administration and monitoring, and GenAI jobs that use Claude on AWS Bedrock to document jobs. Its [README](jobs/content-library/README.md) lists every job by group.

| Group | Jobs |
|---|---|
| [`atlassian/`](jobs/content-library/atlassian/) | 2 |
| [`aws/`](jobs/content-library/aws/) | 11 |
| [`azure/`](jobs/content-library/azure/) | 3 |
| [`database/`](jobs/content-library/database/) | 1 |
| [`examples/`](jobs/content-library/examples/) | 2 |
| [`functions/`](jobs/content-library/functions/) | 9 |
| [`genai/`](jobs/content-library/genai/) | 10 |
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
