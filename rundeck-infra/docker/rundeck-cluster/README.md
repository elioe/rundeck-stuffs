# Rundeck cluster

A two-node Rundeck Enterprise cluster with everything around it:

| Service | Role | Host port |
|---|---|---|
| `node_01`, `node_02` | Rundeck cluster members (primary is `RD_UUID_01`; autotakeover and round-robin remote execution enabled) | 4440, 4441 |
| `nginx` | Load balancer in front of both nodes (`ip_hash` stickiness, JSON/HTML 502 fallback); published as `RD_URL` | `NGINX_PORT` |
| `database` | PostgreSQL by default, MySQL block available in `.env.example` | 5432 / 3306 |
| `minio` + `mc` | S3-compatible storage for execution logs; `mc` creates the `rd-logs` bucket | 9000, 9001 (console) |
| `target_01` | Alpine node with SSH and password auth (`rundeckuser` / `NODE_PASS`) to run jobs against | 2222 |
| `runner` | Enterprise Runner: `runner-check.sh` waits for Rundeck to answer `/metrics/ping`, creates or reuses a runner named *Default Runner* through the API, regenerates its credentials and starts it | — |

> **Notes:**
> - `runner/runner-check.sh` logs in as `admin`/`admin`; change it if your users differ.
> - `mc/Dockerfile` is not used by the compose file, which runs the `mc` image directly with its own entrypoint.

Source: [rundeck-cluster](https://github.com/g3nsvrv/Rundeck-Scripts/tree/1cd8ffd0c83295f91b172654476f7a76ee62501f/Docker)
