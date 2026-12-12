// Build-a-Pet shells (cat, dragon, dino, robot, axolotl, lizard) for the M5StickC Plus SE (also fits a Plus2 if you set board_t = 13.5)
// A printed "jacket" that the board slides into from the bottom.
// The board keeps its own plastic case on; nothing is opened.
//
// Board size: 48.0 x 24.0 x 8.4 mm (Amazon listing: 1.89 x 0.94 x 0.33 in).
// MEASURE YOUR BOARD with calipers and update board_w / board_l / board_t if they differ.
//
// Design choices that make it work without exact port positions:
//  - Big front window: the whole screen and Button A are exposed.
//  - Long slots on both sides: the side buttons (B and power) are reachable wherever they sit.
//  - Open bottom: the board slides in here, and the bottom port stays reachable.
//  - Top end has a window with a 1.5 mm lip: it stops the board and leaves the top end exposed.
//  - Two small bumps inside the bottom opening hold the board in (set nub = 0 to remove them).
//
// Print: back face down on the bed, PLA, 0.2 mm layers, 3 walls, 20% infill, no supports.
// Render one part at a time by setting `part` below, then F6 and Export as STL.

/* [What to render] */
part = "cat_shell";    // "cat_shell", "dragon_shell", "dino_shell", "robot_shell", "axolotl_shell", "lizard_shell", "shell_plain", "fit_test"

/* [Your board, in mm] */
board_w = 24.0;        // width
board_l = 48.0;        // length (height when standing)
board_t = 8.4;         // thickness (13.5 for a StickC Plus2)

/* [Fit] */
clearance = 0.35;      // gap per side for width and thickness. Fit test first!
len_clear = 0.6;       // total extra length

/* [Shell] */
wall   = 2.0;          // side wall
back   = 2.0;          // back plate
front  = 1.6;          // front lip thickness
lip    = 1.8;          // how far the front lip overlaps the board edge
toplip = 1.5;          // lip around the top-end window
topwall = 2.0;         // top end wall
nub    = 0.5;          // retention bump height at the bottom opening (0 = none)
nub_zone = 2.5;        // extra length below the board where the bumps sit
round_r = 3.0;         // outer corner rounding

$fn = 48;

// derived
cw = board_w + 2*clearance;
ct = board_t + 2*clearance;
cl = board_l + len_clear + (nub > 0 ? nub_zone : 0);
ow = cw + 2*wall;
ot = ct + back + front;
ol = cl + topwall;
// coordinates: x = width (centered), y = thickness (0 = back outer face, +y toward screen), z = length (0 = bottom)
cav_y0 = back;            // cavity back face

module rounded_box(w, t, l, r) {
    hull() for (x = [-w/2 + r, w/2 - r], y = [r, t - r], z = [r, l - r])
        translate([x, y, z]) sphere(r);
}

module body() {
    // flat bottom: cut the rounded bottom off so the opening is clean
    intersection() {
        translate([0, 0, -round_r]) rounded_box(ow, ot, ol + round_r, round_r);
        translate([-ow, -1, 0]) cube([2*ow, ot + 2, ol + 1]);
    }
}

module cavity() {
    // the board space, open at the bottom
    translate([-cw/2, cav_y0, -1]) cube([cw, ct, cl + 1]);
}

module front_window() {
    // U-shaped: open through the bottom
    translate([-(cw/2 - lip), cav_y0 + ct - 0.01, -1])
        cube([cw - 2*lip, front + 1, cl - lip + 1]);
}

module top_window() {
    translate([-(cw/2 - toplip), cav_y0 + toplip, cl - 0.01])
        cube([cw - 2*toplip, ct - 2*toplip, topwall + 1]);
}

module side_slots() {
    rail = 2.0;
    sh = ct - 2*rail;              // leaves 2 mm rails at front and back
    z0 = 4.0; z1 = cl - 4.0;
    for (s = [-1, 1])
        translate([s > 0 ? cw/2 - 0.01 : -cw/2 - wall - 1, cav_y0 + rail, z0])
            cube([wall + 1.01, sh, z1 - z0]);
}

