#!/bin/bash
set -e
mkdir -p ~/pp/public && cd ~/pp
R=https://raw.githubusercontent.com/lisiyu860712-blip/piepai-booking/main
for f in index.html branch.html manifest.json icon.svg; do curl -fsSL -H "Accept: application/vnd.github.raw" "https://api.github.com/repos/lisiyu860712-blip/piepai-booking/contents/$f?ref=main" -o "public/$f"; done
echo '{"hosting":{"public":"public","headers":[{"source":"**","headers":[{"key":"Cache-Control","value":"no-cache"}]}]}}' > firebase.json
ls -la public
firebase deploy --only hosting --project piepai-booking --non-interactive
echo DEPLOY_DONE
