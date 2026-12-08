@echo off
title SAE 5.02 - Noms des services
net session >nul 2>&1 || (echo Clic droit sur ce fichier puis "Executer en tant qu'administrateur" & pause & exit /b 1)
findstr /c:"zabbix.socle.lan" C:\Windows\System32\drivers\etc\hosts >nul && (echo Deja present.) || (echo 192.168.56.11 socle.lan zabbix.socle.lan guacamole.socle.lan grafana.socle.lan wiki.socle.lan>> C:\Windows\System32\drivers\etc\hosts & echo Ajoute.)
ipconfig /flushdns >nul
echo Ouvre https://socle.lan dans ton navigateur (accepte le certificat auto-signe).
pause
