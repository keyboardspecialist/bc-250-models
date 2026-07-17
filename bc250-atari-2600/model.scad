use <BC250.scad>

// Low, wide Atari 2600-inspired BC-250 enclosure. User dimensions are inches.
// u() converts to millimeters for OpenSCAD and slicer output.
$fn = 48;
part = "assembly";

function u(inches) = inches * 25.4;

// Enclosure and print fit
case_width_in = 17.3228;          // 440 mm; PSU occupies the right-side bay
case_depth_in = 9.0551;           // 230 mm
base_split_x_in = 8.6614;         // 220 mm
deck_split_x_in = 8.6614;         // 220 mm
floor_z_in = -0.5906;             // -15 mm
floor_thickness_in = 0.1181;      // 3 mm
wall_in = 0.1181;                 // 3 mm
front_deck_depth_in = 2.7559;     // 70 mm
front_deck_top_in = 0.7087;       // 18 mm at the nose
rear_deck_top_in = 2.6181;        // 66.5 mm over the fan and shroud
panel_thickness_in = 0.1181;      // 3 mm

// Hardware
insert_hole_diameter_in = 0.1575; // 4.0 mm pilot for M3 4x5 insert
insert_depth_in = 0.2165;         // 5.5 mm
screw_clearance_in = 0.1339;      // 3.4 mm
join_tongue_in = 0.4724;          // 12 mm

// BC-250 placement
board_x_in = 0.7283;              // 18.5 mm
board_y_in = 3.3071;              // 84 mm
board_z_in = 0;
board_rear_mount_x_in = 0.2953;
board_rear_mount_y_in = [0.3740, 4.3307];
board_tail_mount_x_in = 11.7520;
board_tail_mount_y_in = [3.6811, 4.0748];

// Arctic P12 Pro PST
fan_size_in = 4.7244;             // 120 mm
fan_thickness_in = 0.9843;        // 25 mm
fan_hole_spacing_in = 4.1339;     // 105 mm
fan_opening_diameter_in = 4.4882; // 114 mm
fan_center_x_in = 7.3031;         // 185.5 mm
fan_center_y_in = 5.1181;         // 130 mm
shroud_bottom_z_in = 1.1417;      // 29 mm

// HP 643931-001 Common Slot PSU
psu_length_in = 7.5000;           // 190.5 mm metal body
psu_overall_length_in = 7.7559;   // 197 mm including connector
psu_width_in = 3.3976;            // 86.3 mm
psu_height_in = 1.5000;           // 38.1 mm
psu_center_x_in = 15.3543;        // 390 mm, right as viewed from the front
psu_rear_y_in = 8.9370;           // 227 mm service face
psu_bottom_z_in = -0.3150;        // -8 mm; alongside rather than below board
psu_clearance_in = 0.0276;        // 0.7 mm per side
psu_latch_y_in = 8.4252;          // 214 mm
psu_latch_length_in = 0.5118;     // 13 mm
psu_latch_height_in = 0.4331;     // 11 mm
psu_latch_center_z_in = -1.2992;  // -33 mm

// Front-wedge power control, SATA cartridge, and USB hub
button_diameter_in = 0.8858;      // 22.5 mm opening
button_x_in = 11.4173;            // 290 mm
button_y_in = 1.4567;             // 37 mm up the wedge
sata_drive_width_in = 2.7500;     // 69.85 mm
sata_drive_length_in = 3.9370;    // 100 mm
sata_drive_thickness_in = 0.3740; // 9.5 mm; reduce to 0.2756 for a 7 mm SSD
sata_drive_clearance_in = 0.0197; // 0.5 mm per side
sata_shroud_wall_in = 0.0787;     // 2 mm
sata_shroud_clearance_in = 0.0197;// 0.5 mm around shroud in slot
sata_tray_wall_in = 0.0787;       // 2 mm
sata_tray_depth_in = 0.7874;      // 20 mm connector-first insertion
sata_center_x_in = 6.2992;        // 160 mm
sata_center_y_in = 1.9685;        // 50 mm up the wedge
sata_connector_width_in = 1.8504; // 47 mm placeholder cable-head pocket
sata_connector_depth_in = 0.4724; // 12 mm
sata_connector_offset_x_in = -0.2362; // -6 mm from drive center
sata_side_hole_z_in = [0.5512, 3.5433]; // nominal 14 and 90 mm side holes
usb_hub_width_in = 3.9370;        // 100 mm
usb_hub_depth_in = 0.9843;        // 25 mm
usb_hub_height_in = 0.7874;       // 20 mm
usb_hub_center_x_in = 6.2992;     // 160 mm
usb_hub_center_y_in = 0.6693;     // 17 mm, below SATA slot
usb_hub_clearance_in = 0.0315;    // 0.8 mm

W = u(case_width_in);
D = u(case_depth_in);
base_split = u(base_split_x_in);
deck_split = u(deck_split_x_in);
z_floor = u(floor_z_in);
floor_t = u(floor_thickness_in);
wall = u(wall_in);
front_depth = u(front_deck_depth_in);
front_top = u(front_deck_top_in);
rear_top = u(rear_deck_top_in);
panel_t = u(panel_thickness_in);
front_bottom = front_top - panel_t;
rear_bottom = rear_top - panel_t;
front_slope = atan((rear_bottom - front_bottom) / front_depth);
insert_d = u(insert_hole_diameter_in);
insert_depth = u(insert_depth_in);
screw_d = u(screw_clearance_in);
tongue = u(join_tongue_in);

