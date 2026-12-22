@echo off
setlocal
cd /d "%~dp0"
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0bin\jekyll_local.ps1" build
start "" "http://127.0.0.1:4000/"
cd /d "%~dp0_site"
python -m http.server 4000 --bind 127.0.0.1
