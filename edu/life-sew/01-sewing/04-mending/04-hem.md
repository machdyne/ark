# A hem

```lesson
(objective "Turn up and sew a hem by hand so the stitches barely show on the right side.")
(minutes 25)
(keywords "hem" "double-fold hem")
```

A **hem** is an edge of cloth folded over and sewn down: the bottom of
trousers, a skirt or a sleeve, or the edge of a curtain. The fold hides
the raw edge, so it cannot fray, and sets the length.

Hems come down when their stitches break, or need moving when clothes
are too long. Both are mended the same way.

```check
(choice
  (ask "Why is the bottom edge of trousers folded up and sewn, not just cut?")
  (right "A cut edge would fray; the fold hides it and keeps it neat")
  (wrong "To make the trousers heavier at the bottom"
    "A little weight helps them hang, but the main reason is the raw edge: folded in, it cannot fray.")
  (wrong "Cloth cannot be cut straight"
    "Cloth can be cut straight. A straight raw edge still frays, so it is folded in.")
  (hint "What happens to a raw edge?"))
```

---

## The double-fold hem

In a **double-fold hem** the edge is folded up twice: first a small fold,
about 1/4 inch (6 mm), then again by the depth of the hem. The raw edge
ends up inside the second fold, out of sight.

The figure shows a double-fold hem cut through, with its layers drawn a
little apart.

```figure
(define (ply x y w up)
  (rect x y w 6 (sw-fill up))
  (rect x (+ y 6) w 6 (sw-fill (if (eq? up 'wrong) 'right 'wrong)))
  (frame x y w 12 'ink 1))
(ply 20 150 240 'wrong)
(ply 140 120 120 'right)
(ply 140 135 30 'wrong)
(path '(260 120 271 125 276 141 271 157 260 162) 'ink 1.5)
(path '(260 132 266 141 260 150) 'ink 1)
(path '(140 120 132 133 140 147) 'ink 1.5)
(line 132 84 132 114 'ink 1) (line 276 84 276 114 'ink 1)
(arrow 204 96 132 96 'ink 1) (arrow 204 96 276 96 'ink 1)
(sw-tag 204 86 "hem depth" 'centre)
(sw-tag 110 112 "raw edge, folded in" 'right)
(line 112 112 166 140 'ink 1)
(sw-tag 24 144 "wrong side up" 'left)
(sw-tag 24 180 "right side faces down" 'left)
(sw-tag 300 200 "the new edge: a fold" 'right)
(line 276 190 276 166 'ink 1)
(sw-thread '(152 141 138 141 134 151 142 153 148 150))
(sw-tag 150 210 "slip stitch here" 'centre)
(line 150 200 140 156 'ink 1)
(caption "A double-fold hem, cut through")
```

```check
(choice
  (ask "In a double-fold hem, where does the raw edge end up?")
  (right "Inside the second fold, hidden")
  (wrong "At the very bottom of the garment"
    "The bottom of the garment is a fold, not an edge. The raw edge is turned under inside the hem.")
  (wrong "On the right side, where you can trim it"
    "A raw edge on the right side would show and fray. Folding twice puts it inside.")
  (hint "Find the raw edge in the figure."))
```

---

## Measuring

Mark the new length all round with pins. It is easiest with a helper
while you wear the garment, or by matching another one that fits. Fold
the hem up along the pins, press the fold with an iron, fold the raw
edge under, and pin.

```example
(example
  (problem "New trousers have not been hemmed. You want a hem 1 1/2 inches deep, with 1/4 inch turned under. How much cloth must you leave below the new bottom line?")
  (step "The hem depth folds up: 1 1/2 inches.")
  (step "The small fold needs 1/4 inch more.")
  (step (number (ask "How many inches below the line?") (answer 1.75) (within 0.01) (unit "in") (from "1.5+0.25")
    (wrong-if 1.5 "That leaves nothing for the small fold that hides the raw edge. Add 1/4 inch.")
    (wrong-if 1.25 "That takes the 1/4 inch away. The small fold needs extra cloth, so add it.")))
  (answer "1 3/4 inches; cut off the rest"))
```