board_x = u(board_x_in);
board_y = u(board_y_in);
board_z = u(board_z_in);

fan_size = u(fan_size_in);
fan_t = u(fan_thickness_in);
fan_spacing = u(fan_hole_spacing_in);
fan_opening_d = u(fan_opening_diameter_in);
fan_x = u(fan_center_x_in);
fan_y = u(fan_center_y_in);
fan_top = rear_bottom;
fan_bottom = fan_top - fan_t;
shroud_bottom = u(shroud_bottom_z_in);

psu_length = u(psu_length_in);
psu_overall_length = u(psu_overall_length_in);
psu_width = u(psu_width_in);
psu_height = u(psu_height_in);
psu_clearance = u(psu_clearance_in);
psu_x = u(psu_center_x_in) - psu_width / 2;
psu_rear_y = u(psu_rear_y_in);
psu_front_y = psu_rear_y - psu_length;
psu_z = u(psu_bottom_z_in);

button_x = u(button_x_in);
button_y = u(button_y_in);
sata_drive_w = u(sata_drive_width_in);
sata_drive_l = u(sata_drive_length_in);
sata_drive_t = u(sata_drive_thickness_in);
sata_drive_clearance = u(sata_drive_clearance_in);
sata_shroud_wall = u(sata_shroud_wall_in);
sata_shroud_clearance = u(sata_shroud_clearance_in);
sata_tray_wall = u(sata_tray_wall_in);
sata_tray_depth = u(sata_tray_depth_in);
sata_x = u(sata_center_x_in);
sata_y = u(sata_center_y_in);
sata_shroud_inner_w = sata_drive_w + 2 * sata_drive_clearance;
sata_shroud_inner_d = sata_drive_t + 2 * sata_drive_clearance;
sata_shroud_outer_w = sata_shroud_inner_w + 2 * sata_shroud_wall;
sata_shroud_outer_d = sata_shroud_inner_d + 2 * sata_shroud_wall;
sata_shroud_h = sata_drive_l + u(0.2362);
sata_slot_w = sata_shroud_outer_w + 2 * sata_shroud_clearance;
sata_slot_d = sata_shroud_outer_d + 2 * sata_shroud_clearance;
sata_tray_outer_w = sata_slot_w + 2 * sata_tray_wall;
sata_tray_outer_d = sata_slot_d + 2 * sata_tray_wall;
sata_connector_w = u(sata_connector_width_in);
sata_connector_d = u(sata_connector_depth_in);
sata_connector_x = u(sata_connector_offset_x_in);
sata_mount_xs = [sata_x - sata_slot_w / 2 - u(0.2362),
                 sata_x + sata_slot_w / 2 + u(0.2362)];
usb_w = u(usb_hub_width_in);
usb_d = u(usb_hub_depth_in);
usb_h = u(usb_hub_height_in);
usb_x = u(usb_hub_center_x_in);
usb_y = u(usb_hub_center_y_in);
usb_clearance = u(usb_hub_clearance_in);
usb_mount_xs = [usb_x - usb_w / 2 - u(0.2362),
                usb_x + usb_w / 2 + u(0.2362)];

function front_surface_z(y) = front_top + (rear_bottom - front_bottom) * y / front_depth;

eps = 0.05;

module hole_x_positive(x, y, z, length, diameter) {
    translate([x, y, z]) rotate([0, 90, 0]) cylinder(h=length, d=diameter);
}

module hole_y_positive(x, y, z, length, diameter) {
    translate([x, y, z]) rotate([-90, 0, 0]) cylinder(h=length, d=diameter);
}

module hole_y_negative(x, y, z, length, diameter) {
    translate([x, y, z]) rotate([90, 0, 0]) cylinder(h=length, d=diameter);
}

module vertical_capsule_x(x, y, z, height, width, depth) {
    hull() {
        translate([x, y, z - height / 2 + width / 2])
            rotate([0, 90, 0]) cylinder(h=depth, d=width);
        translate([x, y, z + height / 2 - width / 2])
            rotate([0, 90, 0]) cylinder(h=depth, d=width);
    }
}

module vertical_capsule_y(x, y, z, height, width, depth) {
    hull() {
        translate([x, y, z - height / 2 + width / 2])
            rotate([-90, 0, 0]) cylinder(h=depth, d=width);
        translate([x, y, z + height / 2 - width / 2])
            rotate([-90, 0, 0]) cylinder(h=depth, d=width);
    }
}

module deck_post(x, y, top_z) {
    web_target = y < front_depth
        ? (y < front_depth / 2 ? wall : front_depth)
        : (y < (front_depth + D) / 2 ? front_depth + wall : D - wall);
    difference() {
        union() {
            translate([x, y, z_floor + floor_t])
                cylinder(h=top_z - (z_floor + floor_t), d=u(0.3543));
            translate([x - u(0.0591), min(y, web_target), z_floor + floor_t])
                cube([u(0.1181), abs(web_target - y), top_z - (z_floor + floor_t)]);
        }
        translate([x, y, top_z - insert_depth])
            cylinder(h=insert_depth + eps, d=insert_d);
    }
}

