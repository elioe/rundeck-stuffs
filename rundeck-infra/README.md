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
| [`kubernetes/aks-notes.md`](kubernetes/aks-notes.md) | Command notes to create the AKS cluster, container registry and ingress controller. |
