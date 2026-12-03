# Integrations

Jobs that rely on external plugins: Ansible, Kubernetes, SQL Runner, PagerDuty.

| File | Rundeck job name | Source |
|---|---|---|
| [`ansible-sample.xml`](ansible-sample.xml) | Ansible Sample | [khudgins/rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/3561f1f2-d267-4015-b89b-dcb0a3196478.xml) |
| [`db-select.xml`](db-select.xml) | dbselect | [khudgins/rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/aa6c96c6-509b-46fd-958a-4dab7f761907.xml) |
| [`safe-database-restart.xml`](safe-database-restart.xml) | safeDatabaseRestart | [khudgins/rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/38407629-4034-414e-b3af-8bfe8937c40f.xml) |
| [`kubernetes-pi-job.xml`](kubernetes-pi-job.xml) | Sample Kubernetes job | [khudgins/rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/ccf9fab5-046d-4dad-a3d1-44df0f76fb8b.xml) |

## `ansible-sample.xml`

Runs playbook `sample.yaml` from `/var/lib/rundeck/ansible` with the Ansible workflow step, without `become` and without limiting to the job's nodes.

> **Note:** Requires the Ansible plugin. References `option.password` as the SSH passphrase, but the option is not declared.

## `db-select.xml`

Runs `select * from jimmy;` against MariaDB database `testing` with the SQL Runner plugin. The password comes from Key Storage (`keys/dbpass`).

> **Note:** Requires the SQL Runner plugin and the MariaDB JDBC driver.

## `safe-database-restart.xml`

MariaDB remediation runbook with PagerDuty: checks the service, fetches the incident and adds notes, restarts only if the service is not `active`, waits for port 3306, validates with a SQL query and resolves the incident.

> **Note:** Ruleset strategy: steps 6-7 (restart) are skipped if the service is already active, and the PagerDuty note/resolve steps are skipped when `pd_incident_id` is empty. Requires the PagerDuty, WaitFor and SQL Runner plugins. The `echo` in step 3 has an unclosed quote.

## `kubernetes-pi-job.xml`

Creates a Kubernetes Job (`batch/v1`, `perl` image) in namespace `rundeck` that computes π to 2000 digits, waits for it to finish while streaming its log, then deletes it.

> **Note:** Requires the Kubernetes plugin. `verify_ssl=false`.
