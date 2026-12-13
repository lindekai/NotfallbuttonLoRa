#!/bin/sh
# Baut models.json für viewer.html: alle Teile in Einbaulage als binäres STL, base64-gebündelt.
# Aufruf aus hardware/enclosure:  sh ansichten/viewer_daten.sh
set -e
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
ex() { openscad --backend=manifold --export-format=binstl "$@" >/dev/null 2>&1; }
for v in A A2; do
  for t in vorne hinten kappe clip oese board akku antenne; do
    echo "→ ${v}_$t"; ex -D "variante=\"$v\"" -D "teil=\"e_$t\"" -o "$tmp/${v}_$t.stl" sos-01/sos01.scad
  done
done
for t in vorne hinten fuss board akku antenne; do
  echo "→ GW_$t"; ex -D "teil=\"e_$t\"" -D 'puffer_akku=true' -o "$tmp/GW_$t.stl" gateway/gateway.scad
done
python3 -I - "$tmp" ansichten/models.json <<'PY'
import base64, glob, json, os, sys
src, out = sys.argv[1], sys.argv[2]
d = {os.path.basename(f): base64.b64encode(open(f, 'rb').read()).decode() for f in sorted(glob.glob(os.path.join(src, '*.stl')))}
json.dump(d, open(out, 'w'))
print(len(d), 'Teile →', out)
PY
rm -rf "$tmp"
