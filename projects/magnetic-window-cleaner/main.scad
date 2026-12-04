// A two-part, magnetically-coupled window cleaner. The two halves sandwich the
// window pane: each half holds two rectangular block magnets side by side, and
// the magnetic attraction across the glass presses the (sewn-on) cleaning pads
// against the window. The outer part carries the sponge; the inner part carries a
// handle so you can push/pull it around.
//
// Use partname to control which object is being rendered:
//
// _partname_values outer inner spacer_plastic spacer_sponge infill_modifier
//
// Anything else (including the default, "display") renders a picture scene. So
// when you `include` this file from a scratch check, pass -D'partname="none"':
// otherwise the display scene renders alongside your object and muddies the result.
partname = "display";

include <libs/compass.scad>
// $fa is the minimum angle for a fragment. Minimum value is 0.01.
$fa = $preview ? 12 : 4;
// $fs is the minimum size of the fragment. If high, causes
// fewer-than-$fa-would-indicate surfaces. Minimum is 0.01.
$fs = $preview ? 2 : 0.5;

// ============================================================================
// High-level parameters (the ones meant to be tweaked)
// ============================================================================

// The block magnets—**two per half**, lying side by side along X. These are the
// headline parameters, named for the axis each edge runs along: the block's
// 37.5 mm length sits along Y (the pad's long axis) and its 28 mm width across X,
// with `t` through the magnetised axis (square to the glass). Two of them need
// room along X: `magnet_spacing` centre to centre, plus the magnet's own width,
// plus `side_margin` of plastic to the ends of the body—which is what sets the
// pad's size below.
magnet_x = 28;       // 28 mm across the pad's short (X) axis
magnet_y = 37.5;     // 37.5 mm along the pad's long (Y) axis
magnet_t = 10;       // 10 mm thick, the magnetised axis
magnet_spacing = 36; // centre-to-centre between the two magnets of a half
// Spreading along X (rather than Y) also keeps the two halves registered: the
// outer half is turned over about X to face the inner one, and that mirrors Y but
// not X, so pockets sitting on the centre line at ±X land exactly on their
// partners. A Y-spread would have swapped left and right across the pane.

// The rectangular sponge/pad that gets sewn onto the glass-facing face. Two
// block magnets side by side need a 75 mm run of plastic along X, so the pad is
// cut 7.5 x 7 cm from a standard 11 x 7 cm sponge—one piece per half, so a
// cleaner takes two sponges (each yields a 7.5 x 7 pad and a narrow offcut):
sponge_l = 75;       // length (along X) = 7.5 cm, to carry both magnets
sponge_w = 70;       // width (along Y) = 7 cm; the magnets' long edge lies here
pad_t = 6;           // thickness of the cleaning pad, on both faces

// The "doubled through-holes" the needle is run through to tie the pad down.
// Four anchor points, one per corner; each anchor is a pair of holes:
eyelet_hole_r = 1.1;     // radius of each through-hole (a darning needle fits)
eyelet_pair_spacing = 6; // centre-to-centre within a pair (the "stitch" width)
eyelet_margin_x = 7;     // how far the anchors sit in from the sponge, along X
eyelet_margin_y = 7;     // ...and along Y
hole_chamfer = 1.2;      // deburr (bevel) at each through-hole mouth, so a cord
                         // or thread does not cut on a sharp rim

// How much plastic to leave between the magnet and the glass face. Thinner is
// magnetically stronger (closer to the pane); this is kept to a single millimetre
// (still enough to encase the magnet on that side):
magnet_cover_glass = 1.0;
// The thin lid printed over the magnets to trap them. They are
// **encapsulated by pausing the print**: print up to the layer `magnet_pause_z`
// (the top of the magnet pockets), drop **both** magnets in—with the pole that
// attracts the *other* half's magnets facing up, since the lid locks the polarity
// in—then resume to print this lid over them:
magnet_encapsulation = 1.6;
// Uniform gap left around each magnet so it drops into its pocket and seats
// (each magnet is trapped by the printed lid, not press-fit):
magnet_clearance = 0.4;
// Side wall between a magnet and the edge of the body:
side_margin = 4;
// Least plastic between the two magnet pockets of a half. They are close enough
// that this rib is what keeps them from being one long void:
magnet_rib = 4;

