// =====================================================================
// SOS-01 – tragbarer Notfallbutton, Clip-Box
//
//   variante = "A"  : Taster vorn neben dem Display (Mulde)
//   variante = "A2" : Taster an der Stirnseite zwischen zwei Rippen
//   variante = "A3" : wie A, aber flacher Deckel ohne Mulde, Kappe versenkt im Loch
//
// Teile: "vorne" (Deckel mit Display), "hinten" (Boden mit Akku),
//        "kappe" (Tasterkappe), "clip" (Gürtelclip), "oese" (Platte mit Öse),
//        "zusammenbau", "explosion"
//
// Beispiel Export:
//   openscad -D 'variante="A2"' -D 'teil="vorne"' -o a2_vorne.stl sos01.scad
// =====================================================================

include <../lib/masse.scad>
include <../lib/gehaeuse.scad>

variante = "A2";
teil = "explosion";
rueckseite = "clip";       // "clip" | "oese" | "keine" (für Zusammenbau/Explosion)
attrappen = true;          // Board, Akku, Antenne zur Kontrolle einblenden
kappe_versenkt = 1;        // A3: Kappenoberseite unter der Gehäuseoberfläche in mm
kappe_korr = 0;            // Kappenstiel länger (+) / kürzer (−) in mm; Leerweg = kappe_leerweg − kappe_korr

// ---- Ableitungen -----------------------------------------------------
kanal   = 5.5;                          // Antennenkanal neben dem Board, Platz für Koaxbogen und Schraubendom
tasche_l = board_l + 2 * board_spiel;         // 52,4
tasche_b = board_b + 2 * board_spiel;         // 26,4
vA = variante == "A" || variante == "A3";   // Taster vorn (A, A3)
zone    = vA ? 24 : 11;    // Tasterbereich hinter dem Board
L = 2 * wand + tasche_l + zone;         // A: 80,4, A2: 67,4
B = 2 * wand + tasche_b + kanal;        // 35,9
z_b0  = wand + akku_h + akku_luft + spiel;   // Unterkante Board-Bereich (12)
z_pcb = z_b0 + pcb_unten;                     // Platinenunterseite = Trennebene
zs = z_pcb;
H = z_b0 + board_h + wand;                    // 25
z_innen = H - wand;

bx = wand + board_spiel; by = wand + board_spiel;   // Board-Ursprung
akku_x = wand + akku_kabel_raum; akku_y = wand;   // Akkufach (inkl. Spiel)
akku_fl = akku_l + 2 * spiel; akku_fb = akku_b + 2 * spiel;
y_stuetze = akku_y + akku_fb + 0.2;     // Stützen oberhalb des Akkus

schrauben = [[7, B - 3.1], [L - 5, 3.1], [L - 5, B - 3.1]];

// Taster A: vorn im Tasterbereich
ta_x = wand + tasche_l + zone / 2; ta_y = B / 2;
// Taster A2: Stirnseite. Brücke über dem Motor, Tasche unten mit 0,8 mm Boden
bruecke_u = wand + motor_h + 0.75;                 // Unterkante Tasterbrücke (7,75)
t2_y = B / 2; t2_z = bruecke_u + 0.8 + 3.45;       // Tasterachse (12)

// Kettenmaße der Kappe (A, Achse z)
kA_oben = variante == "A3" ? H - kappe_versenkt   // A3: flacher Deckel, Kappe im Loch versenkt
        : H - wand + 1;                 // A: Kappe 1 mm über Muldenboden, 1 mm unter der Oberfläche
kA_flansch = H - 4;                     // Unterkante Wand unter der Mulde
kA_stiel_u = kA_flansch - 1.5 - 4;
kA_spitze = kA_stiel_u + 1 - kappe_leerweg;   // Stößelspitze
kA_sockel = kA_spitze - taster_h + 2;   // Oberkante Sockel (Tasche 2 mm tief)

