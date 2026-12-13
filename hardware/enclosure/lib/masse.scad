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

// ---- ANNAHMEN – ZU MESSEN -------------------------------------------
// Koordinaten auf dem Board: x ab USB-Kante, y ab der Längskante mit
// dem RST-Taster (unten, wenn USB links und Antennenbuchse rechts oben).
antenne_d = 5;             // Durchmesser des Antennenstabs
pcb_d = 1.6;               // Platinendicke
pcb_unten = 2.5;           // Bauteile unter der Platine (Abstand Tisch–Platinenunterseite)
oled_mitte_x = 34;         // Mitte der sichtbaren Displayfläche
oled_mitte_y = 14;
oled_fenster_l = 25;       // Fenster etwas größer als die sichtbare Fläche
oled_fenster_b = 14;
usb_mitte_y = 13;          // Mitte der Micro-USB-Buchse
usb_mitte_ueber_pcb = 1.5; // Mitte der Buchse über der Platinenoberseite
usb_oeffnung_b = 12;       // Platz für den Stecker-Überwurf
usb_oeffnung_h = 7;
rst_x = 4;                 // RST-Taster (Nadelloch im Deckel)
rst_y = 4;

// ---- PLATZHALTER (Bauteil noch nicht vorhanden) ----------------------
motor_l = 15;
motor_b = 8;
motor_h = 5;

// ---- KONSTRUKTION ----------------------------------------------------
wand = 2;              // Wandstärke
spiel = 0.5;           // Spiel um jedes Bauteil (je Seite)
akku_luft = 1;         // Luft über dem Akku (LiPo dehnt sich)
rundung = 3;           // Kantenradius außen
falz_h = 1.5;          // Falz zwischen den Halbschalen
falz_d = 1;
falz_spiel = 0.15;

einsatz_d = 3.2;       // Gewindeeinsatz M2 (Bohrung)
einsatz_t = 5;
schraube_d = 2.4;      // Durchgang M2
kopf_d = 4.4;          // Senkung Zylinderkopf M2
kopf_t = 1.5;
dom_d = 6;             // Schraubendom

kappe_d = 16;          // Tasterkappe
kappe_loch = 16.4;
fuehrung_d = 3.4;      // Bohrung der Kappe auf dem Stößel (Stößel 3,2)

$fn = 48;
