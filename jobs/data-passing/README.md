# Data passing

Capturing output with log filters, `data.*` / `export.*` variables, and passing data between parent and child jobs.

| File | Rundeck job name | Source |
|---|---|---|
| [`capture-external-ip.xml`](capture-external-ip.xml) | Test job | [khudgins/rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/22da04a9-3825-4160-aa0b-966fd6430478.xml) |
| [`variable-demo-child.xml`](variable-demo-child.xml) | VariableDemoChild | [khudgins/rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/2cb521b7-0dde-4644-aff0-dce5c2d52199.xml) |
| [`variable-demo.xml`](variable-demo.xml) | VariableDemo | [khudgins/rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/c0fe2e0d-2ad9-4ce5-8ea7-348991d66b1b.xml) |
| [`child-job.yaml`](child-job.yaml) | child-job | Own lab |
| [`export-var-in-email-subject.yaml`](export-var-in-email-subject.yaml) | Exported value in email subject | Own lab |
| [`file-upload-option.yaml`](file-upload-option.yaml) | File upload option | Own lab |
| [`grails-url-api-call.yaml`](grails-url-api-call.yaml) | Call API using server URL | Own lab |
| [`job-reference-import-options.yaml`](job-reference-import-options.yaml) | Job reference with imported options | Own lab |
| [`key-value-capture-disk-usage.yaml`](key-value-capture-disk-usage.yaml) | Capture disk usage as data | Own lab |
| [`key-value-capture-listening-port.yaml`](key-value-capture-listening-port.yaml) | Capture a listening port as data | Own lab |

## `capture-external-ip.xml`

Gets the public IPv4 with `curl ifconfig.co`, captures it as `data.MYIPV4` (key-value-data log filter), reuses it in an inline script (`@data.MYIPV4@`) with a progress badge, and ends with an `echo`.

> **Note:** Original job name: `Test job`.

## `variable-demo-child.xml`

Child job of VariableDemo: prints the `hostname` option, generates `data.newvar=foo` with the `RUNDECK:DATA:` pattern and exports it as `export.newvar` for the parent job.

> **Note:** Uses `${option.hostname}` but does not declare the option.

## `variable-demo.xml`

Parent job: captures the node hostname as data, uses it in a script, exports it (`export.hostname`), passes it to the child job VariableDemoChild as `-hostname`, then prints `export.newvar`, the value returned by the child.

> **Note:** Depends on `variable-demo-child.xml` (referenced by UUID); import both into the same project.

## `child-job.yaml`

Child job that prints the `nombre` option it receives from `Job reference with imported options`.

## `export-var-in-email-subject.yaml`

Captures a script's output line, exports it with `export-var`, and uses `${export.message}` in the subject of the success email, so the notification carries data produced by the job.

> **Note:** Requires SMTP settings.

## `file-upload-option.yaml`

Shows every way to read a **file option**: `$RD_OPTION_UPLOAD`, `$RD_FILE_UPLOAD`, and the `@file.upload@`, `@file.upload.fileName@` and `@file.upload.sha@` script tokens.

## `grails-url-api-call.yaml`

Reads `grails.serverURL` from `rundeck-config.properties`, exports it as `export.grail`, and uses it to call the API (`/executions/running`) with a token from a secure option.

> **Note:** Adjust the path to `rundeck-config.properties` to your installation.

## `job-reference-import-options.yaml`

Prints the `nombre` option, then calls `child-job` as a node step with **import options**, so the child receives the same option value without passing arguments.

> **Note:** Import `child-job.yaml` into the same project.

## `key-value-capture-disk-usage.yaml`

Runs `df -h` and captures the line of one mount point (`/loop4`) with a key-value log filter, then prints it as `${data./loop4}`. Shows how to turn a command's output into job data.

> **Note:** Change the regex to the mount point you need.

## `key-value-capture-listening-port.yaml`

Runs `netstat -tl | grep 9000` and captures the listening socket with a key-value log filter (`data.LISTEN`).
