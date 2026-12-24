#!/bin/bash
# Prepara la carpeta app/ a partir del juego web y empaqueta la versión de Windows
set -e
cd "$(dirname "$0")"
SRC=${SRC:-..}
rm -rf app && mkdir -p app/lib/three/addons/utils app/fonts
cp "$SRC"/index.html "$SRC"/*.mp3 "$SRC"/favicon.ico "$SRC"/mapa.jpg app/
cp -r "$SRC"/icons app/
cp node_modules/three/build/three.module.min.js app/lib/three/
cp node_modules/three/examples/jsm/utils/BufferGeometryUtils.js app/lib/three/addons/utils/
cp node_modules/@fontsource/press-start-2p/files/press-start-2p-latin-400-normal.woff2 node_modules/@fontsource/vt323/files/vt323-latin-400-normal.woff2 app/fonts/
cat > app/fonts/fonts.css <<'CSS'
@font-face{font-family:'Press Start 2P';font-style:normal;font-weight:400;font-display:swap;src:url(press-start-2p-latin-400-normal.woff2) format('woff2')}
@font-face{font-family:'VT323';font-style:normal;font-weight:400;font-display:swap;src:url(vt323-latin-400-normal.woff2) format('woff2')}
CSS
cp icono.png app/
sed -i '/<link rel="preconnect"[^>]*>/d' app/index.html
sed -i 's#https://cdn.jsdelivr.net/npm/three@0.170.0/build/three.module.min.js#./lib/three/three.module.min.js#; s#https://cdn.jsdelivr.net/npm/three@0.170.0/examples/jsm/#./lib/three/addons/#; s#<link href="https://fonts.googleapis.com[^>]*>#<link href="fonts/fonts.css" rel="stylesheet">#' app/index.html
if grep -q "https://" app/index.html; then grep -o "https://[^\"' ]*" app/index.html | sort -u; fi
rm -rf out && npx @electron/packager . Gnomicidio --platform=win32 --arch=x64 --out=out --overwrite --asar --app-copyright="CBY Studios" \
  --ignore='^/out' --ignore='^/build.sh' --ignore='^/icono' --ignore='^/node_modules/(three|@fontsource|resedit|@electron)' --ignore='^/prueba' --ignore='\.zip$' --ignore='^/smoke' --ignore='^/menu' --ignore='^/seticon'
node seticon.js out/Gnomicidio-win32-x64/Gnomicidio.exe icono.ico
