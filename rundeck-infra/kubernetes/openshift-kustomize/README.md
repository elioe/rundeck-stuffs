# Rundeck Enterprise on OpenShift (Kustomize)

A two-member **Rundeck Enterprise 6.3 cluster** for OpenShift, built with Kustomize, plus a local **lab** that runs the same manifests on a three-node [kind](https://kind.sigs.k8s.io/) cluster.

What the production layout covers:

- **Two cluster members** (`rundeck-a`, `rundeck-b`) on different worker nodes (required pod anti-affinity), each with a fixed server UUID. Autotakeover, remote execution and execution recovery are enabled (`base/settings.env`).
- **External PostgreSQL** with TLS, **HashiCorp Vault** as a Key Storage provider through AppRole (rendered by a remco template), and optional **LDAP/AD** sign-in with a local break-glass account.
- **Shared execution logs** on an NFS `ReadWriteMany` volume.
- **OpenShift Route** with edge TLS, sticky cookie, long timeouts for log streaming and HSTS.
- **Default-deny NetworkPolicies** that only open the router, member-to-member traffic, DNS and the external services, plus an **EgressIP** so the external services see a fixed source address.
- **Hardened pods**: non-root, `RuntimeDefault` seccomp, all capabilities dropped, startup/readiness/liveness probes, PodDisruptionBudget.
- **Check Jobs** to validate network reachability and the NFS volume before the first start.

## Layout

| Folder | Applied by | When |
|---|---|---|
| `cluster/` | Cluster administrator | Once: namespace, EgressIP, NFS PersistentVolume |
| `environments/production-first-start/` | Deployment pipeline | First start and upgrades: member A alone (B scaled to 0) |
| `environments/production/` | Deployment pipeline | After A is ready, and for every later change |
| `checks/` | Deployment pipeline | Before or right after the first start |
| `base/`, `member/`, `members/` | Never on their own | Shared pieces used by the environments |
| `secrets-templates/` | Never applied | Structure of the Secrets you create through your secret process |

Values in angle brackets (`<PG_HOST>`, `<REGISTRY>`, `<RUNDECK_HOSTNAME>`, …) are placeholders for your environment. Start members one at a time: apply `production-first-start`, wait until A is ready, then apply `production`.

```bash
oc apply -k cluster/                          # cluster admin, once
# create the Secrets from secrets-templates/ (never commit filled copies)
oc apply -k environments/production-first-start/
oc apply -k checks/
oc apply -k environments/production/
```

## Local lab (`lab/`)

Runs the same `base/` and `members/` as a real two-server Rundeck cluster on kind (1 control plane + 2 workers), with stand-ins for the external services:

| Production (`environments/production`) | Lab (`lab/`) |
|---|---|
| Two servers on different worker nodes | Same: one per kind worker, required anti-affinity |
| OpenShift Route (HAProxy router): TLS, sticky cookie, health check | `lab/lb/`: HAProxy with the same behaviour, config visible in `haproxy.cfg` |
| External PostgreSQL with TLS | `lab/services/postgres.yaml`, no TLS, no persistence |
| HashiCorp Vault, AppRole | `lab/services/vault.yaml` (dev mode) + `vault-setup-job.yaml` |
| NFS export | host folder `/tmp/rundeck-lab/rundeck-logs` mounted in both workers |
| NetworkPolicy, EgressIP | not used |
| Secrets from your secret process | `secretGenerator` with lab values |
| LDAP | local sign-in only (`rdadmin` / `admin`) |

Requirements: kind, Kustomize v5 (kubectl 1.27+ or standalone `kustomize`), a Rundeck Enterprise license, and about 8 GB of free memory.

```bash
mkdir -p /tmp/rundeck-lab/rundeck-logs
cp /path/to/rundeckpro-license.key lab/rundeck/license/rundeckpro-license.key
lab/lb/generate-cert.sh

kind create cluster --config lab/kind-cluster.yaml
kubectl apply -k lab/cluster/
kubectl apply -k lab/services/
kubectl apply -k lab/rundeck-first-start/     # member A alone
kubectl -n rundeck rollout status deploy/rundeck-a --timeout=15m
kubectl apply -k lab/rundeck/                 # add member B
kubectl apply -k lab/checks/
```

Access: <https://localhost:8443> (Rundeck through HAProxy, self-signed certificate) and <http://localhost:8404/stats> (HAProxy statistics).

The license file, the generated certificates and the shared log folder are git-ignored. Never commit them.