module front_deck_post(x, y) {
    web_target = y < front_depth / 2 ? wall : front_depth;
    top_z = front_bottom + (rear_bottom - front_bottom) * y / front_depth;
    difference() {
        intersection() {
            union() {
                translate([x, y, z_floor + floor_t])
                    cylinder(h=rear_bottom - (z_floor + floor_t), d=u(0.3543));
                translate([x - u(0.0591), min(y, web_target), z_floor + floor_t])
                    cube([u(0.1181), abs(web_target - y),
                          rear_bottom - (z_floor + floor_t)]);
            }
            hull() {
                translate([x - u(0.2362), 0, z_floor])
                    cube([u(0.4724), eps, front_bottom - z_floor]);
                translate([x - u(0.2362), front_depth - eps, z_floor])
                    cube([u(0.4724), eps, rear_bottom - z_floor]);
            }
        }
        translate([x, y, top_z - insert_depth])
            cylinder(h=insert_depth + eps, d=insert_d);
    }
}

module board_mount(x, y) {
    top_z = board_z - 1.6;
    side_x = x < W / 2 ? wall : W - wall;
    difference() {
        union() {
            translate([x, y, z_floor + floor_t])
                cylinder(h=top_z - (z_floor + floor_t), d=u(0.3937));
            translate([min(x, side_x), y - u(0.0591), z_floor + floor_t])
                cube([abs(side_x - x), u(0.1181), top_z - (z_floor + floor_t)]);
        }
        translate([x, y, top_z - insert_depth])
            cylinder(h=insert_depth + eps, d=insert_d);
    }
}

module front_insert_post(x) {
    difference() {
        translate([x - u(0.1969), wall, z_floor + floor_t])
            cube([u(0.3937), u(0.3150), front_bottom - (z_floor + floor_t)]);
        hole_y_positive(x, -eps, u(-0.1969), wall + insert_depth + eps, insert_d);
    }
}

module rear_insert_post(x) {
    difference() {
        translate([x - u(0.1969), D - wall - u(0.3150), z_floor + floor_t])
            cube([u(0.3937), u(0.3150), rear_bottom - (z_floor + floor_t)]);
        for (z = [psu_z + u(0.1181), rear_bottom - u(0.3937)])
            hole_y_negative(x, D + eps, z, wall + insert_depth + eps, insert_d);
    }
}

module io_insert_post(y) {
    difference() {
        translate([wall, y - u(0.1969), z_floor + floor_t])
            cube([u(0.3150), u(0.3937), rear_bottom - (z_floor + floor_t)]);
        for (z = [0, u(2.1654)])
            hole_x_positive(-eps, y, z, wall + insert_depth + eps, insert_d);
    }
}

module base_half(side=0) {
    x0 = side == 0 ? 0 : base_split;
    x1 = side == 0 ? base_split : W;
    half_w = x1 - x0;
    difference() {
        union() {
            difference() {
                translate([x0, 0, z_floor]) cube([half_w, D, floor_t]);
                if (side == 1)
                    for (yr = [[u(0.7874), u(2.3622)], [u(6.6929), u(8.2677)]])
                        translate([base_split - eps, yr[0], z_floor - eps])
                            cube([tongue + eps, yr[1] - yr[0], floor_t + 2 * eps]);
            }
            if (side == 0)
                for (yr = [[u(0.7874), u(2.3622)], [u(6.6929), u(8.2677)]])
                    translate([base_split, yr[0], z_floor])
                        cube([tongue, yr[1] - yr[0], floor_t]);

            translate([x0, 0, z_floor])
                cube([half_w, wall, front_bottom - z_floor]);
            translate([x0, D - wall, z_floor])
                cube([half_w, wall, rear_bottom - z_floor]);

            if (side == 0) {
                hull() {
                    translate([0, 0, z_floor])
                        cube([wall, eps, front_bottom - z_floor]);
                    translate([0, front_depth - eps, z_floor])
                        cube([wall, eps, rear_bottom - z_floor]);
                }
                translate([0, front_depth, z_floor])
                    cube([wall, D - front_depth, rear_bottom - z_floor]);
            } else {
                hull() {
                    translate([W - wall, 0, z_floor])
                        cube([wall, eps, front_bottom - z_floor]);
                    translate([W - wall, front_depth - eps, z_floor])
                        cube([wall, eps, rear_bottom - z_floor]);
                }
                translate([W - wall, front_depth, z_floor])
                    cube([wall, D - front_depth, rear_bottom - z_floor]);
            }

            for (x = [u(0.4724), u(3.5433), u(9.0551), u(16.8504)])
                if (x >= x0 && x <= x1)
                    for (y = [u(0.5906), u(2.3622)])
                        front_deck_post(x, y);
            for (x = [u(0.4724), u(3.8583), u(4.6457), u(8.3465),
                      u(9.1339), u(16.8504)])
                if (x >= x0 && x <= x1)
                    for (y = [u(3.1496), u(8.5827)])
                        deck_post(x, y, rear_bottom);

            for (p = [
                [board_x + u(board_rear_mount_x_in), board_y + u(board_rear_mount_y_in[0])],
                [board_x + u(board_rear_mount_x_in), board_y + u(board_rear_mount_y_in[1])],
                [board_x + u(board_tail_mount_x_in), board_y + u(board_tail_mount_y_in[0])],
                [board_x + u(board_tail_mount_x_in), board_y + u(board_tail_mount_y_in[1])]
            ])
                if (p[0] >= x0 && p[0] <= x1) board_mount(p[0], p[1]);

            for (x = [u(0.9843), u(5.7874), u(8.9764), u(12.5591), u(16.3386)])
                if (x >= x0 && x <= x1) front_insert_post(x);
            for (x = [psu_x - u(0.2362), psu_x + psu_width + u(0.2362)])
                if (x >= x0 && x <= x1) rear_insert_post(x);
            if (side == 0)
                for (y = [u(3.5433), u(8.3465)]) io_insert_post(y);
        }

        // Rear PSU opening is open upward and closed by a flat-printed bezel.
        translate([psu_x - u(0.3937), D - wall - eps, z_floor - eps])
            cube([psu_width + u(0.7874), wall + 2 * eps,
                  rear_bottom - z_floor + 2 * eps]);

        // Left I/O opening is also an open-top notch for support-free base printing.
        if (side == 0)
            translate([-eps, u(3.7402), u(-0.2362)])
                cube([wall + 2 * eps, u(4.3307), rear_bottom - u(-0.2362) + eps]);

        // PSU cradle attaches from the bottom and bridges both floor halves.
        for (x = [psu_x - u(0.2756), psu_x + psu_width + u(0.2756)])
            if (x >= x0 && x <= x1)
                for (y = [u(2.1654), u(8.0709)])
                    translate([x, y, z_floor - eps])
                        cylinder(h=floor_t + 2 * eps, d=screw_d);

        // Front lower PSU exhaust.
        for (x = [psu_x + u(0.2362):u(0.4724):psu_x + psu_width - u(0.2362)])
            vertical_capsule_y(x, -eps, u(0.0787),
                u(0.4724), u(0.1969), wall + 2 * eps);

        // Rear board intakes.
        for (x = [u(0.7874):u(0.4724):u(4.3307)])
            vertical_capsule_y(x, D - wall - eps, u(0.8661),
                u(1.3386), u(0.2559), wall + 2 * eps);
        for (x = [u(9.0551):u(0.4724):u(12.7559)])
            vertical_capsule_y(x, D - wall - eps, u(0.8661),
                u(1.3386), u(0.2559), wall + 2 * eps);

        // Side intake banks. The left center is reserved for the I/O bezel.
        if (side == 0) {
            for (y = [u(2.9528), u(3.3465), u(8.0709), u(8.4646)])
                vertical_capsule_x(-eps, y, u(0.6299),
                    u(1.5748), u(0.2559), wall + 2 * eps);
        } else {
            for (y = [u(3.3465):u(0.4724):u(8.2677)])
                vertical_capsule_x(W - wall - eps, y, u(0.6299),
                    u(0.9449), u(0.2559), wall + 2 * eps);
        }
}
}

