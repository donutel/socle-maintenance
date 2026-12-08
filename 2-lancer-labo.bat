@echo off
title SAE 5.02 - Creation du labo
cd /d "%~dp0"
for /f %%r in ('powershell -NoProfile -Command "[math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory/1GB)"') do set RAM=%%r
echo RAM du PC : %RAM% Go
if %RAM% LSS 15 (set APP_RAM=4096) else (set APP_RAM=6144)
echo Memoire de vm-app : %APP_RAM% Mo
echo.
echo === Creation des 3 VM (10-15 min la premiere fois) ===
vagrant up || goto erreur
echo.
echo === Copie de la cle SSH de vm-control ===
vagrant ssh vm-control -c "bash /vagrant/scripts/copy-keys.sh" || goto erreur
echo.
echo === LABO PRET ===
vagrant status
pause
exit /b 0
:erreur
echo.
echo !!! ERREUR : copie tout ce texte et envoie-le a Claude !!!
pause
exit /b 1
