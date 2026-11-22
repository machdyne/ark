# Outline: Sewing

Part `01-sewing` of `life-sew`, Sewing and Mending (ages 10+, class A): 5 units, 16 lessons. This file has no number, so learn ignores it. Each lesson has exactly the file name, objective and keywords below; the keywords are the terms the lesson teaches, each defined in bold in the step where it first appears. `level = life`: no standard codes.

## Figures

The part's own procedures are in `lib/sw.scm`, every name starting with `sw-`:

- `sw-cloth x y w h side` -- a piece of cloth seen from above: `'right` (the right side, 'cool, sparse dots) or `'wrong` (the wrong side, 'plant, falling lines), with an ink edge. The figure names the side in words too.
- `sw-top x0 y0 x1 y1` -- thread lying on the side you look at: thick ink with a white edge, so it reads over any fill.
- `sw-under x0 y0 x1 y1` -- thread on the far side, hidden: 'grey dots.
- `sw-hole x y` -- where the needle went through.
- `sw-needle tx ty ang` -- a needle, its point at (tx, ty), lying at ang degrees (0 = point to the right), with an open eye.
- `sw-seq pts n` -- a stitch sewn as a list of needle holes (x y ...), up, down, up, down...: the first n holes, top stitches in ink, the thread underneath in grey dots; the needle and an arrow show the next move.
- `sw-band x y w side` -- a cloth seen cut through (a cut-through view): a thin band, top face named.
- `sw-layer x y w up` -- one layer cut through, 8 high, its two faces as the two fills (`up`: the side facing up).
- `sw-tag x y words align` -- a small label on a white box, so it reads over cloth.

Built-in procedures that suit the part: `line`, `arrow`, `path`, `rect`, `frame`, `circle`, `ring`, `text`, `caption`, `label`.

Every stitch is drawn as it is really made: where the needle goes up and down, which way it moves, what shows on top and underneath. Labels go outside the cloth or on white tags, never over each other. Later slider steps are checked from a scratch copy.

## Words

- Ages 10+: plain words, sentences of about 15-20 words, "you", present tense, numbers as digits, inches first with centimeters alongside.
- Everyday words, not keywords: needle, thread, pin, scissors, cloth, fabric, knot, stitch, sew, fold, edge, button, hole, iron.
- A term is used only from the lesson that teaches it: do not say "seam" before 02/01, "right side" or "wrong side" before 01/03, "backstitch" before 02/02, "slip stitch" before 02/04, "buttonhole" before 03/01, "patch" before 04/02, "hem" before 04/04, "bobbin" or "presser foot" before 05/01.
- Safety (class A): needles and pins go back in the pincushion; scissors are carried closed and passed handles first; fingers stay clear of a machine's needle; a machine is switched off before you change its needle or reach under it. Threading a machine differs by model: "follow your machine's manual".

## 01-tools/ -- Tools and getting started

Name the basic sewing tools and use them safely, thread a needle, and knot and tie off the thread.

1. `01-sewing-kit.md` -- Name the tools of a sewing kit (needle, thread, pins, pincushion, scissors, thimble, tape measure), say what each is for, and keep them safely.  
   Keywords: "eye (of a needle)", "pincushion", "thimble", "tape measure".
2. `02-threading.md` -- Cut a good length of thread and thread a needle, single or double, by hand or with a needle threader.  
   Keywords: "needle threader", "single thread (sewing)", "double thread (sewing)".
3. `03-knots.md` -- Tell the right side of cloth from the wrong side, tie a knot at the end of the thread, and tie off when you finish.  
   Keywords: "right side (of cloth)", "wrong side (of cloth)", "quilter's knot", "tie off (sewing)".

## 02-hand-stitches/ -- Hand stitches

Sew the five main hand stitches and choose the right one for a job.

1. `01-running-stitch.md` -- Sew an even running stitch along a line and use it to join two pieces in a seam.  
   Keywords: "running stitch", "seam", "seam allowance".
2. `02-backstitch.md` -- Sew a backstitch, and say why it makes a stronger seam than a running stitch.  
   Keywords: "backstitch".
3. `03-whipstitch.md` -- Sew a whipstitch to join two edges and an overcast stitch to stop a raw edge fraying.  
   Keywords: "whipstitch", "overcast stitch", "raw edge", "fray".
4. `04-ladder-stitch.md` -- Close a gap between two folded edges with a ladder stitch that hides the thread, and know the slip stitch.  
   Keywords: "ladder stitch", "slip stitch".
5. `05-blanket-stitch.md` -- Sew a blanket stitch along an edge, with the thread looped along the edge.  
   Keywords: "blanket stitch".

## 03-buttons/ -- Buttons

Sew on flat and shank buttons so that they hold and do not pull the cloth.

1. `01-flat-buttons.md` -- Sew a two-hole or four-hole button on, with a thread shank, in line with its buttonhole.  
   Keywords: "sew-through button", "buttonhole", "thread shank".
2. `02-shank-buttons.md` -- Sew on a shank button, and choose between a shank button and a thread shank.  
   Keywords: "shank button".

## 04-mending/ -- Mending

Mend a split seam, a hole with a patch, a hole in a sock, and a fallen hem.

1. `01-split-seam.md` -- Mend a split seam from the wrong side with a backstitch that overlaps the good stitches.  
   Keywords: "split seam".
2. `02-patch.md` -- Cover a hole or a worn place with a patch, its edges turned under and sewn down.  
   Keywords: "patch (mending)".
3. `03-darning.md` -- Darn a hole in a sock by weaving thread over and under across it.  
   Keywords: "darning", "darning egg".
4. `04-hem.md` -- Turn up and sew a hem by hand so the stitches barely show on the right side.  
   Keywords: "hem", "double-fold hem".

## 05-machine/ -- Using a sewing machine

Name the parts all sewing machines share and sew straight and zigzag seams safely, backstitching at the ends.

1. `01-machine-parts.md` -- Name the parts all sewing machines share, say what each does, and keep fingers clear of the needle.  
   Keywords: "presser foot", "feed dogs", "needle plate", "bobbin", "handwheel".
2. `02-machine-stitches.md` -- Sew a straight stitch and a zigzag stitch, and backstitch at the start and end of a seam.  
   Keywords: "lockstitch", "straight stitch", "zigzag stitch". ("Stitch length", the machine's setting, is explained in bold there but is not a keyword: the plain words "one stitch length" are used for hand stitches in 02.)
