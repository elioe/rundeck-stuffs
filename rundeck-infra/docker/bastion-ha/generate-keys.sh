#!/usr/bin/env bash
# Creates the SSH key pairs used by the demo (git-ignored, never commit them):
#   data/bastion_id_rsa  Rundeck -> bastion hosts (HAProxy -> bastion1/bastion2)
#   data/node_id_rsa     bastion -> target nodes (linux-1, linux-2)
# PEM format, because the Rundeck SSH plugins expect it.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p data
for k in bastion node; do
  [ -f "data/${k}_id_rsa" ] || ssh-keygen -q -t rsa -b 4096 -m PEM -N '' -C "rundeck-${k}-demo" -f "data/${k}_id_rsa"
done
ls -l data