// Kettenmaße der Kappe (A2, Achse x)
k2_aussen = L + 1;
k2_stiel_u = L - wand - 1.5 - 2;
k2_spitze = k2_stiel_u + 1 - kappe_leerweg;
k2_sockel = k2_spitze - taster_h + 2;   // Stirnfläche der Tasterbrücke
k2_lasche_u = wand + 3 + 0.3 - t2_z;    // relativ zur Achse: über dem Motorrahmen
k2_lasche_o = z_innen - 1.2 - t2_z;     // unter dem Deckel (Innenrundung r 1)

// ---- Innenteile ------------------------------------------------------
module innenteile() {
    dome(schrauben, zs, z_innen);
    board_auflage(bx, by, zs, wand, wand + tasche_l, [12, 30, 48], y_stuetze);
    board_niederhalter(bx, by, z_pcb + pcb_d, z_innen, [12, 46]);
    // Seitliche Anschläge im Deckel bis auf Platinenhöhe, sonst rutscht die Platine von den
    // Niederhaltern (Test A3, 2026-12-18).
    // Antennenseite: Haken aus Niederhalter und Nase. Über der Platine 2,7 mm dicker Block
    // (Randstreifen mit den Lötaugen, keine Bauteile), nur die Nase an der Platinenkante ist 1 mm
    // dünn und 1,4 mm lang (zum Antennenstab 0,25 mm Luft). Nicht bei x 46: dort bleibt der Koaxbogen frei.
    hk_y = by + board_b + board_spiel;   // Innenkante der Nase
    for (x = [12, 30]) {
        translate([x, by + board_b - 1.5, z_pcb + pcb_d]) cube([3, hk_y + 1 - (by + board_b - 1.5), z_innen - z_pcb - pcb_d + 0.01]);
        translate([x, hk_y, zs + 0.2]) cube([3, 1, z_pcb + pcb_d - zs - 0.2 + 0.01]);
    }
    // Ende zum Taster (A, A3; bei A2 hält die Tasterbrücke): 2 mm dick, 0,5 mm Luft zum Kappenflansch.
    if (vA) translate([wand + tasche_l, by + 2, zs + 0.2]) cube([2, board_b - 11, z_innen - zs - 0.2 + 0.01]);
    // Antenne im Kanal halten
    for (x = [24, 44]) translate([x, by + board_b + 0.7, z_pcb + antenne_d + 0.5]) cube([2, B - wand - (by + board_b + 0.7), z_innen - z_pcb - antenne_d]);
    // Akku-Anschlag am Ende
    translate([akku_x + akku_fl, akku_y + 4, wand - 0.01]) cube([1.2, akku_fb - 8, 3]);

    if (vA) {
        // Sockel für den Platinentaster
        difference() {
            translate([ta_x - 5, ta_y - 5, wand - 0.01]) cube([10, 10, kA_sockel - wand]);
            translate([ta_x - 3.45, ta_y - 3.45, kA_sockel - 2]) cube([6.9, 6.9, 3]);
            for (d = [-2.25, 2.25]) translate([ta_x + d - 0.75, ta_y - 6, kA_sockel - 3.5]) cube([1.5, 12, 4]);
        }
        // Verstärkung unter der Mulde (A) bzw. um das Kappenloch (A3)
        translate([ta_x, ta_y, H - 4]) cylinder(d = 24, h = 3);
        // Motortasche an der Rückwand
        rahmen(wand + tasche_l + 2, B - wand - motor_b - 1.5, motor_l + 1, motor_b + 1);
    } else {
        // Tasterbrücke quer über die Breite, Motor darunter. 3 mm hinter der Tasche.
        // Der obere Teil (über der Trennebene) gehört zum Deckel und hält den Taster von oben.
        difference() {
            union() {
                translate([k2_sockel - 5, wand - 0.01, bruecke_u]) cube([5, B - 2 * wand + 0.02, zs - bruecke_u + 0.01]);
                translate([k2_sockel - 5, wand - 0.01, zs - 0.01]) cube([5, t2_y + 6 - wand, 2]);
            }
            translate([k2_sockel - 2, t2_y - 3.45, t2_z - 3.45]) cube([3, 6.9, 6.9]);
            // Löcher für die Beinchen (Raster 6,5 × 4,5), in beiden Drehlagen des Tasters
            for (p = [[2.25, 3.25], [3.25, 2.25]], sy = [-1, 1], sz = [-1, 1])
                translate([k2_sockel - 6, t2_y + sy * p[0] - 0.8, t2_z + sz * p[1] - 0.8]) cube([5, 1.6, 1.6]);
        }
        rahmen(akku_x + akku_fl + 1.5, B / 2 - (motor_l + 1) / 2, motor_b + 1, motor_l + 1);
    }
}

