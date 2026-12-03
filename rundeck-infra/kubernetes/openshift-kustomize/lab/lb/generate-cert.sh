#!/usr/bin/env bash
# LAB ONLY: self-signed certificate for the HAProxy load balancer.
# Writes certs/rundeck.pem (key + certificate, used by HAProxy) and
# certs/crt.pem (certificate only, to trust it in a browser or curl).
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p certs
openssl req -x509 -newkey rsa:2048 -nodes -days 825 \
  -subj "/CN=localhost/O=Rundeck lab" \
  -addext "subjectAltName=DNS:localhost,IP:127.0.0.1" \
  -keyout certs/rundeck.key -out certs/crt.pem
cat certs/rundeck.key certs/crt.pem > certs/rundeck.pem
rm certs/rundeck.key
chmod 600 certs/rundeck.pem
echo "Created certs/rundeck.pem and certs/crt.pem"
