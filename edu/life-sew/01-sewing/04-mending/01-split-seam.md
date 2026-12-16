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

# Lecture

## A seam that gave way

A split seam is a seam whose stitches have broken, so it gapes open.

The cloth on each side is still whole. Only the thread gave way.

That makes it the easiest mend there is: you just sew the seam again,
a little more strongly than before.

```figure
(still
  (sw-cloth 30 60 260 120 'right)
  (line 30 120 290 120 'ink 1)
  (poly '(120 120 140 110 160 107 180 110 200 120 180 130 160 133 140 130) 'paper)
  (path '(120 120 140 110 160 107 180 110 200 120 180 130 160 133 140 130 120 120) 'ink 1.5)
  (sw-top 116 120 108 112) (sw-top 204 120 212 128)
  (sw-tag 160 100 "the gap" 'centre))
(if (>= (said) 1)
  (begin
    (sw-tag 60 84 "cloth: whole" 'left)
    (sw-tag 260 164 "cloth: whole" 'right)))
(if (>= (said) 2) (text 160 210 "just sew it again" 'centre 'small 'bold))
```

---

## Split or torn?

Check first that it really is a split seam. The gap runs exactly along
the line where two pieces are joined, and you can see loose thread
ends.

If the cloth itself is torn, with ragged threads, that is a different
mend. It comes in the next lesson.

And a hole worn by rubbing is in the middle of the cloth, not along a
seam.

```figure
(still
  (sw-cloth 30 60 110 120 'right)
  (line 85 60 85 180 'ink 1)
  (poly '(85 95 93 110 95 120 93 130 85 145 77 130 75 120 77 110) 'paper)
  (path '(85 95 93 110 95 120 93 130 85 145 77 130 75 120 77 110 85 95) 'ink 1.5)
  (text 85 200 "split: on the seam" 'centre 'tiny))
(if (>= (said) 1)
  (begin
    (sw-cloth 180 60 110 120 'right)
    (poly '(195 122 210 106 222 116 236 102 250 116 264 108 274 120 262 122 250 128 238 118 224 130 212 120) 'paper)
    (path '(195 122 210 106 222 116 236 102 250 116 264 108 274 120 262 122 250 128 238 118 224 130 212 120 195 122) 'ink 1.5)
    (line 210 106 206 100 'ink 1) (line 236 102 238 95 'ink 1) (line 224 130 222 137 'ink 1)
    (text 235 200 "torn: in the cloth" 'centre 'tiny)))
(if (>= (said) 2) (text 160 40 "a split is always along a seam" 'centre 'small))
```

---

## Turn it inside out

Turn the garment wrong side out, so you can reach the seam from the
inside.

Pull out any loose, broken threads. They only get in the way.

Now you can see the old seam line on each side of the gap. That line
shows where the seam belongs.

```figure
(still
  (sw-cloth 20 40 280 140 'wrong)
  (sw-tag 24 36 "wrong side out" 'left)
  (poly '(120 110 140 100 160 97 180 100 200 110 180 120 160 123 140 120) 'paper)
  (path '(120 110 140 100 160 97 180 100 200 110 180 120 160 123 140 120 120 110) 'ink 1.5)
  (sw-top 30 110 116 110) (sw-top 204 110 290 110)
  (sw-tag 30 96 "old stitches" 'left))
(if (< (said) 1)
  (begin (sw-top 116 110 126 102) (sw-top 204 110 196 118)))
(if (>= (said) 1) (text 160 205 "loose ends pulled out" 'centre 'small))
(if (>= (said) 2)
  (begin
    (path '(120 110 200 110) 'grey 1.5)
    (sw-tag 160 144 "the old line" 'centre)))
```

---

## Pin along the old line

Pin the two edges together along the old seam line, across the gap.

Why that line? A new line further in makes the garment smaller there,
and it puckers.

And stitches right at the cut edge pull out easily. The old stitches
show you where the seam belongs, so follow them.

```figure
(still
  (sw-cloth 20 40 280 140 'wrong)
  (sw-tag 24 36 "wrong side out" 'left)
  (line 20 110 300 110 'ink 1)
  (sw-top 30 110 120 110) (sw-top 200 110 290 110)
  (sw-tag 30 96 "old stitches" 'left)
  (for-range 0 3 (lambda (i)
    (let ((x (+ 136 (* i 24))))
      (line x 92 x 130 'ink 2) (circle x 90 4 'ink))))
  (sw-tag 210 158 "pinned on the old line" 'centre))
(if (>= (said) 1) (text 160 198 "not further in: it puckers" 'centre 'small))
(if (>= (said) 2) (text 160 214 "not at the edge: it pulls out" 'centre 'small))
```

---

## Why a backstitch

Mend it with a backstitch, not a running stitch. A running stitch has
gaps, so a mended seam can split again the first time it is pulled.

In a backstitch, each stitch goes back to meet the one before. On top,
the stitches touch end to end, with no gaps.

Underneath, the thread makes longer stitches that overlap. That is why
a backstitch is the strongest hand stitch for a seam.

