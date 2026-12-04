# Magnetic window cleaner

A two-part, magnetically-coupled window cleaner. The two halves sandwich the
window pane; **two `37.5 × 28 × 10 mm` block magnets** in each half, lying side by
side, attract across the glass and press the sewn-on cleaning pads against the
window. The pad is a 75 × 70 mm rectangle (a 7.5 × 7 cm piece cut from an 11 × 7 cm
cleaning sponge—one piece per half, so a cleaner takes two sponges), the same on
both faces (`pad_t`).

![Assembled display](render/display.png "Assembled display")

## How it works

- **`outer`**—the part on the *outside* of the window. A plate carries a
  rectangular sponge on its glass-facing face. The plastic body sits 1 mm inside
  the sponge edge on every side (`sponge_overhang`), so the soft pad—not the
  rigid plastic—is the outermost thing against the glass. The sponge is held by
  four *doubled through-holes* (one pair per corner): run a needle and thread down
  one hole and back up the other to clamp it, tied independently at each corner.
  The plate is about 13 mm thick (a 10 mm magnet plus its encapsulation), so use a
  long needle or an upholstery/lacing fid for the stitch.
  The exterior (back) face is a low deck carrying **two parallel through-bores**
  (axis perpendicular to the window, spaced `tether_hole_spacing` apart). Pass a
  rope through one, wrap it around the bridge of plastic between them on the far
  side, and back through the other—a **cow hitch**—so the outside half hangs
  off the window and can never be dropped. It is captivated, strong, needs no
  raised tab, and adds little height. The bores sit in the deck, clear above the
  magnet pockets, sized to pass the safety rope (`tether_rope_d`, default 6 mm).
  The body grows toward +Y on this part alone to carry the pole eye (see below).
- **`inner`**—the part on the *inside*. Same plate (so its magnets line up with
  the outer part's) plus a raised **handle** with a finger hole, so you can push
  and pull the whole thing around the glass. The hole's mouths carry a rounded
  **lip** that bulges out (a half-round bead, `handle_finger_fillet`) and the top
  rim is **chamfered**, so a finger rests on a smooth hem rather than a sharp rim.

Each half carries **two** block magnets, side by side along X at
`magnet_spacing` (default 36 mm) centre to centre, each with its 37.5 mm edge along
the pad's long (70 mm) axis. Spreading them across the *short* axis is what sets the
pad's size: `magnet_spacing + magnet_x + 2 × magnet_clearance + 2 × side_margin`
wants 72.8 mm of body, hence the 75 mm pad. Spreading them along Y instead would
need a 9 cm body and would walk the pockets straight into the tether band and the
pole eye. The wider spread also gives the cleaner real resistance to twisting in
the hand. And spreading on the centre line along X keeps the two halves registered:
the outer half is turned over about X to face the inner one, which mirrors Y but not
X, so each pocket lands exactly on its partner. A Y-spread would have swapped left
and right across the pane.

The handle stands over both pockets, and that is safe for two reasons: each pocket is
fully encapsulated (a void, never an opening) with a solid infill collar over its
lid, and the grip is deliberately **wide along Y** (`handle_w`, 52 mm) so its base
lands on some 7 mm of solid rim fore and aft of the pocket band rather than resting
on lid alone.

## Magnets

Each magnet sits in a **fully-enclosed rectangular pocket**—a thin wall
(`magnet_cover_glass`, default **1 mm**) toward the glass maximises the grip
through the pane, and a thin lid (`magnet_encapsulation`, default 1.6 mm) traps the
magnet from the other side. The two pockets of a half stay **two** pockets: they are
kept `magnet_rib` (4 mm) apart, so there is real plastic between them rather than one
long void the blocks could shift about in. The pockets are square-cornered rather
than rounded: the blocks locate against flat faces, and their own lightly chamfered
corners clear the void's corners happily. The magnets are **encapsulated by pausing
the print**: print up to the layer `magnet_pause_z`, drop **both** magnets in, then
resume to print the lid over them.

Headline parameters live at the top of `main.scad`: `magnet_x` / `magnet_y` /
`magnet_t` (named for the axis each edge runs along, so the block's 37.5 mm length
lands on `magnet_y`), `magnet_spacing` between the two centres, and the sponge size
`sponge_l` / `sponge_w` / `pad_t`. The body footprint follows the sponge
(`sponge_overhang` in from each edge), so growing the pad is what buys the spacing—
and an assert stops the magnets crowding the body's ends if they are pushed apart
without it.

## Pole eye (outer part only)

Lets you thread a pole (default `rod_d` = 16 mm) through the outer part so you can
reach high or wide panes. There is no separate boss, bracket or rail: the **body
itself is extended toward +Y**—its outline carried further out at that one end—
and the pole hole is a pure *subtraction* from it, drilled **along X** (parallel to
the window plane) so the cleaner hangs *below* the pole and stays in view and on
the glass when you lift.

The extension has to be taller than the plate, and that is forced: the bore is
`rod_d` plus clearance—Ø16.8 by default—and needs its own diameter and two walls
(~22 mm of plastic) across it, while the plate is only `plate_t` (13 mm) thick, so a
plate-thick tongue could not be punched through along any in-plane axis. So the
extension is the two layers the body already has, each continued
outward the same way—the **plate bed** out to `rod_y1`, and the **tether deck**
laid over it exactly as it is everywhere else. Nothing is added and nothing stands
proud: the extension's top *is* the deck's top (`rod_top`), and its chamfer *is*
the deck's chamfer. `rod_embed` (4 mm) of it is buried in material that was already
there, and the bore is kept clear of the magnet pockets (which would otherwise be
filled in), the pad-stitch eyelets and the tether bores—all asserted.

## Printing

Both parts print **flat with the glass-facing face down on the bed**: the magnet
pockets open upward (a solid floor toward the glass), and the inner part's
handle points up.

- Pause the print at height `magnet_pause_z` (top of the magnet pockets) and drop
  **both** magnets in before resuming, so the lid traps them. Check polarity first—
  the face that attracts the other half's magnets must face up on *both* blocks, as
  the lid locks it in.
- The inner part's finger hole is an enclosed tunnel—add a little support there.
- The outer part's eyelet holes are vertical, so they print support-free (they are
  kept open right through the tether deck, and deburred at both mouths). The
  tether bores are drilled straight through the deck along X and print solid via
  the `infill_modifier`; every printing face is flat, so the only overhangs are
  the bore- and eyelet-mouth chamfers.
