// =====================================================================
// GW-PRAXIS / GW-HOME – Gateway-Gehäuse
//
//   G1: Gehäuse mit Laschen, an die Wand geschraubt
//   G2: dasselbe Gehäuse, mit den Laschen an den Fuß geschraubt
//
// Teile: "vorne", "hinten", "fuss", "zusammenbau_g1", "zusammenbau_g2", "explosion"
//
// Beispiel Export:
//   openscad -D 'teil="hinten"' -D 'puffer_akku=true' -o gw_hinten.stl gateway.scad
// =====================================================================

include <../lib/masse.scad>
include <../lib/gehaeuse.scad>

teil = "explosion";
puffer_akku = true;        // Akku unter dem Board als Puffer bei Stromausfall
antenne_typ = "sma";       // "sma": Einbaubuchse oben rechts · "stab": mitgelieferte Antenne durch Tülle
attrappen = true;

// ---- Ableitungen -----------------------------------------------------
tasche_l = board_l + 2 * board_spiel;   // 52,4
tasche_b = board_b + 2 * board_spiel;   // 26,4
L = 2 * wand + tasche_l + 9;      // 65,4, rechts Platz für Lüftung
B = 2 * wand + tasche_b + 9;      // 39,4, oben Platz für das Antennenkabel
z_b0  = puffer_akku ? wand + akku_h + akku_luft + spiel : wand + 1;
z_pcb = z_b0 + pcb_unten;
zs = z_pcb;
H = z_b0 + board_h + wand;        // mit Akku 25, ohne 16
z_innen = H - wand;

bx = wand + board_spiel; by = wand + board_spiel;
akku_fl = akku_l + 2 * spiel; akku_fb = akku_b + 2 * spiel;
y_stuetze = wand + akku_fb + 0.2;

schrauben = [[7, B - 3.5], [L - 5, 3.5], [antenne_typ == "sma" ? 50 : L - 5, B - 3.5]];

// Antennendurchführung oben über der U.FL-Buchse
ant_x = bx + board_l - 3;
// SMA-Buchse oben über dem Lüftungsbereich, ganz in einer Halbschale
sma_x = wand + tasche_l + 4.5;
sma_z = puffer_akku ? 8 : (zs + z_innen) / 2;
sma_eck = sma_sw / cos(30);        // Sechskant über die Ecken
lasche_l = 12;                    // Laschen links und rechts
lasche_loch_x = [-lasche_l / 2, L + lasche_l / 2];

module innenteile() {
    dome(schrauben, zs, z_innen);
    board_auflage(bx, by, zs, wand, wand + tasche_l, [12, 30, 48], y_stuetze);
    board_niederhalter(bx, by, z_pcb + pcb_d, z_innen, [12, 46]);
    if (puffer_akku) translate([wand + akku_kabel_raum + akku_fl, wand + 4, wand - 0.01]) cube([1.2, akku_fb - 8, 3]);
    // Verstärkung an der SMA-Buchse: Wand + Tasche
    if (antenne_typ == "sma")
        translate([sma_x - 6.5, B - wand - (sma_wand - wand) - sma_tasche_t, sma_z - 6.5])
            cube([13, sma_wand - wand + sma_tasche_t + 0.01, 13]);
}

module aussenteile() {
    // Laschen an der Rückseite
    for (s = [0, 1]) translate([s == 0 ? -lasche_l : L - 3, B / 2 - 8, 0])
        rbox([lasche_l + 3, 16, 3], 1);
    // Antennenblock oben (nur Tülle)
    if (antenne_typ == "stab") translate([ant_x - 4, B - 1, zs - 4]) rbox([8, 8, 8], 1);
}