```check
(number
  (ask "A skirt gets a double-fold hem 1 inch deep, with 1/4 inch turned under. How many inches of cloth do you leave below the new bottom line?")
  (answer 1.25) (within 0.01) (unit "in")
  (from "1+1/4")
  (wrong-if 1 "That is only the hem depth. The small fold that hides the raw edge needs 1/4 inch more.")
  (wrong-if 0.75 "The 1/4 inch is added, not taken away: the fold needs extra cloth.")
  (hint "Hem depth plus the small fold.")
  (hint "1 + 1/4 = ?"))
```

---

## Sewing it

Sew the hem with a slip stitch: slide the needle inside the top fold
about 1/4 inch, come out, and catch just 1 or 2 threads of the garment
beside it. Go back into the fold, and repeat all round.

On the right side, each catch shows only as a tiny dot. Do not pull the
thread tight, or the right side will pucker along the hem.

```sources
(source "Reader's Digest Complete Guide to Sewing (Reader's Digest Association, 1976): hems")
```

```check
(choice
  (ask "After hemming, you see a line of small dimples along the right side of the trousers. What is the likely cause?")
  (right "The stitches were pulled too tight")
  (wrong "The hem is too deep"
    "Depth does not dimple the cloth. Pulling the thread tight draws each tiny catch in and makes a dimple.")
  (wrong "The slip stitch was the wrong stitch to use"
    "A slip stitch is the usual hand stitch for a hem. Keep the thread a little loose so it does not dimple.")
  (hint "What does a tight thread do to cloth?"))
```

---

## Practice

```check
(choice
  (ask "How many threads of the garment does each slip stitch catch?")
  (right "Just 1 or 2")
  (wrong "As many as you can, for strength"
    "A big catch shows as a stitch on the right side. Just 1 or 2 threads is enough, and almost invisible.")
  (wrong "None: it goes through the hem only"
    "Then the hem would not be held to the garment. It catches 1 or 2 threads.")
  (hint "The stitches should barely show on the right side."))
```

```check
(choice
  (ask "Which stitch would show as a line on the right side, so it is not used for an invisible hem?")
  (right "Backstitch through all the layers")
  (wrong "Slip stitch"
    "The slip stitch hides in the fold and catches only 1 or 2 threads, so it barely shows. A backstitch through all layers shows as a line.")
  (hint "Which stitch makes an unbroken line on top?"))
```

---

So: a double-fold hem folds the raw edge inside, and a loose slip stitch
holds it with stitches that barely show.

# Lecture

## What a hem is

A hem is an edge of cloth folded over and sewn down. You find hems at
the bottom of trousers, skirts and sleeves, and along the edges of
curtains.

The fold hides the raw edge, so it cannot fray. And it sets the length.

Hems come down when their stitches break. Or they need moving, when
clothes are too long. Both are mended the same way.

```figure
(still
  (text 160 36 "a trouser leg" 'small 'centre)
  (poly '(110 46 210 46 220 176 100 176) 'cool)
  (path '(110 46 210 46 220 176 100 176 110 46) 'ink 1.5)
  (line 100 176 220 176 'ink 3)
  (line 102 152 218 152 'ink 1.5))
(if (>= (said) 2)
  (begin
    (line 150 152 190 152 'paper 3)
    (poly '(150 176 190 176 192 196 148 196) 'cool)
    (path '(150 176 148 196 192 196 190 176) 'ink 1.5)))
(if (>= (said) 1) (text 280 156 "the hem" 'small 'right))
(text 160 214
  (cond ((= (said) 0) "an edge folded and sewn")
        ((= (said) 1) "no fray; it sets the length")
        (else "come down? mend it"))
  'small 'centre)
```

---

## The double-fold hem

In a double-fold hem, the edge is folded up twice.

First comes a small fold, about a quarter of an inch, or 6
millimeters.

