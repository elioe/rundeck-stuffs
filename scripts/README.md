# scripts

Standalone scripts for Rundeck administration and lab work: API clients, bulk/load-test helpers, host operations and supporting tooling (VMware, Active Directory).

| Folder | Contents |
|---|---|
| [`rundeck-api/token-auth/`](rundeck-api/token-auth/) | Rundeck API: token authentication: `export-projects-yaml.sh`, `export-tokens.sh`, `get-key-storage.sh`, `get-last-execution.sh`, `import-projects-zip.sh`; own: `get-job-definition.sh`, `export-projects-zip.sh`, `scm-import-all.sh`, `bulk-update-node-filter.sh` |
| [`rundeck-api/session-auth/`](rundeck-api/session-auth/) | Rundeck API: username/password session: `check-job-definition-attributes.sh`, `create-runner.sh`, `disable-scm.sh`, `export-projects-yaml.sh`, `export-projects-zip.sh`, `get-last-failed-n-time.sh`, `get-server-metrics.sh`, `get-tokens.sh`, `get-user-classes.sh`, `remove-user-classes.sh`, `test-endpoints.sh`, `username-login.sh` |
| [`rundeck-api/jobs-and-executions/`](rundeck-api/jobs-and-executions/) | Rundeck API: jobs and executions: `execute-first-sunday-except-day-1.sh`, `get-execution-details.sh`, `get-successful-nodes.sh`, `print-forecast.sh`, `run-job.sh` |
| [`bulk/import-acls/`](bulk/import-acls/) | Bulk: ACL import: `import-acl.sh` |
| [`bulk/import-projects/`](bulk/import-projects/) | Bulk: project and job import: `importProjects.sh`, `removeProjects.sh`, `JobXXXX.yaml` |
| [`bulk/load-test/`](bulk/load-test/) | Bulk: load test (own): `create-acls.sh`, `create-projects.sh`, `delete-projects.sh`, `delete-all-acls.sh` |
| [`server-ops/`](server-ops/) | Server operations: `balancer.sh`, `rundeckd-aws`, `add-realm-users.sh`, `web-server-nodes.py` |
| [`rundeck-cli/`](rundeck-cli/) | Rundeck CLI (own): `export-projects.sh`, `set-project-schedules.sh` |
| [`nodes/`](nodes/) | Node resource models (own): `generate-resource-yaml.py` |
| [`solaris/`](solaris/) | Legacy Solaris administration (own): `info-pre-post.sh`, `harden-solaris.sh`, `collect-crontabs.sh` |
| [`vmware/`](vmware/) | VMware vCenter: `vcenter-api-test.sh`, `BulkCreateVMsvCenter.ps1` |
| [`active-directory/`](active-directory/) | Active Directory: `BulkCreateUsersAndGroups.ps1` |

## Conventions

- **One folder per topic.** API scripts go under `rundeck-api/`, grouped by how they authenticate; anything else gets a topic folder (`server-ops/`, `vmware/`, …).
- **Configuration at the top.** Scripts either prompt for server and credentials or read them from variables at the top of the file (`rundeckServer`, `rundeckApiToken`, `rundeckUser`, `rundeckPass`). Never commit real values; use `localhost:4440`, `admin/admin` or `CHANGE_ME_*` placeholders.
- **Every folder has a README** with a table of its files: what each script does, how to run it, and anything to watch out for.
- **Dependencies:** most Bash scripts need `curl`; many also use `jq`.