module nubs() {
    if (nub > 0)
        for (s = [-1, 1])
            translate([s * (cw/2 - 5), cav_y0, 1.2])
                rotate([0, 90, 0]) scale([1, nub / 1.0, 1]) cylinder(r = 1.0, h = 6, center = true);
}

module ears(keyring = true) {
    et = 3.5;  // ear thickness, sits on the back so it never covers the top window
    for (s = [-1, 1]) {
        difference() {
            translate([0, et, 0]) rotate([90, 0, 0]) linear_extrude(et)
                polygon(s > 0
                    ? [[10, ol - 7], [ow/2 + 2.5, ol - 7], [ow/2 + 1.5, ol + 9], [9, ol]]
                    : [[-10, ol - 7], [-(ow/2 + 2.5), ol - 7], [-(ow/2 + 1.5), ol + 9], [-9, ol]]);
            if (keyring && s > 0)
                translate([13.4, -1, ol + 1.5]) rotate([-90, 0, 0]) cylinder(r = 1.9, h = et + 2);
        }
    }
}

module shell(with_ears = true) {
    difference() {
        union() {
            body();
            if (with_ears) ears();
        }
        cavity();
        front_window();
        top_window();
        side_slots();
    }
    nubs();
}

module fit_test() {
    // the top 10 mm of the shell: checks width, thickness and the top lip in ~15 minutes
    translate([0, 0, -(ol - 10)])
        intersection() {
            shell(false);
            translate([-ow, -1, ol - 10]) cube([2*ow, ot + 2, 20]);
        }
}

// ---------------- CAT VERSION ----------------
et = 3.5;   // thickness of ears and tail (they sit on the back so they never cover a window)

module cat_ear_2d(s) {
    polygon([[s*8, ol - 6], [s*(ow/2 + 3), ol - 6], [s*(ow/2 + 0.5), ol + 12], [s*7.5, ol]]);
}
module inner_ear_2d(s) {
    polygon([[s*10, ol + 0.5], [s*15.6, ol + 0.5], [s*13.8, ol + 7.5]]);
}
module xz_plate(h) { translate([0, h, 0]) rotate([90, 0, 0]) linear_extrude(h) children(); }

module cat_tail() {
    pts = [[-(ow/2 - 3), 3], [-(ow/2 + 4), 3.5], [-(ow/2 + 8), 9], [-(ow/2 + 8.5), 16], [-(ow/2 + 5.5), 21]];
    difference() {
        xz_plate(et) union() {
            for (i = [0 : len(pts) - 2]) hull() { translate(pts[i]) circle(r = 2.2); translate(pts[i+1]) circle(r = 2.2); }
            translate([-(ow/2 + 4.5), 24]) circle(r = 3.8);   // keyring loop at the tip of the tail
        }
        translate([-(ow/2 + 4.5), -1, 24]) rotate([-90, 0, 0]) cylinder(r = 1.8, h = et + 2);
    }
}

module cat_paws() {
    for (s = [-1, 1])
        intersection() {
            translate([s*(ow/2 - 2.2), ot - 2.0, 1.5]) sphere(r = 3.2);
            translate([-ow, 0, 0]) cube([2*ow, ot + 5, 10]);
        }
}

module whiskers() {
    // shallow grooves on the front lip, either side of the screen
    for (s = [-1, 1], k = [-1, 0, 1])
        translate([s*(cw/2 + 0.9), ot - 0.5, cl*0.62 + k*2.8])
            rotate([0, s*(90 - k*12), 0]) translate([-0.4, 0, -1.8]) cube([0.8, 1, 3.6]);
}

module cat_shell() {
    difference() {
        union() {
            body();
            for (s = [-1, 1]) xz_plate(et) cat_ear_2d(s);
            cat_tail();
            cat_paws();
        }
        for (s = [-1, 1]) translate([0, et - 1.0, 0]) xz_plate(1.5) inner_ear_2d(s);
        whiskers();
        cavity();
        front_window();
        top_window();
        side_slots();
    }
    nubs();
}


