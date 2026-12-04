# Rundeck administration

Managing Rundeck itself through its API/CLI: ACLs, projects, users, backups and bulk actions.

| File | Rundeck job name | Source |
|---|---|---|
| [`acl-perf-create-global-original.xml`](acl-perf-create-global-original.xml) | create_projects_and_assign_acl_globally_original | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ACL_PERFORMANCE_TESTS/create_projects_and_assign_acl_globally_original.xml) |
| [`acl-perf-create-global-simplified.xml`](acl-perf-create-global-simplified.xml) | create_projects_and_assign_acl_globally_simplified | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ACL_PERFORMANCE_TESTS/create_projects_and_assign_acl_globally_simplified.xml) |
| [`acl-perf-create-on-project.xml`](acl-perf-create-on-project.xml) | create_projects_and_assign_acl_on_project | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ACL_PERFORMANCE_TESTS/create_projects_and_assign_acl_on_project.xml) |
| [`acl-perf-destroy-everything.xml`](acl-perf-destroy-everything.xml) | destroy_everything | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ACL_PERFORMANCE_TESTS/destroy_everything.xml) |
| [`download-acl-policies.xml`](download-acl-policies.xml) | DownloadACLpolicies | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/Backup/DownloadACLpolicies.xml) |
| [`remove-all-jobs-from-a-project.xml`](remove-all-jobs-from-a-project.xml) | RemoveAllJobsFromAProject | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/BulkActions/RemoveAllJobsFromAProject.xml) |
| [`acl-migrate-between-servers.yaml`](acl-migrate-between-servers.yaml) | Migrate system ACLs to another server | Own lab |
| [`executions-report-sql.yaml`](executions-report-sql.yaml) | Executions report (SQL) | Own lab |
| [`generate-test-nodes.yaml`](generate-test-nodes.yaml) | Generate test nodes | Own lab |
| [`job-history-report.yaml`](job-history-report.yaml) | Job history report | Own lab |
| [`keystorage-export.yaml`](keystorage-export.yaml) | Key Storage export | Own lab |
| [`keystorage-import.yaml`](keystorage-import.yaml) | Key Storage import | Own lab |
| [`keystorage-migrate.yaml`](keystorage-migrate.yaml) | Key Storage migrate to another server | Own lab |
| [`project-migrate-between-servers.yaml`](project-migrate-between-servers.yaml) | Migrate selected projects to another server | Own lab |
| [`purge-old-executions.yaml`](purge-old-executions.yaml) | Purge old executions | Own lab |
| [`refresh-node-sources.yaml`](refresh-node-sources.yaml) | Refresh node sources | Own lab |

## `acl-perf-create-global-original.xml`

ACL performance test: creates N projects `project-<i>` via the API, imports a sample job into each, uploads a full system ACL per project (nodes, jobs, project and Key Storage) and appends users `user<i>` to `/etc/rundeck/realm.properties` after backing it up. "Original" variant: every rule is repeated per project.

> **Note:** Modifies `realm.properties` on the target node. Lab use only; clean up with `acl-perf-destroy-everything.xml`.

## `acl-perf-create-global-simplified.xml`

Same as the original variant, but the shared rules (nodes, jobs, shared keys) go into a single `global.aclpolicy` with `group: [.*]`. Per project it only uploads project read access and its key path.

## `acl-perf-create-on-project.xml`

Variant that loads node and job rules as project ACLs (`/project/<p>/acl`), project read and key access as a per-project system ACL, and the shared keys in a global `keys.aclpolicy`.

## `acl-perf-destroy-everything.xml`

Cleanup for the ACL tests: deletes all system ACLs, removes the `project-*` projects and restores `realm.properties` from the backup.

> **Note:** ⚠️ Destructive: deletes **all** system ACLs, not only the ones created by the tests.

## `download-acl-policies.xml`

Backup: lists the system ACLs via the API and downloads each one as YAML into `$HOME/ACL` on the Rundeck server.

