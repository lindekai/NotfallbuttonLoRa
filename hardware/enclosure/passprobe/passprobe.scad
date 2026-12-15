// =====================================================================
// Passprobe – druckt nur, was zum Prüfen der Maße nötig ist.
//
//   teil = "rahmen" : Board-Rahmen mit Displayfenster, USB-Öffnung und
//                     RST-Loch an den Positionen der echten Gehäuse.
//                     Board mit dem Display nach unten einlegen.
//   teil = "toleranz": Plättchen für Kleinteile (Kappenloch + Testscheibe,
//                     Tastertasche, Antennenloch, drei Dome mit
//                     Kernloch 1,5/1,6/1,7 zum Gewindeschneiden,
//                     Schraubenloch, Kappenführung auf dem Stößel).
//                     Der Dom mit dem kleinsten Kernloch liegt auf der
//                     Seite der Testscheibe.
//   teil = "beide"  : beide nebeneinander auf einem Druckbett.
//
// Alle Maße kommen aus lib/masse.scad, genau wie bei den Gehäusen.
// =====================================================================

include <../lib/masse.scad>

teil = "beide";

t  = 1.2;                                  // dünne Wände, schneller Druck
pt = 1.2;                                  // Deckplatte (Displayseite)
tasche_l = board_l + 2 * board_spiel;
tasche_b = board_b + 2 * board_spiel;
oben  = board_h - pcb_unten - pcb_d;       // Bauteile über der Platine (5,9)
tiefe = board_h + spiel;                   // Rahmenhöhe: ganzes Board inkl. Akkustecker

// ---- Board-Rahmen in Einbaulage: Platte oben (z 0..pt), Board darunter ----
module rahmen_einbaulage() difference() {
    union() {
        translate([-t, -t, 0]) cube([tasche_l + 2 * t, tasche_b + 2 * t, pt]);
        difference() {
            translate([-t, -t, -tiefe]) cube([tasche_l + 2 * t, tasche_b + 2 * t, tiefe]);
            translate([0, 0, -tiefe - 1]) cube([tasche_l, tasche_b, tiefe + 1]);
        }
    }
    // Displayfenster mit Fase nach außen, wie im Gehäuse
    hull() {
        translate([board_spiel + oled_mitte_x - oled_fenster_l / 2, board_spiel + oled_mitte_y - oled_fenster_b / 2, -0.01]) cube([oled_fenster_l, oled_fenster_b, 0.01]);
        translate([board_spiel + oled_mitte_x - oled_fenster_l / 2 - pt, board_spiel + oled_mitte_y - oled_fenster_b / 2 - pt, pt + 0.01]) cube([oled_fenster_l + 2 * pt, oled_fenster_b + 2 * pt, 0.01]);
    }
    // RST-Nadelloch
    translate([board_spiel + rst_x, board_spiel + rst_y, -1]) cylinder(d = 2, h = pt + 2);
    // USB-Öffnung in der Stirnwand bei x = 0
    translate([-t - 1, board_spiel + usb_mitte_y, -oben + usb_mitte_ueber_pcb]) rotate([0, 90, 0])
        hull() for (dy = [-1, 1], dz = [-1, 1])
            translate([dz * (usb_oeffnung_h / 2 - 1.5), dy * (usb_oeffnung_b / 2 - 1.5), 0]) cylinder(r = 1.5, h = t + 2);
    // Sichtfenster in den Längswänden: Sitz des Boards prüfen
    for (y = [-t - 1, tasche_b - 1]) translate([10, y, -tiefe + 2]) cube([tasche_l - 20, t + 2, tiefe - 4]);
    // Durchlass für das Antennenkabel an der U.FL-Ecke
    translate([tasche_l - 1, tasche_b - 8, -tiefe - 1]) cube([t + 2, 8, tiefe + 1 - 0.01 - 2]);
}

// ---- Toleranz-Plättchen ----------------------------------------------
pl = [64, 26, 3];
module toleranz() {
    difference() {
        union() {
            cube(pl);
            for (i = [0:2]) translate([51, 5 + 8 * i, 0]) cylinder(d = dom_d, h = pl[2] + 5);   // Dome zum Gewindeschneiden
            translate([31, 5, 0]) cylinder(d = 5, h = pl[2] + 4);                 // Kappenstiel mit Führung
        }
        translate([13, 13, -1]) cylinder(d = kappe_loch, h = 10);                  // Kappenloch
        translate([31 - 3.45, 16.5 - 3.45, pl[2] - 2]) cube([6.9, 6.9, 3]);        // Tastertasche
        translate([41.5, 13, -1]) cylinder(d = antenne_d + 0.3, h = 10);           // Antennenloch (Gateway-Tülle)
        for (i = [0:2]) translate([51, 5 + 8 * i, -1]) cylinder(d = gewinde_kern_d - 0.1 + 0.1 * i, h = 10);   // Kernloch 1,5 / 1,6 / 1,7
        translate([59, 13, -1]) cylinder(d = schraube_d, h = 10);                  // Schraubenloch M2
        translate([31, 5, pl[2] + 4 - 1]) cylinder(d = fuehrung_d, h = 2);        // Führung Ø 3,4 auf Stößel
    }
    // Testscheibe mit Kappendurchmesser, muss leicht durchs Kappenloch gehen
    translate([13, -12, 0]) cylinder(d = kappe_d, h = 2);
}

// ---- Ausgabe: Drucklage ----------------------------------------------
module rahmen_druck() translate([t, tasche_b + t, pt]) rotate([180, 0, 0]) rahmen_einbaulage();

if (teil == "rahmen") rahmen_druck();
else if (teil == "toleranz") toleranz();
else { rahmen_druck(); translate([0, -45, 0]) toleranz(); }
