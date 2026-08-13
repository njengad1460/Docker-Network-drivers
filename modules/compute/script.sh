
#!/bin/bash
set -eux

# Add Docker's official GPG key and repository (non-interactive)
apt-get update -y
apt-get install -y ca-certificates curl gnupg lsb-release

install -m 0755 -d /etc/apt/keyrings
# Download and dearmor Docker's GPG key so apt can use it as a keyring
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /etc/apt/keyrings/docker.gpg
chmod a+r /etc/apt/keyrings/docker.gpg

# Add the repository to Apt sources (allow shell expansions)
tee /etc/apt/sources.list.d/docker.list <<EOF
deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable
EOF

apt-get update -y
apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# Ensure docker group exists and add ubuntu user to it (non-root docker usage)
groupadd -f docker || true
usermod -aG docker ubuntu || true

# Enable and start docker service
systemctl enable --now docker

exit 0