// ---- Außenteile (ragen über die Grundform) ---------------------------
module aussenteile() {
    if (variante == "A2")
        for (s = [-1, 1]) translate([L - 1, t2_y + s * 13 - 1.5, 3]) rbox([4, 3, H - 6], 1);
}

// ---- Schnitte durch beide Schalen ------------------------------------
module schnitte() {
    dom_bohrungen(schrauben, zs, senkung = rueckseite == "keine");
    oled_fenster(bx + oled_mitte_x, by + oled_mitte_y, H);
    usb_oeffnung(by + usb_mitte_y, z_pcb + pcb_d + usb_mitte_ueber_pcb);
    translate([bx + rst_x, by + rst_y, z_innen - 1]) cylinder(d = 2, h = wand + 2);
    if (vA) {
        if (variante == "A") translate([ta_x, ta_y, H - wand]) cylinder(d = 22, h = wand + 1);
        // A3: kleine Fase am Lochrand
        else translate([ta_x, ta_y, H - 0.5]) cylinder(d1 = kappe_loch, d2 = kappe_loch + 1.2, h = 0.51);
        translate([ta_x, ta_y, kA_flansch - 0.5]) cylinder(d = kappe_loch, h = H);
    } else {
        translate([L - wand - 1, t2_y, t2_z]) rotate([0, 90, 0]) cylinder(d = kappe_loch, h = wand + 6);
    }
}

module koerper_roh() {
    wandschale(L, B, H);
    intersection() { innenteile(); aussenform(L, B, H); }
    aussenteile();
}

module hinten() difference() {
    intersection() { koerper_roh(); unterhalb(zs); }
    falz_nut(L, B, H, zs);
    schnitte();
}

module vorne() difference() {
    union() { intersection() { koerper_roh(); oberhalb(zs); } falz_lippe(L, B, H, zs); }
    schnitte();
}

// ---- Tasterkappe -----------------------------------------------------
module kappe() {
    if (vA) {
        difference() {
            union() {
                translate([0, 0, kA_flansch]) cylinder(d = kappe_d, h = kA_oben - kA_flansch);
                translate([0, 0, kA_flansch - 1.5]) cylinder(d = 19, h = 1.5);
                translate([0, 0, kA_stiel_u - kappe_korr]) cylinder(d = 5, h = 4.01 + kappe_korr);
            }
            translate([0, 0, kA_stiel_u - kappe_korr - 1]) cylinder(d = fuehrung_d, h = 2);
        }
    } else {
        difference() {
            union() {
                translate([L - wand, 0, 0]) rotate([0, 90, 0]) cylinder(d = kappe_d, h = k2_aussen - (L - wand));
                // Laschen: 20 breit (Loch 16,4), unten über dem Motorrahmen, oben bis unter den Deckel
                translate([L - wand - 1.5, -10, k2_lasche_u]) cube([1.5, 20, k2_lasche_o - k2_lasche_u]);
                translate([k2_stiel_u - kappe_korr, 0, 0]) rotate([0, 90, 0]) cylinder(d = 5, h = 2.01 + kappe_korr);
            }
            translate([k2_stiel_u - kappe_korr - 1, 0, 0]) rotate([0, 90, 0]) cylinder(d = fuehrung_d, h = 2);
        }
    }
}
// Drucklage: Oberseite (Fingerfläche) auf der Platte, Stiel oben
module kappe_drucklage()
    if (vA) translate([0, 0, kA_oben]) rotate([180, 0, 0]) kappe();
    else translate([0, 0, k2_aussen]) rotate([0, 90, 0]) kappe();

module kappe_einbaulage()
    if (vA) translate([ta_x, ta_y, 0]) kappe();
    else translate([0, t2_y, t2_z]) kappe();

