// =====================================================================
// Gemeinsame Bausteine für alle Gehäuse. Per include nach masse.scad
// einbinden. Koordinaten: x = Länge (USB-Ende bei x = 0),
// y = Höhe (Antennenseite oben), z = Dicke (Rückseite bei z = 0).
// =====================================================================

// Quader mit rundum gerundeten Kanten
module rbox(s, r = rundung) {
    if (r <= 0) cube(s);
    else hull()
        for (x = [r, s[0] - r], y = [r, s[1] - r], z = [r, s[2] - r])
            translate([x, y, z]) sphere(r, $fn = 24);
}

module aussenform(L, B, H) rbox([L, B, H]);

module innenraum(L, B, H)
    translate([wand, wand, wand]) rbox([L - 2 * wand, B - 2 * wand, H - 2 * wand], 1);

// Innenraum senkrecht durchgezogen (für Falz-Ringe)
module innen_prisma(L, B, H, o = wand)
    translate([o, o, -1]) rbox([L - 2 * o, B - 2 * o, H + 2], 1);

module unterhalb(z) translate([-500, -500, -500]) cube([1000, 1000, 500 + z]);
module oberhalb(z)  translate([-500, -500, z]) cube([1000, 1000, 500]);

module wandschale(L, B, H) difference() { aussenform(L, B, H); innenraum(L, B, H); }

// Nut im hinteren Teil: innere Wandhälfte unter der Trennebene absenken
module falz_nut(L, B, H, zs)
    intersection() {
        difference() { innen_prisma(L, B, H, wand - falz_d); innen_prisma(L, B, H); }
        translate([-500, -500, zs - falz_h]) cube([1000, 1000, falz_h + 1]);
    }

// Lippe am vorderen Teil, greift in die Nut
module falz_lippe(L, B, H, zs)
    intersection() {
        difference() { innen_prisma(L, B, H, wand - falz_d + falz_spiel); innen_prisma(L, B, H); }
        translate([-500, -500, zs - falz_h + 0.2]) cube([1000, 1000, falz_h - 0.2 + 0.01]);
    }

// Schraubendome: Gewinde bzw. Gewindeeinsatz oben (vorderes Teil), Durchgang unten
module dome(pos, zs, z_innen_oben)
    for (p = pos) translate([p[0], p[1], 0]) cylinder(d = dom_d, h = z_innen_oben);

module dom_bohrungen(pos, zs, senkung = false)
    for (p = pos) translate([p[0], p[1], 0]) {
        translate([0, 0, -1]) cylinder(d = schraube_d, h = zs + 1.01);
        translate([0, 0, zs - 0.01]) cylinder(d = dom_loch_d, h = einsatz_t);
        if (senkung) translate([0, 0, -1]) cylinder(d = kopf_d, h = kopf_t + 1);
    }

// Auflage für die Platine: Leiste an der unteren Längskante (an der Wand)
// und Stützen mit Auflage an der oberen Längskante.
module board_auflage(bx, by, zs, x0, x1, stuetzen_x, y_stuetze) {
    // untere Leiste mit 45°-Fase zur Wand
    hull() {
        translate([x0, wand, zs - 2]) cube([x1 - x0, by - wand + 1.5, 2]);
        translate([x0, wand, zs - 2 - (by - wand + 1.5)]) cube([x1 - x0, 0.01, 0.01]);
    }
    // obere Stützen
    for (x = stuetzen_x) {
        translate([x, y_stuetze, wand - 0.01]) cube([3, 1.5, zs - wand + 0.01]);
        hull() {
            translate([x, by + board_b - 1.5, zs - 1.5]) cube([3, y_stuetze + 1.5 - (by + board_b - 1.5), 1.5]);
            translate([x, y_stuetze, zs - 1.5 - 3]) cube([3, 1.5, 0.01]);
        }
    }
}

// Niederhalter im vorderen Teil, drücken auf die Platinenränder
module board_niederhalter(bx, by, z_pcb_oben, z_innen_oben, xs)
    for (x = xs, y = [by, by + board_b - 1.5])
        translate([x, y, z_pcb_oben]) cube([3, 1.5, z_innen_oben - z_pcb_oben + 0.01]);

// Niedriger Rahmen mit Lücken für Kabel
module rahmen(x0, y0, lx, ly, h = 3, s = 1.2) {
    difference() {
        translate([x0 - s, y0 - s, wand - 0.01]) cube([lx + 2 * s, ly + 2 * s, h]);
        translate([x0, y0, wand - 1]) cube([lx, ly, h + 2]);
        translate([x0 + lx / 2 - 3, y0 - 5, wand + 1]) cube([6, ly + 10, h]);
        translate([x0 - 5, y0 + ly / 2 - 3, wand + 1]) cube([lx + 10, 6, h]);
    }
}

// Displayfenster mit Fase nach außen, durch die Vorderwand
module oled_fenster(cx, cy, H)
    hull() {
        translate([cx - oled_fenster_l / 2, cy - oled_fenster_b / 2, H - wand - 0.5]) cube([oled_fenster_l, oled_fenster_b, 0.01]);
        translate([cx - oled_fenster_l / 2 - 1.5, cy - oled_fenster_b / 2 - 1.5, H + 0.5]) cube([oled_fenster_l + 3, oled_fenster_b + 3, 0.01]);
    }

// Öffnung für Micro-USB in der Stirnwand bei x = 0
module usb_oeffnung(cy, cz)
    translate([-1, cy, cz]) rotate([0, 90, 0])
        hull() for (dy = [-1, 1], dz = [-1, 1])
            translate([dz * (usb_oeffnung_h / 2 - 1.5), dy * (usb_oeffnung_b / 2 - 1.5), 0]) cylinder(r = 1.5, h = wand + 2);

// ---- Bauteil-Attrappen nur für die Ansicht --------------------------
module attrappe_board(bx, by, z0) {
    color("#2f7d6d") translate([bx, by, z0 + pcb_unten]) cube([board_l, board_b, pcb_d]);
    color("#1a1a1a") translate([bx + oled_mitte_x - 13, by + 3, z0 + pcb_unten + pcb_d]) cube([26, 20, board_h - pcb_unten - pcb_d]);
    color("#bbbbbb") translate([bx - 0.5, by + usb_mitte_y - 4, z0 + pcb_unten + pcb_d]) cube([5.5, 8, 2.6]);
}
module attrappe_akku(x0, y0) color("#d9b44a") translate([x0, y0, wand]) cube([akku_l, akku_b, akku_h]);
module attrappe_antenne(x0, y, z) color("#222") translate([x0, y, z]) rotate([0, 90, 0]) cylinder(d = antenne_d, h = antenne_stab_l);
