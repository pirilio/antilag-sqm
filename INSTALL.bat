@echo off
setlocal
title Anti-Lag - Setup
echo.
echo   ANTI-LAG  -  SQM for GL.iNet
echo.
echo   1 Italiano   2 English   3 Espanol   4 Francais   5 Deutsch
echo.
choice /c 12345 /n /m "  1-5: "
set "N=%errorlevel%"
set "LNG=en"
set "M_ZIP=Extract the whole ZIP first, then run INSTALL.bat again."
set "M_SSH=OpenSSH Client is missing. Installing it: answer YES to the Windows prompt."
set "M_NOSSH=OpenSSH was not installed. Add it from Optional features, then run this again."
if "%N%"=="1" set "LNG=it" & set "M_ZIP=Prima estrai tutto lo ZIP, poi riapri INSTALL.bat." & set "M_SSH=Manca il Client OpenSSH. Lo installo: rispondi SI alla richiesta di Windows." & set "M_NOSSH=OpenSSH non installato. Aggiungilo da Funzionalita facoltative e riprova."
if "%N%"=="3" set "LNG=es" & set "M_ZIP=Primero extrae todo el ZIP y vuelve a abrir INSTALL.bat." & set "M_SSH=Falta el cliente OpenSSH. Se instala ahora: responde SI a Windows." & set "M_NOSSH=OpenSSH no instalado. Anadelo desde Caracteristicas opcionales."
if "%N%"=="4" set "LNG=fr" & set "M_ZIP=Extrayez d'abord tout le ZIP, puis relancez INSTALL.bat." & set "M_SSH=Le client OpenSSH manque. Installation : repondez OUI a Windows." & set "M_NOSSH=OpenSSH non installe. Ajoutez-le dans les fonctionnalites facultatives."
if "%N%"=="5" set "LNG=de" & set "M_ZIP=Zuerst das ganze ZIP entpacken, dann INSTALL.bat erneut starten." & set "M_SSH=OpenSSH-Client fehlt. Wird installiert: Windows-Abfrage mit JA bestaetigen." & set "M_NOSSH=OpenSSH nicht installiert. Unter Optionale Features hinzufuegen."

if not exist "%~dp0app\AntiLag.hta" goto zip

set "SSH=%SystemRoot%\System32\OpenSSH\ssh.exe"
if exist "%SystemRoot%\Sysnative\OpenSSH\ssh.exe" set "SSH=%SystemRoot%\Sysnative\OpenSSH\ssh.exe"
if exist "%SSH%" goto copia
echo.
echo   %M_SSH%
powershell -NoProfile -Command "Start-Process powershell -Verb RunAs -Wait -ArgumentList '-NoProfile -Command Add-WindowsCapability -Online -Name OpenSSH.Client~~~~0.0.1.0'"
if not exist "%SSH%" goto nossh

:copia
set "DEST=%LOCALAPPDATA%\AntiLag"
if not exist "%DEST%" mkdir "%DEST%"
copy /y "%~dp0app\*" "%DEST%\" >nul
>"%APPDATA%\antilag_lang.txt" echo %LNG%
wscript "%DEST%\setup.vbs" %LNG%
exit /b

:zip
echo.
echo   %M_ZIP%
pause
exit /b

:nossh
echo.
echo   %M_NOSSH%
pause
exit /b
