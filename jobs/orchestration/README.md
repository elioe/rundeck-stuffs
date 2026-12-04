# Multi-site orchestration

Triggering jobs on other Rundeck servers by region/site and collecting their results.

| File | Rundeck job name | Source |
|---|---|---|
| [`site-execution-globals.xml`](site-execution-globals.xml) | newjob | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/SiteExecution/newjob.xml) |
| [`site-execution-job1.xml`](site-execution-job1.xml) | Job1 | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/SiteExecution/Job1.xml) |
| [`site-execution-job2.xml`](site-execution-job2.xml) | Job2 | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/SiteExecution/Job2.xml) |
| [`site-execution-main.xml`](site-execution-main.xml) | MainJob | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/SiteExecution/MainJob.xml) |
| [`resume-on-retry.yaml`](resume-on-retry.yaml) | Resume on retry | Own lab |
| [`retry-failed-nodes.yaml`](retry-failed-nodes.yaml) | Retry failed nodes | Own lab |
| [`ruleset-branch-on-exported-value.yaml`](ruleset-branch-on-exported-value.yaml) | Ruleset: branch on an exported value | Own lab |
| [`ruleset-global-variable.yaml`](ruleset-global-variable.yaml) | Ruleset: condition on a global variable | Own lab |
| [`ruleset-option-tree.yaml`](ruleset-option-tree.yaml) | Ruleset: option tree (AND/OR) | Own lab |
| [`ruleset-skip-steps-by-option.yaml`](ruleset-skip-steps-by-option.yaml) | Ruleset: skip steps by option | Own lab |
| [`wait-for-job-target.yaml`](wait-for-job-target.yaml) | job1 | Own lab |
| [`wait-for-job.yaml`](wait-for-job.yaml) | Wait for job | Own lab |

## `site-execution-globals.xml`

Targets the nodes of one site through a project global variable used in the node filter.

> **Note:** Original job name: `newjob`. Requires `globals.site` to be defined in the project configuration.

## `site-execution-job1.xml`

Sample target job for multi-site execution: prints JOB1 on all nodes and allows concurrent runs.

## `site-execution-job2.xml`

Sample target job for multi-site execution: prints JOB2 on all nodes and allows concurrent runs.

## `site-execution-main.xml`

Multi-site orchestration: picks the Rundeck server for a region, runs a job there via the API, waits and shows its output.

> **Note:** The job list comes from `file:/home/rundeck/list.json`. Requires the HTTP Request and result-executions plugins.

## `resume-on-retry.yaml`

Shows the Resume plugin: a retried execution continues from the failed step instead of starting over.

> **Note:** Requires Rundeck Enterprise.

## `retry-failed-nodes.yaml`

Runs on all nodes in parallel and, on retry, targets only the nodes that failed (Retry Failed Nodes plugin).

## `ruleset-branch-on-exported-value.yaml`

Ruleset branching: exports an option value and runs step 4 if it equals `ready`, otherwise step 5.

> **Note:** Requires the ruleset strategy (Enterprise).

## `ruleset-global-variable.yaml`

Ruleset that runs step 3 only when the project global variable `number` equals 1.

> **Note:** Requires the ruleset strategy (Enterprise).

## `ruleset-option-tree.yaml`

Ice-cream example of AND/OR ruleset conditions: two options decide which serve and topping steps run.

> **Note:** Requires the ruleset strategy (Enterprise).

## `ruleset-skip-steps-by-option.yaml`

Ruleset that skips steps 2–4 when the environment option is QA and runs the rest in order.

> **Note:** Requires the ruleset strategy (Enterprise).

## `wait-for-job-target.yaml`

Target job for "Wait for job": prints a test message every minute.

## `wait-for-job.yaml`

Waits until job1 has a succeeded execution, checking every 10 s up to 10 times, then continues or halts.

> **Note:** Points at `wait-for-job-target.yaml` by name and UUID; import both into the same project.