// ---------------- SHARED HELPERS FOR OTHER PETS ----------------
// All add-ons are flat plates on the back (y = 0 .. et), so they print flat with no supports
// and never cover the screen window, the top window or the side button slots.
module shell_cuts() { cavity(); front_window(); top_window(); side_slots(); }
module keyring_hole(x, z) { translate([x, -1, z]) rotate([-90, 0, 0]) cylinder(r = 1.8, h = et + 2); }
module chain(pts, r) { for (i = [0 : len(pts) - 2]) hull() { translate(pts[i]) circle(r = r[i]); translate(pts[i+1]) circle(r = r[i+1]); } }

// ---------------- DRAGON ----------------
module dragon_horn_2d(s) {
    polygon([[s*5, ol - 5], [s*10.5, ol - 5], [s*(ow/2 + 4), ol + 8], [s*(ow/2 + 6), ol + 13], [s*(ow/2 + 1), ol + 9], [s*6, ol + 1]]);
}
module dragon_wing_2d(s) {
    z0 = ol*0.40; z1 = ol*0.78; x0 = ow/2 - 2.5;
    polygon([[s*x0, z0], [s*x0, z1], [s*(x0 + 9), z1 + 7], [s*(x0 + 14), z1 + 2],
             [s*(x0 + 11), z1 - 5], [s*(x0 + 13), z1 - 12], [s*(x0 + 8), z0 + 7], [s*(x0 + 7), z0]]);
}
module dragon_tail_2d() {
    chain([[ow/2 - 3, 3], [ow/2 + 4, 3.5], [ow/2 + 8.5, 8], [ow/2 + 9, 14]], [2.6, 2.4, 2.1, 1.8]);
    translate([ow/2 + 9, 19.5]) difference() {
        polygon([[0, -6], [5, 0], [0, 5.5], [-5, 0]]);   // spade tip
        circle(r = 1.8);
    }
}
module dragon_shell() {
    difference() {
        union() {
            body();
            xz_plate(et) { for (s = [-1, 1]) { dragon_horn_2d(s); dragon_wing_2d(s); } dragon_tail_2d(); }
            cat_paws();
        }
        shell_cuts();
        keyring_hole(ow/2 + 9, 19.5);
    }
    nubs();
}

// ---------------- DINO ----------------
module spike_up(x, w, h) { polygon([[x - w/2, ol - 2], [x + w/2, ol - 2], [x, ol + h]]); }
module spike_side(z, w, h) { polygon([[-(ow/2 - 2), z - w/2], [-(ow/2 - 2), z + w/2], [-(ow/2 + h), z]]); }
module dino_shell() {
    difference() {
        union() {
            body();
            xz_plate(et) {
                spike_up(-9, 7, 6); spike_up(-2.5, 7.5, 8); spike_up(4.5, 7, 7); spike_up(10.5, 5.5, 4.5);
                spike_side(ol - 9, 7, 6); spike_side(ol - 18, 7, 5.5); spike_side(ol - 27, 6.5, 4.5);
                // chunky tail, bottom right, with a keyring loop at the tip
                chain([[ow/2 - 4, 4], [ow/2 + 3, 4.5], [ow/2 + 8, 8], [ow/2 + 10.5, 13.5]], [4.2, 3.6, 3.0, 3.6]);
            }
            cat_paws();
        }
        shell_cuts();
        keyring_hole(ow/2 + 10.5, 13.5);
    }
    nubs();
}

// ---------------- ROBOT ----------------
module robot_shell() {
    difference() {
        union() {
            body();
            xz_plate(et) {
                translate([-1.2, ol - 3]) square([2.4, 10]);                 // antenna stalk
                translate([0, ol + 10.5]) circle(r = 4.2);                   // antenna ball (keyring)
                for (s = [-1, 1]) translate([s > 0 ? ow/2 - 2 : -(ow/2 + 4.5), ol*0.52]) square([6.5, 11]);   // side bolts
                for (s = [-1, 1]) translate([s > 0 ? ow/2 + 3.5 : -(ow/2 + 5.5), ol*0.52 + 3]) square([2, 5]);
            }
            // boxy feet at the front bottom corners
            for (s = [-1, 1]) intersection() {
                translate([s*(ow/2 - 2.2) - 3, ot - 3.6, 0]) cube([6, 5.2, 4.5]);
                translate([-ow, 0, 0]) cube([2*ow, ot + 5, 10]);
            }
        }
        shell_cuts();
        keyring_hole(0, ol + 10.5);
        // bolt heads: little grooves on the side bolts
        for (s = [-1, 1]) translate([s*(ow/2 + 1.8) - 0.4, -1, ol*0.52 + 2.5]) cube([0.8, 1.6, 6]);
    }
    nubs();
}

