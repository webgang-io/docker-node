#!/bin/sh
set -eu

: "${NODE_MAJOR:?set NODE_MAJOR build arg}"
fpr=6F71F525282841EEDAF851B42F59B5F99B1BE0B4

install -d -m 0755 /etc/apt/keyrings
curl -fsSL https://deb.nodesource.com/gpgkey/nodesource-repo.gpg.key -o /tmp/nodesource.asc
gpg --show-keys --with-colons /tmp/nodesource.asc | grep -q "^fpr:::::::::${fpr}:"
gpg --dearmor < /tmp/nodesource.asc > /etc/apt/keyrings/nodesource.gpg
rm /tmp/nodesource.asc

echo "deb [signed-by=/etc/apt/keyrings/nodesource.gpg] https://deb.nodesource.com/node_${NODE_MAJOR}.x nodistro main" \
  > /etc/apt/sources.list.d/nodesource.list
apt-get update
apt-get install -y --no-install-recommends nodejs
