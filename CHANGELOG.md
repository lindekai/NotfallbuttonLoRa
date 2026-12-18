# Changelog

Alle relevanten Änderungen an diesem Projekt werden hier dokumentiert.
Format angelehnt an [Keep a Changelog](https://keepachangelog.com/de/1.1.0/).

## [Unveröffentlicht]

### Hinzugefügt
- Projektauftrag `CODE.md` (vormals `NotfallbuttonLoRa_CODE.md`, Stand 2026-11-12).
- `README.md` mit Projektzweck, Status und Grundregeln.
- `.gitignore` für macOS-Dateien, Secrets, lokale Konfiguration und Build-Artefakte.
- `CHANGELOG.md`.
- SOS-01 Variante `A3`: wie A, aber flacher Deckel ohne Mulde; die Kappe sitzt 1 mm versenkt in einem Loch mit Fase (`kappe_versenkt`). Boden und Kappe wie A, eigener Deckel `sos01_A3_vorne.stl`. Entwurf, Druck im Test.
- `CODE.md` Abschnitt 17: Totmannschaltung als Zeitalarm vorgesehen (Details offen); Ruhe- und Lagealarm nur als Konzept notiert.
- `docs/hardware-inventory.md`: Erfassungsbogen für Phase 0 mit Sicherheitshinweisen, Identifikationsmerkmalen und Tabelle je Board (alle Werte `OFFEN`).
- Grafiken unter `docs/images/` (SVG, automatisch hell/dunkel): Banner, Architektur, Bedienung und Vibrationsmuster, Alarm- und Eskalationsablauf.
- `CODE.md` §16: Ergänzungen zu 3D-druckbaren Gehäusen, Darstellung im Repository und Autorschaft.
- Hardware-Inventur um 3D-Drucker ergänzt.
- `LICENSE`: MIT-Lizenz.
- `firmware/hw-probe/`: board-unabhängiger ESP32-Info-Sketch für Phase 0 (keine GPIOs, kein Funk) mit Flash- und Ausleseanleitung; noch nicht kompiliert/getestet.

- `docs/anleitung/`: Gerüst der Nachbau-Anleitung für das gesamte System (Kapitel 00–14), Kapitel 00 Überblick in erster Fassung.
- `CODE.md` §16: vollständige Nachbau-Anleitung als Projektbestandteil.
- `docs/arbeitsplan.md`: freigegebener Arbeitsplan (Schritte 1–7, 2a, 2b) mit Stand je Schritt.
- Hardware-Inventur: gemessene Maße von Board, Akku, Antenne und SOS-Taster als Grundlage für die Gehäuse.
- `hardware/enclosure/`: parametrische OpenSCAD-Gehäuse für SOS-01 (Varianten A und A2, Clip oder Öse) und die Gateways (G1 Wand, G2 mit Fuß), zentrale Maßdatei, Export-Skript, druckfertige STL und Renderbilder; Entwurf 1, noch nicht gedruckt.
- Gehäuse Entwurf 2: Antennendurchmesser, Akkustecker unter der Platine, USB-Höhe und RST gemessen, Displaylage aus Foto; Akkufach mit Kabelraum an der USB-Wand. Hardware-Inventur um Board-Aufdruck (`WiFi_LoRa_32_V2`, `868-915`) und Lage der Anschlüsse ergänzt.
- `hardware/enclosure/passprobe/`: Passprobe aus Board-Rahmen (Display, USB, RST, Sitz) und Toleranz-Plättchen (Kappe, Taster, Antenne, Einsatz, Schraube) zum schnellen Prüfen vor dem Gehäusedruck.
- Gateway-Gehäuse mit SMA-Einbaubuchse als Standard (4-mm-Wand, Sechskant-Tasche gegen Mitdrehen), Tülle für die biegsame Antenne bleibt als Option; SMA-Maße in der Inventur.
- SOS-01-Taster überarbeitet: Leerweg als Parameter `kappe_leerweg`, Kappe je Variante in drei Längen (`kappe_kurz`, `kappe`, `kappe_lang`); A: Kappe 1 mm über dem Muldenboden; A2: Brücke 3 mm hinter dem Taster, Beinchenlöcher statt Schlitze, Tasche unten geschlossen, Deckelrippe hält den Taster, Laschen der Kappe bis unter den Deckel, Tasterachse auf 12 mm.
- `hardware/enclosure/ansichten/`: 3D-Viewer, Tasterseite (Mechanik-Animation, Schaltplan, Breadboard) und Konzept-Mockups als lokale HTML-Seiten; `render.sh` und `ansichten/viewer_daten.sh` zum Neuerzeugen von Renderbildern und Viewer-Daten.

### Geändert
- Gehäuse Entwurf 3 nach erster Passprobe: eigener Parameter `board_spiel` (0,2 mm je Seite statt 0,5), Displayfenster gemessen versetzt und auf 24,7 mm gekürzt, Schraubendome mit Kernloch für selbst geschnittenes M2-Gewinde (`befestigung`, `gewinde_kern_d`; Gewindeeinsatz bleibt als Option). Toleranz-Plättchen mit drei Kernloch-Domen (1,5/1,6/1,7) statt Einsatzdom.
- `README.md` neu gestaltet: Banner, Status-Badges, eingebundene Grafiken, Geräte, Gehäuse, Phasenübersicht, Autor.

### Behoben
- SOS-01-Deckel (A, A2, A3): Die Platine rutschte von den Niederhaltern, weil im Deckel auf Platinenhöhe nichts sie seitlich hielt (Kanal zur Antenne, bei A 24 mm frei zum Taster). Neu: zwei Haken an der Antennenseite (Block über der Platine, 1-mm-Nase an der Kante) und bei A/A3 ein 2 mm dicker Anschlag am Platinenende. Deckel-STL neu exportiert; Boden und Kappen unverändert.
- Explosionsdarstellung SOS-01 Variante A (Render `a_explosion.png` und 3D-Viewer): Die Kappe war über dem Deckel gezeigt und sah dadurch aus, als werde sie von außen aufgesteckt. Sie liegt jetzt zwischen Deckel und Taster, mit dem Flansch nach unten. Die Kappe wird von innen eingesetzt; README-Text entsprechend präzisiert. Am Modell und an den STLs hat sich nichts geändert.
- SOS-01-Tasterkappen (A und A2, alle drei Längen) wurden in Einbaulage statt in Drucklage exportiert: A stand auf dem Stiel, A2 lag auf der Seite. Neues Modul `kappe_drucklage()` legt die Fingerfläche auf die Druckplatte; STL mit OpenSCAD 2026.12.14 neu exportiert. Drucktabelle ergänzt: A ohne Stützen, A2 mit Stützen von der Druckplatte unter den Laschen; PLA reicht für Probedrucke.
