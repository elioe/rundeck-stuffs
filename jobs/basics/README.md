# Basics

Minimal one-step jobs: connectivity smoke tests, import/export samples and filler jobs.

| File | Rundeck job name | Source |
|---|---|---|
| [`example-job.xml`](example-job.xml) | ExampleJob | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ExampleJob.xml) |
| [`export-example.xml`](export-example.xml) | Export example | [khudgins/rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/486d0dd3-a8ba-4278-8062-34c818b0c301.xml) |
| [`get-hostname.xml`](get-hostname.xml) | GetHostname | [khudgins/rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/e6278d69-c9d5-4cb1-9d0d-04bb6deb82c1.xml) |
| [`hello-world.xml`](hello-world.xml) | Hello World | [khudgins/rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/1b1f2d09-a976-45dc-9560-a7e0868d1394.xml) |
| [`job1-hostname.xml`](job1-hostname.xml) | Job1 | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/Job1.xml) |
| [`job2-hostname.xml`](job2-hostname.xml) | Job2 | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/Job2.xml) |
| [`report-external-ip.xml`](report-external-ip.xml) | Report External IP | [khudgins/rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/f82c54ed-8a58-4e35-ab30-4e92d9169794.xml) |
| [`log-output-stress.yaml`](log-output-stress.yaml) | Log output stress | Own lab |
| [`long-running-counter.yaml`](long-running-counter.yaml) | Long running counter | Own lab |
| [`markdown-download-link.yaml`](markdown-download-link.yaml) | Markdown download link | Own lab |
| [`windows-powershell-inline.yaml`](windows-powershell-inline.yaml) | Windows PowerShell inline script | Own lab |

## `example-job.xml`

Minimal job that runs `echo hi` on the selected nodes.

## `export-example.xml`

Single-step job that echoes a message, used as a sample job definition export.

## `get-hostname.xml`

Runs `hostname -a` on the node named dbhost to list its host aliases.

## `hello-world.xml`

Prints "Hello, world!" on the selected nodes as a minimal execution smoke test.

## `job1-hostname.xml`

Runs `hostname`; a filler job (twin of Job2) for import and job-reference tests.

## `job2-hostname.xml`

Runs `hostname`; a filler job (twin of Job1) for import and job-reference tests.

## `report-external-ip.xml`

Lists the working directory with `ls -la`; the external-IP report its name promises is not implemented.

> **Note:** Draft: the working version is `data-passing/capture-external-ip.xml`.

## `log-output-stress.yaml`

Prints `netstat -alv` in an endless loop to stress log streaming, log storage and log filters.

> **Note:** Never stops on its own: set a job timeout or kill the execution.

## `long-running-counter.yaml`

Counts from 1 to 180, one number per second, to test kills, timeouts and live log streaming.

## `markdown-download-link.yaml`

Creates a file and prints a download link that the render-datatype filter turns into a clickable link.

> **Note:** Point the link at a web server that serves the folder where the file is written.

## `windows-powershell-inline.yaml`

Runs a command and an inline PowerShell script on Windows nodes through the WinRM node executor.

> **Note:** The node must use the Py-WinRM (or WinRM) node executor.
