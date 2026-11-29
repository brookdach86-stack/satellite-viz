@echo off
cd /d "%~dp0"
netstat -ano | findstr ":8080 " | findstr "LISTENING" >nul 2>&1
if %errorlevel%==0 goto open
start /b node server.js
timeout /t 1 /nobreak >nul
:open
start "" http://localhost:8080