# Error handling

Error handlers, `keepgoing` and the ruleset strategy to control when a job fails.

| File | Rundeck job name | Source |
|---|---|---|
| [`capture-error-log-and-fail.xml`](capture-error-log-and-fail.xml) | CaptureErrorLogAndFail | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/RuleSets/CaptureErrorLogAndFail.xml) |
| [`error-handler-keepgoing-false.xml`](error-handler-keepgoing-false.xml) | NormalJobBehaviour | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ErrorHandlerBug/NormalJobBehaviour.xml) |
| [`error-handler-keepgoing-true.xml`](error-handler-keepgoing-true.xml) | BugJob | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ErrorHandlerBug/BugJob.xml) |
| [`capture-error-string-ruleset.yaml`](capture-error-string-ruleset.yaml) | Capture ERROR string and fail | Own lab |

## `capture-error-log-and-fail.xml`

Fails the job when a script prints ERROR, even if the script exits 0, using key-value data, export-var and a ruleset.

> **Note:** Requires the ruleset strategy (Rundeck Enterprise / PagerDuty Process Automation).

## `error-handler-keepgoing-false.xml`

Baseline for error handlers with keepgoing=false: step 1 fails, its handler runs and the job stops.

> **Note:** Original job name: `NormalJobBehaviour`.

## `error-handler-keepgoing-true.xml`

Error handler with keepgoing=true: step 1 fails, its handler runs and the workflow continues to step 2.

> **Note:** Original job name: `BugJob`.

## `capture-error-string-ruleset.yaml`

Captures an ERROR line from a script, exports it and uses a ruleset to fail the job only when an error was found.

> **Note:** Requires the ruleset strategy (Rundeck 3.1+ Enterprise). The ruleset comments explain each rule.
