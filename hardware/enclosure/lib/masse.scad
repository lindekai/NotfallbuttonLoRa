// =====================================================================
// NotfallbuttonLoRa – zentrale Maße für alle Gehäuse (alle Werte in mm)
//
// Nur hier Maße ändern. Quelle der gemessenen Werte:
// docs/hardware-inventory.md, Abschnitt "Gemessene Maße für das Gehäuse".
// =====================================================================

// ---- GEMESSEN (2026-12-13, Messschieber) ----------------------------
board_l = 52;          // Heltec-Board, Länge über USB-Buchse
board_b = 26;          // Breite
board_h = 11;          // Höhe ab Tisch bis höchste Stelle (inkl. OLED)

akku_l = 47;           // MakerFocus 1100 mAh, ohne Kabel
akku_b = 28;
akku_h = 8.5;          // dickste Stelle

taster_b = 6.5;        // Platinentaster, quadratisch
taster_h = 5;          // Höhe ohne Pins, bis Stößelspitze
stoessel_d = 3.2;      // Stößel rund

antenne_stab_l = 46;   // schwarzer Stab
antenne_kabel_l = 34;  // graues Koaxkabel bis U.FL

// ---- GEMESSEN / AUS FOTO (2026-12-13) -------------------------------
// Koordinaten auf dem Board: x ab USB-Kante, y ab der Längskante mit
// dem RST-Taster (unten, wenn USB links und Antennenbuchse rechts oben).
antenne_d = 3.6;           // Antennenstab, gemessen
pcb_unten = 3.5;           // Akkustecker unter der Platine, gemessen (höchstes Bauteil unten)
usb_mitte_ueber_pcb = 1.25;// Buchse 2,5 hoch, gemessen
rst_x = 4;                 // RST-Taster, gemessen
rst_y = 4;
oled_mitte_x = 32.15;      // schwarze Displayfläche x 19,8–44,5 (Passprobe 2026-12-14)
oled_mitte_y = 14.8;       // Breite in der Passprobe bestätigt
oled_fenster_l = 24.7;
oled_fenster_b = 14;
usb_mitte_y = 13;          // aus Foto
// Akkustecker unten an der USB-Seite, Einstecken von der Platinenmitte her (aus Foto):
// x 1–7, y 8,5–17, 3,5 hoch. Akkukabel laufen an der USB-Wand hoch zum Stecker.
akku_kabel_raum = 3;       // Abstand Akkufach – USB-Wand für die Kabel

// SMA-Einbaubuchse (Gateway), gemessen
sma_gewinde_d = 6;         // rundes Gewinde, nicht abgeflacht
sma_gewinde_l = 11;        // trägt Wand, Mutter und Antenne (Antenne braucht 3)
sma_sw = 8;                // Schlüsselweite Mutter und Sechskant am Körper
sma_loch = 6.6;            // Bohrung in der Wand
sma_wand = 4;              // geklemmte Wandstärke an der Buchse
sma_tasche_t = 2.5;        // Sechskant-Tasche innen gegen Mitdrehen

// ---- ANNAHMEN – ZU PRÜFEN -------------------------------------------
pcb_d = 1.6;               // Platinendicke (Standard)
usb_oeffnung_b = 12;       // Platz für den Stecker-Überwurf
usb_oeffnung_h = 7;

// ---- PLATZHALTER (Bauteil noch nicht vorhanden) ----------------------
motor_l = 15;
motor_b = 8;
motor_h = 5;

// ---- KONSTRUKTION ----------------------------------------------------
wand = 2;              // Wandstärke
spiel = 0.5;           // Spiel um Akku und andere Bauteile (je Seite)
board_spiel = 0.2;     // Spiel um das Board (je Seite); 0,5 war in der Passprobe zu locker
akku_luft = 1;         // Luft über dem Akku (LiPo dehnt sich)
rundung = 3;           // Kantenradius außen
falz_h = 1.5;          // Falz zwischen den Halbschalen
falz_d = 1;
falz_spiel = 0.15;

befestigung = "gewinde"; // "gewinde": M2 direkt in den Dom schneiden · "einsatz": Gewindeeinsatz
gewinde_kern_d = 1.6;  // Kernloch für M2-Gewindebohrer (in der 2. Passprobe 1,5/1,6/1,7 prüfen)
einsatz_d = 3.2;       // Gewindeeinsatz M2 (Bohrung)
einsatz_t = 5;         // Tiefe der Bohrung oben im Dom (Gewinde oder Einsatz)
dom_loch_d = befestigung == "gewinde" ? gewinde_kern_d : einsatz_d;
schraube_d = 2.4;      // Durchgang M2
kopf_d = 4.4;          // Senkung Zylinderkopf M2
kopf_t = 1.5;
dom_d = 6;             // Schraubendom

kappe_d = 16;          // Tasterkappe
kappe_loch = 16.4;
fuehrung_d = 3.4;      // Bohrung der Kappe auf dem Stößel (Stößel 3,2)
kappe_leerweg = 0.2;   // Spalt Führungsbohrung–Stößelspitze in Ruhe (Konstruktion, per Kappenlänge anpassbar)

$fn = 48;
