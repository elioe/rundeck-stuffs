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