- The **pole bore lies on its side** (axis along X, parallel to the bed), so each
  layer has to bridge across it—16.8 mm across by default. Two things make that
  behave: the bore carries a small triangular apex at its top, so the layer seam
  cannot pull the circle out of round, and the `infill_modifier` beds it in solid
  plastic above and below. Deburr both mouths after printing.

Every through-hole mouth (eyelets, the tether bores and the pole bore) is
**deburred** with a small conical countersink (`tether_hole_relief`,
`rod_hole_relief`) so nothing cuts on a sharp rim.

### Solid infill (`infill_modifier`)

`infill_modifier.stl` is a **non-printed** region volume for OrcaSlicer's
*modifier object*. Load it as a modifier over either part (both share the same
print-local origin: plate from `z = 0` up), set that modifier's infill to
**100%**, and it solidifies the plastic that matters: a collar around and over
each magnet pocket, the handle base region on the inner part, a solid bridge around
both tether bores and a solid bed around the pole bore on the outer part. This
beds both magnets in solid plastic, keeps the handle joint strong (the handle stands
over the pockets but lands on solid collar and rim), and makes both the tether
cow-hitch and the pole eye tear-out proof.

Build the STLs and previews with `make` (uses the shared `../Makefile`; parts are
taken from the `_partname_values` line, currently `outer inner spacer_plastic
spacer_sponge infill_modifier`).

## Storage (`spacer_plastic` / `spacer_sponge`)

Strong magnets will **slam the two halves together** if they clamp unguarded, so
the safe way to store the cleaner is magnets engaged but held a fixed distance
apart by a wedged-in **distance piece**. Both halves carry four **receiving
seats** (`receiving_holes`) on their glass-facing face: blind conical bores,
widening out to `spacer_peg_r1` at the mouth, that the spacer's matching
**conical pegs** (base `r1 = 2.5`, tip `r2 = 1`) wedge into under the magnets'
own pull—so the piece self-locates and stays put. The seats sit at `(±21.5, ±25)`,
in the solid rim fore and aft of the pocket band (asserted against both pockets).

Each spacer holds the two plastic faces `spacer_gap` (default 15 mm) apart—
enough that the magnets pull firmly yet cannot reach full clamping force:

- **`spacer_plastic`**—for storing the **bare** halves face to face. Its body
  bears directly on the two plastic faces.
- **`spacer_sponge`**—for when a **sponge is left mounted** on each face. Its
  body is shorter by one pad thickness per side (it bears on the pads' inner
  faces) and each peg gains a straight shaft to pass through the pad, so the
  pegs still wedge into the plastic at the same depth and the plastic faces stay
  `spacer_gap` apart.

Print the spacers **lying on their side** so neither set of pegs overhangs; they
are simple solid blocks.

`partname="display"` shows both states side by side—*running on the glass* and
*parked* with a spacer wedged in. They can be viewed on their own with
`partname="running"` and `partname="parked"`.
