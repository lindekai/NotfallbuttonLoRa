# Ansichten im Browser

| Seite | Inhalt |
|---|---|
| [`viewer.html`](viewer.html) | 3D-Viewer: SOS-01 (A, A2) und Gateway, drehbar, mit Explosion und Attrappen von Board, Akku und Antenne |
| [`taster.html`](taster.html) | SOS-Taster: animierter Schnitt durch A und A2 mit Hub, Haltung der Kappe, Schaltplan, Breadboard, offene Punkte |
| [`passprobe1.html`](passprobe1.html) | Auswertung der ersten Passprobe (2026-12-14): Displayfenster alt/neu maßstäblich, Board-Spiel, Prüfprotokoll, Ausblick Passprobe 2 |
| [`konzepte.html`](konzepte.html) | erste Konzept-Mockups (Stand vor der Auswahl; B und C wurden verworfen) |

GitHub zeigt HTML-Dateien nur als Quelltext. Zum Ansehen das Repository klonen und lokal öffnen:

```sh
cd hardware/enclosure/ansichten
python3 -m http.server 8765
# dann im Browser: http://localhost:8765/viewer.html
```

`taster.html`, `passprobe1.html` und `konzepte.html` lassen sich auch direkt als Datei öffnen. Der Viewer braucht den lokalen Webserver, weil er `models.json` nachlädt. Schriften und three.js kommen aus einem CDN, dafür ist eine Internetverbindung nötig.

Nach Änderungen an den Modellen die Viewer-Daten neu bauen:

```sh
cd hardware/enclosure
sh ansichten/viewer_daten.sh
```