// ---- Rückseiten: Clip oder Öse, gehalten von den Gehäuseschrauben ----
platte_t = 2.5;
module platte() difference() {
    translate([0, 0, -platte_t]) linear_extrude(platte_t)
        offset(r = rundung) offset(delta = -rundung) square([L, B]);
    for (p = schrauben) translate([p[0], p[1], -platte_t - 1]) {
        cylinder(d = schraube_d, h = platte_t + 2);
        cylinder(d = kopf_d, h = kopf_t + 1);
    }
}
module clip() {
    platte();
    zw = 25; zx = L / 2 - zw / 2; spalt = 3.3; zt = 2.2;
    // Wurzel oben, Zunge nach unten
    translate([zx, B - 6, -platte_t - spalt - zt]) cube([zw, 6, spalt + zt + 0.01]);
    translate([zx, 8, -platte_t - spalt - zt]) cube([zw, B - 6 - 8 + 0.01, zt]);
    // Auflaufschräge an der Spitze
    hull() {
        translate([zx, 8, -platte_t - spalt - zt]) cube([zw, 0.01, zt]);
        translate([zx, 4, -platte_t - spalt - zt - 1.8]) cube([zw, 0.01, 1]);
    }
    // Klemmnoppe
    translate([zx, 13, -platte_t - spalt]) rotate([0, 90, 0]) cylinder(r = 1, h = zw, $fn = 24);
}
module oese() {
    platte();
    translate([L / 2, B + 3, -platte_t]) difference() {
        hull() { cylinder(d = 10, h = platte_t); translate([-7, -6, 0]) cube([14, 1, platte_t]); }
        translate([0, 0, -1]) cylinder(d = 5, h = platte_t + 2);
    }
}

// ---- Attrappen -------------------------------------------------------
module attrappen() {
    attrappe_board(bx, by, z_b0);
    attrappe_akku(akku_x + spiel, akku_y + spiel);
    attrappe_antenne(wand + 10, by + board_b + 0.5 + kanal / 2, z_pcb + antenne_d / 2 + 0.3);
}

// ---- Ausgabe ---------------------------------------------------------
module rueck() if (rueckseite == "clip") clip(); else if (rueckseite == "oese") oese();

// Einbaulage (für den 3D-Viewer), ohne Drehung in Drucklage
if (teil == "e_vorne") vorne();
else if (teil == "e_hinten") hinten();
else if (teil == "e_kappe") kappe_einbaulage();
else if (teil == "e_clip") clip();
else if (teil == "e_oese") oese();
else if (teil == "e_board") attrappe_board(bx, by, z_b0);
else if (teil == "e_akku") attrappe_akku(akku_x + spiel, akku_y + spiel);
else if (teil == "e_antenne") attrappe_antenne(wand + 10, by + board_b + 0.5 + kanal / 2, z_pcb + antenne_d / 2 + 0.3);
// Drucklage
else if (teil == "vorne") translate([0, 0, H]) rotate([180, 0, 0]) vorne();   // Druck: Display nach unten
else if (teil == "hinten") hinten();
else if (teil == "kappe") kappe_drucklage();   // Druck: Kappenoberseite nach unten
else if (teil == "clip") translate([0, 0, platte_t]) clip();
else if (teil == "oese") translate([0, 0, platte_t]) oese();
else if (teil == "zusammenbau") {
    color("#e9f1ef") hinten();
    color("#cfe3df") vorne();
    color("#c62828") kappe_einbaulage();
    color("#9fc9c4") rueck();
} else {
    // Explosion
    // A: Kappe wird von innen eingesetzt (Flansch unter dem Muldenboden), daher zwischen Deckel und Board
    color("#cfe3df") translate([0, 0, vA ? 50 : 30]) vorne();
    color("#c62828") translate(vA ? [0, 0, 27] : [18, 0, 0]) kappe_einbaulage();
    if (attrappen) translate([0, 0, 12]) attrappen();
    color("#e9f1ef") hinten();
    color("#9fc9c4") translate([0, 0, -15]) rueck();
}
