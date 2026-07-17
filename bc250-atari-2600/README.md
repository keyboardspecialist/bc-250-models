# BC-250 Atari 2600 Case, Low/Wide Fork

Traditional Atari 2600-profile enclosure for the BC-250, an Arctic P12 Pro PST,
an HP 643931-001 Common Slot PSU, a 22 mm latching power button, a vertical
2.5-inch SATA cartridge, and a four-port USB hub.

The assembled envelope is approximately 17.32 x 9.06 x 3.39 inches
(440 x 230 x 86 mm). The PSU now sits beside the board in a right-side bay,
trading 96 mm of extra width for about 40 mm less height. Base, deck, and fascia
pieces remain within a 245 x 245 mm printer bed.

## Layout

- The BC-250 runs left-to-right across the rear deck.
- The PSU runs front-to-back to the right of the board so its original
  IEC/fan/latch face can slide through the rear panel.
- The P12 is centered over the heatsink and draws air downward through a
  full-size circular intake with a sparse four-bar grille.
- The 22 mm power button mounts to the front wedge. A shrouded 2.5-inch SATA
  drive plugs connector-first into the upper slot like an Atari cartridge,
  with the USB hub mounted directly below it.
- The front PSU exhaust, rear intake, and side banks provide
  separate lower and upper airflow paths.

## Printable Parts

- `base_left.stl`, `base_right.stl`: support-free floor halves
- `front_left.stl`, `front_right.stl`: continuous sloped front deck
- `rear_left.stl`, `rear_right.stl`: raised ribbed rear decks and fan grille
- `fan_shroud.stl`: insert-backed fan clamp and heatsink duct
- `psu_cradle.stl`: one-piece PSU rails for the right-side bay
- `psu_coupon.stl`: short rail, wedge, and latch-slot fit check
- `psu_bezel.stl`, `psu_keeper.stl`: rear opening and positive PSU retention
- `sata_tray.stl`: enlarged under-wedge cartridge guide and connector pocket
- `sata_shroud.stl`: ribbed cartridge sleeve for a 2.5-inch SATA drive
- `usb_tray.stl`: under-wedge four-port hub carrier
- `io_bezel.stl`: removable left-side board I/O panel
- `wood_left.stl`, `wood_right.stl`: removable faux-wood fascia

Matching `build/<part>_print.png` files show the intended build orientation.
The base halves print as exported. Sloped panels, bezels, and fascia are rotated
flat by their selectors. No supports are intended; only short bridges over small
round insert and screw holes remain.

## Hardware

- Up to 42 M3 4x5 mm heat-set inserts when every modeled mount is used
- M3x8 socket-head cap screws for decks, board, cradle, SATA/USB trays, and bezels
- Four M3x35 socket-head cap screws for the fan stack
- Two M3x12 socket-head cap screws through the PSU keeper and bezel
- One 22 mm round latching push button

The insert pilot defaults to 0.1575 inches (4.0 mm). Tune
`insert_hole_diameter_in` for the actual insert and material.

## Before Printing Full Parts

1. Print `psu_coupon.stl` and tune `psu_clearance_in` and the `psu_latch_*`
   dimensions against the physical PSU. HP does not publish the latch geometry.
2. Set `sata_drive_thickness_in` to 0.2756 for a 7 mm SSD or leave the 9.5 mm
   default. Tune the `sata_connector_*_in` pocket for the actual cable head.
3. Set the `usb_hub_*_in` dimensions from the actual USB hub.
4. Verify the four BC-250 screw locations against the physical assembly. They
   follow the geometry represented in `BC250.scad`.
5. Confirm the left-side board connectors align with `io_bezel.stl` before
   committing to the full base print.

## Assembly Notes

1. Install inserts before electronics.
2. Align the floor tongues, then fasten the PSU cradle through the case bottom;
   the top decks bridge and stiffen the base seam.
3. Install the BC-250, SATA and USB trays, connectors, and front-wedge power control.
4. Clamp the P12 between the rear deck halves and `fan_shroud` with airflow downward.
5. Fit the four deck panels, I/O bezel, and fascia.
6. Slide the unplugged PSU through the rear bezel, verify the click, and install
   the keeper bar as positive retention.

Keep the HP PSU closed and its original grounded inlet intact. Do not insert or
remove it while energized. PETG is the minimum practical material; ASA, ABS,
or a flame-rated higher-temperature material is preferable near the PSU.

Run `./render.sh` after changes.
