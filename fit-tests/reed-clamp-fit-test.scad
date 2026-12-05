use <../reed-clamp.scad>

// Adding the second end wall preserves the previous clear-span sweep.
lengths = [8.4, 9.4, 10.4, 11.4, 12.4];
gaps = [1.4, 1.8, 2.2, 2.6, 3.0];
width = 3;
wall = 1.4;

column_pitch = max(lengths) + 3;
row_pitch = max(gaps) + 2 * wall + 2.6;
grid_left = -column_pitch / 2;
grid_bottom = -row_pitch / 2;
rail_width = 9;
rail_depth = 6;
rail_height = 0.8;
overlap = 0.02;

module label(value, x, y) {
    translate([x, y, rail_height - overlap])
        linear_extrude(0.6 + overlap)
            text(value, size=2.8, font="Liberation Sans:style=Bold",
                 halign="center", valign="center");
}

for (row = [0 : len(gaps) - 1], col = [0 : len(lengths) - 1])
    translate([col * column_pitch - lengths[col] / 2, row * row_pitch, 0])
        reed_clamp(lengths[col], width, wall, gaps[row]);

// The legend is one separate piece. Each clamp sits directly on the bed.
union() {
    translate([grid_left - rail_width, grid_bottom - rail_depth, 0])
        cube([rail_width + len(lengths) * column_pitch, rail_depth, rail_height]);
    translate([grid_left - rail_width, grid_bottom - overlap, 0])
        cube([rail_width, len(gaps) * row_pitch + overlap, rail_height]);

    for (col = [0 : len(lengths) - 1])
        label(str("L", lengths[col]), col * column_pitch, grid_bottom - rail_depth / 2);
    for (row = [0 : len(gaps) - 1])
        label(str("G", gaps[row]), grid_left - rail_width / 2, row * row_pitch);
}
