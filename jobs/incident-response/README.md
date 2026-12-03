# Incident response

Diagnostics and repair runbooks that chain jobs, update PagerDuty incidents and skip the PagerDuty steps when there is no incident.

| File | Rundeck job name | Source |
|---|---|---|
| [`pagerduty-alert-notification.yaml`](pagerduty-alert-notification.yaml) | PagerDuty_Alert | Own lab |
| [`performance-stats.yaml`](performance-stats.yaml) | Performance_Stats | Own lab |
| [`restart-platform-services.yaml`](restart-platform-services.yaml) | Restart_Platform_Services | Own lab |
| [`service-diagnostics.yaml`](service-diagnostics.yaml) | Service diagnostics | Own lab |
| [`service-status.yaml`](service-status.yaml) | Service Status | Own lab |
| [`tomcat-restart-service.yaml`](tomcat-restart-service.yaml) | Restart_Service | Own lab |
| [`tomcat-start-service.yaml`](tomcat-start-service.yaml) | Start_Service | Own lab |
| [`tomcat-stop-service.yaml`](tomcat-stop-service.yaml) | Stop_Service | Own lab |

## `pagerduty-alert-notification.yaml`

Sends a PagerDuty event (trigger, severity critical, dedupe key `Platform`) through a job notification, with the integration key read from Key Storage. Used to simulate an incident.

> **Note:** Both the success and failure notifications trigger the same event, so every run opens or updates the incident. Requires the PagerDuty notification plugin.

## `performance-stats.yaml`

Collects performance data from every node (`vmstat`, `mpstat`, `free`, `sar -u`, `sar -n DEV`) and posts a link to the execution as a note on the PagerDuty incident.

> **Note:** PagerDuty notes are skipped by the ruleset when `pd_incident_id` is empty, so the job also runs outside an incident. Requires the PagerDuty plugin and an API key in Key Storage (`keys/pd/api_key`). Nodes need the `sysstat` package.

## `restart-platform-services.yaml`

Repair runbook that PagerDuty can trigger: notes the start on the incident, restarts Tomcat (`Restart_Service`), re-checks with `Service Status` and notes the result.

> **Note:** PagerDuty notes are skipped by the ruleset when `pd_incident_id` is empty, so the job also runs outside an incident. Requires the PagerDuty plugin and an API key in Key Storage (`keys/pd/api_key`). The upstream job referenced the group `Tomcat`; it was fixed to `Platform_Repair/Tomcat` so the reference resolves.

## `service-diagnostics.yaml`

L2 diagnostics runbook: adds a note to the PagerDuty incident, then runs `Service Status` against the MySQL, Tomcat and SSH nodes (filtered by the `service` node attribute).

> **Note:** PagerDuty notes are skipped by the ruleset when `pd_incident_id` is empty, so the job also runs outside an incident. Requires the PagerDuty plugin and an API key in Key Storage (`keys/pd/api_key`). The progress-badge regex `is/srunning` is a typo for `is\srunning`, so the badge never matches.

## `service-status.yaml`

Checks a service on every node with `sudo service <name> status`, where the service name comes from the node attribute `service`. Highlights running/not running in green/red and shows a progress badge per node.

> **Note:** Building block used by `service-diagnostics` and `restart-platform-services`. Nodes need a `service` attribute (for example `service: tomcat`).

## `tomcat-restart-service.yaml`

Restarts Tomcat by calling `Stop_Service` and `Start_Service`, with an optional PagerDuty note.

> **Note:** PagerDuty notes are skipped by the ruleset when `pd_incident_id` is empty, so the job also runs outside an incident. Requires the PagerDuty plugin and an API key in Key Storage (`keys/pd/api_key`). The upstream job referenced the group `Platform_Repair_Tomcat`; it was fixed to `Platform_Repair/Tomcat`.

## `tomcat-start-service.yaml`

Starts the service named in the node attribute `service` on the nodes tagged `service: tomcat`, in the background.

## `tomcat-stop-service.yaml`

Stops the service named in the node attribute `service` on the nodes tagged `service: tomcat`.
