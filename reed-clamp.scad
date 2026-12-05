/* [Dimensions] */
// Overall length between the closed ends (mm)
MajorAxisLength = 10.4; // [8:0.1:14]

// Width along the reed (mm)
BodyWidth = 3; // [3:0.1:7]

// Wall thickness at the centre of the jaws and at both ends (mm)
SpringThickness = 1.4; // [1:0.05:2]

// Clear gap at the centre of the jaws (mm)
JawGap = 2.2; // [0.8:0.1:3]

/* [Hidden] */
module reed_clamp(length, width, wall, gap) {
    $fn = 120;
    half_height = gap / 2 + wall;
    reach = length / 2;
    slot_length = length - 2 * wall;

    assert(width > 0 && gap > 0 && wall > 0,
           "Width, jaw gap and wall thickness must be positive.");
    assert(slot_length > 0, "Increase the length or reduce the wall thickness.");

    // Match the curved reed faces and round the transitions into the end walls.
    module bowed_profile(span, horizontal_radius, vertical_radius, round_radius) {
        offset(r=round_radius) offset(delta=-round_radius)
            intersection() {
                translate([reach, 0]) scale([horizontal_radius, vertical_radius]) circle(r=1);
                translate([reach - span / 2, -half_height - 1])
                    square([span, 2 * half_height + 2]);
            }
    }

    linear_extrude(width)
        difference() {
            bowed_profile(length, 1.72 * reach, half_height, 0.62 * wall);
            bowed_profile(slot_length, 0.68 * slot_length, gap / 2,
                          min(0.45 * wall, 0.30 * gap, slot_length / 4));
        }
}

reed_clamp(MajorAxisLength, BodyWidth, SpringThickness, JawGap);
