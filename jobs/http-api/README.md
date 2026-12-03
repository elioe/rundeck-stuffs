# HTTP & API

HTTP calls with the HTTP Request plugin, JSON transformation and the Rundeck API.

| File | Rundeck job name | Source |
|---|---|---|
| [`http-request-node-step.xml`](http-request-node-step.xml) | HttpRequest_NodeStep | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ApiCalls/HttpRequest_NodeStep.xml) |
| [`http-request-workflow-step.xml`](http-request-workflow-step.xml) | HttpRequest_WorkflowStep | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ApiCalls/HttpRequest_WorkflowStep.xml) |
| [`json-to-csv.xml`](json-to-csv.xml) | JSONtoCSV | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ApiCalls/JSONtoCSV.xml) |
| [`user-password-login.xml`](user-password-login.xml) | UserPasswordLogin | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ApiCalls/UserPasswordLogin.xml) |
| [`run-job-via-api.xml`](run-job-via-api.xml) | ApiCall | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/RemoteMultiValueOption/ApiCall.xml) |
| [`remote-multivalue-option.xml`](remote-multivalue-option.xml) | RemoteMultiValueOptionTest | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/RemoteMultiValueOption/RemoteMultiValueOptionTest.xml) |

## `http-request-node-step.xml`

Chains HTTP calls: stores `originUrl` as data with a node script, GETs `/json` (httpbin), maps `.slideshow` into variables with json-mapper and POSTs to `targetUrl/post` with a body built from them. Sends email on success or failure.

> **Note:** The GET references the data with a node suffix (`${data.OriginURL@node01.rundeck.local}`). Requires the HTTP Request plugin (edu.ohio.ais) and the json-mapper log filter.

## `http-request-workflow-step.xml`

Same as HttpRequest_NodeStep, but captures `originUrl` with a local script (workflow step), so the data is referenced without a node suffix. No notifications.

## `json-to-csv.xml`

GETs `httpbin.org/json`, converts `.slideshow` to CSV with json-mapper (`@csv`) and writes the header and row to `$HOME/output.csv` with CRLF line endings.

## `user-password-login.xml`

Tests Rundeck username/password login by POSTing to `/j_security_check` (sample credentials `user1`/`user`).

## `run-job-via-api.xml`

Triggers another job (option `jobUUID`) with `POST /api/<v>/job/<id>/run` using the HTTP Request plugin and an API token.

## `remote-multivalue-option.xml`

Shows a multi-valued option with remote values (`valuesUrl`), enforced values and a `,` delimiter. The step only runs `echo HELLO`.

> **Note:** Needs an endpoint that returns the list of values (originally `node01.rundeck.local:1234/index.php`).
