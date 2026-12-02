#!/bin/bash
exec >/var/log/lab-setup.log 2>&1
set -x
export DEBIAN_FRONTEND=noninteractive
apt-get update -qq && apt-get install -y -qq gpg curl lsb-release >/dev/null
curl -fsSL https://apt.releases.hashicorp.com/gpg | gpg --dearmor -o /usr/share/keyrings/hashicorp.gpg
echo "deb [signed-by=/usr/share/keyrings/hashicorp.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" > /etc/apt/sources.list.d/hashicorp.list
apt-get update -qq
apt-get install -y -qq packer >/dev/null
mkdir -p /root/packer-lab && cd /root/packer-lab
cat > node.pkr.hcl <<'EOF'
packer {
  required_plugins {
    docker = { source = "github.com/hashicorp/docker", version = "~> 1" }
  }
}
variable "git_sha" {
  type    = string
  default = "unknown"
}
source "docker" "rocky" {
  image  = "rockylinux:9"
  commit = true
}
build {
  sources = ["source.docker.rocky"]
  provisioner "shell" {
    inline = ["dnf install -y numactl", "echo built-by-packer > /etc/image-release"]
  }
  post-processor "docker-tag" {
    repository = "hpc-node"
    tags       = ["dev"]
  }
}
EOF
touch /tmp/lab-ready
