@echo off
rem CHECK_CLIENT: checks a 3.3.5a client (read-only). No Python needed.
rem Put this file and CheckClient.ps1 next to Wow.exe and double-click,
rem or drag the game folder onto this file.
if not exist "%~dp0CheckClient.ps1" (
  echo CheckClient.ps1 is missing: it must be in the same folder as this file.
  echo Il manque CheckClient.ps1 : il doit etre dans le meme dossier que ce fichier.
  pause
  exit /b 3
)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0CheckClient.ps1" "%~1"