// The handle on the inner part is a raised grip that stands over the magnet
// pockets and, importantly, lands on the solid rim fore and aft of them (the
// pockets occupy the middle band of the body). A finger hole runs through it
// (axis along Y) so you can hook a couple of fingers and work the part across the
// glass. Its mouths carry a rounded lip, and the top rim is chamfered, so nothing
// bites into a finger.
handle_len = 44;            // length along X
handle_w = 52;              // width along Y: wide enough to overlap the solid rim
                            // beyond the pocket band at |y| = pocket_y / 2. The
                            // grip is blocky as a result, but that width is what
                            // keeps its base off the pocket lids alone.
handle_h = 26;              // height above the back face
handle_finger_r = 9.6;      // radius of the finger-hook hole (through the grip)
handle_finger_fillet = 2;   // rounding at each finger-hole mouth
handle_rounding = 5;        // fillet/rounding of the grip edges (in plan)
handle_top_chamfer = 2.5;   // chamfer on the grip's top perimeter edge

// The plastic sits this far inside the sponge edge, so the soft pad (not the
// rigid plastic) is the outermost thing against the glass:
sponge_overhang = 1;

// The plan corner radius of the body (both halves):
body_corner = 3;

// Pole eye on the outer part, so it can be manoeuvred into place on a pole (like
// a window-cleaner's extension). There is no separate boss, bracket or rail: the
// body **itself is simply extended toward +Y**—its outline carried further out
// at that one end—and the pole hole is a pure **subtraction** from it, drilled
// **along X** so it is parallel to the window plane and the cleaner hangs below
// the pole, staying in view and on the glass when you lift.
// The extension has to be taller than the plate: a Ø16.8 bore needs ~22 mm of
// plastic across it and the plate is only `plate_t` (13 mm) thick, so a
// plate-thick tongue could not be punched through along any in-plane axis. So the
// extension is the two layers the body already has, each continued outward the
// same way—the plate bed, and the tether deck laid over it. That is also why the
// extension stands only on the +Y side: it is the one direction here that is free
// of both the magnet cavity and the tether's route across the middle.
rod_d = 16;             // pole/rod diameter (the headline parameter here)
rod_clear = 0.4;        // clearance so the pole slides through the hole
rod_wall = 2.5;         // plastic all round the bore
rod_floor = 2.5;        // least plastic between the bore and the faces beside it
rod_embed = 4;          // the extension's inner end buried this far in the body
rod_hole_relief = 1.5;  // deburr (countersink) at each pole-hole mouth
rod_bore_apex = 1.3;    // the bore's triangular apex (see rod_bore): the side of
                        // the rotated square that pokes it out of the circle

// Safety tether on the outer part: a flat-topped **deck** covering the whole
// back face, carrying TWO parallel through-bores drilled through it along X,
// spaced so the rope passes through one, wraps the bridge of plastic between
// them on the far side, and returns through the other (a cow hitch). That is
// captivated and strong, needs no raised tab, and adds little height. The bores
// lie in the deck above the plate (hence above the cavity lid, which ends at
// `magnet_pause_z`), so they never touch the magnet; the deck doubles as extra
// solid backing over the encapsulated cavity.
tether_rope_d = 6;         // safety-rope diameter
tether_hole_clearance = 1;  // radial clearance so the rope slides through
tether_hole_spacing = 20;  // centre-to-centre between the two bores (along Y);
                           // the rope wraps the (spacing - bore dia) bridge
tether_hole_wall = 1.5;    // plastic above/below each bore within the deck
tether_edge_inset = 4;     // deck top chamfer inset
tether_hole_relief = 1.5;  // radial relief (countersink) at each bore mouth
// Derived: bore radius and deck height (thick enough to house the bores):
tether_hole_r = tether_rope_d / 2 + tether_hole_clearance;
tether_h = 2 * tether_hole_r + 2 * tether_hole_wall;

// Rod-socket geometry: hole radius (the placement is derived below, after
// body_L / plate_t / pocket_y are known).
rod_bore_r = rod_d / 2 + rod_clear;

// Support/infill modifier (a non-printed STL for OrcaSlicer's modifier object,
// used to force 100% infill where the part needs solid plastic):
modifier_magnet_margin = 3; // solid collar this far beyond each magnet pocket
modifier_handle = true;     // also solidify the handle base region
modifier_tether = true;     // also solidify the tether loop (outer part)

// The glass pane the two parts are modelled around (for the display picture):
pane_t = 6;

