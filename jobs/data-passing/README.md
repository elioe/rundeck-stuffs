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

Gets the node's public IPv4 from ifconfig.co, captures it as job data and reuses it in a later script step.

> **Note:** Original job name: `Test job`.

## `variable-demo-child.xml`

Child of VariableDemo: prints the hostname it receives, generates `data.newvar` and exports it back to the parent.

> **Note:** Uses `${option.hostname}` but does not declare the option.

## `variable-demo.xml`

Parent job: captures the node hostname, passes it to VariableDemoChild and prints the value the child exports back.

> **Note:** Depends on `variable-demo-child.xml` (referenced by UUID); import both into the same project.

## `child-job.yaml`

Child job that prints the `nombre` option it receives from a parent job with imported options.

## `export-var-in-email-subject.yaml`

Builds a message from an option, exports it and uses it in the subject of the success email.

> **Note:** Requires SMTP settings.

## `file-upload-option.yaml`

Shows every way to read a file-type option: environment variables, `@file.*@` tokens and `${file.*}` references.

## `grails-url-api-call.yaml`

Reads the server URL from rundeck-config.properties and calls the API with a Key Storage token.

> **Note:** Adjust the path to `rundeck-config.properties` to your installation.

## `job-reference-import-options.yaml`

Prints an option and calls child-job as a node step with imported options, so the child gets the same value.

> **Note:** Import `child-job.yaml` into the same project.

## `key-value-capture-disk-usage.yaml`

Runs `df -h` and captures the line of one mount point as job data with a key-value log filter.

> **Note:** Change the regex to the mount point you need.

## `key-value-capture-listening-port.yaml`

Checks whether port 9000 is listening and captures the netstat line as job data.
