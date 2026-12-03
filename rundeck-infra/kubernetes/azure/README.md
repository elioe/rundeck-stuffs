# Kubernetes: Azure (AKS)

The same stack split into one resource per file, numbered in apply order, with AKS-specific storage.

| File | Resource |
|---|---|
| `mysql/0.mysql-storage.yaml` | StorageClass `azurefile-rwx` (Azure Files, RWX) |
| `mysql/1.mysql-pv.yaml` | PersistentVolume, 5Gi |
| `mysql/2.mysql-pvc.yaml` | PersistentVolumeClaim |
| `mysql/3.mysql-service.yaml` | LoadBalancer Service on 3306 |
| `mysql/4.mysql-deploy.yaml` | MySQL 5.7 Deployment |
| `rundeck/1.rundeckpro-service.yaml` | LoadBalancer Service, port 80 → 4440 |
| `rundeck/2.rundeckpro-ingress.yaml` | nginx Ingress with `JSESSIONID` cookie affinity |
| `rundeck/3.rundeckpro-deploy.yaml` | Rundeck Enterprise 5.5.0 Deployment pointing at **Azure Database for MySQL** |

```bash
kubectl create namespace rundeck
kubectl apply -f mysql/
kubectl apply -f rundeck/
```

> **Note:** `3.rundeckpro-deploy.yaml` points at an external Azure Database for MySQL server (`my-mysql-server.mysql.database.azure.com`). To use the in-cluster MySQL instead, set `RUNDECK_DATABASE_URL` to `jdbc:mysql://mysql:3306/rundeck?...` as in `all-in-one/rundeck.yaml`.
