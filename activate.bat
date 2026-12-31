@echo off
title Aktifkan Menu Klik Kanan Klasik Windows 10
echo Mengubah pengaturan registry...
reg add HKCUSoftwareClassesCLSID{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}InprocServer32 f ve nul

echo Merestart Windows Explorer...
taskkill f im explorer.exe nul
start explorer.exe

echo Selesai! Menu klik kanan klasik sudah aktif.
pause
