# Networking

SSH tunnels through a bastion and port checks.

| File | Rundeck job name | Source |
|---|---|---|
| [`check-port-from-bastion.yaml`](check-port-from-bastion.yaml) | Check port from bastion | Own lab |
| [`ssh-tunnel-check.yaml`](ssh-tunnel-check.yaml) | Check SSH tunnel | Own lab |
| [`ssh-tunnel-start.yaml`](ssh-tunnel-start.yaml) | Start SSH tunnel | Own lab |
| [`ssh-tunnel-stop.yaml`](ssh-tunnel-stop.yaml) | Stop SSH tunnel | Own lab |

## `check-port-from-bastion.yaml`

From the bastion node, checks with `nc -z` whether a Windows server answers on a given port.

## `ssh-tunnel-check.yaml`

Checks through the SSH control socket that the tunnel opened by "Start SSH tunnel" is still up.

## `ssh-tunnel-start.yaml`

Opens a background SOCKS proxy on 127.0.0.1:1234 through a bastion host, with an SSH control master for reuse.

> **Note:** Run on the Rundeck server (local node). Set the bastion host and key path for your environment.

## `ssh-tunnel-stop.yaml`

Closes the SSH tunnel opened by "Start SSH tunnel" through its control socket.
