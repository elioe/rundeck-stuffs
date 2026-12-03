# Variables y paso de datos

Captura de salida con log filters, variables `data.*` / `export.*` y paso de datos entre jobs padre/hijo.

| Archivo | Job en Rundeck | Origen |
|---|---|---|
| [`capture-external-ip.xml`](capture-external-ip.xml) | Test job | [rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/22da04a9-3825-4160-aa0b-966fd6430478.xml) |
| [`variable-demo.xml`](variable-demo.xml) | VariableDemo | [rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/c0fe2e0d-2ad9-4ce5-8ea7-348991d66b1b.xml) |
| [`variable-demo-child.xml`](variable-demo-child.xml) | VariableDemoChild | [rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/2cb521b7-0dde-4644-aff0-dce5c2d52199.xml) |

## `capture-external-ip.xml`

Obtiene la IPv4 pública con `curl ifconfig.co`, la captura como `data.MYIPV4` (log filter key-value-data), la reutiliza en un script inline (`@data.MYIPV4@`) con un progress badge y termina con un `echo`.

> **Nota:** Nombre original del job: `Test job`.

## `variable-demo.xml`

Job padre: captura el hostname del nodo como dato, lo usa en un script, lo exporta (`export.hostname`), se lo pasa al job hijo VariableDemoChild como `-hostname` e imprime `export.newvar`, el valor que devuelve el hijo.

> **Nota:** Depende de `variable-demo-child.xml` (referencia por UUID); importa ambos en el mismo proyecto.

## `variable-demo-child.xml`

Job hijo de VariableDemo: imprime la opción `hostname`, genera `data.newvar=foo` con el patrón `RUNDECK:DATA:` y lo exporta como `export.newvar` para el job padre.

> **Nota:** Usa `${option.hostname}` pero no declara la opción.