// Storage spacers. With strong magnets the halves will slam together if
// clamped unguarded, so they are stored magnets-engaged but held apart by a
// wedged-in distance piece. The spacer keeps the two plastic glass-faces
// `spacer_gap` apart; conical pegs (`r1` at the base, `r2` at the tip) wedge
// into matching conical receiving holes in each half, so the piece self-locates
// and stays put. `spacer_plastic` is used when storing the bare halves face to
// face; `spacer_sponge` is used when a sponge is left mounted on each face (the
// pegs carry a shaft to pass through the pad and the body is correspondingly
// shorter, so the plastic faces are still `spacer_gap` apart):
spacer_gap       = 15;   // plastic-face-to-plastic-face storage separation
spacer_peg_r1    = 2.5;  // conical peg base radius
spacer_peg_r2    = 1.0;  // conical peg tip radius
spacer_peg_in    = 4;    // how deep each peg wedges into the plastic
spacer_clear     = 0.2;  // clearance in the receiving seat (wedge friction fit)
spacer_peg_x     = 21.5; // peg pattern: in the solid rim fore/aft of the pockets
spacer_peg_y     = 25;   // (the pocket band ends at pocket_y / 2 = 19.15)

// ============================================================================
// Derived parameters
// ============================================================================

// Total plate thickness of either half: the glass-side floor, the magnet cavity,
// and the thin encapsulation lid printed over it. Note that this is what the
// pad-stitch needle has to reach through, so it stays as thin as a 10 mm block
// magnet allows:
magnet_cavity_h = magnet_t + magnet_clearance;
plate_t = magnet_cover_glass + magnet_cavity_h + magnet_encapsulation;

// The layer height at which to PAUSE the print: the top of the magnet cavity,
// where you drop the magnet in and then resume to print the lid:
magnet_pause_z = magnet_cover_glass + magnet_cavity_h;

// Tether bore height (mid-deck, clear above the magnet cavity). Needs plate_t,
// so it must be derived AFTER plate_t is assigned above:
tether_hole_z = plate_t + tether_h / 2;

// Finger-hole centre height within the raised handle:
finger_z = plate_t + handle_h / 2;

// Body footprint: the plastic sits `sponge_overhang` inside the sponge on both
// axes, so the soft pad is the outermost thing against the glass. The magnet
// must then fit inside this inset footprint, with `side_margin` of plastic left
// to its sides (asserted below):
body_L = sponge_l - 2 * sponge_overhang;
body_W = sponge_w - 2 * sponge_overhang;

// Side lengths of the fully-enclosed magnet cavities (two per half, side by side
// along X: voids trapped between the glass-side floor below and the encapsulation
// lid above). Every magnet dimension grows by the drop-in clearance on all sides.
// The pockets are plain rectangles, not rounded ones: a block magnet locates
// against flat faces, and square void corners still accept a magnet whose own
// corners are lightly chamfered:
pocket_x = magnet_x + 2 * magnet_clearance;
pocket_y = magnet_y + 2 * magnet_clearance;

// The two magnet-centre positions along X (both halves share them):
function magnet_positions() = [
  [ magnet_spacing / 2, 0], [-magnet_spacing / 2, 0],
];

// The corner positions of the 4 anchors (inset from the sponge footprint so the
// stitch actually clamps the pad):
anchor_x = sponge_l / 2 - eyelet_margin_x;
anchor_y = sponge_w / 2 - eyelet_margin_y;

// Tether bores run along X at this height (mid-deck), at y = +/- spacing/2.
tether_hole_y = tether_hole_spacing / 2;

// How far the body is extended toward +Y on the outer part, to carry the pole
// bore (needs body_W / plate_t / pocket_y / tether_h). The extension is the body's
// own outline with its +Y side carried out to `rod_y1`: `rod_embed` of it is
// buried in material that is already there (and it must never reach the magnet
// cavity, which would then be filled in), and its outer end leaves `rod_wall` of
// plastic past the bore. Its top is the tether deck's top, because the deck is
// laid over the extended bed exactly as it is everywhere else. The bore runs along
// X, midway up that height—parallel to the window.
rod_y0 = body_W / 2 - rod_embed;                          // inner end, buried
rod_y1 = rod_y0 + 2 * (rod_bore_r + rod_wall);           // outer end
rod_hole_y = (rod_y0 + rod_y1) / 2;                       // bore centre
rod_top = plate_t + tether_h;                             // = the deck's top
rod_axis_z = rod_top / 2;                                 // bore centre height

