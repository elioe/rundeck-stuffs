# rundeck-stuffs

A curated collection of [Rundeck](https://www.rundeck.com/) resources: job definitions, ready-to-run Docker and Kubernetes environments, and scripts for the Rundeck API. Everything is organized by topic and documented, so you can see what each file does, what it needs, and what to watch out for before using it.

The initial content comes from two public repositories (see [Sources and attribution](#sources-and-attribution)). It was copied rather than forked, files were renamed to be readable, every job's `<description>` field was filled in, and tokens and other sensitive data were replaced with placeholders.

## Layout

```
jobs/               Rundeck job definitions, by category
rundeck-infra/      Docker Compose and Kubernetes environments to run Rundeck
scripts/            Standalone scripts for the Rundeck API and related tooling
catalog.json        Machine-readable index of jobs/ (file, job name, description, source)
```

| Folder | Contents |
|---|---|
| [`jobs/`](jobs/) | Job definitions (XML/YAML) you can import into a Rundeck project. |
| [`rundeck-infra/`](rundeck-infra/) | Ready-to-run environments: single node, cluster with load balancer and S3 log storage, Oracle backend, HTTPS, Enterprise Runner, SSH bastion HA, Vault, test nodes, and Kubernetes and OpenShift manifests. |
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
├── integrations/   Integrations
```

## Job index

| Category | File | Description |
|---|---|---|
| [Basics](jobs/basics/) | [`hello-world.xml`](jobs/basics/hello-world.xml) | Runs `echo "Hello, world!"` on the selected nodes. |
| [Basics](jobs/basics/) | [`export-example.xml`](jobs/basics/export-example.xml) | Single-step job (`echo`) used as a sample of exporting job definitions. |
| [Basics](jobs/basics/) | [`get-hostname.xml`](jobs/basics/get-hostname.xml) | Runs `hostname -a` (host aliases) on node `dbhost`. |
| [Basics](jobs/basics/) | [`report-external-ip.xml`](jobs/basics/report-external-ip.xml) | Lists the working directory (`ls -la`). |
| [Data passing](jobs/data-passing/) | [`capture-external-ip.xml`](jobs/data-passing/capture-external-ip.xml) | Gets the public IPv4 with `curl ifconfig.co`, captures it as `data.MYIPV4` (key-value-data log filter), reuses it in an inline script (`@data.MYIPV4@`) with a progress badge, and ends with an `echo`. |
| [Data passing](jobs/data-passing/) | [`variable-demo.xml`](jobs/data-passing/variable-demo.xml) | Parent job: captures the node hostname as data, uses it in a script, exports it (`export.hostname`), passes it to the child job VariableDemoChild as `-hostname`, then prints `export.newvar`, the value returned by the child. |
| [Data passing](jobs/data-passing/) | [`variable-demo-child.xml`](jobs/data-passing/variable-demo-child.xml) | Child job of VariableDemo: prints the `hostname` option, generates `data.newvar=foo` with the `RUNDECK:DATA:` pattern and exports it as `export.newvar` for the parent job. |
| [Integrations](jobs/integrations/) | [`ansible-sample.xml`](jobs/integrations/ansible-sample.xml) | Runs playbook `sample.yaml` from `/var/lib/rundeck/ansible` with the Ansible workflow step, without `become` and without limiting to the job's nodes. |
| [Integrations](jobs/integrations/) | [`db-select.xml`](jobs/integrations/db-select.xml) | Runs `select * from jimmy;` against MariaDB database `testing` with the SQL Runner plugin. |
| [Integrations](jobs/integrations/) | [`safe-database-restart.xml`](jobs/integrations/safe-database-restart.xml) | MariaDB remediation runbook with PagerDuty: checks the service, fetches the incident and adds notes, restarts only if the service is not `active`, waits for port 3306, validates with a SQL query and resolves the incident. |
| [Integrations](jobs/integrations/) | [`kubernetes-pi-job.xml`](jobs/integrations/kubernetes-pi-job.xml) | Creates a Kubernetes Job (`batch/v1`, `perl` image) in namespace `rundeck` that computes π to 2000 digits, waits for it to finish while streaming its log, then deletes it. |
| [Basics](jobs/basics/) | [`example-job.xml`](jobs/basics/example-job.xml) | Minimal job that runs `echo hi`. |
| [Basics](jobs/basics/) | [`job1-hostname.xml`](jobs/basics/job1-hostname.xml) | Runs `hostname`. |
| [Basics](jobs/basics/) | [`job2-hostname.xml`](jobs/basics/job2-hostname.xml) | Runs `hostname`. |
| [HTTP & API](jobs/http-api/) | [`http-request-node-step.xml`](jobs/http-api/http-request-node-step.xml) | Chains HTTP calls: stores `originUrl` as data with a node script, GETs `/json` (httpbin), maps `.slideshow` into variables with json-mapper and POSTs to `targetUrl/post` with a body built from them. |
| [HTTP & API](jobs/http-api/) | [`http-request-workflow-step.xml`](jobs/http-api/http-request-workflow-step.xml) | Same as HttpRequest_NodeStep, but captures `originUrl` with a local script (workflow step), so the data is referenced without a node suffix. |
| [HTTP & API](jobs/http-api/) | [`json-to-csv.xml`](jobs/http-api/json-to-csv.xml) | GETs `httpbin.org/json`, converts `.slideshow` to CSV with json-mapper (`@csv`) and writes the header and row to `$HOME/output.csv` with CRLF line endings. |
| [HTTP & API](jobs/http-api/) | [`user-password-login.xml`](jobs/http-api/user-password-login.xml) | Tests Rundeck username/password login by POSTing to `/j_security_check` (sample credentials `user1`/`user`). |
| [HTTP & API](jobs/http-api/) | [`run-job-via-api.xml`](jobs/http-api/run-job-via-api.xml) | Triggers another job (option `jobUUID`) with `POST /api/<v>/job/<id>/run` using the HTTP Request plugin and an API token. |
| [HTTP & API](jobs/http-api/) | [`remote-multivalue-option.xml`](jobs/http-api/remote-multivalue-option.xml) | Shows a multi-valued option with remote values (`valuesUrl`), enforced values and a `,` delimiter. |
| [Rundeck administration](jobs/rundeck-admin/) | [`acl-perf-create-global-original.xml`](jobs/rundeck-admin/acl-perf-create-global-original.xml) | ACL performance test: creates N projects `project-<i>` via the API, imports a sample job into each, uploads a full system ACL per project (nodes, jobs, project and Key Storage) and appends users `user<i>` to `/etc/rundeck/realm.properties` after backing it up. |
| [Rundeck administration](jobs/rundeck-admin/) | [`acl-perf-create-global-simplified.xml`](jobs/rundeck-admin/acl-perf-create-global-simplified.xml) | Same as the original variant, but the shared rules (nodes, jobs, shared keys) go into a single `global.aclpolicy` with `group: [.*]`. |
| [Rundeck administration](jobs/rundeck-admin/) | [`acl-perf-create-on-project.xml`](jobs/rundeck-admin/acl-perf-create-on-project.xml) | Variant that loads node and job rules as project ACLs (`/project/<p>/acl`), project read and key access as a per-project system ACL, and the shared keys in a global `keys.aclpolicy`. |
| [Rundeck administration](jobs/rundeck-admin/) | [`acl-perf-destroy-everything.xml`](jobs/rundeck-admin/acl-perf-destroy-everything.xml) | Cleanup for the ACL tests: deletes all system ACLs, removes the `project-*` projects and restores `realm.properties` from the backup. |
| [Rundeck administration](jobs/rundeck-admin/) | [`download-acl-policies.xml`](jobs/rundeck-admin/download-acl-policies.xml) | Backup: lists the system ACLs via the API and downloads each one as YAML into `$HOME/ACL` on the Rundeck server. |
| [Rundeck administration](jobs/rundeck-admin/) | [`remove-all-jobs-from-a-project.xml`](jobs/rundeck-admin/remove-all-jobs-from-a-project.xml) | Despite the name, it does not delete jobs: using the `rd` CLI it disables the project's jobs whose name contains the word given in option `contains`, and kills their running executions. |
| [Scheduling](jobs/scheduling/) | [`conditional-cron-updater.xml`](jobs/scheduling/conditional-cron-updater.xml) | Runs on day 1 of each month at 00:00, downloads MainJob's definition via the API and rewrites its schedule: if day 1 is a Sunday, it moves it to day 8; otherwise to the first Sunday (`1#1`). |
| [Scheduling](jobs/scheduling/) | [`conditional-cron-main-job.xml`](jobs/scheduling/conditional-cron-main-job.xml) | Target job whose schedule is rewritten by `conditional-cron-updater`. |
| [Multi-site orchestration](jobs/orchestration/) | [`site-execution-main.xml`](jobs/orchestration/site-execution-main.xml) | Multi-site execution: based on option `region` (us/uk/cn) it picks the remote Rundeck server (node01/02/03), triggers the chosen job there via the API filtering nodes by the region tag, waits for the result (`result-executions`) and shows its output. |
| [Multi-site orchestration](jobs/orchestration/) | [`site-execution-job1.xml`](jobs/orchestration/site-execution-job1.xml) | Sample target job (`echo JOB1`) that allows multiple executions and runs on all nodes. |
| [Multi-site orchestration](jobs/orchestration/) | [`site-execution-job2.xml`](jobs/orchestration/site-execution-job2.xml) | Sample target job (`echo JOB2`), same as site-execution-job1. |
| [Multi-site orchestration](jobs/orchestration/) | [`site-execution-globals.xml`](jobs/orchestration/site-execution-globals.xml) | Filters nodes by tag with the global variable `${globals.site}` and prints it. |
| [Error handling](jobs/error-handling/) | [`error-handler-keepgoing-true.xml`](jobs/error-handling/error-handler-keepgoing-true.xml) | With `keepgoing=true`: step 1 fails (`exit 1`), the error handler runs and the workflow continues to step 2. |
| [Error handling](jobs/error-handling/) | [`error-handler-keepgoing-false.xml`](jobs/error-handling/error-handler-keepgoing-false.xml) | Same job with `keepgoing=false`: after step 1 fails and the handler runs, the job stops and step 2 never runs. |
| [Error handling](jobs/error-handling/) | [`capture-error-log-and-fail.xml`](jobs/error-handling/capture-error-log-and-fail.xml) | Detects the string `ERROR` in a script's output, exports it as `export.ERROR` and, with the ruleset strategy, forces the job to fail (flow-control). |

## Importing a job

From the UI: **Jobs → Upload Definition**, pick the file and the format (XML or YAML).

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

Each category README links to the exact upstream file. Changes from the originals (renames, sanitized values, skipped files) are listed in [NOTICE.md](NOTICE.md).

## License

This repository is distributed under the [GNU General Public License v3.0](LICENSE) (GPL-3.0). This covers the documentation, the catalog and the files derived from **Rundeck-Scripts**, which was already GPL-3.0.

The Oracle Database Dockerfile and helper scripts in `rundeck-infra/docker/rundeck-oracle/oracle/` come from [oracle/docker-images](https://github.com/oracle/docker-images) and keep their original **UPL 1.0** license header.

Files from **rundeckplayground** have no license in their source repository, so their author retains all rights. They are included for reference and documentation purposes, with attribution.
