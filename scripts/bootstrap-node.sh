#!/bin/bash
# vm-app / vm-backup : mot de passe SSH autorise le temps de recevoir
# la cle de vm-control (le role common le desactive ensuite)
set -e
sed -i 's/^#\?PasswordAuthentication.*/PasswordAuthentication yes/' /etc/ssh/sshd_config
systemctl restart ssh
echo "$(hostname) pret"
