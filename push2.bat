@echo off
cd /d D:\night-store-web
"C:\Program Files\Git\cmd\git.exe" push origin main > D:\night-store-web\push2.log 2>&1
echo EXIT=%ERRORLEVEL% >> D:\night-store-web\push2.log
