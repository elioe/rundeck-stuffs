# rundeck-infra

Environments to run Rundeck locally or on Kubernetes, mostly for labs, testing and reproducing issues.

> Most environments use **Rundeck Enterprise** images (`rundeckpro/enterprise`, `rundeckpro/runner`), which need a license to go past the initial evaluation. Swap in `rundeck/rundeck` for the open-source edition where Enterprise-only features (cluster, runners, S3 log storage plugin) are not needed.

## Docker Compose

| Environment | What it runs |
|---|---|
| [`docker/rundeck-single`](docker/rundeck-single/) | One Rundeck node + MySQL or PostgreSQL. |
| [`docker/rundeck-cluster`](docker/rundeck-cluster/) | Two Rundeck nodes behind nginx, PostgreSQL/MySQL, MinIO for execution logs, an SSH target node and an Enterprise Runner. |
| [`docker/rundeck-oracle`](docker/rundeck-oracle/) | Rundeck with Oracle Database 18c XE as its backend. |
| [`docker/rundeck-war-testing`](docker/rundeck-war-testing/) | A `rundeck.war` you provide, on Rocky Linux + Java 11, against MySQL (optionally loaded from a dump). |
| [`docker/runner`](docker/runner/) | A standalone Enterprise Runner that connects to an existing Rundeck. |
| [`docker/sudo-test`](docker/sudo-test/) | Rundeck + an SSH node with a sudo rule, to test sudo / run-as. |
| [`docker/sleep-test`](docker/sleep-test/) | A dummy long-running container that writes output every minute for 90 minutes. |
| [`docker/rundeck-ssl`](docker/rundeck-ssl/) | Rundeck serving HTTPS directly with a self-signed keystore, + MySQL. |
| [`docker/bastion-ha`](docker/bastion-ha/) | Rundeck + OpenSSH Bastion plugin, two bastion hosts behind HAProxy (active/backup) and two target nodes. |
| [`docker/vault-dev`](docker/vault-dev/) | HashiCorp Vault in dev mode with sample secrets for the Vault Key Storage plugin. |

Every environment reads its settings from `.env`. Only `.env.example` is committed:

```bash
cd rundeck-infra/docker/<environment>
cp .env.example .env      # then review passwords, image tags and ports
docker compose up -d --build
```

The passwords in `.env.example` (`rundeckpassword`, `Pa$$w0rd!`, `miniopassword`, …) are lab defaults; change them for anything that is not a throwaway environment.

## Kubernetes

| Folder | What it deploys |
|---|---|
| [`kubernetes/all-in-one`](kubernetes/all-in-one/) | Rundeck + MySQL inside the cluster, one file each. |
| [`kubernetes/azure`](kubernetes/azure/) | Split manifests for AKS: Azure Files storage, MySQL, and a Rundeck deployment that can point to Azure Database for MySQL. |
| [`kubernetes/runner`](kubernetes/runner/) | An Enterprise Runner deployment. |
| [`kubernetes/openshift-kustomize`](kubernetes/openshift-kustomize/) | Two-member Rundeck Enterprise cluster for OpenShift with Kustomize: external PostgreSQL, Vault AppRole, NFS logs, Route, NetworkPolicies, EgressIP, plus a kind-based local lab. |
| [`kubernetes/aks-notes.md`](kubernetes/aks-notes.md) | Command notes to create the AKS cluster, container registry and ingress controller. |

## Supporting services

Generic services used alongside Rundeck in these labs live in [**docker-stuffs**](https://github.com/elioe/docker-stuffs):

| Service | Use with Rundeck |
|---|---|
| [MySQL 5.7](https://github.com/elioe/docker-stuffs/tree/main/mysql-5.7) | Rundeck database |
| [SQL Server 2017](https://github.com/elioe/docker-stuffs/tree/main/mssql-2017) | Rundeck database |
| [MinIO](https://github.com/elioe/docker-stuffs/tree/main/minio) | S3 execution-log storage |
| [OpenLDAP](https://github.com/elioe/docker-stuffs/tree/main/openldap) | LDAP sign-in |
| [nginx load balancer](https://github.com/elioe/docker-stuffs/tree/main/nginx-lb) | Load balancer in front of a Rundeck cluster |
| [Ubuntu SSH nodes](https://github.com/elioe/docker-stuffs/tree/main/ubuntu-ssh-nodes) | Target nodes for jobs |