module on_front_wedge(x, y, z=0) {
    translate([x, y, front_surface_z(y) + z])
        rotate([front_slope, 0, 0]) children();
}

module front_deck(x0, x1) {
    difference() {
        union() {
            hull() {
                translate([x0, 0, front_bottom])
                    cube([x1 - x0, eps, panel_t]);
                translate([x0, front_depth - eps, rear_bottom])
                    cube([x1 - x0, eps, panel_t]);
            }
            if (button_x >= x0 && button_x <= x1)
                on_front_wedge(button_x, button_y, -eps)
                    difference() {
                        cylinder(h=u(0.1181), d=u(1.4173));
                        translate([0, 0, -eps])
                            cylinder(h=u(0.1181) + 2 * eps, d=u(1.1811));
                    }
            if (sata_x >= x0 && sata_x <= x1)
                on_front_wedge(sata_x, sata_y, -eps)
                    difference() {
                        translate([-(sata_slot_w + u(0.7087)) / 2,
                                   -(sata_slot_d + u(0.4724)) / 2, 0])
                            cube([sata_slot_w + u(0.7087),
                                  sata_slot_d + u(0.4724), u(0.1181)]);
                        translate([-(sata_slot_w + u(0.2362)) / 2,
                                   -(sata_slot_d + u(0.1575)) / 2, -eps])
                            cube([sata_slot_w + u(0.2362),
                                  sata_slot_d + u(0.1575),
                                  u(0.1181) + 2 * eps]);
                    }
            if (usb_x >= x0 && usb_x <= x1)
                on_front_wedge(usb_x, usb_y, -eps)
                    difference() {
                        translate([-(usb_w + u(0.7087)) / 2,
                                   -(usb_d + u(0.3150)) / 2, 0])
                            cube([usb_w + u(0.7087), usb_d + u(0.3150), u(0.1181)]);
                        translate([-(usb_w + u(0.2362)) / 2,
                                   -(usb_d + u(0.0787)) / 2, -eps])
                            cube([usb_w + u(0.2362), usb_d + u(0.0787),
                                  u(0.1181) + 2 * eps]);
                    }
        }
        if (button_x >= x0 && button_x <= x1)
            on_front_wedge(button_x, button_y, -u(0.2362))
                cylinder(h=u(0.4724), d=u(button_diameter_in));
        if (sata_x >= x0 && sata_x <= x1)
            on_front_wedge(sata_x, sata_y, -u(0.2362))
                translate([-sata_slot_w / 2, -sata_slot_d / 2, 0])
                    cube([sata_slot_w, sata_slot_d, u(0.4724)]);
        for (x = sata_mount_xs)
            if (x >= x0 && x <= x1)
                on_front_wedge(x, sata_y, -u(0.2362))
                    cylinder(h=u(0.4724), d=screw_d);
        if (usb_x >= x0 && usb_x <= x1)
            on_front_wedge(usb_x, usb_y, -u(0.2362))
                translate([-(usb_w + 2 * usb_clearance) / 2,
                           -(usb_d + 2 * usb_clearance) / 2, 0])
                    cube([usb_w + 2 * usb_clearance, usb_d + 2 * usb_clearance,
                          u(0.4724)]);
        for (x = usb_mount_xs)
            if (x >= x0 && x <= x1)
                on_front_wedge(x, usb_y, -u(0.2362))
                    cylinder(h=u(0.4724), d=screw_d);
        for (x = [u(0.4724), u(3.5433), u(9.0551), u(16.8504)])
            if (x >= x0 && x <= x1)
                for (y = [u(0.5906), u(2.3622)])
                    translate([x, y, front_bottom - eps])
                        cylinder(h=rear_top - front_bottom + 2 * eps, d=screw_d);
    }
}

