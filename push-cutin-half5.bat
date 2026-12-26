@echo off
cd /d D:\night-store-web
git add -A
git commit -m "cutin half-body five heroes"
git push origin main > push.log 2>&1
echo DONE >> push.log
