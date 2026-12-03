# Kubernetes: all-in-one

Rundeck and MySQL running in the same cluster. Each file holds several resources separated by `---`.

| File | Resources |
|---|---|
| `mysql.yaml` | PersistentVolume (`hostPath` `/tmp/mysql-data`, 3G), PersistentVolumeClaim, LoadBalancer Service, MySQL Deployment |
| `rundeck.yaml` | LoadBalancer Service (with Azure DNS-label annotations), nginx Ingress with cookie affinity, Rundeck Enterprise 5.5.0 Deployment pointing at the in-cluster `mysql` service |

```bash
kubectl create namespace rundeck
kubectl apply -f mysql.yaml
kubectl apply -f rundeck.yaml
```

> **Notes:** set `RUNDECK_GRAILS_URL` to the URL users will reach. Database and Key Storage encryption passwords are plain values in the manifests; move them into a Kubernetes `Secret` for anything beyond a lab. `RUNDECK_PLUGIN_EXECUTIONFILESTORAGE_NAME: testss` is a placeholder and should be removed or set to a real plugin.
