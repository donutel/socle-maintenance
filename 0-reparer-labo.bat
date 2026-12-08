@echo off
title SAE 5.02 - Reparation VirtualBox (VM inaccessibles)
pushd "C:\Program Files\Oracle\VirtualBox"
echo === VM enregistrees ===
VBoxManage list vms
echo.
echo === Retrait des VM ^<inaccessible^> (les fichiers ne sont PAS supprimes) ===
for /f "tokens=2 delims={}" %%u in ('VBoxManage list vms ^| findstr /i "inaccessible"') do (
  echo Retrait {%%u}
  VBoxManage unregistervm %%u
)
echo.
echo === VM restantes ===
VBoxManage list vms
popd
echo.
echo Relance : vagrant up
pause