// The four storage-peg positions (shared by the receiving holes and both
// spacers); and the two spacer body lengths along the clamp axis:
function spacer_peg_positions() = [
  [ spacer_peg_x,  spacer_peg_y], [ spacer_peg_x, -spacer_peg_y],
  [-spacer_peg_x,  spacer_peg_y], [-spacer_peg_x, -spacer_peg_y],
];
spacer_plastic_len = spacer_gap;                 // bare halves, body bears on plastic
spacer_sponge_len  = spacer_gap - 2 * pad_t;     // body sits between the pads

// The plastic is inset from the sponge, so assert instead that the magnets and
// the eyelet anchors still fit inside the plastic footprint:
assert(magnet_encapsulation > 0);
assert(min([for (m = magnet_positions())
            body_L / 2 - (abs(m[0]) + pocket_x / 2)]) >= side_margin,
       "a magnet leaves too little plastic at the ends of the body: grow sponge_l or reduce magnet_spacing");
assert(pocket_y / 2 + side_margin <= body_W / 2,
       "a magnet leaves too little plastic along the sides of the body: grow sponge_w");
// The two pockets of a half must stay two pockets: a rib of real plastic between
// them, otherwise they merge into one long void the magnets could shift about in.
assert(magnet_spacing - pocket_x >= magnet_rib,
       "the two pockets of a half would merge: grow magnet_spacing or magnet_rib");
assert(anchor_x + eyelet_pair_spacing / 2 + eyelet_hole_r <= body_L / 2);
// The pad-stitch eyelets are through-holes, so no hole may reach into either
// magnet pocket—that would open the encapsulation into the pad. Check the true
// rectangle-to-circle clearance at every hole of every anchor:
assert(min([
  for (a = anchor_positions(), s = [-1, 1])
    gap_to_magnet([a[0] + s * eyelet_pair_spacing / 2, a[1]])
]) > eyelet_hole_r + 0.5,
   "a pad-stitch eyelet would breach a magnet pocket");
// The handle stands over the (encapsulated) magnet pockets. That is sound only
// because the solid infill collars make the lid over each pocket solid plastic
// AND the handle's base overlaps the solid rim fore and aft of the pocket band—
// it must never rest on the unsupported lid alone:
assert(modifier_magnet_margin > 0 &&
       handle_w / 2 > pocket_y / 2 + modifier_magnet_margin,
       "handle base not backed by solid plastic: widen the handle along Y or raise modifier_magnet_margin");

// Storage pegs: each must land on solid plastic, clear of both magnet pockets,
// fit inside the body footprint, and stay a blind hole (never break through the
// back face of the plate):
assert(spacer_peg_in < plate_t, "peg seat would break through the plate back");
assert(spacer_sponge_len > 0, "spacers shorter than the pads: reduce spacer_gap");
assert(min([for (p = spacer_peg_positions()) gap_to_magnet(p)])
       > spacer_peg_r1 + 0.5,
   "storage pegs would break into a magnet pocket: move the peg pattern");
// The peg seats and the pad-stitch eyelets are both holes in the same plate, so
// they must not merge into one another:
assert(min([for (p = spacer_peg_positions(), a = anchor_positions(), s = [-1, 1])
            norm(p - [a[0] + s * eyelet_pair_spacing / 2, a[1]])])
       > spacer_peg_r1 + eyelet_hole_r + 1,
   "a storage peg seat would break into a pad-stitch eyelet: move the peg pattern");
assert(max([for (p = spacer_peg_positions()) abs(p[0])]) + spacer_peg_r1 < body_L / 2
    && max([for (p = spacer_peg_positions()) abs(p[1])]) + spacer_peg_r1 < body_W / 2,
   "storage pegs stick out past the body footprint");

// The pole bore is drilled through the body's own extension, so that extension
// must be real: buried in material that is already there, and never reaching the
// magnet cavity (which would then be filled in). The bore must then stay clear of
// the cavity, the pad-stitch eyelets and the tether bores, and have real plastic
// above and below it rather than a paper-thin bridge.
assert(rod_embed > 0, "the body is not extended at all: grow rod_embed");
assert(rod_y0 > pocket_y / 2,
       "the pole extension would fill the magnet cavity: reduce rod_embed");
assert(rod_hole_y - rod_bore_r - rod_wall > pocket_y / 2,
       "the pole bore would clip the magnet cavity: grow the extension outward");
assert(rod_hole_y - rod_bore_r > anchor_y + eyelet_hole_r,
       "the pole bore would breach the pad-stitch eyelets: grow it outward");
assert(rod_hole_y - rod_bore_r > tether_hole_y + tether_hole_r,
       "the pole bore would cross the tether route: grow it outward");
