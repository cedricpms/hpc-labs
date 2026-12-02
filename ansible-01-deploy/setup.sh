#!/bin/bash
exec >/var/log/lab-setup.log 2>&1
set -x
export DEBIAN_FRONTEND=noninteractive
apt-get update -qq && apt-get install -y -qq ansible nginx >/dev/null
mkdir -p /root/deploy/roles/status/{tasks,templates,handlers} && cd /root/deploy
cat > site.yml <<'EOF'
- hosts: localhost
  connection: local
  become: true
  roles: [statuspage]
EOF
cat > roles/status/tasks/main.yml <<'EOF'
- name: Install nginx
  ansible.builtin.package: { name: nginx, state: present }
- name: Site config
  ansible.builtin.template: { src: site.conf.j2, dest: /etc/nginx/conf.d/status.conf }
  notify: restart nginx
- name: Status page
  ansible.builtin.copy: { content: "{{ status_text }}\n", dest: /usr/share/nginx/html/status.html }
- name: Nginx running
  ansible.builtin.service: { name: nginx, state: started, enabled: true }
EOF
cat > roles/status/handlers/main.yml <<'EOF'
- name: Restart nginx
  ansible.builtin.service: { name: nginx, state: restarted }
EOF
printf 'server {\n  listen {{ status_port }};\n  root /usr/share/nginx/html;\n}\n' > roles/status/templates/site.conf.j2
touch /tmp/lab-ready
