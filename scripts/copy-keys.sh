#!/bin/bash
# A lancer une fois sur vm-control apres "vagrant up" :
#   vagrant ssh vm-control -c "bash /vagrant/scripts/copy-keys.sh"
set -e
for host in vm-app vm-backup; do
  sshpass -p vagrant ssh-copy-id -o StrictHostKeyChecking=accept-new \
    -i ~/.ssh/id_ed25519.pub vagrant@$host
  ssh -o BatchMode=yes vagrant@$host hostname
done
echo "Cles copiees : vm-control joint vm-app et vm-backup sans mot de passe"