assert(rod_top - (rod_axis_z + rod_bore_r) >= rod_wall,
       "too little plastic over the pole bore: the tether deck is too thin");
assert(rod_axis_z - rod_bore_r >= rod_floor,
       "too little plastic under the pole bore: the plate is too thin");

// ============================================================================
// Shared building blocks
// ============================================================================


// The four doubled-through-hole anchor points (one per corner of the pad):
function anchor_positions() = [
  [ anchor_x,  anchor_y], [ anchor_x, -anchor_y],
  [-anchor_x,  anchor_y], [-anchor_x, -anchor_y],
];

// The body shared by both halves: a solid rounded plate with two fully-enclosed
// magnet pockets (voids trapped between the glass-side floor and the
// encapsulation lid), the four doubled eyelet through-holes, and the four
// conical storage-peg seats on the glass-facing face.
// With `with_rod = true` (the outer part only) its outline is carried further out
// toward +Y to carry the pole bore—the same body, simply longer at that end.
module plate_body(with_rod = false)
{
  difference()
  {
    linear_extrude(height = plate_t) body_plan(with_rod);

    magnet_cavity();      // the enclosed voids both magnets are dropped into
    eyelet_holes(plate_t);
    receiving_holes();
  }
}

// The body's plan outline: a rounded rectangle whose +Y side is carried out to
// `rod_y1` when the part carries the pole bore. `inset` shrinks it uniformly on
// all four sides (the tether deck uses that for its chamfered top).
module body_plan(with_rod = false, inset = 0)
{
  y0 = -body_W / 2 + inset;
  y1 = (with_rod ? rod_y1 : body_W / 2) - inset;
  translate([0, (y0 + y1) / 2])
    rounded_rect(body_L - 2 * inset, y1 - y0, body_corner);
}

// Axis-aligned box between two opposite corners.
module box_between(x0, x1, y0, y1, z0, z1)
{
  translate([x0, y0, z0])
    cube([x1 - x0, y1 - y0, z1 - z0]);
}

// The two enclosed magnet cavities: plain rectangular voids, side by side along
// X, each centred on its magnet and rising from the top of the glass-side floor
// by the magnet height. The plastic above (the encapsulation lid) stays solid, so
// each magnet is fully encased; you drop both in at the pause layer.
module magnet_cavity()
{
  for (m = magnet_positions())
    translate([m[0], 0, 0])
      box_between(-pocket_x / 2, pocket_x / 2,
                  -pocket_y / 2, pocket_y / 2,
                  magnet_cover_glass, magnet_pause_z);
}

// Clearance from a point to one pocket rectangle in plan: 0 inside it, otherwise
// the true gap.
function gap_to_pocket(p, cx) =
  let(dx = abs(p[0] - cx) - pocket_x / 2, dy = abs(p[1]) - pocket_y / 2)
  sqrt(pow(max(dx, 0), 2) + pow(max(dy, 0), 2));

// ...and to the nearer of the two pockets. Used to keep through-holes and peg
// seats out of both of them.
function gap_to_magnet(p) =
  min(gap_to_pocket(p, magnet_spacing / 2), gap_to_pocket(p, -magnet_spacing / 2));

// The four conical peg seats on the glass-facing face (z=0), one per storage
// peg. Each is a blind cone—wide (r1) at the mouth, narrow (r2) at the bottom
//—matching the peg with `spacer_clear` so the spacer wedges in under the
// magnets' own pull.
module receiving_holes()
{
  for (p = spacer_peg_positions())
    translate([p[0], p[1], -0.01])
      cylinder(h = spacer_peg_in + 0.01,
               r1 = spacer_peg_r1 + spacer_clear,
               r2 = spacer_peg_r2 + spacer_clear, $fn = 32);
}

// The doubled pad-stitch eyelets. Each anchor is a pair of through-holes; each
// mouth is deburred. `top_z` is the top surface the holes pass through (the
// plate back, or the deck top on the outer part).
module eyelet_holes(top_z)
{
  for (a = anchor_positions(), s = [-1, 1])
  {
    x = a[0] + s * eyelet_pair_spacing / 2;
    translate([x, a[1], -0.01])
      cylinder(r = eyelet_hole_r, h = top_z + 0.02, $fn = 24);
    translate([x, a[1], 0])                        // glass-side mouth
      cylinder(h = hole_chamfer + 0.01, r1 = eyelet_hole_r + hole_chamfer,
               r2 = eyelet_hole_r, $fn = 24);
    translate([x, a[1], top_z - hole_chamfer])     // back-side mouth
      cylinder(h = hole_chamfer + 0.01, r1 = eyelet_hole_r,
               r2 = eyelet_hole_r + hole_chamfer, $fn = 24);
  }
}

