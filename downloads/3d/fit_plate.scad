// Three fit tests on one plate, oriented back face down like the cat shell.
// Each has a tag with its gap printed on it.
gaps = ["0.20", "0.35", "0.50"];
labels = ["0.20 tight", "0.35 middle", "0.50 loose"];
for (i = [0:2]) {
    translate([(i - 1) * 36, 0, 0]) {
        // fit test: rotate so its back face (y = 0) sits on the bed
        rotate([90, 0, 0]) mirror([0, 0, 1]) import(str("fit_test_c", gaps[i], ".stl"));
        // label tag in front of it
        translate([-15, -10.5, 0]) {
            translate([12, 8.5, 0]) cube([6, 2.5, 0.8]);  // keeps the tag joined to its fit test
            cube([30, 9, 0.8]);
            translate([15, 4.5, 0.8]) linear_extrude(0.6)
                text(labels[i], size = 3.6, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
        }
    }
}
