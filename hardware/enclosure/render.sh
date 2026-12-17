#!/bin/sh
# Rendert die Explosionsbilder nach renders/ (PNG, 1000 × 750).
# Aufruf aus hardware/enclosure:  sh render.sh
set -e
cd "$(dirname "$0")"
img() { f=$1; out=$2; cam=$3; shift 3; echo "→ renders/$out"
  openscad --backend=manifold --render --imgsize=1000,750 --colorscheme=Tomorrow --camera=$cam --projection=p "$@" -o "renders/$out" "$f" >/dev/null 2>&1; }
img sos-01/sos01.scad a_explosion.png  40,18,22,60,0,30,320 -D 'variante="A"'  -D 'teil="explosion"'
img sos-01/sos01.scad a2_explosion.png 34,18,10,60,0,30,240 -D 'variante="A2"' -D 'teil="explosion"'
img gateway/gateway.scad gw_explosion.png 33,20,10,60,0,30,260 -D 'teil="explosion"'
