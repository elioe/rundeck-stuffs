# OpenSSH bastion with HAProxy (HA)

Lab to test the [OpenSSH Bastion Host node executor](https://github.com/rundeck-plugins/openssh-bastion-node-execution) with **two bastion hosts behind HAProxy**: if the first bastion goes down, Rundeck keeps reaching the nodes through the second one.

```
Rundeck ──ssh──▶ haproxy:22 ──▶ bastion1 (active) ──▶ linux-1 (port 2223), linux-2
                             └─▶ bastion2 (backup) ──▶ linux-1, linux-2
```

| Service | Role |
|---|---|
| `rundeck` | Rundeck Enterprise 3.3.10 with the bastion plugin (downloaded from its release) and the `yaml-text-source` node source (Apache 2.0) |
| `mysql` | Rundeck database |
| `haproxy` | TCP load balancer on port 22: `bastion1` active, `bastion2` as backup, with health checks |
| `bastion1`, `bastion2` | SSH jump hosts, each on its own network with the target nodes |
| `linux-1`, `linux-2` | Target nodes (`linux-1` listens on 2223 to test per-node SSH options) |
| `rundeck-ops` | Waits for Rundeck, imports the `OpenSSH-BastionDemo` project from `projects/` and loads both private keys into Key Storage |

The demo project sets the bastion plugin as the default node executor and file copier, with `ProxyCommand ssh … rundeck@haproxy -W %h:%p`, and defines both nodes with `yaml-text-source`. It has two jobs, `Simple-Command` and `Simple-Script`, that run on `tags: linux`.

## Run it

```bash
cp .env.example .env
./generate-keys.sh                                  # data/bastion_id_rsa, data/node_id_rsa
cp /path/to/rundeckpro-license.key data/            # Rundeck Enterprise license
make build_and_start
```

Rundeck: <http://localhost:4440> (`admin` / `admin`). Stop `bastion1` (`docker stop bastion1`) and run the jobs again to see HAProxy fail over to `bastion2`.

> **Notes:** `data/` (keys and license) is git-ignored. `rundeck-ops` installs the `rd` CLI from its GitHub release (the original used Bintray, which shut down in 2021).
