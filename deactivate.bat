@echo off
title Kembalikan Menu Klik Kanan Windows 11
echo Menghapus pengaturan registry...
reg delete "HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}" /f >nul

echo Merestart Windows Explorer...
taskkill /f /im explorer.exe >nul
start explorer.exe

echo Selesai! Menu klik kanan Windows 11 sudah kembali.
pause
