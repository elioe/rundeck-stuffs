# Integrations

Jobs that rely on external plugins: Ansible, Kubernetes, SQL Runner, PagerDuty.

| File | Rundeck job name | Source |
|---|---|---|
| [`ansible-sample.xml`](ansible-sample.xml) | Ansible Sample | [khudgins/rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/3561f1f2-d267-4015-b89b-dcb0a3196478.xml) |
| [`db-select.xml`](db-select.xml) | dbselect | [khudgins/rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/aa6c96c6-509b-46fd-958a-4dab7f761907.xml) |
| [`kubernetes-pi-job.xml`](kubernetes-pi-job.xml) | Sample Kubernetes job | [khudgins/rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/ccf9fab5-046d-4dad-a3d1-44df0f76fb8b.xml) |
| [`safe-database-restart.xml`](safe-database-restart.xml) | safeDatabaseRestart | [khudgins/rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/38407629-4034-414e-b3af-8bfe8937c40f.xml) |
| [`ansible-inline-hello.yaml`](ansible-inline-hello.yaml) | Ansible inline hello (localhost) | Own lab |
| [`ansible-module-ping.yaml`](ansible-module-ping.yaml) | Ansible module (ping) | Own lab |
| [`ansible-playbook-file.yaml`](ansible-playbook-file.yaml) | Ansible playbook (file) | Own lab |
| [`ansible-playbook-inline.yaml`](ansible-playbook-inline.yaml) | Ansible playbook (inline) | Own lab |
| [`ansible-playbook-node-step.yaml`](ansible-playbook-node-step.yaml) | Ansible playbook (node step) | Own lab |
| [`ansible-playbook-password-auth.yaml`](ansible-playbook-password-auth.yaml) | Ansible playbook with password auth | Own lab |
| [`email-notification-globals.yaml`](email-notification-globals.yaml) | Email subject with global variable | Own lab |
| [`email-notification-with-log.yaml`](email-notification-with-log.yaml) | Email notification with log | Own lab |
| [`jenkins-trigger-and-wait.yaml`](jenkins-trigger-and-wait.yaml) | Jenkins: trigger Stage and Deploy and wait | Own lab |
| [`jira-assigned-issue-step.yaml`](jira-assigned-issue-step.yaml) | Jira: assigned issues (step) | Own lab |
| [`jira-check-issue-step.yaml`](jira-check-issue-step.yaml) | Jira: check issue exists (step) | Own lab |
| [`jira-comment-issue-notification.yaml`](jira-comment-issue-notification.yaml) | Jira: comment issue (notification) | Own lab |
| [`jira-comment-issue-step.yaml`](jira-comment-issue-step.yaml) | Jira: comment issue (step) | Own lab |
| [`jira-create-issue-notification.yaml`](jira-create-issue-notification.yaml) | Jira: create issue (notification) | Own lab |
| [`jira-create-issue-step.yaml`](jira-create-issue-step.yaml) | Jira: create issue (step) | Own lab |
| [`jira-get-issue-step.yaml`](jira-get-issue-step.yaml) | Jira: get issue (step) | Own lab |
| [`jira-update-issue-step.yaml`](jira-update-issue-step.yaml) | Jira: transition issue (step) | Own lab |
| [`nixy-steps-showcase.yaml`](nixy-steps-showcase.yaml) | Nixy steps showcase | Own lab |
| [`puppet-apply.yaml`](puppet-apply.yaml) | Puppet apply | Own lab |
| [`servicenow-incident-view.yaml`](servicenow-incident-view.yaml) | ServiceNow: view incident | Own lab |
| [`sql-runner-mssql.yaml`](sql-runner-mssql.yaml) | SQL Runner query (SQL Server) | Own lab |
| [`sql-runner-oracle-tls-check.yaml`](sql-runner-oracle-tls-check.yaml) | Oracle TLS connection check | Own lab |
| [`sql-runner-query.yaml`](sql-runner-query.yaml) | SQL Runner query | Own lab |
| [`vmware-vm-create.yaml`](vmware-vm-create.yaml) | VMware: create VM | Own lab |
| [`vmware-vm-edit-settings.yaml`](vmware-vm-edit-settings.yaml) | VMware: edit VM settings | Own lab |
| [`vmware-vm-power-off.yaml`](vmware-vm-power-off.yaml) | VMware: power off VM | Own lab |
| [`vmware-vm-power-on.yaml`](vmware-vm-power-on.yaml) | VMware: power on VM | Own lab |
| [`waitfor-ping.yaml`](waitfor-ping.yaml) | Wait for host (ping) | Own lab |