Then fold again, by the depth of the hem. Now the raw edge is inside
the second fold, out of sight.

```figure
(define (ply x y w up)
  (rect x y w 6 (sw-fill up))
  (rect x (+ y 6) w 6 (sw-fill (if (eq? up 'wrong) 'right 'wrong)))
  (frame x y w 12 'ink 1))
(still (text 160 40 "cut through, layers drawn apart" 'small 'centre))
(cond ((= (said) 0)
       (ply 20 150 260 'wrong)
       (text 280 140 "raw edge" 'small 'right)
       (text 24 184 "wrong side up" 'small 'left))
      ((= (said) 1)
       (ply 20 150 240 'wrong)
       (ply 226 135 34 'right)
       (path '(260 135 270 140 274 148 270 157 260 162) 'ink 1.5)
       (text 200 112 "a small fold, 1/4 in" 'small 'centre)
       (text 24 184 "wrong side up" 'small 'left))
      (else
       (ply 20 150 240 'wrong)
       (ply 140 120 120 'right)
       (ply 140 135 30 'wrong)
       (path '(260 120 271 125 276 141 271 157 260 162) 'ink 1.5)
       (path '(260 132 266 141 260 150) 'ink 1)
       (path '(140 120 132 133 140 147) 'ink 1.5)
       (line 132 70 132 114 'ink 1) (line 276 70 276 114 'ink 1)
       (arrow 204 84 132 84 'ink 1) (arrow 204 84 276 84 'ink 1)
       (text 204 74 "hem depth" 'small 'centre)
       (text 24 126 "raw edge inside" 'small 'left)
       (line 112 130 166 140 'ink 1)
       (text 24 184 "wrong side up" 'small 'left)
       (text 280 204 "the new edge: a fold" 'small 'right)
       (line 276 190 276 166 'ink 1)))
```

---

## Measure first

First, mark the new length all round with pins.

It is easiest with a helper, while you wear the garment. Or match it to
another one that already fits.

Fold the hem up along the pins, and press the fold with an iron. If you
are new to irons, ask an adult. Then fold the raw edge under, and pin.

```figure
(still
  (poly '(110 46 210 46 220 176 100 176) 'cool)
  (path '(110 46 210 46 220 176 100 176 110 46) 'ink 1.5))
(if (>= (said) 2)
  (begin
    (rect 96 141 130 38 'paper)
    (line 103 140 217 140 'ink 3)
    (line 104 126 216 126 'ink 1)))
(for-range 0 5 (lambda (i)
  (let ((x (+ 114 (* 23 i))))
    (line x (if (>= (said) 2) 122 132) x (if (>= (said) 2) 138 148) 'ink 1.5)
    (circle x (if (>= (said) 2) 120 130) 3 'ink))))
(text 160 196
  (cond ((= (said) 0) "pins: the new length")
        ((= (said) 1) "a helper, or one that fits")
        (else "fold up, press, fold under, pin"))
  'small 'centre)
(if (>= (said) 2) (text 160 214 "new to irons? ask an adult" 'small 'centre 'bold))
```

---

## How much to leave

Say you want a hem one and a half inches deep, with a quarter of an
inch turned under. How much cloth must you leave below the new bottom
line?

The hem depth folds up: one and a half inches. The small fold needs a
quarter of an inch more.

So leave one and three quarter inches, and cut off the rest.

A common slip is to leave only the hem depth. Then nothing is left for
the small fold that hides the raw edge.

```figure
(still
  (rect 120 40 80 160 'cool) (frame 120 40 80 160 'ink 1.5)
  (line 112 80 208 80 'ink 2)
  (text 214 84 "new line" 'small 'left))
(if (>= (said) 1)
  (begin
    (line 206 86 206 170 'ink 1)
    (text 214 132 "1 1/2 in" 'small 'left)
    (line 206 172 206 184 'ink 1)
    (text 214 184 "+ 1/4 in" 'small 'left)))
(if (>= (said) 2)
  (begin
    (rect 121 186 78 13 'grey)
    (for-range 0 10 (lambda (i) (line (+ 116 (* 10 i)) 185 (+ 122 (* 10 i)) 185 'ink 1.5)))
    (text 66 60 "leave" 'small 'centre)
    (text 66 78 "1 3/4 in" 'small 'centre 'bold)
    (text 66 190 "cut here" 'small 'centre)))
(if (>= (said) 3) (text 66 126 "not 1 1/2" 'small 'centre))
```

