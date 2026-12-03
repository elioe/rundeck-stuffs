# Plantillas

Definiciones con marcadores que un script sustituye antes de importarlas. No son importables tal cual.

| Archivo | Job en Rundeck | Origen |
|---|---|---|
| [`JobXXXX.xml`](JobXXXX.xml) | JobXXXX | [Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/Scripts/rundeck/bulk/import_projects/JobXXXX.xml) |
| [`JobXXXX.yaml`](JobXXXX.yaml) | JobXXXX | [Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/Scripts/rundeck/bulk/import_projects/JobXXXX.yaml) |

## `JobXXXX.xml`

Plantilla de `importProjects.sh`: ejecuta `hostname` y espera 5 ciclos de 1 minuto. Corre cada 5 minutos con un desfase `YYYY` que sustituye el script.

> **Nota:** No es importable tal cual: `XXXX` y `YYYY` son marcadores.

## `JobXXXX.yaml`

La misma plantilla JobXXXX en formato YAML.

> **Nota:** No es importable tal cual.