## `ansible-sample.xml`

Runs playbook `sample.yaml` from `/var/lib/rundeck/ansible` with the Ansible workflow step, without `become` and without limiting to the job's nodes.

> **Note:** Requires the Ansible plugin. References `option.password` as the SSH passphrase, but the option is not declared.

## `db-select.xml`

Runs `select * from jimmy;` against MariaDB database `testing` with the SQL Runner plugin. The password comes from Key Storage (`keys/dbpass`).

> **Note:** Requires the SQL Runner plugin and the MariaDB JDBC driver.

## `kubernetes-pi-job.xml`

Creates a Kubernetes Job (`batch/v1`, `perl` image) in namespace `rundeck` that computes π to 2000 digits, waits for it to finish while streaming its log, then deletes it.

> **Note:** Requires the Kubernetes plugin. `verify_ssl=false`.

## `safe-database-restart.xml`

MariaDB remediation runbook with PagerDuty: checks the service, fetches the incident and adds notes, restarts only if the service is not `active`, waits for port 3306, validates with a SQL query and resolves the incident.

> **Note:** Ruleset strategy: steps 6-7 (restart) are skipped if the service is already active, and the PagerDuty note/resolve steps are skipped when `pd_incident_id` is empty. Requires the PagerDuty, WaitFor and SQL Runner plugins. The `echo` in step 3 has an unclosed quote.

## `ansible-inline-hello.yaml`

Runs an inline Ansible playbook against localhost that prints a debug message, with no inventory or SSH needed. Smallest test that the Ansible plugin works.

> **Note:** Requires the Ansible plugin.

## `ansible-module-ping.yaml`

Runs a single Ansible module (`ping`) with the Ansible Module workflow step.

> **Note:** Requires the Ansible plugin.

## `ansible-playbook-file.yaml`

Runs an Ansible playbook file from the Rundeck server with the Ansible Playbook workflow step, without `become` and without limiting to the job's nodes.

> **Note:** Requires the Ansible plugin and Ansible on the Rundeck server.

## `ansible-playbook-inline.yaml`

Runs an inline Ansible playbook (`ping` on the `centos` hosts) written directly in the step configuration.

> **Note:** Requires the Ansible plugin.

## `ansible-playbook-node-step.yaml`

Runs a playbook (`/etc/ansible/date.yml`) per node with the Ansible Playbook **node** step, for projects that use the Ansible resource model.

> **Note:** Requires the Ansible plugin.

## `ansible-playbook-password-auth.yaml`

Runs a playbook file and an inline `ping` playbook per node with the Ansible node steps, authenticating over SSH with a user and a password from Key Storage.

> **Note:** Requires the Ansible plugin.

## `email-notification-globals.yaml`

Sends an email on success and failure whose subject combines the project global `globals.env` with the execution status, so one job template can notify per environment.

> **Note:** Requires SMTP settings and `project.globals.env` in the project configuration.

## `email-notification-with-log.yaml`

Runs a command on the nodes and sends an email on success and on failure with the execution log attached and inline.

> **Note:** Requires SMTP settings in `rundeck-config.properties`.

## `jenkins-trigger-and-wait.yaml`

Triggers two parameterized Jenkins jobs in order (Stage, then Deploy) through the Jenkins REST API, waits for each new build number, polls until the build finishes, and fails the Rundeck job if a build does not succeed or does not carry the Stage ID that Rundeck generated. Runs daily at 04:00.

> **Note:** Requires curl and jq on the node. The Jenkins API token comes from Key Storage and is masked in the log. Job URLs follow the pattern view/<pipeline>/job/<pipeline> <channel> <Stage|Deploy>; adapt them to your Jenkins layout.

