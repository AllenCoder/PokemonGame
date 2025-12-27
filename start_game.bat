@echo off
title Pokemon Unite Game Server
color 0A

cd /d "%~dp0"
cls

echo ========================================================
echo       POKEMON UNITE - LOCAL GAME SERVER
echo ========================================================
echo.
echo [1] Looking for local network address...
echo.
ipconfig | findstr /i "IPv4"
echo.
echo [2] Starting server at port 8080...
echo.
echo     Please open the browser on your phone and enter:
echo     http://[YOUR_IP_ADDRESS]:8080/game.html
echo.
echo     (Example: http://192.168.3.53:8080/game.html)
echo.
echo ========================================================
echo Press Ctrl+C to stop the server.
echo.

:: Automatically open game in default browser
start http://localhost:8080/game.html

python -m http.server 8080 --bind 0.0.0.0
pause
