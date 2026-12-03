# Integraciones

Jobs que dependen de plugins externos: Ansible, Kubernetes, SQL Runner, PagerDuty.

| Archivo | Job en Rundeck | Origen |
|---|---|---|
| [`ansible-sample.xml`](ansible-sample.xml) | Ansible Sample | [rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/3561f1f2-d267-4015-b89b-dcb0a3196478.xml) |
| [`db-select.xml`](db-select.xml) | dbselect | [rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/aa6c96c6-509b-46fd-958a-4dab7f761907.xml) |
| [`safe-database-restart.xml`](safe-database-restart.xml) | safeDatabaseRestart | [rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/38407629-4034-414e-b3af-8bfe8937c40f.xml) |
| [`kubernetes-pi-job.xml`](kubernetes-pi-job.xml) | Sample Kubernetes job | [rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/ccf9fab5-046d-4dad-a3d1-44df0f76fb8b.xml) |

## `ansible-sample.xml`

Ejecuta el playbook `sample.yaml` desde `/var/lib/rundeck/ansible` con el workflow step de Ansible, sin `become` y sin limitar a los nodos del job.

> **Nota:** Requiere el plugin Ansible. Referencia `option.password` como passphrase SSH, pero la opción no está declarada.

## `db-select.xml`

Ejecuta `select * from jimmy;` contra la base MariaDB `testing` con el plugin SQL Runner. La contraseña sale de Key Storage (`keys/dbpass`).

> **Nota:** Requiere el plugin SQL Runner y el driver JDBC de MariaDB.

## `safe-database-restart.xml`

Runbook de remediación de MariaDB con PagerDuty: revisa el servicio, consulta el incidente y deja notas, reinicia solo si no está `active`, espera el puerto 3306, valida con una consulta SQL y resuelve el incidente.

> **Nota:** Estrategia ruleset: los pasos 6-7 (reinicio) se saltan si el servicio ya está activo, y las notas/resolución de PagerDuty se saltan si no se pasa `pd_incident_id`. Requiere los plugins PagerDuty, WaitFor y SQL Runner. El `echo` del paso 3 tiene una comilla sin cerrar.

## `kubernetes-pi-job.xml`

Crea un Job de Kubernetes (`batch/v1`, imagen `perl`) en el namespace `rundeck` que calcula π con 2000 dígitos, espera a que termine mostrando su log y luego lo elimina.

> **Nota:** Requiere el plugin Kubernetes. `verify_ssl=false`.