## `jira-assigned-issue-step.yaml`

Checks the issues assigned to a user from a workflow step, without failing the job when there are none (`fail: false`).

> **Note:** Requires the Jira plugins.

## `jira-check-issue-step.yaml`

Checks that a Jira issue exists from a workflow step.

> **Note:** Requires the Jira plugins.

## `jira-comment-issue-notification.yaml`

Adds a comment to an existing Jira issue when the job succeeds, through the Jira *comment issue* notification.

> **Note:** Requires the Jira plugins.

## `jira-comment-issue-step.yaml`

Comments on a Jira issue from a workflow step, with the job ID and name, using its own Jira URL, login and token from Key Storage.

> **Note:** Requires the Jira plugins.

## `jira-create-issue-notification.yaml`

Creates a Jira issue (Task) when the job succeeds, through the Jira *create issue* notification.

> **Note:** Requires the Jira plugins and their Jira URL and credentials in the project or framework configuration.

## `jira-create-issue-step.yaml`

Creates a Jira issue from a workflow step.

> **Note:** Requires the Jira plugins.

## `jira-get-issue-step.yaml`

Reads a Jira issue and prints it as JSON from a workflow step.

> **Note:** Requires the Jira plugins.

## `jira-update-issue-step.yaml`

Moves a Jira issue to another status (transition) and sets a resolution from a workflow step.

> **Note:** Requires the Jira plugins.

## `nixy-steps-showcase.yaml`

Exercises the node steps of the Nixy plugin suites in one job: command try-until, file contains / exists / not exists, dos2unix, rotate and truncate, local node step, and the wait-for steps (directory, file, HTTP URL, ping, port open).

> **Note:** Requires the nixy-* plugins (rundeck-plugins). Keep going is on, so every step runs even if one fails.

## `puppet-apply.yaml`

Applies a Puppet manifest (`/etc/puppet/manifests/site.pp`) on each node with sudo, using the Puppet Apply node step.

> **Note:** Requires the Puppet Apply plugin and Puppet on the nodes.

## `servicenow-incident-view.yaml`

Reads a ServiceNow incident by number with the Enterprise ServiceNow *Incident View* step.

> **Note:** Requires the ServiceNow plugin and its instance URL and credentials.

## `sql-runner-mssql.yaml`

Runs a query against Microsoft SQL Server with the SQL Runner step (here: counting rows of Rundeck's execution table).

> **Note:** Requires the SQL Runner plugin and the Microsoft JDBC driver. Password from Key Storage.

## `sql-runner-oracle-tls-check.yaml`

Connects to Oracle over TCPS (port 2484) with the SQL Runner step and returns the session network protocol (`sys_context('USERENV','network_protocol')`), to confirm the connection really uses TLS.

> **Note:** Requires the SQL Runner plugin and the Oracle JDBC driver (ojdbc8); the JVM must trust the database certificate. Password from Key Storage.

## `sql-runner-query.yaml`

Runs `show status;` against a MySQL database with the SQL Runner node step, without committing.

> **Note:** Requires the SQL Runner plugin and the JDBC driver. The password comes from Key Storage instead of the step configuration.

## `vmware-vm-create.yaml`

Creates an Ubuntu 64-bit VM (1 vCPU, 1 GB RAM, 10 GB disk) in a datacenter and datastore given as options, through the VMware plugin, without powering it on.

> **Note:** Requires the VMware plugin; the ESXi/vCenter password comes from Key Storage.

## `vmware-vm-edit-settings.yaml`

Reconfigures a VM (CPU, memory and other settings) with the VMware reconfigure step.

> **Note:** Requires the VMware plugin.

## `vmware-vm-power-off.yaml`

Powers off the VMs that match the node filter.

> **Note:** Requires the VMware plugin and a VMware node source.

## `vmware-vm-power-on.yaml`

Powers on the VMs that match the node filter with the VMware power-operations node step.

> **Note:** Requires the VMware plugin and a VMware node source.

## `waitfor-ping.yaml`

Lists the working directory, then pings a host from the node until it answers (every 5 s, up to 3 tries) with the WaitFor plugin's ping step.

> **Note:** Requires the WaitFor plugin.
