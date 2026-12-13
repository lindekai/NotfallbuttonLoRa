# Gehäuse (3D-Druck)

> **Status: Entwurf 2 (Taster überarbeitet), noch nicht gedruckt.** Alle Board-Maße sind gemessen oder aus Fotos mit dem Board als Maßstab abgeleitet. Der Vibrationsmotor fehlt noch (Platzhalter). Vor dem ersten Komplettdruck eine Passprobe drucken.

Parametrische OpenSCAD-Modelle für alle Geräte. Alle Maße stehen zentral in [`lib/masse.scad`](lib/masse.scad). Nach einer Messung nur dort ändern und neu exportieren.

| Gerät | Datei | Varianten | Außenmaß |
|---|---|---|---|
| `SOS-01` | [`sos-01/sos01.scad`](sos-01/sos01.scad) | `A`: Taster vorn · `A2`: Taster an der Stirnseite | A: 81 × 36,5 × 25 mm · A2: 68 (mit Rippen 71) × 36,5 × 25 mm |
| `GW-PRAXIS`, `GW-HOME` | [`gateway/gateway.scad`](gateway/gateway.scad) | G1: Laschen an die Wand · G2: Laschen an den Fuß | 66 × 40 × 25 mm, mit Laschen 90 mm breit |

<p align="center">
  <img src="renders/a2_explosion.png" alt="SOS-01 Variante A2 in Explosionsdarstellung: Deckel mit Displayfenster, Board und Akku als Attrappen, Boden mit Tasterbrücke, rote Tasterkappe an der Stirnseite, Clip-Platte darunter" width="32%">
  <img src="renders/a_explosion.png" alt="SOS-01 Variante A in Explosionsdarstellung: Deckel mit Tastermulde, rote Kappe darüber, Board und Akku, Boden mit Tastersockel, Clip-Platte" width="32%">
  <img src="renders/gw_explosion.png" alt="Gateway in Explosionsdarstellung: Deckel mit Lüftungsschlitzen, Board und Puffer-Akku, Boden mit Laschen und Antennenblock, Fuß für G2" width="32%">
</p>

## Passprobe – zuerst drucken

[`passprobe/passprobe.scad`](passprobe/passprobe.scad) druckt nur, was zum Prüfen nötig ist. Beide Teile zusammen brauchen rund 10 g PETG bei Volldruck (Rahmen 2,9 cm³, Plättchen 4,8 cm³), also deutlich weniger als ein Gehäuse. Druck ohne Stützen, Platte nach unten.

<p align="center"><img src="renders/passprobe.png" alt="Passprobe: oben der dünnwandige Board-Rahmen mit Displayfenster, RST-Loch, USB-Öffnung und Sichtfenstern; unten das Toleranz-Plättchen mit Kappenloch, Tastertasche, Kappenstiel, Antennenloch, Einsatzdom, Schraubenloch und separater Testscheibe" width="60%"></p>

**Board-Rahmen** (`passprobe_rahmen.stl`): Board mit dem Display nach unten einlegen.

| Prüfen | Passt, wenn … |
|---|---|
| Board in der Tasche | es ohne Druck hineinfällt und höchstens 0,5 mm wackelt |
| Displayfenster | die leuchtende Fläche ganz frei liegt (Board einschalten) |
| USB-Öffnung | der Stecker mit Überwurf ganz einrastet |
| RST-Loch | eine Büroklammer den Taster trifft und auslöst |
| Rahmenhöhe | der Akkustecker nicht über den Rand ragt |

**Toleranz-Plättchen** (`passprobe_toleranz.stl`), von links nach rechts:

| Element | Passt, wenn … |
|---|---|
| Kappenloch Ø 16,4 + Testscheibe Ø 16 | die Scheibe leicht durchgeht, ohne zu klemmen |
| Tastertasche 6,9 × 6,9 | der Platinentaster hineinfällt und nicht kippt |
| Kappenstiel mit Führung Ø 3,4 | er sich auf den Stößel setzen lässt, ohne den Taster auszulösen |
| Antennenloch Ø 3,9 | der Antennenstab sich durchschieben lässt und stehen bleibt |
| Dom mit Einsatzloch Ø 3,2 | der M2-Gewindeeinsatz sich mit dem Lötkolben gerade eindrücken lässt |
| Schraubenloch Ø 2,4 | eine M2-Schraube ohne Gewalt durchgeht |

Weicht etwas ab, den Wert in `lib/masse.scad` ändern (meist `spiel`, `kappe_loch`, `einsatz_d` oder eine Board-Lage) und neu exportieren.

## Aufbau

- Zwei Halbschalen mit Falz, Trennebene auf Höhe der Platinenunterseite.
- **Boden (`hinten`)**: Akkufach, Auflage für die Platine, Tastersockel bzw. Tasterbrücke, Motortasche (Platzhalter), bei den Gateways Laschen mit Langlöchern.
- **Deckel (`vorne`)**: Displayfenster mit Fase, Niederhalter für die Platine, Nadelloch für RST, Gewindeeinsätze.
- **USB** an der linken Stirnseite. **Antenne** bei SOS-01 innen im Kanal an der Oberseite. Bei den Gateways standardmäßig eine **SMA-Einbaubuchse** oben rechts (`antenne_typ = "sma"`): Wand dort 4 mm, innen eine Sechskant-Tasche für den festen Sechskant am Buchsenkörper, damit sich die Buchse mit rundem Gewinde nicht mitdreht. Alternativ `antenne_typ = "stab"`: mitgelieferte biegsame Antenne durch eine Tülle.
- **SOS-01 Rückseite**: Gürtelclip (`clip`) oder Platte mit Öse (`oese`). Beide werden von den drei Gehäuseschrauben gehalten und sind tauschbar.
- **Gateway G2**: der Fuß (`fuss`) wird mit den beiden Laschen verschraubt. Ohne Fuß ist es G1.

