# Hardware-Inventur (Phase 0)

> Status: **Erfassungsbogen – noch nicht ausgefüllt.**  
> Alle Werte gelten erst als belegt, wenn sie durch Aufdruck, Foto, Verpackung oder serielle Ausgabe nachgewiesen sind. Bis dahin: `OFFEN`.

## Sicherheitshinweise vor dem ersten Anschließen

- **Niemals mit LoRa senden ohne angeschlossene Antenne** – das kann den Funkchip beschädigen. Der Info-Sketch aus Schritt 3 sendet nicht; trotzdem Antenne grundsätzlich vor dem Einschalten anschließen.
- Zunächst **kein Akku, kein Taster, kein Motor** anschließen. Nur Micro-USB an den Rechner.
- Abschirmblech (Metalldeckel) über dem Funkchip **nicht entfernen**.
- Anleitung zum Info-Sketch: [`firmware/hw-probe/`](../firmware/hw-probe/README.md).
- Datenkabel verwenden (reine Ladekabel werden vom Rechner nicht als serieller Port erkannt).

## Identifikationshinweise

Die folgenden Hinweise sind **Orientierung, keine Festlegung**. Entscheidend ist, was auf dem jeweiligen Board steht.

| Merkmal | Wo nachsehen | Warum relevant |
|---|---|---|
| Revisionsaufdruck (z. B. „V2“, „V2.1“, „V3“) | Platinenunterseite, Siebdruck neben Logo | Bestimmt Board-Definition und Pinbelegung |
| Frequenzangabe (z. B. „868“, „915“, „433“, „470–510“) | Aufkleber auf Board oder Antistatikbeutel, Bestellunterlagen, Antenne | Nur eine **EU-868-Variante** darf in Deutschland betrieben werden |
| Bauform USB-Buchse | Board | Micro-USB passt zu älteren Revisionen; bestätigt allein aber keine Revision |
| USB-UART-Chip (Beschriftung, z. B. „CP2102“, „CH9102“) | kleiner Chip nahe der USB-Buchse, Lupe/Handykamera | Bestimmt den nötigen USB-Treiber unter macOS |
| Antennenanschluss (U.FL/IPEX-Buchse, SMA, Pigtail) | Board und mitgelieferte Antenne | Passende Antenne je Frequenzband |
| Antennenbeschriftung / Länge | Antenne | Antenne muss zum Frequenzband passen |
| Display-Auflösung | Datenblatt / Aufdruck, später per OLED-Test | Layout der Statusanzeigen |

## Fotos

Je Board mindestens: Oberseite, Unterseite (Siebdruck lesbar), Nahaufnahme USB-UART-Chip, Antennenanschluss, ggf. Aufkleber/Verpackung.  
Fotos **nicht** ins Repository legen, wenn Seriennummern, Bestelldaten oder Adressen erkennbar sind. Ablage: lokal, Referenz hier nur als Dateiname.

## Erfassung je Board

Die Zuordnung zu den Rollen (`SOS-01`, `GW-PRAXIS`, `GW-HOME`, `TEST-04`) erfolgt erst nach der Inventur. Boards physisch mit Etikett **B1–B4** markieren.

| Feld | B1 | B2 | B3 | B4 |
|---|---|---|---|---|
| Revisionsaufdruck | OFFEN | OFFEN | OFFEN | OFFEN |
| Frequenzangabe (Quelle?) | OFFEN | OFFEN | OFFEN | OFFEN |
| LoRa-Chip (falls ablesbar/bekannt) | OFFEN | OFFEN | OFFEN | OFFEN |
| USB-UART-Chip | OFFEN | OFFEN | OFFEN | OFFEN |
| Antennenanschluss | OFFEN | OFFEN | OFFEN | OFFEN |
| Antenne (Beschriftung/Band) | OFFEN | OFFEN | OFFEN | OFFEN |
| Sichtbare Schäden / Besonderheiten | OFFEN | OFFEN | OFFEN | OFFEN |
| Foto-Dateinamen | OFFEN | OFFEN | OFFEN | OFFEN |
| macOS erkennt seriellen Port (Name) | OFFEN | OFFEN | OFFEN | OFFEN |
| Upload-Log: Zeile `Chip is …` | OFFEN | OFFEN | OFFEN | OFFEN |
| **Info-Sketch (Schritt 3):** Chipmodell | OFFEN | OFFEN | OFFEN | OFFEN |
| **Info-Sketch:** Chip-Revision | OFFEN | OFFEN | OFFEN | OFFEN |
| **Info-Sketch:** Flashgröße | OFFEN | OFFEN | OFFEN | OFFEN |
| **Info-Sketch:** MAC (nur letzte 3 Bytes eintragen) | OFFEN | OFFEN | OFFEN | OFFEN |
| Vorgesehene Rolle | OFFEN | OFFEN | OFFEN | OFFEN |

