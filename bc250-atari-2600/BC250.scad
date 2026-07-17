$fn = 90;

module bc250_model() {
color("green") difference(){
	cube([307, 122, 1.6]);
	// Back Screws
	translate([298.5,93.5,-0.1]) cylinder(h=2, d=4);
	translate([298.5,103.5,-0.1]) cylinder(h=2, d=4);
}

color("green") translate([207,-22,0]) cube([100, 22, 1.6]);

// Power Connectors
translate([225,-22,1.6]) color("gray") cube([18, 13, 10]);
translate([246,-22,1.6]) color("gray") cube([19, 11, 12]);
translate([266.5,-22,1.6]) color("gray") cube([19, 11, 12]);

// Large Heatsink
color("silver") difference(){
	translate([47,1.5,3.6])  cube([240, 118, 23]);
	translate([46.9,1.4,3.5]) cube([32.1, 17.1, 25.2]);
	translate([46.9,51.5,3.5]) cube([7.1, 30, 25.2]);
	translate([242,91.5,3.5]) cube([45.1, 28.1, 25.2]);
}

// Bottom Heatsink
color("silver") difference(){
	translate([17,1,-4.5]) cube([285, 121, 1]);
	translate([40,112,-4.6]) cube([28, 10.1, 1.2]);
	translate([287,86,-4.6]) cube([15.1, 36.1, 1.2]);
}

// Metal Braket
color("silver") difference(){
	translate([-3,5,-1]) cube([1, 112, 27]);
	translate([-4,17,1.6]) cube([22, 16, 14]);
	translate([-4,39,1.6]) cube([18, 12, 16]);
	translate([-4,56,1.6]) cube([14, 16, 7]);
	translate([-4,76,1.6]) cube([18, 12, 16]);
	translate([-1,100.5,7.6]) rotate([0,-90,0]) cylinder(h=3, d=7);
	translate([-1,100.5,20.6]) rotate([0,-90,0]) cylinder(h=3, d=7);
}
translate([-3,15,26]) color("silver") cube([5, 101, 1]);
translate([-17,117,2]) color("silver") cube([15, 1, 24]);
translate([-3,5,-1]) color("silver") cube([4, 109, 1]);
translate([0,5,-1]) color("silver") cube([12, 9, 1]);
translate([0,106,-1]) color("silver") cube([12, 8, 1]);

// Braket screws
translate([7.5,9.5,-1.5]) color("white") cylinder(h=4, d=4);
translate([7.5,110,-1.5]) color("white") cylinder(h=4, d=4);

// Ehter, USB, DP Connectors & two buttons
translate([-1,17,1.6]) color("white") cube([22, 16, 14]);
translate([-1,39,1.6]) color("white") cube([18, 12, 16]);
translate([-1,56,1.6]) color("white") cube([14, 16, 7]);
translate([-1,76,1.6]) color("white") cube([18, 12, 16]);
translate([7,96,1.6]) color("white") cube([9, 9, 23]);
translate([7,100.5,7.6]) color("white") rotate([0,-90,0]) cylinder(h=12, d=5);
translate([7,100.5,20.6]) color("white") rotate([0,-90,0]) cylinder(h=10, d=5);

// M.2 Connector & screw
translate([20.5,110,1.6]) color("gray") cube([22, 6, 8.5]);
translate([31,34.5,1.6]) color("gray") cylinder(h=7, d=5);
}

bc250_model();
