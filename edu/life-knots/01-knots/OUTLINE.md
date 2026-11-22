# Outline: Knots

Part `01-knots` of `life-knots`, Knots (ages 8+, class A): 4 units, 12 lessons. This file has no number, so learn ignores it. Each lesson has exactly the file name, objective and keywords below; the keywords are the terms the lesson teaches, each defined in bold in the step where it first appears. `level = life`: no standard codes.

## Figures

The part's own procedures are in `lib/kn.scm`, every name starting with `kn-`:

- `kn-rope pts n` -- a rope through the first n control points: a thick ink outline with a white middle, later parts drawn over earlier ones.
- `kn-over pts i` -- lays piece i (the curve round point i) back on top, where the rope passes under it.
- `kn-tie pts stages overs s` -- a knot tied in steps (a `Step` slider), with a thin arrow for where the end goes next.

Built-in procedures that suit the part: `label`, `caption`, `arrow`, `line`, `rect`, `frame` (a post or a ring), `circle`.

Every crossing is drawn as the knot's standard diagrams show it (Ashley, *The Ashley Book of Knots*, 1944).

`kn-tie2 a aovers b stages bovers s` ties rope b in steps over rope a (the bends). Hitches on a rail are seen from the front: draw the parts of the rope that go behind first, then the rail (`rect` 'grey with a `frame`), then the front parts again with `kn-over`, last the one on top.

`kn-turn p` turns a rope half round the figure's middle (the fisherman's knot's second line). `kn-dbl r k x y` cuts a doubled rope back to its first k points on each side, joined by a bight through (x y) (the figure-eight loop's steps).

A piece laid on top with `kn-over` must reach well past both sides of the rope it covers (about 10 units from the crossing to each end of the piece), or the crossing looks half over, half under. Keep figure content above y 218 when there is a caption.

## Status (2026-11-22)

All 12 lessons written and fact-checked. The last 4 -- `02-bends/03-fishermans-knot.md`, `03-hitches/03-taut-line-hitch.md`, `04-loops/01-bowline.md`, `04-loops/02-figure-eight-loop.md` -- were written and fact-checked 2026-11-22 (the checker worked out each knot's crossings independently and found every figure right). Each figure's crossings were listed first (which strand on top at each, in the order the rope makes them), drawn, and every slider step looked at zoomed in, crossing by crossing:

- Fisherman's knot: two lines, each end an overhand knot round the other line; the second knot is the first turned half round in the plane (same crossings). Following line 1 into its knot: under its own loop's near side, over its own end, over line 2; the loop's far side under line 2 and under its own end; the near side over the standing part; the end under the standing part and out over the far side (its own crossings under, over, under, over, under, over: an overhand knot). Line 2 passes through the loop beside the end, the same way: under the standing part, over the far side.
- Taut-line hitch (front view, rail at the top): up in front of the rail and behind it; turn 1 over the standing part, behind it; turn 2 over, behind (working toward the rail, inside the loop); the end down past the turns on the outside, over the start of turn 1; turn 3 over the standing part, behind it (outside the loop); tucked under its own part (a half hitch).
- Bowline (standing part at the top): the small loop's crossing has the end side on top of the standing part; the end comes up under the small loop's bottom and out over its top (up the hole, from behind), passes under the standing part (round behind the tree), comes down over the end side and over the standing part's side just below the crossing, and goes out under the small loop's bottom (down the hole). The end lies inside the big loop. 7 crossings.
- Figure-eight loop: the stopper lesson's figure-eight path drawn doubled (both parts of the bight over or under together at each of its 4 crossings: 16 crossings), the bight coming out as the loop.

The sheet bend's figure is the bowline's structure (rope 1's bight is the bowline's collar round the standing part).

## Words

- Ages 8+: short sentences (15 words or fewer where possible), "you", present tense, numbers as digits, inches with centimeters.
- Everyday words, not keywords: rope, string, end, knot, tie, untie, pull, post, ring, over, under.
- Do not name a knot before its lesson.
- Class A: no climbing, rescue or life-safety claims. Knots for climbing, or for lifting or holding a person, are learned from a qualified instructor.

## 01-rope-basics/ -- Rope basics and stoppers

Name the parts of a rope and the four kinds of knot, and tie the overhand and figure-eight stoppers.

1. `01-parts-of-a-rope.md` -- Name the working end, the standing part, a bight and a loop on a rope.  
   Keywords: "working end", "standing part", "bight", "loop (of rope)".
2. `02-kinds-of-knots.md` -- Tell a stopper, a bend, a hitch and a loop knot apart by what each one does.  
   Keywords: "stopper (knot)", "bend (knot)", "hitch", "loop knot".
3. `03-stopper-knots.md` -- Tie an overhand knot and a figure-eight knot, and say why the figure-eight is easier to untie.  
   Keywords: "overhand knot", "figure-eight knot", "jam (a knot)".

## 02-bends/ -- Bends

Join two ropes or two ends with the right bend, and know when a knot must not be used to join ropes.

1. `01-square-knot.md` -- Tie a square knot, tell it from a granny knot, and say why it must not join ropes that bear a load.  
   Keywords: "square knot", "granny knot", "binding knot".
2. `02-sheet-bend.md` -- Tie a sheet bend to join two ropes, even of different thickness.  
   Keywords: "sheet bend".
3. `03-fishermans-knot.md` -- Tie a fisherman's knot from two overhand knots to join two thin lines.  
   Keywords: "fisherman's knot".

## 03-hitches/ -- Hitches

Tie a rope to a post or a ring with the right hitch.

1. `01-clove-hitch.md` -- Tie a clove hitch round a post and say when it slips.  
   Keywords: "clove hitch".
2. `02-half-hitches.md` -- Tie a half hitch, two half hitches, and a round turn and two half hitches.  
   Keywords: "half hitch", "two half hitches", "round turn".
3. `03-taut-line-hitch.md` -- Tie a taut-line hitch and use it to tighten a line that can be adjusted.  
   Keywords: "taut-line hitch".

## 04-loops/ -- Loops

Tie a fixed loop or a loop that slips, and choose between them.

1. `01-bowline.md` -- Tie a bowline and say its strengths and its weakness.  
   Keywords: "bowline".
2. `02-figure-eight-loop.md` -- Tie a figure-eight loop and say when to choose it over a bowline.  
   Keywords: "figure-eight loop".
3. `03-slip-knot.md` -- Tie a slip knot and finish a tied parcel with half hitches.  
   Keywords: "slip knot".
