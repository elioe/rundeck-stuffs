# HTTP & API

HTTP calls with the HTTP Request plugin, JSON transformation and the Rundeck API.

| File | Rundeck job name | Source |
|---|---|---|
| [`http-request-node-step.xml`](http-request-node-step.xml) | HttpRequest_NodeStep | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ApiCalls/HttpRequest_NodeStep.xml) |
| [`http-request-workflow-step.xml`](http-request-workflow-step.xml) | HttpRequest_WorkflowStep | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ApiCalls/HttpRequest_WorkflowStep.xml) |
| [`json-to-csv.xml`](json-to-csv.xml) | JSONtoCSV | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ApiCalls/JSONtoCSV.xml) |
| [`remote-multivalue-option.xml`](remote-multivalue-option.xml) | RemoteMultiValueOptionTest | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/RemoteMultiValueOption/RemoteMultiValueOptionTest.xml) |
| [`run-job-via-api.xml`](run-job-via-api.xml) | ApiCall | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/RemoteMultiValueOption/ApiCall.xml) |
| [`user-password-login.xml`](user-password-login.xml) | UserPasswordLogin | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ApiCalls/UserPasswordLogin.xml) |

## `http-request-node-step.xml`

Chains HTTP calls: captures a URL as node data, GETs JSON, maps fields with json-mapper and POSTs a body built from them.

> **Note:** The GET references the data with a node suffix (`${data.OriginURL@node01.rundeck.local}`). Requires the HTTP Request plugin (edu.ohio.ais) and the json-mapper log filter.

## `http-request-workflow-step.xml`

Same HTTP chain as HttpRequest_NodeStep, but captures the URL with a local workflow step, so no node suffix is needed.

## `json-to-csv.xml`

GETs JSON from httpbin, converts it to CSV with json-mapper and writes `$HOME/output.csv` with CRLF line endings.

## `remote-multivalue-option.xml`

Shows a multi-valued option whose allowed values come from a remote URL, with enforced values and a comma delimiter.

> **Note:** Needs an endpoint that returns the list of values (originally `node01.rundeck.local:1234/index.php`).

## `run-job-via-api.xml`

Triggers another job through the Rundeck API (`POST /job/{id}/run`) with the HTTP Request step and an API token.

## `user-password-login.xml`

Tests Rundeck username/password login by POSTing sample credentials to `/j_security_check`.
