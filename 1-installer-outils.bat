@echo off
title SAE 5.02 - Installation des outils
echo === Installation de VirtualBox, Vagrant et Git ===
echo Accepte les fenetres "Oui" de Windows (droits administrateur).
echo.
winget install -e --id Oracle.VirtualBox --accept-package-agreements --accept-source-agreements
winget install -e --id Hashicorp.Vagrant --accept-package-agreements --accept-source-agreements
winget install -e --id Git.Git --accept-package-agreements --accept-source-agreements
echo.
echo === Termine. REDEMARRE le PC, puis lance 2-lancer-labo.bat ===
pause
