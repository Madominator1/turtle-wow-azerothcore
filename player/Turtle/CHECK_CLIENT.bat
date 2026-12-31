@echo off
for %%I in ("%~dp0.") do set "JEU=%%~dpI"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0CheckClient.ps1" "%JEU:~0,-1%"