module fan_grille(x0, x1) {
    bar = u(0.1181);
    intersection() {
        translate([x0, front_depth, rear_bottom])
            cube([x1 - x0, D - front_depth, panel_t]);
        translate([fan_x, fan_y, rear_bottom])
            intersection() {
                cylinder(h=panel_t, d=fan_opening_d);
                union() {
                    for (dx = [-u(0.9449), 0, u(0.9449)])
                        translate([dx - bar / 2, -fan_opening_d / 2, 0])
                            cube([bar, fan_opening_d, panel_t]);
                    translate([-fan_opening_d / 2, -bar / 2, 0])
                        cube([fan_opening_d, bar, panel_t]);
                }
            }
        }
}

module raised_rear_ribs(x0, x1) {
    difference() {
        union()
            for (x = [x0 + u(0.1969):u(0.3937):x1 - u(0.1969)])
                translate([x - u(0.0591), front_depth + u(0.2362), rear_top - u(0.0197)])
                    cube([u(0.1181), D - front_depth - u(0.4724), u(0.1772)]);
        translate([fan_x, fan_y, rear_top - eps])
            cylinder(h=u(0.1575) + 2 * eps, d=fan_size + u(0.2362));
    }
}

module rear_deck(x0, x1) {
    difference() {
        union() {
            difference() {
                translate([x0, front_depth, rear_bottom])
                    cube([x1 - x0, D - front_depth, panel_t]);
                if (fan_x + fan_opening_d / 2 >= x0 && fan_x - fan_opening_d / 2 <= x1)
                    translate([fan_x, fan_y, rear_bottom - eps])
                        cylinder(h=panel_t + 2 * eps, d=fan_opening_d);
            }
            if (fan_x + fan_opening_d / 2 >= x0 && fan_x - fan_opening_d / 2 <= x1)
                fan_grille(x0, x1);
            raised_rear_ribs(x0, x1);
            intersection() {
                translate([x0, front_depth, rear_top - u(0.0197)])
                    cube([x1 - x0, D - front_depth, u(0.1772)]);
                translate([fan_x, fan_y, rear_top - u(0.0197)])
                    difference() {
                        cylinder(h=u(0.1772), d=fan_size + u(0.2362));
                        translate([0, 0, -eps])
                            cylinder(h=u(0.1772) + 2 * eps, d=fan_size + u(0.0787));
                    }
            }
        }
        for (x = [u(0.4724), u(3.8583), u(4.6457), u(8.3465),
                  u(9.1339), u(16.8504)])
            if (x >= x0 && x <= x1)
                for (y = [u(3.1496), u(8.5827)])
                    translate([x, y, rear_bottom - eps])
                        cylinder(h=panel_t + u(0.1575) + 2 * eps, d=screw_d);
        for (dx = [-fan_spacing / 2, fan_spacing / 2])
            if (fan_x + dx >= x0 && fan_x + dx <= x1)
                for (dy = [-fan_spacing / 2, fan_spacing / 2])
                    translate([fan_x + dx, fan_y + dy, rear_bottom - eps])
                        cylinder(h=panel_t + u(0.1575) + 2 * eps, d=screw_d);
    }
}

module fan_shroud() {
    outer = fan_size + u(0.1575);
    inner = fan_size + u(0.0394);
    difference() {
        union() {
            difference() {
                translate([fan_x - outer / 2, fan_y - outer / 2, shroud_bottom])
                    cube([outer, outer, fan_bottom - shroud_bottom]);
                translate([fan_x - inner / 2, fan_y - inner / 2, shroud_bottom - eps])
                    cube([inner, inner, fan_bottom - shroud_bottom + 2 * eps]);
            }
            for (dx = [-fan_spacing / 2, fan_spacing / 2])
                for (dy = [-fan_spacing / 2, fan_spacing / 2]) {
                    translate([fan_x + dx, fan_y + dy, shroud_bottom])
                        cylinder(h=fan_bottom - shroud_bottom, d=u(0.3543));
                    translate([
                        dx < 0 ? fan_x - outer / 2 : fan_x + dx,
                        fan_y + dy - u(0.0787),
                        shroud_bottom
                    ])
                        cube([
                            outer / 2 - abs(dx),
                            u(0.1575),
                            fan_bottom - shroud_bottom
                        ]);
                }
        }
        for (dx = [-fan_spacing / 2, fan_spacing / 2])
            for (dy = [-fan_spacing / 2, fan_spacing / 2]) {
                translate([fan_x + dx, fan_y + dy, shroud_bottom - eps])
                    cylinder(h=fan_bottom - shroud_bottom - insert_depth + 2 * eps,
                             d=screw_d);
                translate([fan_x + dx, fan_y + dy, fan_bottom - insert_depth])
                    cylinder(h=insert_depth + eps, d=insert_d);
            }
        translate([fan_x + fan_size / 2 - u(0.3937),
                   fan_y + fan_size / 2 - u(0.0787), shroud_bottom + u(0.0787)])
            cube([u(0.3150), u(0.1969), fan_bottom - shroud_bottom]);
    }
}

