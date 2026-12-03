# Templates

Definitions with placeholders that a script replaces before import. Not importable as-is.

| File | Rundeck job name | Source |
|---|---|---|
| [`JobXXXX.xml`](JobXXXX.xml) | JobXXXX | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/Scripts/rundeck/bulk/import_projects/JobXXXX.xml) |
| [`JobXXXX.yaml`](JobXXXX.yaml) | JobXXXX | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/Scripts/rundeck/bulk/import_projects/JobXXXX.yaml) |

## `JobXXXX.xml`

Template used by `importProjects.sh`: runs `hostname` and waits 5 cycles of 1 minute. Runs every 5 minutes with a `YYYY` offset that the script replaces.

> **Note:** Not importable as-is: `XXXX` and `YYYY` are placeholders.

## `JobXXXX.yaml`

The same JobXXXX template in YAML format.

> **Note:** Not importable as-is.
