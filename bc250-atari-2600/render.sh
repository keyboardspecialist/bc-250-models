#!/bin/sh
set -eu

mkdir -p build

openscad -o build/preview.png --imgsize=1400,900 --viewall --autocenter \
    --camera=540,-620,320,220,110,15 --projection=perspective \
    -D 'part="assembly"' model.scad

openscad -o build/model.stl -D 'part="base_left"' model.scad

for part in \
    base_left base_right \
    front_left front_right rear_left rear_right \
    fan_shroud psu_cradle psu_coupon psu_bezel psu_keeper \
    sata_tray sata_shroud usb_tray io_bezel wood_left wood_right
do
    openscad -o "build/${part}.stl" -D "part=\"${part}\"" model.scad
    openscad -o "build/${part}_print.png" --imgsize=1000,700 \
        --viewall --autocenter \
        --camera=330,-360,260,115,80,20 --projection=perspective \
        -D "part=\"${part}\"" model.scad
done