module psu_cradle() {
    cradle_x0 = psu_x - u(0.2362);
    cradle_x1 = psu_x + psu_width + u(0.2362);
    cradle_y0 = u(1.1811);
    rail = u(0.1181);
    guide_end = psu_rear_y - u(2.5);
    difference() {
        union() {
            translate([cradle_x0, cradle_y0, z_floor + floor_t])
                cube([cradle_x1 - cradle_x0, psu_rear_y - cradle_y0, u(0.1181)]);
            translate([psu_x - rail, psu_front_y, psu_z])
                cube([rail, psu_length, psu_height + 2 * psu_clearance]);
            translate([psu_x + psu_width, psu_front_y, psu_z])
                cube([rail, psu_length, psu_height + 2 * psu_clearance]);
            hull() {
                translate([psu_x - rail, psu_front_y, psu_z + psu_height])
                    cube([rail, guide_end - psu_front_y, eps]);
                translate([psu_x - rail, psu_front_y, psu_z + psu_height + u(0.1575)])
                    cube([u(0.2756), guide_end - psu_front_y, eps]);
            }
            hull() {
                translate([psu_x + psu_width, psu_front_y, psu_z + psu_height])
                    cube([rail, guide_end - psu_front_y, eps]);
                translate([psu_x + psu_width - u(0.1575), psu_front_y,
                           psu_z + psu_height + u(0.1575)])
                    cube([u(0.2756), guide_end - psu_front_y, eps]);
            }
            for (x = [psu_x - u(0.1969), psu_x + psu_width + u(0.1969)])
                for (y = [u(2.1654), u(8.0709)])
                    translate([x, y, z_floor + floor_t])
                        cylinder(h=u(0.3150), d=u(0.3543));
            for (x = [psu_x - rail, psu_x + psu_width])
                translate([x, psu_front_y - u(0.1575), psu_z])
                    cube([rail, u(0.1575), u(0.4724)]);
        }
        translate([psu_x + psu_width - eps,
                   u(psu_latch_y_in) - u(psu_latch_length_in) / 2,
                   u(psu_latch_center_z_in) - u(psu_latch_height_in) / 2])
            cube([rail + 2 * eps, u(psu_latch_length_in), u(psu_latch_height_in)]);
        for (x = [psu_x - u(0.1969), psu_x + psu_width + u(0.1969)])
            for (y = [u(2.1654), u(8.0709)])
                translate([x, y, z_floor + floor_t - eps])
                    cylinder(h=insert_depth + eps, d=insert_d);
    }
}

module psu_coupon() {
    intersection() {
        psu_cradle();
        translate([psu_x - u(0.3150), u(5.5118), z_floor])
            cube([psu_width + u(0.6299), psu_rear_y - u(5.5118) + eps,
                  u(-0.3150) - z_floor]);
    }
}

module psu_bezel() {
    difference() {
        translate([psu_x - u(0.3937), D - wall, z_floor + floor_t])
            cube([psu_width + u(0.7874), wall,
                  rear_bottom - (z_floor + floor_t)]);
        translate([psu_x - psu_clearance, D - wall - eps, psu_z - psu_clearance])
            cube([psu_width + 2 * psu_clearance, wall + 2 * eps,
                  psu_height + 2 * psu_clearance]);
        translate([psu_x + psu_width - eps, D - wall - eps, u(-1.6929)])
            cube([u(0.3937), wall + 2 * eps, u(0.9843)]);
        for (x = [psu_x - u(0.2362), psu_x + psu_width + u(0.2362)])
            for (z = [psu_z + u(0.1181), rear_bottom - u(0.3937)])
                hole_y_positive(x, D - wall - eps, z, wall + 2 * eps, screw_d);
    }
}

module psu_keeper() {
    difference() {
        union() {
            translate([psu_x - u(0.3150), D, psu_z - u(0.1575)])
                cube([psu_width + u(0.6299), wall, u(0.3937)]);
            for (x = [psu_x - u(0.2362), psu_x + psu_width + u(0.2362)])
                translate([x - u(0.2756), D, psu_z - u(0.1575)])
                    cube([u(0.5512), wall, u(0.5512)]);
        }
        for (x = [psu_x - u(0.2362), psu_x + psu_width + u(0.2362)])
            hole_y_positive(x, D - eps, psu_z + u(0.1181), wall + 2 * eps, screw_d);
    }
}

