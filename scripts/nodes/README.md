# Node resource models

Helpers to build Rundeck resource models (node lists).

| File | Description |
|---|---|
| [`generate-resource-yaml.py`](generate-resource-yaml.py) | Writes `<project>.yaml` with `count` nodes (default 60) for each of 14 environments, named `target_<env>_<n>` and tagged `env:<env>`, for UI, node filter and ACL tests with large inventories. Usage: `python3 generate-resource-yaml.py <project> [count] [--os Unix] [--user rundeck]`.<br>**Note:** Own script (originally Python 2, run as a job script step with `@job.project@`). Hostnames are placeholders under `example.com`, so the nodes cannot run commands. |
