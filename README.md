# Socle de maintenance client - SAE 5.02

Kawtar Lakhr - BUT3 R&T Cybersecurite - IUT de Roanne

Deploie en une commande Ansible un socle de maintenance pour un nouveau client :
supervision (Zabbix), bastion (Guacamole), logs (Alloy, Loki, Grafana) et wiki (DokuWiki).

## Architecture

| VM | IP | Role |
|---|---|---|
| vm-control | 192.168.56.10 | Ansible, Vault |
| vm-app | 192.168.56.11 | Docker Compose : tous les services |
| vm-backup | 192.168.56.12 | Sauvegardes, test de restauration |

Reseaux Docker sur vm-app :

| Reseau | Contenu |
|---|---|
| socle_front | nginx -> zabbix-web, guacamole, grafana, dokuwiki |
| socle_back (interne) | applis -> postgres, zabbix-server, guacd, loki |
| socle_admin | zabbix-server, guacd, alloy -> equipements du client |

Seul nginx est expose (80 -> 443). PostgreSQL n'est jamais expose.

## Roles

common, firewall, docker, nginx, postgres, zabbix, guacamole, logs, wiki, backup
(+ equipement_simule : conteneur qui joue un pare-feu client, labo uniquement)

## Utilisation (sur vm-control, dans /vagrant)

```bash
bash scripts/init-vault.sh          # une seule fois : genere et chiffre les mots de passe
source ~/.bashrc
ansible-playbook site.yml           # installe tout (client1)
ansible-playbook backup.yml         # sauvegarde maintenant
ansible-playbook restore.yml        # teste la restauration sur vm-backup
ansible-playbook verify.yml         # tests automatiques
```

Nouveau client : copier `clients/client1.yml` en `clients/client2.yml`, le remplir, puis
`ansible-playbook site.yml -e client=client2`.

Mots de passe : `ansible-vault view group_vars/all/vault.yml`

## Acces (poste Windows)

Ajouter dans `C:\Windows\System32\drivers\etc\hosts` (ou lancer `3-ajouter-hosts.bat` en administrateur) :

```
192.168.56.11 socle.lan zabbix.socle.lan guacamole.socle.lan grafana.socle.lan wiki.socle.lan
```

| Service | URL | Compte |
|---|---|---|
| Accueil | https://socle.lan | - |
| Zabbix | https://zabbix.socle.lan | Admin |
| Guacamole | https://guacamole.socle.lan | guacadmin |
| Grafana | https://grafana.socle.lan | admin |
| Wiki | https://wiki.socle.lan | admin |

## Tests (verify.yml)

1. Ports 80/443 ouverts - 2. HTTP redirige vers HTTPS - 3. Chaque service repond en HTTPS -
4. Port 5432 ferme - 5. Equipements crees dans Zabbix - 6. Equipement simule vu en ligne -
7. Une connexion Guacamole par equipement - 8. Un log syslog arrive dans Loki -
9. Fiche client dans le wiki - 10. Sauvegarde presente sur vm-backup

## Qualite

GitHub Actions lance yamllint et ansible-lint (profil production) a chaque push.