---

## A slip stitch

Sew the hem with a slip stitch. Slide the needle inside the top fold,
about a quarter of an inch.

Come out, and catch just one or two threads of the garment beside it.

Go back into the fold, and repeat all round.

```figure
(still
  (text 160 34 "inside the garment" 'small 'centre)
  (sw-cloth 20 40 280 80 'wrong)
  (sw-cloth 20 120 280 50 'right)
  (line 20 120 300 120 'ink 2.5)
  (text 160 190 "grey: inside the fold" 'small 'centre))
(cond ((= (said) 0)
       (sw-under 40 128 70 128)
       (sw-needle 92 128 0)
       (text 160 210 "inside the fold: 1/4 in" 'small 'centre))
      ((= (said) 1)
       (sw-under 40 128 70 128)
       (sw-top 70 120 74 112)
       (sw-hole 74 112)
       (text 160 210 "catch 1 or 2 threads" 'small 'centre 'bold))
      (else
       (for-range 0 6 (lambda (k)
         (let ((x (+ 40 (* 40 k))))
           (sw-under x 128 (+ x 30) 128)
           (sw-under (+ x 34) 120 (+ x 40) 128)
           (sw-top (+ x 30) 120 (+ x 34) 112))))
       (text 160 210 "back in the fold; all round" 'small 'centre)))
```

---

## Tiny dots, not dimples

On the right side, each catch shows only as a tiny dot.

Do not pull the thread tight. A tight thread draws each catch in, and
the right side dimples and puckers along the hem.

```figure
(still
  (text 160 40 "the right side" 'small 'centre)
  (sw-cloth 20 50 280 110 'right)
  (line 20 160 300 160 'ink 3)
  (for-range 0 6 (lambda (k)
    (circle (+ 72 (* 40 k)) 126 3.5 'paper)
    (circle (+ 72 (* 40 k)) 126 1.8 'ink)))
  (text 160 186 "only tiny dots" 'small 'centre))
(if (>= (said) 1)
  (begin
    (for-range 0 6 (lambda (k)
      (arc (+ 72 (* 40 k)) 126 9 200 340 'ink 1)
      (arc (+ 72 (* 40 k)) 126 9 20 160 'ink 1)))
    (text 160 208 "too tight: dimples" 'small 'centre 'bold)))
```

---

## Why not a backstitch?

Why not use a backstitch, the strongest stitch?

Because a backstitch through all the layers shows on the right side as
a line of stitches. A hem should barely show.

```figure
(still
  (sw-cloth 20 40 280 60 'right)
  (sw-cloth 20 130 280 60 'right)
  (for-range 0 6 (lambda (k)
    (circle (+ 72 (* 40 k)) 160 3.5 'paper)
    (circle (+ 72 (* 40 k)) 160 1.8 'ink)))
  (text 160 210 "slip stitch: tiny dots" 'small 'centre))
(if (>= (said) 1)
  (begin
    (sw-top 40 70 280 70)
    (for-range 0 13 (lambda (i) (sw-hole (+ 40 (* 20 i)) 70)))
    (text 160 120 "backstitch: a line shows" 'small 'centre 'bold)))
```

---

## In short

Fold the raw edge inside, twice.

Hold it with a loose slip stitch that barely shows.

```figure
(still (text 160 40 "In short" 'centre 'body 'bold))
(text 160 100 "double fold: raw edge inside" 'small 'centre)
(if (>= (said) 1) (text 160 140 "a loose slip stitch" 'small 'centre 'bold))
```
