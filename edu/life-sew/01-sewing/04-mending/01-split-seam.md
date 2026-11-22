# A split seam

```lesson
(objective "Mend a split seam from the wrong side with a backstitch that overlaps the good stitches.")
(minutes 20)
(keywords "split seam")
```

A **split seam** is a seam whose stitches have broken, so it gapes open,
while the cloth on each side is still whole. It is the easiest mend
there is: you only sew the seam again.

If the cloth itself is torn, that is not a split seam, and it needs a
different mend, which comes in the next lesson.

```check
(choice
  (ask "The underarm of a shirt has a gap. Along the gap you can see the two folded seam allowances, and loose thread ends. What is it?")
  (right "A split seam: the stitches broke, the cloth is whole")
  (wrong "A tear in the cloth"
    "A tear goes through the cloth itself, with ragged threads. Here the seam allowances are whole and only the stitches broke.")
  (wrong "A hole worn by rubbing"
    "A worn hole is in the middle of the cloth. This gap is exactly along the seam, where the stitches were.")
  (hint "Is the gap along the line where two pieces are joined?"))
```

---

## Mending it

1. Turn the garment wrong side out, so you can reach the seam.
2. Pull out any loose threads, and pin the two edges together along the
   old seam line.
3. Backstitch along the old line. Start about 1/2 inch (1 cm) before the
   gap, in the good stitches, and finish 1/2 inch after it.
4. Tie off, and take out the pins.

```figure
(define s (slider 'step 1 3 1 "Step" 1))
(sw-cloth 20 40 280 140 'wrong)
(sw-tag 24 36 "wrong side out" 'left)
(if (= s 1)
    (begin
      (poly '(120 110 140 100 160 97 180 100 200 110 180 120 160 123 140 120) 'paper)
      (path '(120 110 140 100 160 97 180 100 200 110 180 120 160 123 140 120 120 110) 'ink 1.5)
      (sw-top 30 110 116 110) (sw-top 204 110 290 110)
      (sw-top 116 110 126 102) (sw-top 204 110 196 118))
    (begin
      (line 20 110 300 110 'ink 1)
      (sw-top 30 110 120 110) (sw-top 200 110 290 110)))
(if (= s 2)
    (for-range 0 3 (lambda (i)
      (let ((x (+ 136 (* i 24))))
        (line x 92 x 130 'ink 2) (circle x 90 4 'ink)))))
(if (= s 3)
    (begin
      (sw-top 96 110 224 110)
      (for-range 0 17 (lambda (i) (line (+ 96 (* i 8)) 102 (+ 96 (* i 8)) 118 'ink 1)))
      (line 96 120 96 150 'ink 1) (line 120 120 120 150 'ink 1)
      (arrow 108 146 96 146 'ink 1) (arrow 108 146 120 146 'ink 1)
      (sw-tag 108 164 "1/2 inch" 'centre)
      (sw-tag 210 96 "new backstitch, over the old line" 'centre)))
(sw-tag 30 96 "old stitches" 'left)
(caption (list-ref '("1: the gap, with loose ends" "2: pinned along the old line" "3: backstitched past each end") (- s 1)))
```

```sources
(source "Reader's Digest Complete Guide to Sewing (Reader's Digest Association, 1976): hand stitches, the backstitch")
```

```check
(choice
  (ask "Why does the new backstitch start 1/2 inch before the gap, in the good stitches?")
  (right "The old stitches next to the gap may be loose too; overlapping locks them")
  (wrong "To use up thread"
    "It uses a little more thread, but that is not the reason. The old stitches beside a gap are often loose, and sewing over them holds them.")
  (wrong "It does not need to; starting at the gap is just as good"
    "If you start exactly at the gap, the loose old stitches beside it can keep coming undone, and the seam splits again.")
  (hint "What state are the old stitches right next to the gap likely to be in?"))
```

---

## From the outside

Sometimes you cannot reach the wrong side: inside a stuffed toy, or a
lined jacket. Then close the split from the right side with a ladder
stitch, from fold to fold, as you learned for closing a gap. The thread
hides inside the folds of the seam.

```check
(choice
  (ask "The seam of a stuffed bear has split. You cannot turn it inside out. Which stitch?")
  (right "Ladder stitch from the outside")
  (wrong "Backstitch from the outside"
    "A backstitch on the outside would show as a line of stitches. The ladder stitch hides its thread inside the folds.")
  (wrong "Blanket stitch over the gap"
    "A blanket stitch covers an edge and shows. To close a seam neatly from outside, use a ladder stitch.")
  (hint "Which stitch hides inside two folds?"))
```

---

## Worked example

```example
(example
  (problem "A seam has split for 2 inches. You overlap 1/2 inch of good stitches at each end. How long a line do you backstitch?")
  (step "The gap is 2 inches.")
  (step "Add 1/2 inch at the start and 1/2 inch at the end: 1 inch more.")
  (step (number (ask "How many inches do you sew?") (answer 3) (unit "in") (from "2+2*(1/2)")
    (wrong-if 2.5 "That adds the overlap at one end only. There is 1/2 inch at each end.")
    (wrong-if 2 "That is only the gap. The new stitches also overlap the good ones at both ends.")))
  (answer "3 inches"))
```

```check
(number
  (ask "A pocket seam has split for 3 1/2 inches. You overlap 1/2 inch at each end. How many inches do you backstitch?")
  (answer 4.5) (within 0.01) (unit "in")
  (from "3.5+2*(1/2)")
  (wrong-if 4 "That adds only one overlap. There is 1/2 inch at each end: 1 inch in all.")
  (wrong-if 3.5 "That is just the gap. Add the overlaps at both ends.")
  (hint "Add 1/2 inch at each end.")
  (hint "3 1/2 + 1 = ?"))
```

---

## Practice

```check
(choice
  (ask "You mend a split seam with a running stitch, and it splits again the first time you wear the shirt. Why?")
  (right "A running stitch has gaps and is weaker than a backstitch")
  (wrong "Seams can only be mended by machine"
    "Hand mending holds well with the right stitch. A backstitch, with no gaps, is strong enough for a seam.")
  (wrong "The thread was the wrong color"
    "Color changes how it looks, not how it holds. The stitch was too weak: use a backstitch.")
  (hint "Which hand stitch is strongest for a seam?"))
```

```check
(choice
  (ask "Where do you sew the new stitches?")
  (right "Along the old seam line")
  (wrong "Further in from the edge, to make the seam stronger"
    "A new line further in makes the garment smaller there and puckers. Follow the old line.")
  (wrong "Right at the cut edge of the seam allowance"
    "Stitches at a raw edge pull out easily, and the seam would be in the wrong place. Follow the old line.")
  (hint "The old stitches show where the seam belongs."))
```

---

So: a split seam is mended from the wrong side with a backstitch along
the old line, overlapping the good stitches at each end.
