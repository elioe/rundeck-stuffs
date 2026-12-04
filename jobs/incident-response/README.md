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

Sends a critical PagerDuty event through a job notification, to simulate a platform incident.

> **Note:** Both the success and failure notifications trigger the same event, so every run opens or updates the incident. Requires the PagerDuty notification plugin.

## `performance-stats.yaml`

Collects CPU, memory and network statistics from every node and links the execution on the PagerDuty incident.

> **Note:** PagerDuty notes are skipped by the ruleset when `pd_incident_id` is empty, so the job also runs outside an incident. Requires the PagerDuty plugin and an API key in Key Storage (`keys/pd/api_key`). Nodes need the `sysstat` package.

## `restart-platform-services.yaml`

Repair runbook: notes the start on the PagerDuty incident, restarts Tomcat, checks the service and notes the result.

> **Note:** PagerDuty notes are skipped by the ruleset when `pd_incident_id` is empty, so the job also runs outside an incident. Requires the PagerDuty plugin and an API key in Key Storage (`keys/pd/api_key`). The upstream job referenced the group `Tomcat`; it was fixed to `Platform_Repair/Tomcat` so the reference resolves.

## `service-diagnostics.yaml`

L2 diagnostics runbook: notes the PagerDuty incident, then checks the MySQL, Tomcat and SSH services on their nodes.

> **Note:** PagerDuty notes are skipped by the ruleset when `pd_incident_id` is empty, so the job also runs outside an incident. Requires the PagerDuty plugin and an API key in Key Storage (`keys/pd/api_key`). The progress-badge regex `is/srunning` is a typo for `is\srunning`, so the badge never matches.

## `service-status.yaml`

Checks the service named in each node's `service` attribute and highlights whether it is running.

> **Note:** Building block used by `service-diagnostics` and `restart-platform-services`. Nodes need a `service` attribute (for example `service: tomcat`).

## `tomcat-restart-service.yaml`

Restarts Tomcat by calling Stop_Service and Start_Service, with an optional PagerDuty note.

> **Note:** PagerDuty notes are skipped by the ruleset when `pd_incident_id` is empty, so the job also runs outside an incident. Requires the PagerDuty plugin and an API key in Key Storage (`keys/pd/api_key`). The upstream job referenced the group `Platform_Repair_Tomcat`; it was fixed to `Platform_Repair/Tomcat`.

## `tomcat-start-service.yaml`

Starts the service named in the node's `service` attribute on the Tomcat nodes, in the background.

## `tomcat-stop-service.yaml`

Stops the service named in the node's `service` attribute on the Tomcat nodes.
