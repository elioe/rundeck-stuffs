# Data passing

Capturing output with log filters, `data.*` / `export.*` variables, and passing data between parent and child jobs.

| File | Rundeck job name | Source |
|---|---|---|
| [`capture-external-ip.xml`](capture-external-ip.xml) | Test job | [khudgins/rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/22da04a9-3825-4160-aa0b-966fd6430478.xml) |
| [`variable-demo.xml`](variable-demo.xml) | VariableDemo | [khudgins/rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/c0fe2e0d-2ad9-4ce5-8ea7-348991d66b1b.xml) |
| [`variable-demo-child.xml`](variable-demo-child.xml) | VariableDemoChild | [khudgins/rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/2cb521b7-0dde-4644-aff0-dce5c2d52199.xml) |

## `capture-external-ip.xml`

Gets the public IPv4 with `curl ifconfig.co`, captures it as `data.MYIPV4` (key-value-data log filter), reuses it in an inline script (`@data.MYIPV4@`) with a progress badge, and ends with an `echo`.

> **Note:** Original job name: `Test job`.

## `variable-demo.xml`

Parent job: captures the node hostname as data, uses it in a script, exports it (`export.hostname`), passes it to the child job VariableDemoChild as `-hostname`, then prints `export.newvar`, the value returned by the child.

> **Note:** Depends on `variable-demo-child.xml` (referenced by UUID); import both into the same project.

## `variable-demo-child.xml`

Child job of VariableDemo: prints the `hostname` option, generates `data.newvar=foo` with the `RUNDECK:DATA:` pattern and exports it as `export.newvar` for the parent job.

> **Note:** Uses `${option.hostname}` but does not declare the option.