> **Note:** Requires `jq` and an API token allowed to read ACLs.

## `remove-all-jobs-from-a-project.xml`

Despite the name, it does not delete jobs: using the `rd` CLI it disables the project's jobs whose name contains the word given in option `contains`, and kills their running executions.

> **Note:** Hardcodes `admin/admin` and the path `/home/rundeck/rd-1.1.7`. The `while [ -n $(...) ]` loop does not quote the substitution, so it can loop forever once no executions are left.

## `acl-migrate-between-servers.yaml`

Downloads every system ACL policy from a source Rundeck server (API v24) into a temporary folder and uploads each one to a target server (API v40), then removes the folder. Written for 3.0.x → 3.4.x upgrades.

> **Note:** Needs `jq` and API tokens for both servers (read from Key Storage). Fails if the temporary folder already exists.

## `executions-report-sql.yaml`

Queries the Rundeck database directly with SQL Runner and renders a Markdown table of executions (project, job, status, who killed it, start/end, user, arguments, ID) filtered by project, status and a date range.

> **Note:** Requires the SQL Runner plugin and read access to the Rundeck database (MySQL schema of Rundeck 3.3). Password from Key Storage.

## `generate-test-nodes.yaml`

Python script that writes a YAML resource file with `node_num` × 3 fake Windows nodes tagged `<project>_test`, `<project>_dev` and `<project>_env`, to load-test node filters and the node list.

> **Note:** Written for Python 2 (`print count`); with Python 3 change it to `print(count)`. Point a File resource model source at the generated file.

## `job-history-report.yaml`

Builds a Markdown table of the project's job executions that match a status (default `succeeded`) in a time window (default `15d`), with links to each execution and the first characters of its log. Uses the `rd` CLI and renders the table in the execution output.

> **Note:** Requires the `rd` CLI on the Rundeck server. Credentials are `admin`/`admin` in the script; replace them with `RD_TOKEN` for real use.

## `keystorage-export.yaml`

Exports every password under a Key Storage path to a local file (`path:value` per line, mode 600), for migrations between Rundeck servers.

> **Note:** Uses the Rundeck API (`@job.serverUrl@api/36`) and needs `jq`. It works by importing a temporary helper job with a secure option bound to each Key Storage path (the only way to read a password value), running it and deleting it afterwards. Passwords only; private/public keys are skipped. The export file holds the secrets in clear text: protect it and delete it after the migration.

## `keystorage-import.yaml`

Reads the file written by Key Storage export and creates each password in this server's Key Storage through the API.

> **Note:** Needs an API token with Key Storage write access.

## `keystorage-migrate.yaml`

Copies every password under a Key Storage path straight to another Rundeck server through both APIs, without writing the secrets to disk.

> **Note:** Uses the Rundeck API (`@job.serverUrl@api/36`) and needs `jq`. It works by importing a temporary helper job with a secure option bound to each Key Storage path (the only way to read a password value), running it and deleting it afterwards. Passwords only; private/public keys are skipped. Needs API tokens for the source and destination servers.

## `project-migrate-between-servers.yaml`

Exports the selected projects from a source Rundeck server (API v24) without executions (jobs, configs, readmes, ACLs, SCM) and imports each one into a target server (API v40), creating the project first and keeping job UUIDs. Written for 2.x/3.0.x → 3.4.x upgrades.

> **Note:** API tokens for both servers come from Key Storage. Fails if the temporary folder already exists; if a project fails, the job stops before the cleanup step so the archives stay in the folder for inspection.

## `purge-old-executions.yaml`

Scheduled on day 21 of each month at 21:00: deletes executions older than 18 months with the Delete Executions step (keeping job and ad-hoc filters off).

> **Note:** Enterprise step. Adjust `older` to your retention policy.

## `refresh-node-sources.yaml`

Forces the project's node sources (for example the AWS EC2 resource model) to refresh, waiting up to 60 s.

> **Note:** Requires the Source Refresh plugin.
