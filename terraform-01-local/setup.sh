#!/bin/bash
exec >/var/log/lab-setup.log 2>&1
set -x
export DEBIAN_FRONTEND=noninteractive
apt-get update -qq && apt-get install -y -qq gpg curl lsb-release >/dev/null
curl -fsSL https://apt.releases.hashicorp.com/gpg | gpg --dearmor -o /usr/share/keyrings/hashicorp.gpg
echo "deb [signed-by=/usr/share/keyrings/hashicorp.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" > /etc/apt/sources.list.d/hashicorp.list
apt-get update -qq
apt-get install -y -qq terraform >/dev/null
mkdir -p /root/tf-lab1 /root/tf-lab2 /root/tf-lab3
cat > /root/tf-lab1/main.tf <<'EOF'
resource "local_file" "inventory" {
  filename = "${path.module}/inventory.ini"
  content  = "[compute]\nnode01\n"
}
EOF
cat > /root/tf-lab3/main.tf <<'EOF'
variable "status_text" { type = string }
resource "local_file" "status" {
  filename = "/tmp/platform-status.txt"
  content  = "${var.status_txt}\n"
}
output "status_file" { value = local_file.status.path }
EOF
touch /tmp/lab-ready
