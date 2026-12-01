// Happy Teacher's Day - miniature classroom desk
// Units: millimetres. Open in OpenSCAD (F6), then File > Export > Export as STL.
// Reference-inspired miniature: wooden desk, framed chalkboard, raised white text, three red books.
// For multicolour printing, set PART to "desk", "board", "books", or "all".

PART = "all";
$fn = 48;

module desk() {
    // Desktop and apron
    color([0.72,0.49,0.24]) {
        translate([0,0,25]) cube([76,44,5], center=true);
        translate([0,0,21.5]) cube([66,35,4], center=true);
        // four square legs
        for (x=[-32,32], y=[-17,17])
            translate([x,y,10]) cube([5,5,20], center=true);
    }
}

module chalkboard() {
    // Board is behind the desk, with a wooden frame and dark inset.
    translate([0,21,0]) {
        color([0.65,0.40,0.18]) {
            translate([-36,0,56]) cube([5,4,56]);
            translate([31,0,56]) cube([5,4,56]);
            translate([0,0,83]) cube([72,4,5]);
            translate([0,0,29]) cube([72,4,5]);
            // back braces
            translate([-29,4,15]) cube([5,5,30]);
            translate([29,4,15]) cube([5,5,30]);
        }
        color([0.10,0.14,0.12])
            translate([0,-2.15,56]) cube([62,1.8,46]);
        // raised white chalk-style text on front of board
        color([0.96,0.94,0.84]) {
            translate([0,-3.2,65])
                linear_extrude(height=0.8)
                    text("Happy", size=9, halign="center", valign="center",
                         font="Liberation Sans:style=Bold");
            translate([0,-3.2,49])
                linear_extrude(height=0.8)
                    text("Teacher's Day", size=6.2, halign="center", valign="center",
                         font="Liberation Sans:style=Bold");
        }
    }
}

module books() {
    // Three small red books stacked on the desktop.
    color([0.78,0.035,0.025]) {
        translate([-2,-5,30.5]) cube([22,14,3], center=true);
        translate([0,-5,33.5]) cube([20,13,3], center=true);
        translate([-1,-5,36.5]) cube([18,12,3], center=true);
    }
}

if (PART=="desk") desk();
else if (PART=="board") chalkboard();
else if (PART=="books") books();
else {
    desk();
    chalkboard();
    books();
}
