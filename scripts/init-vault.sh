#!/bin/bash
# A lancer UNE fois sur vm-control : bash /vagrant/scripts/init-vault.sh
# Genere tous les mots de passe du socle et les chiffre avec ansible-vault.
set -euo pipefail
cd /vagrant
VF=group_vars/all/vault.yml

if [ -f "$VF" ]; then
  echo "$VF existe deja. Pour le lire : ansible-vault view $VF"
  exit 0
fi

if [ ! -f ~/.vault_pass ]; then
  read -rsp "Choisis le mot de passe Vault : " P; echo
  printf '%s\n' "$P" > ~/.vault_pass
  chmod 600 ~/.vault_pass
fi

gen() { openssl rand -base64 32 | tr -dc 'A-Za-z0-9' | head -c 20; }
TMP=$(mktemp)
cat > "$TMP" <<VARS
---
vault_postgres_password: "$(gen)"
vault_zabbix_db_password: "$(gen)"
vault_guacamole_db_password: "$(gen)"
vault_zabbix_admin_password: "$(gen)"
vault_guacadmin_password: "$(gen)"
vault_grafana_admin_password: "$(gen)"
vault_wiki_admin_password: "$(gen)"
vault_equipements_password: "$(gen)"
VARS
# Le fichier en clair ne passe jamais par le dossier partage
ansible-vault encrypt "$TMP" --vault-password-file ~/.vault_pass --output "$VF"
shred -u "$TMP"

grep -q ANSIBLE_VAULT_PASSWORD_FILE ~/.bashrc || \
  echo 'export ANSIBLE_VAULT_PASSWORD_FILE=~/.vault_pass' >> ~/.bashrc

echo "OK : $VF cree et chiffre."
echo "Recharge le shell : source ~/.bashrc"
echo "Voir les mots de passe : ansible-vault view $VF"