// ---------------- AXOLOTL ----------------
// three feathery gills on each side of the head, a little tail fin with a keyring loop
module gill_2d(x0, z0, ang, len) {
    tip = [x0 + len*cos(ang), z0 + len*sin(ang)];
    hull() { translate([x0, z0]) circle(r = 2.0); translate(tip) circle(r = 1.3); }
    for (k = [0.35, 0.6, 0.85]) {          // little frills along the top edge
        p = [x0 + k*len*cos(ang), z0 + k*len*sin(ang)];
        translate(p) rotate(ang + 60) translate([0, 0.8]) scale([0.8, 1.4]) circle(r = 1.3);
    }
}
module axolotl_shell() {
    difference() {
        union() {
            body();
            xz_plate(et) {
                for (s = [-1, 1]) {
                    gill_2d(s*(ow/2 - 2), ol - 4,  s > 0 ? 35 : 145, 11);
                    gill_2d(s*(ow/2 - 2), ol - 9,  s > 0 ? 12 : 168, 11.5);
                    gill_2d(s*(ow/2 - 2), ol - 14, s > 0 ? -10 : 190, 10);
                }
                // tail fin, bottom right, with a keyring loop at the end
                hull() { translate([ow/2 - 3, 4]) circle(r = 3); translate([ow/2 + 7, 7]) circle(r = 2.5); }
                hull() { translate([ow/2 + 2, 6.5]) circle(r = 1.2); translate([ow/2 + 7, 12]) circle(r = 1.2); translate([ow/2 + 9, 6]) circle(r = 1.2); }
                translate([ow/2 + 10, 8]) circle(r = 3.8);
            }
            cat_paws();
        }
        shell_cuts();
        keyring_hole(ow/2 + 10, 8);
    }
    nubs();
}

// ---------------- LIZARD ----------------
// four splayed toe-feet and a long curly tail with a keyring loop
module foot_2d(s, z, up) {
    x0 = s*(ow/2 - 2); x1 = s*(ow/2 + 5); z1 = z + up*3;
    hull() { translate([x0, z]) circle(r = 2.2); translate([x1, z1]) circle(r = 1.8); }
    for (a = [-35, 0, 35]) {
        d = [s*cos(a + up*25), sin(a + up*25)];
        hull() { translate([x1, z1]) circle(r = 1.2); translate([x1 + 4*d[0], z1 + 4*d[1]]) circle(r = 1.0); }
    }
}
module lizard_shell() {
    difference() {
        union() {
            body();
            xz_plate(et) {
                for (s = [-1, 1]) { foot_2d(s, ol - 12, 1); foot_2d(s, 12, -1); }
                // curly tail from the bottom left
                chain([[-(ow/2 - 4), 3], [-(ow/2 + 2), 1.5], [-(ow/2 + 9), 3], [-(ow/2 + 12), 9], [-(ow/2 + 10), 15], [-(ow/2 + 5), 16]],
                      [2.8, 2.6, 2.3, 2.0, 1.8, 1.6]);
                translate([-(ow/2 + 5), 16]) circle(r = 3.6);
            }
        }
        shell_cuts();
        keyring_hole(-(ow/2 + 5), 16);
    }
    nubs();
}

if (part == "cat_shell") cat_shell();
else if (part == "dragon_shell") dragon_shell();
else if (part == "dino_shell") dino_shell();
else if (part == "robot_shell") robot_shell();
else if (part == "axolotl_shell") axolotl_shell();
else if (part == "lizard_shell") lizard_shell();
else if (part == "shell_plain") shell(false);
else if (part == "fit_test") fit_test();
