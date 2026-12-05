@echo off
setlocal
cd /d "%~dp0"
if not exist tools\cloudflared.exe goto missing
tools\cloudflared.exe tunnel --no-autoupdate --protocol http2 --url http://127.0.0.1:8000 --allowed-mail ilyapogorelovckiy@gmail.com
pause
exit /b
:missing
echo Download official cloudflared-windows-amd64.exe from Cloudflare.
echo Save it as tools\cloudflared.exe, then run this file again.
pause
exit /b 1