// Rounded rectangle in the XY plane, centred on the origin:
module rounded_rect(l, w, r)
{
  hull()
    for (x = [-1, 1], y = [-1, 1])
      translate([x * (l / 2 - r), y * (w / 2 - r)])
        circle(r = r, $fn = 24);
}

// Extruded rounded rectangle, centred in XY, from z=0 to z=h:
module rounded_box(dim, h, r)
{
  linear_extrude(height = h)
    rounded_rect(dim[0], dim[1], r);
}

// A sewn-on cleaning pad/sponge (display/preview only; not printed).
module pad(thickness, col)
{
  color(col)
    rounded_box([sponge_l, sponge_w], thickness, 4);
}

// ============================================================================
// The two printable parts
// ============================================================================

// The outer part: the plate—extended toward +Y to carry the pole bore—plus a
// safety-tether deck on its back face. Its flat bottom (glass-facing) face is
// where the sponge is sewn on. Prints face-down.
module outer()
{
  difference()
  {
    union()
    {
      plate_body(true);
      tether_loop();      // the deck with its two cow-hitch bores
    }
    // The tether deck blankets the back face; re-open the pad-stitch eyelets
    // through it, deburring their mouths on the flat deck top.
    eyelet_holes(plate_t + tether_h);
    // The pole hole, straight through the body's extension along X.
    rod_bore();
  }
}

// The pole hole: straight through the body's extension along X—parallel to the
// window plane, so the cleaner hangs below the pole. Deburred at both mouths, and
// given a small triangular apex: this bore prints lying on its side, and the apex
// stops the layer seam from pulling the circle out of round.
module rod_bore()
{
  translate([0, rod_hole_y, rod_axis_z])
    rotate([0, 90, 0])
      cylinder(h = body_L + 2, r = rod_bore_r, center = true, $fn = 60);
  translate([0, rod_hole_y, rod_axis_z + rod_bore_r - rod_bore_apex / 4])
    rotate([45, 0, 0])
      cube([body_L + 2, rod_bore_apex, rod_bore_apex], center = true);
  for (s = [-1, 1])
    translate([s * (body_L / 2 - rod_hole_relief), rod_hole_y, rod_axis_z])
      rotate([0, 90 * s, 0])
        cylinder(h = rod_hole_relief + 0.01, r1 = rod_bore_r,
                 r2 = rod_bore_r + rod_hole_relief, $fn = 60);
}

// The tether deck: a flat-topped slab covering the whole back face—including
// the body's pole extension, which is why the deck alone gives that extension its
// height—chamfered at its top edges (so nothing cantilevers).
module tether_deck()
{
  hull()
  {
    translate([0, 0, plate_t])
      linear_extrude(height = 0.01) body_plan(true);
    translate([0, 0, plate_t + tether_h])
      linear_extrude(height = 0.01) body_plan(true, tether_edge_inset);
  }
}

// The tether: the deck with two parallel through-bores along X, relieved at each
// mouth; the rope cow-hitches around the bridge between them.
module tether_loop()
{
  difference()
  {
    tether_deck();
    for (y = [-tether_hole_y, tether_hole_y])
    {
      // Through-bore along X, running to the full base width so it breaks out
      // cleanly through the chamfered side walls.
      translate([0, y, tether_hole_z])
        rotate([0, 90, 0])
          cylinder(r = tether_hole_r, h = body_L + 2, center = true, $fn = 40);
      // Relief countersinks at both mouths: a cone that spans the chamfered
      // wall (from solid plastic out to the base-width face), wide at the outer
      // face and narrowing inward, so the rope runs onto a bevel at the wall.
      for (s = [-1, 1])
        translate([s * (body_L / 2 - tether_edge_inset - tether_hole_relief),
                   y, tether_hole_z])
          rotate([0, 90 * s, 0])
            cylinder(h = tether_edge_inset + tether_hole_relief, r1 = tether_hole_r,
                     r2 = tether_hole_r + tether_hole_relief, $fn = 40);
    }
  }
}