### Taster

Der Platinentaster (6,5 × 6,5 mm) sitzt in einer Tasche. Die gedruckte Kappe (Ø 16 mm) drückt mit einer Führung (Ø 3,4 mm) direkt auf den Stößel. Eine Feder gibt es nicht, der Taster stellt die Kappe selbst zurück. Der Hub ist klein: 0,2 mm Leerweg (`kappe_leerweg`) plus der Schaltweg des Tasters (typisch ca. 0,25 mm, nicht gemessen).

- **A**: Taster auf einem Sockel im Boden, Beinchen durch Schlitze. Die Kappe hängt mit einem runden Flansch Ø 19 unter dem Muldenboden, ihre Oberseite liegt 1 mm über dem Muldenboden und 1 mm unter der Gehäuseoberfläche.
- **A2**: Taster in einer Brücke quer über dem Motor (Achse 12 mm über der Unterseite). Hinter dem Taster 3 mm Material, acht Löcher für die Beinchen (beide Drehlagen), Tasche unten mit 0,8 mm Boden, oben hält eine Rippe im Deckel. Die Kappe hängt mit Laschen 20 × 16,5 mm innen an der Stirnwand, das Loch hat Ø 16,4.
- **Kappe in drei Längen**: Die Maßkette aus Boden, Sockel bzw. Brücke, Falz, Deckel und Kappe kann beim Druck um 0,2–0,3 mm abweichen. Deshalb gibt es je Variante `kappe_kurz` (Leerweg 0,4 mm), `kappe` (0,2 mm) und `kappe_lang` (0 mm). Im zugeschraubten Gehäuse prüfen: Die Kappe darf ohne Berührung nicht auslösen und muss beim Drücken deutlich klicken.

Mechanik mit Animation, Schaltplan und Breadboard-Aufbau: [`ansichten/taster.html`](ansichten/taster.html) (siehe [Ansichten im Browser](#ansichten-im-browser)).

## Druck

| Teil | Material | Lage | Stützen |
|---|---|---|---|
| `vorne` | PETG | Display nach unten (STL ist schon gedreht) | keine |
| `hinten` | PETG | Rückseite nach unten | keine (Tasterbrücke A2 wird überbrückt) |
| `kappe`, `kappe_kurz`, `kappe_lang` | PETG | Kappenoberseite nach unten | keine |
| `clip` | PETG | Platte nach unten | nur unter der Clipzunge |
| `oese` | PETG | Platte nach unten | keine |
| `fuss` | PETG | Bodenplatte nach unten (STL ist schon gedreht) | keine |

Empfehlung: 0,2 mm Schichthöhe, 3 Wandlinien, 20 % Füllung. Kein Filament mit Metall- oder Carbonanteil (dämpft das Funksignal).

## Kleinteile

| Teil | Anzahl | Verwendung |
|---|---|---|
| Gewindeeinsatz M2, Bohrung 3,2 mm, ≤ 5 mm lang | 3 je Gehäuse | im Deckel |
| Zylinderschraube M2 × 20 | 3 je Gehäuse | SOS-01 mit Clip/Öse, Gateway mit Puffer-Akku |
| Schraube M3 × 10 + Mutter | 2 | nur G2, Laschen an den Fuß |
| SMA-Einbaukabel U.FL → SMA mit Mutter | 1 je Gateway | Buchse von innen einsetzen, Mutter außen, dann Antenne aufschrauben |

## Herkunft der Maße

| Parameter | Wert | Quelle |
|---|---|---|
| Board, Akku, Taster, Antennenlänge | siehe `lib/masse.scad` | gemessen |
| `antenne_d` | 3,6 mm | gemessen |
| `pcb_unten` | 3,5 mm (Akkustecker, höchstes Bauteil unten) | gemessen |
| `usb_mitte_ueber_pcb` | 1,25 mm (Buchse 2,5 hoch) | gemessen |
| `rst_x`, `rst_y` | 4 / 4 mm | gemessen |
| `oled_mitte_x`, `oled_mitte_y` | 34,5 / 14,8 mm, Fenster 27 × 14 | aus Foto, Board als Maßstab |
| `usb_mitte_y` | 13 mm | aus Foto |
| Akkustecker | unten an der USB-Seite, x 1–7, y 8,5–17, Einstecken von der Platinenmitte | aus Foto |
| SMA-Buchse | Gewinde Ø 6 (rund) × 11, Schlüsselweite 8, Antenne braucht 3 mm Gewinde | gemessen |
| `pcb_d` | 1,6 mm | Annahme (Standard) |
| `motor_*` | 15 × 8 × 5 mm | **Platzhalter**, Motor noch nicht vorhanden |

Koordinaten auf dem Board: x ab der USB-Kante, y ab der Längskante mit dem RST-Taster.

## Export

```sh
cd hardware/enclosure
sh export.sh            # alle Teile in Drucklage nach stl/
```

```sh
sh render.sh                  # Explosionsbilder nach renders/
sh ansichten/viewer_daten.sh  # Modelldaten für den 3D-Viewer (ansichten/models.json)
```

Einzelteil: `openscad -D 'variante="A2"' -D 'teil="vorne"' -o a2_vorne.stl sos-01/sos01.scad`

## Ansichten im Browser

Unter [`ansichten/`](ansichten/README.md) liegen drei HTML-Seiten: der 3D-Viewer aller Teile, die Tastermechanik mit Schaltplan und die ersten Konzept-Mockups.

Erstellt und gerendert mit [OpenSCAD](https://openscad.org) 2026.10.11 und dem Manifold-Backend (`--backend=manifold`).