module schnitte() {
    dom_bohrungen(schrauben, zs);
    oled_fenster(bx + oled_mitte_x, by + oled_mitte_y, H);
    usb_oeffnung(by + usb_mitte_y, z_pcb + pcb_d + usb_mitte_ueber_pcb);
    translate([bx + rst_x, by + rst_y, z_innen - 1]) cylinder(d = 2, h = wand + 2);
    // Antennendurchführung
    if (antenne_typ == "stab")
        translate([ant_x, B - wand - 1, zs]) rotate([-90, 0, 0]) cylinder(d = antenne_d + 0.3, h = 20);
    else {
        translate([sma_x, B - sma_wand - 1, sma_z]) rotate([-90, 0, 0]) cylinder(d = sma_loch, h = sma_wand + 2);
        // Sechskant-Tasche innen, nimmt den festen Sechskant am Buchsenkörper auf
        translate([sma_x, B - sma_wand - sma_tasche_t - 0.01, sma_z]) rotate([-90, 0, 0]) rotate([0, 0, 30])
            cylinder(d = sma_eck + 0.4, h = sma_tasche_t + 0.02, $fn = 6);
    }
    // Langlöcher in den Laschen (M3)
    for (x = lasche_loch_x) hull() for (dy = [-3, 3])
        translate([x, B / 2 + dy, -1]) cylinder(d = 3.4, h = 5);
    // Lüftung: Schlitze vorn rechts, unten und oben
    for (x = [wand + tasche_l + 2.5, wand + tasche_l + 5.5])
        translate([x, 9, H - wand - 1]) cube([1.8, B - 18, wand + 2]);
    for (x = [14 : 4 : 50]) {
        translate([x, -1, zs + 1]) cube([1.6, wand + 2, max(2, z_innen - zs - 3)]);
        if (x < (antenne_typ == "sma" ? 44 : ant_x - 7)) translate([x, B - wand - 1, zs + 1]) cube([1.6, wand + 2, max(2, z_innen - zs - 3)]);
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

// ---- Fuß für G2: Gehäuse steht auf der Bodenplatte, Laschen an der Rückwand
fuss_t = 4;
module fuss() difference() {
    union() {
        // Bodenplatte unter dem Gehäuse
        translate([-lasche_l, -fuss_t, -fuss_t - 16]) rbox([L + 2 * lasche_l, fuss_t, H + fuss_t + 16 + 14], 1);
        // Rückwand
        translate([-lasche_l, -fuss_t, -fuss_t]) rbox([L + 2 * lasche_l, B / 2 + 12 + fuss_t, fuss_t], 1);
        // Stützdreiecke
        for (x = [-lasche_l, L + lasche_l - 3]) hull() {
            translate([x, -fuss_t, -fuss_t - 16]) cube([3, fuss_t, 16]);
            translate([x, 0, -fuss_t - 0.5]) cube([3, B / 2 - 2, 0.5]);
        }
    }
    for (x = lasche_loch_x) translate([x, B / 2, -fuss_t - 1]) cylinder(d = 3.4, h = fuss_t + 2);
}

module attrappen() {
    attrappe_board(bx, by, z_b0);
    if (puffer_akku) attrappe_akku(wand + akku_kabel_raum + spiel, wand + spiel);
}

// Antenne außen, nur zur Ansicht (SMA-Stab: Länge nicht gemessen, ca. 50 mm)
module antenne_aussen()
    if (antenne_typ == "sma") translate([sma_x, B, sma_z]) rotate([-90, 0, 0]) {
        cylinder(d = sma_eck, h = 3, $fn = 6);
        translate([0, 0, 3]) cylinder(d = 8, h = 8);
        translate([0, 0, 11]) cylinder(d = 10, h = 40);
        translate([0, 0, 51]) sphere(d = 10);
    }
    else translate([ant_x, B + 7, zs]) rotate([-90, 0, 0]) cylinder(d = antenne_d, h = antenne_stab_l);

// Einbaulage (für den 3D-Viewer)
if (teil == "e_vorne") vorne();
else if (teil == "e_hinten") hinten();
else if (teil == "e_fuss") fuss();
else if (teil == "e_board") attrappe_board(bx, by, z_b0);
else if (teil == "e_akku") attrappe_akku(wand + akku_kabel_raum + spiel, wand + spiel);
else if (teil == "e_antenne") antenne_aussen();
// Drucklage
else if (teil == "vorne") translate([0, 0, H]) rotate([180, 0, 0]) vorne();
else if (teil == "hinten") hinten();
else if (teil == "fuss") rotate([90, 0, 0]) fuss();
else if (teil == "zusammenbau_g1" || teil == "zusammenbau_g2") {
    color("#e9f1ef") hinten();
    color("#cfe3df") vorne();
    color("#222") antenne_aussen();
    if (teil == "zusammenbau_g2") color("#9fc9c4") fuss();
} else {
    color("#cfe3df") translate([0, 0, 30]) vorne();
    if (attrappen) translate([0, 0, 12]) {
        attrappe_board(bx, by, z_b0);
        if (puffer_akku) attrappe_akku(wand + akku_kabel_raum + spiel, wand + spiel);
    }
    color("#e9f1ef") hinten();
    color("#9fc9c4") translate([0, 0, -25]) fuss();
}