// The inner part: the same plate, plus a raised handle (standing over the magnet
// pockets) with a finger hole on its back (room-facing) side. Prints face-down
// like the outer part.
module inner()
{
  difference()
  {
    union()
    {
      plate_body();
      handle();
      // A rounded lip (half-round bead) bulging out around each finger-hole
      // mouth, so the finger rests on a smooth hem rather than a sharp rim.
      finger_lip();
    }
    // Finger-hook hole through the handle (axis along Y) so you can hook a
    // couple of fingers and control the inner part through the glass. Drilled
    // after the lip so the lip stays a pure OUTER bulge (the bore re-clears any
    // lip material that poked into the bore).
    translate([0, 0, finger_z])
      rotate([90, 0, 0])
        cylinder(r = handle_finger_r, h = handle_w + 2, center = true, $fn = 48);
  }
}

// Rounded lips bulging out around the two Y-facing finger-hole mouths: a torus
// centred on the hole rim (axis along Y). Added in the union so it protrudes;
// the finger hole then re-clears its inner half, leaving a rounded outer hem.
module finger_lip()
{
  for (s = [-1, 1])
    translate([0, s * handle_w / 2, finger_z])
      rotate([90, 0, 0])
        rotate_extrude($fn = 48)
          translate([handle_finger_r, 0, 0])
            circle(r = handle_finger_fillet, $fn = 24);
}

// The handle: a raised rounded grip standing over the magnet pockets and landing
// on the solid rim fore and aft of them, growing from the back face (z=plate_t),
// with a chamfered top rim. The finger hole is bored through it along Y by inner().
module handle()
{
  // Body of the grip, rooted on the back face:
  translate([0, 0, plate_t])
    rounded_box([handle_len, handle_w], handle_h - handle_top_chamfer, handle_rounding);
  // Chamfered top edge (no sharp rim):
  hull()
  {
    translate([0, 0, plate_t + handle_h - handle_top_chamfer])
      rounded_box([handle_len, handle_w], 0.01, handle_rounding);
    translate([0, 0, plate_t + handle_h])
      rounded_box([handle_len - 2 * handle_top_chamfer,
                   handle_w - 2 * handle_top_chamfer], 0.01, handle_rounding);
  }
}

// A non-printed helper STL: the union of the regions that must be solid (100%
// infill). Load it in OrcaSlicer as a modifier object over either part (both
// share this print-local origin: plate from z=0 up, handle up), tick "modify
// object", and set that modifier's infill to 100%.
module infill_modifier()
{
  union()
  {
    // Solid collar around (and over) each magnet pocket: beds each magnet in
    // solid plastic, backs the encapsulation lid, and gives the handle base solid
    // landing where it crosses the pockets. Square, to match the pockets.
    for (m = magnet_positions())
      translate([m[0], 0, 0])
        box_between(-pocket_x / 2 - modifier_magnet_margin,
                     pocket_x / 2 + modifier_magnet_margin,
                    -pocket_y / 2 - modifier_magnet_margin,
                     pocket_y / 2 + modifier_magnet_margin,
                     0, plate_t);

    // The handle base region (overlaps only the inner part):
    if (modifier_handle)
      union()
      {
        rounded_box([body_L - 2 * side_margin, handle_w], plate_t, body_corner);
        handle();
      }

    // The pole bore's solid bed (overlaps only the outer part), so a pole load
    // never shears out through sparse infill under the bore.
    translate([0, rod_hole_y, rod_axis_z - rod_bore_r - modifier_magnet_margin])
      rounded_box([body_L, 2 * (rod_bore_r + modifier_magnet_margin)],
                  2 * (rod_bore_r + modifier_magnet_margin), body_corner);

    // Solid block around the tether bores (overlaps only the outer part) so a
    // catch load never tears through sparse infill. The deck around them stays
    // normal.
    if (modifier_tether)
      for (y = [-tether_hole_y, tether_hole_y])
        translate([0, y, tether_hole_z])
          rotate([0, 90, 0])
            cylinder(r = tether_hole_r + modifier_magnet_margin, h = body_L, $fn = 40);
  }
}

// ============================================================================
// Scenes (for the display picture)
// ============================================================================

// Running on the glass: the halves sandwich the pane, pads against the glass.
module running_on_glass()
{
  %cube([body_L + 40, body_W + 40, pane_t], center = true);

  // Outer part below the glass: flipped about X (a rotation, so it keeps the
  // same handedness) to face the inner part; its pad meets the lower surface.
  translate([0, 0, -pane_t / 2 - pad_t])
    rotate([180, 0, 0])
      union()
      {
        outer();
        mirror([0, 0, 1]) pad(pad_t, "yellow");
      }

  // Inner part above the glass, growing up into the room, its pad meeting the
  // upper surface of the pane.
  translate([0, 0, pane_t / 2 + pad_t])
    union()
    {
      inner();
      mirror([0, 0, 1]) pad(pad_t, "teal");
    }
}

