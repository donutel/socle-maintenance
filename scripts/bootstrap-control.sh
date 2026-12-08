#!/bin/bash
# vm-control : Ansible + outils de qualite + cle SSH de deploiement
set -e
export DEBIAN_FRONTEND=noninteractive
apt-get update -q
apt-get install -y -q ansible ansible-lint yamllint git python3-pip sshpass

# Cle SSH de l'utilisateur vagrant (sert a Ansible)
if [ ! -f /home/vagrant/.ssh/id_ed25519 ]; then
  sudo -u vagrant ssh-keygen -t ed25519 -N "" -C "ansible@vm-control" -f /home/vagrant/.ssh/id_ed25519
fi


# Resolution des noms dans le labo
grep -q vm-app /etc/hosts || cat >> /etc/hosts <<HOSTS
192.168.56.11 vm-app
192.168.56.12 vm-backup
HOSTS

echo "vm-control pret : $(ansible --version | head -1)"
