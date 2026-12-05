# Oboe Reed Clamp

[简体中文](README_CN.md)

A one-piece closed-ring clamp for reducing an oboe reed's tip opening. The curved jaws join at both ends around a rounded through-slot. Slip the ring over the tip of a soaked reed so the jaws press on the outside faces of the blades.

![Closed-ring reed clamp CAD render](assets/reed-clamp-preview.png)

## Trial sizes

The [fit-test STL](3D_files/reed-clamp-fit-test.stl) contains 25 clamps with a fixed 3 mm body width and 1.4 mm wall. The `L` columns give the overall length (8.4, 9.4, 10.4, 11.4 and 12.4 mm). The `G` rows give the relaxed centre gap (1.4, 1.8, 2.2, 2.6 and 3.0 mm). Each clamp lifts off separately. Record its `L` and `G` as you remove it. The default `L10.4` / `G2.2` has a 7.6 × 2.2 mm opening measured across the centre.

Use the [single closed-ring STL](3D_files/reed-clamp-closed.stl) for an individual print. Edit the [fit-test OpenSCAD source](fit-tests/reed-clamp-fit-test.scad) to change the range of sizes.

Align the reed blades with the long axis of the slot and slide the clamp over the tip of a soaked test reed. Try a longer clamp or a larger gap if you feel firm resistance. Move the clamp a little toward the binding to change the contact position. Slide it back off the tip to remove it.

The resulting tip opening depends on the reed's shape, moisture and clamping position. The STL geometry and dimensions have been checked. Clamping force and recovery still need physical testing.

## Customize

Open [reed-clamp.scad](reed-clamp.scad) and select a preset in the Customizer or change the dimensions directly. The model uses native OpenSCAD and millimetres.

- `MajorAxisLength` (10.4) sets the overall length. The clear length on the centreline is `MajorAxisLength − 2 × SpringThickness`.
- `BodyWidth` (3) sets the width along the reed.
- `SpringThickness` (1.4) sets the wall thickness at the centre of the jaws and at both ends and affects clamping stiffness.
- `JawGap` (2.2) sets the short-axis gap at the centre of the jaws.

## Print

The STLs are oriented flat on the bed. For an initial fit trial, use PETG, a 0.4 mm nozzle, 0.16–0.20 mm layers, and 100% scale without supports. Check the jaws for burrs before fitting the reed.

Functional reference [Oboe Shop Reed Clamp](https://www.oboe-shop.de/en/reed-clamp-oboe.html).
