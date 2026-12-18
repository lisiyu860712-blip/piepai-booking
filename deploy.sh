#!/bin/bash
set -e
mkdir -p ~/pp/public/ip && cd ~/pp
for f in index.html branch.html manifest.json icon.svg; do curl -fsSL -H "Accept: application/vnd.github.raw" "https://api.github.com/repos/lisiyu860712-blip/piepai-booking/contents/$f?ref=main" -o "public/$f"; done
python3 -c 'import re,base64;s=open("public/index.html",encoding="utf8").read();[open("public/ip/"+k+".webp","wb").write(base64.b64decode(b)) for k,b in re.findall(r"\"(\w+)\": \"data:image/webp;base64,([A-Za-z0-9+/=]+)\"",s)]'
echo '{"hosting":{"public":"public","headers":[{"source":"**","headers":[{"key":"Cache-Control","value":"no-cache"}]}]}}' > firebase.json
ls -la public public/ip
firebase deploy --only hosting --project piepai-booking --non-interactive
echo DEPLOY_DONE
