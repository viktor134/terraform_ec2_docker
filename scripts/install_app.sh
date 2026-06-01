#!/bin/bash


exec > >(tee /var/log/user-data.log|logger -t user-data -s 2>/dev/console) 2>&1

echo "=== Starting Bootstrapping ==="


apt-get remove -y docker.io docker-compose docker-compose-v2 docker-doc podman-docker containerd runc | cut -f1


apt-get update
apt-get install -y ca-certificates curl
install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
chmod a+r /etc/apt/keyrings/docker.asc

# --- FIXED SECTION ---
# Source the file to load variables directly into the shell environment
. /etc/os-release


OS_CODENAME=$UBUNTU_CODENAME
if [ -z "$OS_CODENAME" ]; then
    OS_CODENAME=$VERSION_CODENAME
fi

ARCH=$(dpkg --print-architecture)


cat <<EOF > /etc/apt/sources.list.d/docker.sources
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $OS_CODENAME
Components: stable
Architectures: $ARCH
Signed-By: /etc/apt/keyrings/docker.asc
EOF


apt-get update
apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin


systemctl start docker
systemctl enable docker

