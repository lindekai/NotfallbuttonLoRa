#!/bin/sh
# Exportiert alle Druckteile in Drucklage nach stl/ (binäres STL).
# Aufruf aus hardware/enclosure:  sh export.sh
set -e
cd "$(dirname "$0")"
mkdir -p stl
ex() { f=$1; out=$2; shift 2; echo "→ stl/$out"; openscad --backend=manifold --export-format=binstl "$@" -o "stl/$out" "$f" >/dev/null 2>&1; }
for v in A A2; do
  for t in vorne hinten kappe clip oese; do
    ex sos-01/sos01.scad "sos01_${v}_${t}.stl" -D "variante=\"$v\"" -D "teil=\"$t\""
  done
  # Kappen mit kürzerem/längerem Stiel: Leerweg 0,4 bzw. 0 mm statt 0,2
  ex sos-01/sos01.scad "sos01_${v}_kappe_kurz.stl" -D "variante=\"$v\"" -D 'teil="kappe"' -D 'kappe_korr=-0.2'
  ex sos-01/sos01.scad "sos01_${v}_kappe_lang.stl" -D "variante=\"$v\"" -D 'teil="kappe"' -D 'kappe_korr=0.2'
done
# A3: eigener Deckel; Boden und Kappen sind dieselben wie bei A
ex sos-01/sos01.scad "sos01_A3_vorne.stl" -D 'variante="A3"' -D 'teil="vorne"'
for t in vorne hinten fuss; do
  ex gateway/gateway.scad "gateway_${t}.stl" -D "teil=\"$t\"" -D 'puffer_akku=true'
done
for t in rahmen toleranz; do
  ex passprobe/passprobe.scad "passprobe_${t}.stl" -D "teil=\"$t\""
done
