# Error handling

Error handlers, `keepgoing` and the ruleset strategy to control when a job fails.

| File | Rundeck job name | Source |
|---|---|---|
| [`capture-error-log-and-fail.xml`](capture-error-log-and-fail.xml) | CaptureErrorLogAndFail | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/RuleSets/CaptureErrorLogAndFail.xml) |
| [`error-handler-keepgoing-false.xml`](error-handler-keepgoing-false.xml) | NormalJobBehaviour | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ErrorHandlerBug/NormalJobBehaviour.xml) |
| [`error-handler-keepgoing-true.xml`](error-handler-keepgoing-true.xml) | BugJob | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ErrorHandlerBug/BugJob.xml) |
| [`capture-error-string-ruleset.yaml`](capture-error-string-ruleset.yaml) | Capture ERROR string and fail | Own lab |

## `capture-error-log-and-fail.xml`

Detects the string `ERROR` in a script's output, exports it as `export.ERROR` and, with the ruleset strategy, forces the job to fail (flow-control). Lets a job fail even when the script exits with code 0.

> **Note:** Requires the ruleset strategy (Rundeck Enterprise / PagerDuty Process Automation).

## `error-handler-keepgoing-false.xml`

Same job with `keepgoing=false`: after step 1 fails and the handler runs, the job stops and step 2 never runs. Baseline to compare with BugJob.

> **Note:** Original job name: `NormalJobBehaviour`.

## `error-handler-keepgoing-true.xml`

With `keepgoing=true`: step 1 fails (`exit 1`), the error handler runs and the workflow continues to step 2. Used to reproduce a suspected error-handler bug.

> **Note:** Original job name: `BugJob`.

## `capture-error-string-ruleset.yaml`

Fuller version of `capture-error-log-and-fail`: a script prints an `ERROR` line, a key-value log filter captures it, `export-var` makes it global (its error handler reports when nothing was captured), a step prints the values, and a ruleset runs `flow-control` to fail the job only if an error was found.

> **Note:** Requires the ruleset strategy (Rundeck 3.1+ Enterprise). The ruleset comments explain each rule.
