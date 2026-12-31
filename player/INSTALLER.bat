@echo off
if not exist "%~dp0Turtle\installer.ps1" (
  echo Copie TOUT le contenu de PLAYER.zip dans le dossier du jeu, puis recommence.
  echo Copy EVERYTHING of PLAYER.zip into the game folder, then try again.
  pause
  exit /b 1
)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0Turtle\installer.ps1" %*