module sata_tray() {
    tray_z = -sata_tray_depth;
    tray_top = -panel_t;
    difference() {
        union() {
            translate([-sata_tray_outer_w / 2, -sata_tray_outer_d / 2, tray_z])
                cube([sata_tray_outer_w, sata_tray_outer_d, sata_tray_wall]);
            translate([-sata_tray_outer_w / 2, -sata_tray_outer_d / 2, tray_z])
                cube([sata_tray_wall, sata_tray_outer_d, tray_top - tray_z]);
            translate([sata_tray_outer_w / 2 - sata_tray_wall,
                       -sata_tray_outer_d / 2, tray_z])
                cube([sata_tray_wall, sata_tray_outer_d, tray_top - tray_z]);
            translate([-sata_slot_w / 2, -sata_tray_outer_d / 2, tray_z])
                cube([sata_slot_w, sata_tray_wall, tray_top - tray_z]);
            translate([-sata_slot_w / 2,
                       sata_tray_outer_d / 2 - sata_tray_wall, tray_z])
                cube([sata_slot_w, sata_tray_wall, tray_top - tray_z]);
            for (x = sata_mount_xs) {
                dx = x - sata_x;
                hull() {
                    translate([dx, 0, tray_z])
                        cylinder(h=tray_top - tray_z, d=u(0.3543));
                    translate([dx < 0 ? -sata_tray_outer_w / 2
                                      : sata_tray_outer_w / 2,
                               0, tray_z])
                        cylinder(h=u(0.1181), d=u(0.2362));
                }
            }
        }
        translate([sata_connector_x - sata_connector_w / 2,
                   -sata_connector_d / 2, tray_z - eps])
            cube([sata_connector_w, sata_connector_d,
                  sata_tray_wall + 2 * eps]);
        for (x = sata_mount_xs)
            translate([x - sata_x, 0, tray_top - insert_depth])
                cylinder(h=insert_depth + eps, d=insert_d);
    }
}

module sata_shroud() {
    label_w = u(2.1654);
    label_h = u(1.7717);
    difference() {
        union() {
            translate([-sata_shroud_outer_w / 2,
                       -sata_shroud_outer_d / 2, 0])
                cube([sata_shroud_outer_w, sata_shroud_outer_d, sata_shroud_h]);
            for (x = [-sata_shroud_outer_w / 2 + u(0.2362):u(0.3150):
                       sata_shroud_outer_w / 2 - u(0.2362)])
                translate([x - u(0.0394), -sata_shroud_outer_d / 2 - u(0.0394),
                           u(0.3150)])
                    cube([u(0.0787), u(0.0394), sata_drive_l - u(0.4724)]);
        }
        translate([-sata_shroud_inner_w / 2, -sata_shroud_inner_d / 2, -eps])
            cube([sata_shroud_inner_w, sata_shroud_inner_d, sata_drive_l + eps]);
        translate([-label_w / 2, -sata_shroud_outer_d / 2 - u(0.0787) - eps,
                   u(1.1811)])
            cube([label_w, sata_shroud_wall + u(0.0787) + 2 * eps, label_h]);
        for (z = sata_side_hole_z_in)
            translate([-sata_shroud_outer_w / 2 - eps, 0, u(z)])
                rotate([0, 90, 0])
                    cylinder(h=sata_shroud_outer_w + 2 * eps, d=screw_d);
    }
}

module usb_tray() {
    inner_w = usb_w + 2 * usb_clearance;
    inner_d = usb_d + 2 * usb_clearance;
    tray_z = -usb_h - u(0.1181);
    tray_top = -panel_t;
    difference() {
        union() {
            translate([-inner_w / 2 - wall, -inner_d / 2 - wall, tray_z])
                cube([inner_w + 2 * wall, inner_d + 2 * wall, u(0.1181)]);
            translate([-inner_w / 2 - wall, -inner_d / 2 - wall, tray_z])
                cube([wall, inner_d + 2 * wall, tray_top - tray_z]);
            translate([inner_w / 2, -inner_d / 2 - wall, tray_z])
                cube([wall, inner_d + 2 * wall, tray_top - tray_z]);
            for (x = usb_mount_xs) {
                dx = x - usb_x;
                hull() {
                    translate([dx, 0, tray_z])
                        cylinder(h=tray_top - tray_z, d=u(0.3543));
                    translate([dx < 0 ? -inner_w / 2 : inner_w / 2, 0, tray_z])
                        cylinder(h=u(0.1181), d=u(0.2362));
                }
            }
        }
        for (x = usb_mount_xs)
            translate([x - usb_x, 0, tray_top - insert_depth])
                cylinder(h=insert_depth + eps, d=insert_d);
    }
}

module io_bezel() {
    difference() {
        translate([-wall, u(3.4252), u(-0.1969)])
            cube([wall, u(5.0394), rear_bottom - u(-0.1969)]);
        for (box = [
            [u(3.9370), u(0.7087), u(0.6299), u(0.6693)],
            [u(4.8425), u(0.9055), u(0.5512), u(0.7480)],
            [u(5.5118), u(0.6299), u(0.6299), u(0.3543)],
            [u(6.2992), u(0.7480), u(0.5512), u(0.7480)]
        ])
            translate([-wall - eps, box[0], box[2]])
                cube([wall + 2 * eps, box[1], box[3]]);
        for (y = [u(3.5433), u(8.3465)])
            for (z = [0, u(2.1654)])
                hole_x_positive(-wall - eps, y, z, wall + 2 * eps, screw_d);
    }
}

module wood_fascia(x0, x1) {
    difference() {
        translate([x0, -wall, z_floor + floor_t])
            cube([x1 - x0, wall, front_bottom - (z_floor + floor_t)]);
        for (x = [u(0.9843), u(5.7874), u(8.9764), u(12.5591), u(16.3386)])
            if (x >= x0 && x <= x1)
                hole_y_positive(x, -wall - eps, u(0.0787), wall + 2 * eps, screw_d);
        for (z = [u(-0.3150), u(0.0787), u(0.4724)])
            translate([x0 + u(0.1969), -wall - eps, z])
                cube([x1 - x0 - u(0.3937), u(0.0394), u(0.0394)]);
    }
}