// Parked: the halves clamped magnets-to-magnets but held `spacer_gap` apart by
// the bare spacer wedged between them (no glass, no pads). This is how it sits
// on a shelf—magnets engaged, yet a safe distance apart.
module parked()
{
  // Lower half (outer), glass-face up:
  translate([0, 0, -spacer_gap / 2])
    rotate([180, 0, 0])
      outer();

  // Upper half (inner), glass-face down, handle up into the room:
  translate([0, 0, spacer_gap / 2])
    inner();

  // The spacer wedged between, its pegs into both halves' seats:
  color("orange")
    translate([0, 0, -spacer_gap / 2])
      spacer_plastic();
}

// ============================================================================
// Storage spacers (printed separately)
//
// Both are modelled with the clamp axis along Z: the body runs z=0..len and the
// conical pegs point out of both ends into the two halves' receiving seats. For
// printing, lay them on their side so no peg overhangs.
// ============================================================================

// A single conical peg pointing up (+Z) from z=0: base r1 at the base, tip r2
// at height h.
module peg_up(h)
{
  cylinder(h = h, r1 = spacer_peg_r1, r2 = spacer_peg_r2, $fn = 32);
}

// The bare-halves spacer: a `spacer_plastic_len` body whose faces bear directly
// on the two plastic glass-faces, with a wedge peg on each end.
module spacer_plastic()
{
  union()
  {
    translate([0, 0, 0])
      rounded_box([2 * spacer_peg_x + 6, 2 * spacer_peg_y + 6],
                  spacer_plastic_len, 3);
    for (p = spacer_peg_positions())
    {
      translate([p[0], p[1], spacer_plastic_len]) peg_up(spacer_peg_in);
      translate([p[0], p[1], -spacer_peg_in])
        cylinder(h = spacer_peg_in, r1 = spacer_peg_r2, r2 = spacer_peg_r1, $fn = 32);
    }
  }
}

// The with-sponge spacer: a shorter body (it bears on the pads' inner faces),
// each peg gaining a straight shaft to pass through the pad before its wedge
// engages the plastic at the same depth as the bare spacer.
module spacer_sponge()
{
  union()
  {
    translate([0, 0, 0])
      rounded_box([2 * spacer_peg_x + 6, 2 * spacer_peg_y + 6],
                  spacer_sponge_len, 3);
    for (p = spacer_peg_positions())
    {
      translate([p[0], p[1], spacer_sponge_len])
      {
        cylinder(h = pad_t, r = spacer_peg_r1, $fn = 32);
        translate([0, 0, pad_t]) peg_up(spacer_peg_in);
      }
      translate([p[0], p[1], -pad_t])
      {
        cylinder(h = pad_t, r = spacer_peg_r1, $fn = 32);
        translate([0, 0, -spacer_peg_in])
          cylinder(h = spacer_peg_in, r1 = spacer_peg_r2, r2 = spacer_peg_r1, $fn = 32);
      }
    }
  }
}

// ============================================================================
// Rendering
// ============================================================================

// Conventions:
// * When an object is rendered using partname, position/rotate it according to
//   printing suggestion, here. (The module itself will be positioned/rotated
//   like it will be, in the put-together "display" situation.)
// * The special value "display" for partname is the product picture for all
//   parts put together.
if ("display" == partname)
{
  // Two scenes side by side: running on the glass (left) and parked with a
  // spacer wedged in (right).
  translate([-(body_L / 2 + 45), 0, 0])
    running_on_glass();
  translate([body_L / 2 + 45, 0, 0])
    parked();
}
else if ("running" == partname) running_on_glass();
else if ("parked" == partname) parked();
else if ("outer" == partname)
{
  // Print flat, glass-facing face down on the bed (the magnet cavity opens up;
  // pause at magnet_pause_z to drop the magnet in):
  outer();
}
else if ("inner" == partname)
{
  // Print flat, glass-facing face down on the bed (cavity + handle up):
  inner();
}
else if ("spacer_plastic" == partname)
{
  // Print lying on its side so neither set of pegs overhangs:
  rotate([90, 0, 0])
    spacer_plastic();
}
else if ("spacer_sponge" == partname)
{
  rotate([90, 0, 0])
    spacer_sponge();
}
else if ("infill_modifier" == partname)
{
  // Not printed: a region volume to overlay in the slicer as a modifier object.
  infill_modifier();
}
