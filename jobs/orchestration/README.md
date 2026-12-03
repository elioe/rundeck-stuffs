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

Filters nodes by tag with the global variable `${globals.site}` and prints it. Shows how to target a site using project global variables.

> **Note:** Original job name: `newjob`. Requires `globals.site` to be defined in the project configuration.

## `site-execution-job1.xml`

Sample target job (`echo JOB1`) that allows multiple executions and runs on all nodes. Triggered remotely by site-execution-main.

## `site-execution-job2.xml`

Sample target job (`echo JOB2`), same as site-execution-job1.

## `site-execution-main.xml`

Multi-site execution: based on option `region` (us/uk/cn) it picks the remote Rundeck server (node01/02/03), triggers the chosen job there via the API filtering nodes by the region tag, waits for the result (`result-executions`) and shows its output.

> **Note:** The job list comes from `file:/home/rundeck/list.json`. Requires the HTTP Request and result-executions plugins.

## `resume-on-retry.yaml`

Five-step job with one retry and the Enterprise Resume execution lifecycle plugin (`onRetry: true`): step 4 (`ll`) fails, and the retry resumes from the failed step instead of starting over.

> **Note:** Requires Rundeck Enterprise.

## `retry-failed-nodes.yaml`

Runs on all nodes in parallel (10 threads, keep going) with job retry set to 2 and the Enterprise **Retry Failed Nodes** execution lifecycle plugin, so retries only target the nodes that failed.

## `ruleset-branch-on-exported-value.yaml`

Exports the `rule` option with `export-var` and runs step 4 when it equals `ready`, or step 5 otherwise.

> **Note:** Requires the ruleset strategy (Enterprise).

## `ruleset-global-variable.yaml`

Runs four steps in sequence, but step 3 only when the project global variable `globals.number` equals 1 (defined as `project.globals.number=1` in the project configuration).

> **Note:** Requires the ruleset strategy (Enterprise).

## `ruleset-option-tree.yaml`

Ice-cream example of AND/OR conditions in a ruleset: two enforced options (Flavor and Topping) decide which of the serve steps run, with repeated rules acting as OR and multiple `if:` in one rule as AND.

> **Note:** Requires the ruleset strategy (Enterprise).

## `ruleset-skip-steps-by-option.yaml`

Ruleset workflow with seven steps where steps 2-4 only run when the `env` option is not `QA`; the rest always run in order.

> **Note:** Requires the ruleset strategy (Enterprise).

## `wait-for-job-target.yaml`

Target job for `Wait for job`: prints a message.

## `wait-for-job.yaml`

Waits until `job1` has a **Succeeded** execution (checks every 10 s, up to 10 times) and halts otherwise, then continues. Uses the Enterprise *Wait for Job* step.

> **Note:** Points at `wait-for-job-target.yaml` by name and UUID; import both into the same project.
