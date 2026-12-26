@echo off
cd /d D:\night-store-web
"C:\Program Files\Git\cmd\git.exe" push -u origin main
echo PUSH_EXIT=%ERRORLEVEL%
pause
