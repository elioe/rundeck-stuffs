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

ACL performance test: creates N projects with a sample job, a full system ACL per project and one user per project.

> **Note:** Modifies `realm.properties` on the target node. Lab use only; clean up with `acl-perf-destroy-everything.xml`.

## `acl-perf-create-global-simplified.xml`

ACL performance test variant: shared rules in one global ACL with `group: [.*]`, and only project access per project.

## `acl-perf-create-on-project.xml`

ACL performance test variant: node and job rules as project ACLs, plus a small system ACL per project.

## `acl-perf-destroy-everything.xml`

Cleanup for the ACL performance tests: deletes all system ACLs and project-* projects and restores realm.properties.

> **Note:** ⚠️ Destructive: deletes **all** system ACLs, not only the ones created by the tests.

## `download-acl-policies.xml`

Backs up every system ACL policy as YAML into `$HOME/ACL` on the Rundeck server.

> **Note:** Requires `jq` and an API token allowed to read ACLs.

## `remove-all-jobs-from-a-project.xml`

Disables the jobs of a project whose names contain a word and kills their running executions (it does not delete them).

> **Note:** Hardcodes `admin/admin` and the path `/home/rundeck/rd-1.1.7`. The `while [ -n $(...) ]` loop does not quote the substitution, so it can loop forever once no executions are left.

## `acl-migrate-between-servers.yaml`

Copies every system ACL policy from a source Rundeck server to a target server through both APIs.

> **Note:** Needs `jq` and API tokens for both servers (read from Key Storage). Fails if the temporary folder already exists.

## `executions-report-sql.yaml`

Queries the Rundeck database with SQL Runner and renders a Markdown table of executions by project, status and date range.

> **Note:** Requires the SQL Runner plugin and read access to the Rundeck database (MySQL schema of Rundeck 3.3). Password from Key Storage.

## `generate-test-nodes.yaml`

Writes a YAML resource file with fake Windows nodes for the current project, to load-test node filters and the node list.

> **Note:** Written for Python 2 (`print count`); with Python 3 change it to `print(count)`. Point a File resource model source at the generated file.

## `job-history-report.yaml`

Builds a Markdown table of the project's job executions by status and age, with links and the start of each log.

> **Note:** Requires the `rd` CLI on the Rundeck server. Credentials are `admin`/`admin` in the script; replace them with `RD_TOKEN` for real use.

## `keystorage-export.yaml`

Exports every password under a Key Storage path to a local file (`path:value`, mode 600) for migrations.

> **Note:** Uses the Rundeck API (`@job.serverUrl@api/36`) and needs `jq`. It works by importing a temporary helper job with a secure option bound to each Key Storage path (the only way to read a password value), running it and deleting it afterwards. Passwords only; private/public keys are skipped. The export file holds the secrets in clear text: protect it and delete it after the migration.

## `keystorage-import.yaml`

Reads the Key Storage export file and creates each password on this server through the API.

> **Note:** Needs an API token with Key Storage write access.

## `keystorage-migrate.yaml`

Copies every password under a Key Storage path directly to another Rundeck server, without writing secrets to disk.

> **Note:** Uses the Rundeck API (`@job.serverUrl@api/36`) and needs `jq`. It works by importing a temporary helper job with a secure option bound to each Key Storage path (the only way to read a password value), running it and deleting it afterwards. Passwords only; private/public keys are skipped. Needs API tokens for the source and destination servers.

## `project-migrate-between-servers.yaml`

Migrates selected projects (without executions) from a source Rundeck server to a target server, keeping job UUIDs.

> **Note:** API tokens for both servers come from Key Storage. Fails if the temporary folder already exists; if a project fails, the job stops before the cleanup step so the archives stay in the folder for inspection.

## `purge-old-executions.yaml`

On day 21 of each month at 21:00, deletes job executions older than 18 months.

> **Note:** Enterprise step. Adjust `older` to your retention policy.

## `refresh-node-sources.yaml`

Forces the project's node sources (for example the AWS EC2 model) to refresh, waiting up to 60 seconds.

> **Note:** Requires the Source Refresh plugin.