## Weitere Komponenten

| Komponente | Status | Notizen |
|---|---|---|
| LiPo-Akku (neu) | vorhanden, Maße gemessen | MakerFocus 1100 mAh, 3,7 V, 4,07 Wh (Aufdruck), mit Schutzschaltung. **47 × 28 × 8,5 mm** (ohne Kabel, dickste Stelle). **Polarität** am Board-Stecker geprüft: passt (2026-12-18). Stecker passt in die Board-Buchse, Akku lädt über Micro-USB am Board (2026-12-18). Ladestrom und Spannungsmessung in der Firmware: OFFEN / ZU MESSEN |
| SOS-Taster | vorhanden, Maße gemessen | Platinentaster **6,5 × 6,5 mm**, Höhe **5 mm** (ohne Pins), Stößel rund **Ø 3,2 mm**. Schließer/Öffner: OFFEN |
| ERM-Vibrationsmotor (iPhone 4 GSM) | OFFEN – noch nicht vorhanden; Maße, Spannung/Strom ZU MESSEN | Nur über MOSFET/Treiber mit Freilaufdiode, nie direkt am GPIO |
| 3D-Drucker | PETG möglich | Modell, Bauraum, Düse: OFFEN |
| Arduino IDE (Version) | OFFEN | |
| ESP32-Board-Paket / Heltec-Paket (Version) | OFFEN – erst nach Identifikation festlegen | |

## Gemessene Maße für das Gehäuse

Gemessen an einem Board mit Messschieber (2026-12-13); Board noch keiner Kennung B1–B4 zugeordnet. Grundlage für `hardware/enclosure/`.

| Bauteil | Maß | Hinweis |
|---|---|---|
| Heltec-Board inkl. OLED | **52 × 26 × 11 mm** (L × B × H) | Länge über USB-Buchse, Höhe ab Tisch bis höchste Stelle |
| Lage der Anschlüsse | Micro-USB, PRG und RST an einer Schmalseite; U.FL-Buchse an der gegenüberliegenden | laut Foto |
| Antenne | biegsamer Stab **46 mm**, Ø **3,6 mm**, an Koaxkabel **34 mm**, U.FL | gemessen; Frequenzband: OFFEN |
| Aufdruck Unterseite | `WiFi_LoRa_32_V2`, `868-915` | laut Foto; Revision V2 und Frequenzangabe belegt, EU-868-Parameter weiterhin zu prüfen |
| Akkustecker | unten an der USB-Seite, ragt **3,5 mm** unter die Platine; Einstecken von der Platinenmitte her | Höhe gemessen, Lage laut Foto (x 1–7, y 8,5–17 mm) |
| Micro-USB | Oberkante **2,5 mm** über Platine, Mitte ca. 13 mm von der RST-Kante, nahezu bündig | Höhe gemessen, Lage laut Foto |
| RST-Taster | Mitte **4 / 4 mm** von USB- und RST-Kante | gemessen |
| Display | schwarze Fläche in Längsrichtung x 19,8–44,5 mm ab USB-Kante (Mitte 32,15), Breite 14 mm, Mitte y 14,8 mm; Flachbandkabel auf der RST-Seite | Länge in der Passprobe gemessen (2026-12-14), y aus Foto |
| SMA-Antenne (Zubehör) | kurze Stabantenne an U.FL-auf-SMA-Einbaukabel; Buchse Gewinde **Ø 6 × 11 mm**, rund, Mutter **SW 8**; Antenne braucht 3 mm Gewinde | gemessen; Aufdruck „Ø3.5“ ist der Schrumpfschlauch, Frequenzband und Gewinn OFFEN (Vergleich in Phase 1) |

## Ergebnis Phase 0

OFFEN – wird nach Auswertung (Plan-Schritt 5) als ADR unter `docs/decisions/` festgehalten.
