Set-Location D:\night-store-web
git add index.html index.js index.wasm index.pck index.png index.icon.png index.apple-touch-icon.png index.audio.worklet.js .nojekyll
git commit -m "env wow pass" *> D:\night-store-web\push-envwow.log
git push origin main *>> D:\night-store-web\push-envwow.log
"exit=$LASTEXITCODE" >> D:\night-store-web\push-envwow.log
