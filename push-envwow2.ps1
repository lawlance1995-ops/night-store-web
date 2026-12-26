Set-Location D:\night-store-web
Remove-Item main.gd -ErrorAction SilentlyContinue
git add index.html index.js index.wasm index.pck index.png index.icon.png index.apple-touch-icon.png index.audio.worklet.js .nojekyll
git commit -m "env wow layer2 + FE battlefield" *> D:\night-store-web\push-envwow2.log
git push origin main *>> D:\night-store-web\push-envwow2.log
"exit=$LASTEXITCODE" >> D:\night-store-web\push-envwow2.log