```figure
(define pr '(50 80 70 80 90 80 110 80 130 80 150 80 170 80 190 80 210 80 230 80 250 80 270 80))
(define pb '(70 150 50 150 90 150 70 150 110 150 90 150 130 150 110 150 150 150 130 150 170 150 150 150
             190 150 170 150 210 150 190 150 230 150 210 150 250 150 230 150 270 150 250 150))
(still
  (sw-cloth 30 56 260 44 'right)
  (sw-seq pr 12 #f)
  (sw-tag 34 52 "running stitch: gaps" 'left))
(if (>= (said) 1)
  (begin
    (sw-cloth 30 126 260 44 'right)
    (sw-seq pb 22 #f)
    (sw-tag 34 122 "backstitch: no gaps" 'left)))
(if (>= (said) 2) (text 160 200 "the strongest hand stitch for a seam" 'centre 'small 'bold))
```

---

## Past each end

Backstitch along the old line. Start about half an inch, or 1
centimeter, before the gap, in the good stitches.

Why there? The old stitches right next to a gap are often loose too.
Sewing over them locks them, so the split does not creep further.

Finish half an inch past the other end. Tie off, take out the pins, and
turn it right side out. The mend hides inside the seam.

```figure
(still
  (sw-cloth 20 40 280 140 'wrong)
  (sw-tag 24 36 "wrong side out" 'left)
  (line 20 110 300 110 'ink 1)
  (sw-top 30 110 120 110) (sw-top 200 110 290 110)
  (sw-top 96 110 224 110)
  (for-range 0 17 (lambda (i) (line (+ 96 (* i 8)) 102 (+ 96 (* i 8)) 118 'ink 1)))
  (sw-tag 30 96 "old stitches" 'left)
  (sw-tag 210 96 "new backstitch, over the old line" 'centre)
  (line 96 120 96 150 'ink 1) (line 120 120 120 150 'ink 1)
  (arrow 108 146 96 146 'ink 1) (arrow 108 146 120 146 'ink 1)
  (sw-tag 108 164 "1/2 inch" 'centre))
(if (>= (said) 1) (text 160 205 "the overlap locks loose stitches" 'centre 'small))
(if (>= (said) 2)
  (begin
    (line 200 120 200 150 'ink 1) (line 224 120 224 150 'ink 1)
    (arrow 212 146 200 146 'ink 1) (arrow 212 146 224 146 'ink 1)
    (sw-tag 212 164 "1/2 inch" 'centre)))
```

---

## An example, slowly

Say a seam has split for 4 inches. How long a line do you backstitch?

You overlap half an inch of good stitches at the start, and half an
inch at the end.

So it is 4 inches, plus a half, plus a half: 5 inches in all.

The common slip is to add the overlap at one end only, and get four and
a half. There is an overlap at each end.

```figure
(still
  (line 40 100 280 100 'ink 1)
  (sw-top 40 100 100 100) (sw-top 220 100 280 100)
  (poly '(100 100 130 92 160 90 190 92 220 100 190 108 160 110 130 108) 'paper)
  (path '(100 100 130 92 160 90 190 92 220 100 190 108 160 110 130 108 100 100) 'ink 1.5)
  (line 100 116 100 132 'ink 1) (line 220 116 220 132 'ink 1)
  (arrow 160 126 100 126 'ink 1) (arrow 160 126 220 126 'ink 1)
  (text 160 146 "4 in" 'centre 'small))
(if (>= (said) 1)
  (begin
    (rect 85 96 15 8 'warm) (rect 220 96 15 8 'warm)
    (text 92 80 "1/2" 'centre 'small) (text 228 80 "1/2" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (sw-top 85 166 235 166)
    (text 160 192 "4 + 1/2 + 1/2 = 5 in" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 214 "not 4 1/2: an overlap at each end" 'centre 'small))
```

---

## From the outside

Sometimes you cannot reach the wrong side: inside a stuffed toy, or a
lined jacket.

Then close the split from the right side with a ladder stitch. The
thread runs inside one fold, crosses straight over, and runs inside the
other fold.

Pull the thread, and the folds close together. The rungs of the ladder
disappear, and the thread hides inside the seam.

```figure
(define t (seconds))
(define g (if (>= (said) 2) (* 40 (- 1 (clamp (/ t 3) 0 1))) 40))
(define lx (- 160 (/ g 2)))
(define rx (+ 160 (/ g 2)))
(still (text 160 36 "from the outside" 'centre 'small))
(sw-cloth 40 50 (- lx 40) 140 'right)
(sw-cloth rx 50 (- 280 rx) 140 'right)
(line lx 50 lx 190 'ink 2.5) (line rx 50 rx 190 'ink 2.5)
(if (>= (said) 1)
  (for-range 0 6 (lambda (i)
    (let ((y (+ 70 (* 20 i))))
      (if (> g 2) (sw-top lx y rx y))
      (if (< i 5)
        (if (even? i)
          (sw-under (+ rx 4) y (+ rx 4) (+ y 20))
          (sw-under (- lx 4) y (- lx 4) (+ y 20))))))))
(if (>= (said) 2) (text 160 212 "pulled: the thread hides" 'centre 'small 'bold))
```

---

## In short

A split seam is broken stitches in whole cloth. Mend it from the wrong
side.

Pin along the old line, and backstitch over it, from half an inch
before the gap to half an inch after.

If you cannot reach the inside, close it from outside with a ladder
stitch. Next, the practice.

```figure
(still (text 160 36 "In short" 'centre 'body 'bold))
(text 160 80 "broken stitches, whole cloth" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 115 "backstitch on the old line" 'centre 'small)
    (text 160 140 "1/2 inch past each end" 'centre 'small)))
(if (>= (said) 2) (text 160 180 "no way in: ladder stitch" 'centre 'small))
```