module psu_preview() {
    color([0.28, 0.30, 0.32])
        translate([psu_x, psu_front_y, psu_z])
            cube([psu_width, psu_length, psu_height]);
    color([0.10, 0.10, 0.10])
        translate([psu_x + u(0.1969), psu_rear_y,
                   psu_z + u(0.1969)])
            cube([psu_width - u(0.3937), u(0.5906), psu_height - u(0.3937)]);
}

module fan_preview() {
    color([0.08, 0.08, 0.08, 0.75])
        difference() {
            translate([fan_x - fan_size / 2, fan_y - fan_size / 2, fan_bottom])
                cube([fan_size, fan_size, fan_t]);
            translate([fan_x, fan_y, fan_bottom - eps])
                cylinder(h=fan_t + 2 * eps, d=u(4.3307));
        }
}

module button_preview() {
    color([0.18, 0.18, 0.18])
        on_front_wedge(button_x, button_y)
            cylinder(h=u(0.3150), d=u(button_diameter_in));
}

module usb_preview() {
    color([0.12, 0.12, 0.12])
        on_front_wedge(usb_x, usb_y)
            translate([-usb_w / 2, -usb_d / 2, -usb_h])
                cube([usb_w, usb_d, usb_h]);
}

module sata_drive_preview() {
    color([0.32, 0.33, 0.34])
        on_front_wedge(sata_x, sata_y)
            translate([-sata_drive_w / 2, -sata_drive_t / 2,
                       -sata_tray_depth + sata_tray_wall])
                cube([sata_drive_w, sata_drive_t, sata_drive_l]);
}

module sata_connector_preview() {
    color([0.08, 0.08, 0.08])
        on_front_wedge(sata_x, sata_y)
            translate([sata_connector_x - sata_connector_w / 2,
                       -sata_connector_d / 2, -sata_tray_depth])
                cube([sata_connector_w, sata_connector_d, sata_tray_wall]);
}

module assembly() {
    color([0.12, 0.12, 0.11]) {
        base_half(0);
        base_half(1);
        front_deck(0, deck_split);
        front_deck(deck_split, W);
        rear_deck(0, deck_split);
        rear_deck(deck_split, W);
        fan_shroud();
        psu_cradle();
        psu_bezel();
        psu_keeper();
        on_front_wedge(sata_x, sata_y) sata_tray();
        on_front_wedge(sata_x, sata_y)
            translate([0, 0, -sata_tray_depth + sata_tray_wall]) sata_shroud();
        on_front_wedge(usb_x, usb_y) usb_tray();
        io_bezel();
    }
    color([0.42, 0.20, 0.08]) {
        wood_fascia(0, base_split);
        wood_fascia(base_split, W);
    }
    %translate([board_x, board_y, board_z]) bc250_model();
    %psu_preview();
    %fan_preview();
    %usb_preview();
    %button_preview();
    %sata_drive_preview();
    %sata_connector_preview();
}

if (part == "assembly") assembly();
else if (part == "base_left")
    translate([0, 0, -z_floor]) base_half(0);
else if (part == "base_right")
    translate([-base_split, 0, -z_floor]) base_half(1);
else if (part == "front_left")
    rotate([-front_slope, 0, 0])
        translate([0, 0, -front_bottom]) front_deck(0, deck_split);
else if (part == "front_right")
    rotate([-front_slope, 0, 0])
        translate([-deck_split, 0, -front_bottom]) front_deck(deck_split, W);
else if (part == "rear_left")
    translate([0, -front_depth, -rear_bottom]) rear_deck(0, deck_split);
else if (part == "rear_right")
    translate([-deck_split, -front_depth, -rear_bottom]) rear_deck(deck_split, W);
else if (part == "fan_shroud")
    translate([-(fan_x - (fan_size + u(0.1575)) / 2),
               -(fan_y - (fan_size + u(0.1575)) / 2), -shroud_bottom]) fan_shroud();
else if (part == "psu_cradle")
    translate([-(psu_x - u(0.2362)), -u(1.1811), -(z_floor + floor_t)]) psu_cradle();
else if (part == "psu_coupon")
    translate([-(psu_x - u(0.3150)), -u(5.5118), -(z_floor + floor_t)]) psu_coupon();
else if (part == "sata_tray")
    translate([-(sata_mount_xs[0] - sata_x - u(0.1772)),
               sata_tray_outer_d / 2, sata_tray_depth]) sata_tray();
else if (part == "sata_shroud")
    translate([sata_shroud_outer_w / 2, sata_shroud_outer_d / 2, 0])
        rotate([0, 0, 180]) sata_shroud();
else if (part == "usb_tray")
    translate([usb_w / 2 + usb_clearance + wall,
               usb_d / 2 + usb_clearance + wall,
               usb_h + u(0.1181)]) usb_tray();
else if (part == "psu_bezel")
    translate([-(psu_x - u(0.3937)), rear_bottom, -(D - wall)])
        rotate([90, 0, 0]) psu_bezel();
else if (part == "psu_keeper")
    translate([-(psu_x - u(0.2362)), -(psu_z - u(0.0394)), -D])
        rotate([90, 0, 0]) psu_keeper();
else if (part == "io_bezel")
    translate([-u(-0.1969), -u(3.4252), 0])
        rotate([0, 90, 0]) io_bezel();
else if (part == "wood_left")
    translate([0, u(0.7087), wall]) rotate([90, 0, 0]) wood_fascia(0, base_split);
else if (part == "wood_right")
    translate([-base_split, u(0.7087), wall])
        rotate([90, 0, 0]) wood_fascia(base_split, W);
