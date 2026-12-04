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

Runs the playbook `sample.yaml` from `/var/lib/rundeck/ansible` with the Ansible workflow step.

> **Note:** Requires the Ansible plugin. References `option.password` as the SSH passphrase, but the option is not declared.

## `db-select.xml`

Runs a SELECT against a MariaDB/MySQL database with the SQL Runner step and a Key Storage password.

> **Note:** Requires the SQL Runner plugin and the MariaDB JDBC driver.

## `kubernetes-pi-job.xml`

Creates a Kubernetes Job that computes π to 2000 digits, waits for it while streaming its log, then deletes it.

> **Note:** Requires the Kubernetes plugin. `verify_ssl=false`.

## `safe-database-restart.xml`

MariaDB remediation runbook: checks the service, restarts it only if needed, validates with SQL and resolves the PagerDuty incident.

> **Note:** Ruleset strategy: steps 6-7 (restart) are skipped if the service is already active, and the PagerDuty note/resolve steps are skipped when `pd_incident_id` is empty. Requires the PagerDuty, WaitFor and SQL Runner plugins. The `echo` in step 3 has an unclosed quote.

## `ansible-inline-hello.yaml`

Runs an inline Ansible playbook against localhost that prints "Hello RunDeck!", as an Ansible plugin smoke test.

> **Note:** Requires the Ansible plugin.

## `ansible-module-ping.yaml`

Runs the Ansible `ping` module against the job's Linux nodes.

> **Note:** Requires the Ansible plugin.

## `ansible-playbook-file.yaml`

Runs the playbook `/etc/ansible/playbooks/play-test.yaml` with the Ansible workflow step, without limiting it to the job's nodes.

> **Note:** Requires the Ansible plugin and Ansible on the Rundeck server.

## `ansible-playbook-inline.yaml`

Runs an inline playbook that pings the `centos` inventory group with the Ansible workflow step.

> **Note:** Requires the Ansible plugin.

## `ansible-playbook-node-step.yaml`

Runs the playbook `/etc/ansible/date.yml` once per Linux node with the Ansible playbook node step.

> **Note:** Requires the Ansible plugin.

## `ansible-playbook-password-auth.yaml`

Runs a playbook file and an inline ping playbook with Ansible SSH password authentication from Key Storage.

> **Note:** Requires the Ansible plugin.

## `email-notification-globals.yaml`

Sends success and failure emails whose subject includes a project global variable and the execution status.

> **Note:** Requires SMTP settings and `project.globals.env` in the project configuration.

## `email-notification-with-log.yaml`

Lists a folder on the Linux nodes and emails the result with the execution log attached and inline.

> **Note:** Requires SMTP settings in `rundeck-config.properties`.

## `jenkins-trigger-and-wait.yaml`

Every day at 04:00, triggers the Jenkins Stage and Deploy jobs of a pipeline and waits for each to succeed.

> **Note:** Requires curl and jq on the node. The Jenkins API token comes from Key Storage and is masked in the log. Job URLs follow the pattern view/<pipeline>/job/<pipeline> <channel> <Stage|Deploy>; adapt them to your Jenkins layout.

## `jira-assigned-issue-step.yaml`

Lists the Jira issues assigned to a user with the Jira "assigned issues" workflow step.

> **Note:** Requires the Jira plugins.

## `jira-check-issue-step.yaml`

Checks that the Jira issue OPS-1 exists with the Jira "check issue" workflow step.

> **Note:** Requires the Jira plugins.

## `jira-comment-issue-notification.yaml`

Comments on Jira issue OPS-1 when the job succeeds, through the Jira comment notification.

> **Note:** Requires the Jira plugins.

## `jira-comment-issue-step.yaml`

Adds a comment with the job ID and name to Jira issue OPS-1, authenticating with a Key Storage token.

> **Note:** Requires the Jira plugins.

## `jira-create-issue-notification.yaml`

Creates a Jira task in project OPS when the job succeeds, through the Jira create-issue notification.

> **Note:** Requires the Jira plugins and their Jira URL and credentials in the project or framework configuration.

## `jira-create-issue-step.yaml`

Creates a Jira task in project OPS with the Jira "create issue" workflow step.

> **Note:** Requires the Jira plugins.

## `jira-get-issue-step.yaml`

Gets Jira issue OPS-1 and shows it as JSON with the Jira "get issue" workflow step.

> **Note:** Requires the Jira plugins.

## `jira-update-issue-step.yaml`

Transitions Jira issue OPS-1 to "Pending" with a resolution, using the Jira "update issue" workflow step.

> **Note:** Requires the Jira plugins.

## `nixy-steps-showcase.yaml`

Runs one example of each nixy plugin step: retries, file checks and edits, local scripts and wait-for conditions.

> **Note:** Requires the nixy-* plugins (rundeck-plugins). Keep going is on, so every step runs even if one fails.

## `puppet-apply.yaml`

Applies the Puppet manifest `/etc/puppet/manifests/site.pp` on the node with sudo.

> **Note:** Requires the Puppet Apply plugin and Puppet on the nodes.

## `servicenow-incident-view.yaml`

Shows ServiceNow incident INC0010002 with the ServiceNow incident view step.

> **Note:** Requires the ServiceNow plugin and its instance URL and credentials.

## `sql-runner-mssql.yaml`

Counts the rows of the Rundeck `execution` table in SQL Server with the SQL Runner step.

> **Note:** Requires the SQL Runner plugin and the Microsoft JDBC driver. Password from Key Storage.

## `sql-runner-oracle-tls-check.yaml`

Confirms that an Oracle connection uses TLS (TCPS) by querying the session's network protocol.

> **Note:** Requires the SQL Runner plugin and the Oracle JDBC driver (ojdbc8); the JVM must trust the database certificate. Password from Key Storage.

## `sql-runner-query.yaml`

Runs `show status;` against a MySQL database with the SQL Runner step, without committing.

> **Note:** Requires the SQL Runner plugin and the JDBC driver. The password comes from Key Storage instead of the step configuration.

## `vmware-vm-create.yaml`

Creates an Ubuntu VM (1 vCPU, 1 GB RAM, 10 GB disk) on ESXi/vCenter with the VMware plugin, without powering it on.

> **Note:** Requires the VMware plugin; the ESXi/vCenter password comes from Key Storage.

## `vmware-vm-edit-settings.yaml`

Reconfigures the CPU, memory and network of the VM "VM1" with the VMware reconfigure step.

> **Note:** Requires the VMware plugin.

## `vmware-vm-power-off.yaml`

Powers off the VMs that match the node filter (VM1) with the VMware power-operations node step.

> **Note:** Requires the VMware plugin and a VMware node source.

## `vmware-vm-power-on.yaml`

Powers on the VMs that match the node filter (VM2) with the VMware power-operations node step.

> **Note:** Requires the VMware plugin and a VMware node source.

## `waitfor-ping.yaml`

Lists the working directory, then pings a host from each node until it answers, with the nixy wait-for-ping step.

> **Note:** Requires the WaitFor plugin.
