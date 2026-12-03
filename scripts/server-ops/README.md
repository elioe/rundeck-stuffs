# Server operations

Helpers that run on Rundeck hosts rather than against the API.

| File | Description |
|---|---|
| [`balancer.sh`](balancer.sh) | Poor man's failover for two Rundeck servers: uses `firewalld` to forward port 80 to node 1, switches to node 2 if node 1 does not answer, and restarts `rundeckd` over SSH on any node that is down.<br>**Note:** Runs as root and connects with `StrictHostKeyChecking=no`. |
| [`rundeckd-aws`](rundeckd-aws) | Snippet for the `rundeckd` service profile on AWS instances cloned from an image: after 30 s it writes the current hostname and a new server UUID into `framework.properties`, and sets the JVM heap (`-Xmx4096m -Xms1024m`). |
| [`add-realm-users.sh`](add-realm-users.sh) | Backs up `realm.properties` and appends test users `user0001…` (password = user name) with a group per user. Usage: `RDECK_BASE=/var/lib/rundeck ./add-realm-users.sh [count]`.<br>**Note:** Own script. For labs only: passwords are in clear text. |
| [`web-server-nodes.py`](web-server-nodes.py) | Minimal Flask server that serves `nodes.json` on `:5000/nodes.json`, to use as a URL resource model source for Rundeck nodes.<br>**Note:** Requires `flask`. |
