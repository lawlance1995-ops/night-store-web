Set-Location D:\night-store-web
git add index.pck index.html index.js index.wasm index.png index.icon.png index.apple-touch-icon.png index.audio.worklet.js *> push-camwin.log
git commit -m "edge pan + window stretch (canvas_items keep)" *>> push-camwin.log
git push *>> push-camwin.log
"exit=$LASTEXITCODE" | Out-File push-camwin-exit.txt
git log --oneline -1 *>> push-camwin.log
