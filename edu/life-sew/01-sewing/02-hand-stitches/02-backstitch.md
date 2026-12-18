# Backstitch

```lesson
(objective "Sew a backstitch, and say why it makes a stronger seam than a running stitch.")
(minutes 25)
(keywords "backstitch")
```

A **backstitch** makes an unbroken line of stitches, as strong as any
hand stitch. Each stitch goes back to meet the one before it, which is
how it gets its name.

1. Come up one stitch length ahead of where the line starts.
2. Go back, and down at the start.
3. Come up one stitch length ahead of where you first came up.
4. Go back, and down in the hole at the end of the last stitch.
5. Repeat steps 3 and 4.

Move the slider. The needle moves forward underneath, and back on top.

```figure
(define p '(60 55 36 55 84 55 60 55 108 55 84 55 132 55 108 55 156 55 132 55 180 55 156 55))
(define s (slider 'step 1 12 7 "Holes" 1))
(sw-cloth 20 26 280 58 'right)
(sw-tag 24 22 "right side" 'left)
(sw-seq p s 205)
(sw-cloth 20 120 280 58 'wrong)
(sw-tag 24 116 "wrong side (turned over top to bottom)" 'left)
(for-range 0 (- s 1) (lambda (i)
  (if (odd? i) (sw-top (sw-x p i) 146 (sw-x p (+ i 1)) 152))))
(sw-knot 60 149)
(caption (cond ((= s 12) "Done: one line on top, long stitches under")
               ((odd? s) "Up: next, go back and down")
               (else "Down: next, come up a stitch ahead")))
```

```sources
(source "Reader's Digest Complete Guide to Sewing (Reader's Digest Association, 1976): hand stitches, the backstitch")
```

```check
(choice
  (ask "You have just come up through the cloth, one stitch ahead of your last stitch. Where do you go down?")
  (right "Back, in the hole at the end of the last stitch")
  (wrong "Forward, one more stitch length ahead"
    "Going forward on top makes a running stitch, with gaps. A backstitch goes back to meet the last stitch, so there is no gap.")
  (wrong "In the same hole you just came up through"
    "Going down where you came up makes no stitch at all: the thread just slips back through.")
  (hint "The stitch is named for the way it goes on top."))
```

---

## Both sides

On the right side, a backstitch looks like one unbroken line, much like
a sewing machine's stitching.

On the wrong side, each stitch is twice as long, because the needle goes
forward 2 stitch lengths underneath each time. The long stitches overlap
each other. So a backstitch uses more thread than a running stitch.

```check
(choice
  (ask "Underneath, how long is each backstitch compared with a stitch on top?")
  (right "About twice as long")
  (wrong "The same length"
    "Underneath, the needle goes from the end of one stitch to one stitch length beyond the next: 2 stitch lengths.")
  (wrong "Half as long"
    "Half as long would leave the needle short of where it comes up. Underneath, it travels 2 stitch lengths.")
  (hint "Slide the figure to 6 holes and compare a stitch on top with one underneath."))
```

---

## Why it is strong

A running stitch has gaps on top, so a seam sewn with it can open a
little between stitches when it is pulled. A backstitch has no gaps, and
each stitch is held by the next one. Use it for seams that will be
pulled, such as the seams of clothes, and for mending them.

```check
(choice
  (ask "You are sewing the side seam of a bag that will carry books. Which stitch?")
  (right "Backstitch: it has no gaps and holds under strain")
  (wrong "Running stitch: it is faster, and just as strong"
    "It is faster, but the gaps between its stitches let a heavily pulled seam open. A backstitch holds better.")
  (wrong "Either; strength does not depend on the stitch"
    "It does. A stitch with no gaps, each stitch held by the next, holds a pulled seam better.")
  (hint "Which stitch leaves gaps on top?"))
```

---

## Worked example

```example
(example
  (problem "You backstitch a seam 3 inches long, with stitches 1/8 inch long. How many stitches is that?")
  (step "On top, the stitches touch end to end, so their lengths add up to the seam.")
  (step "Each inch holds 8 stitches of 1/8 inch.")
  (step (number (ask "How many stitches in 3 inches?") (answer 24) (from "3/(1/8)")
    (wrong-if 8 "8 stitches fill only 1 inch. The seam is 3 inches long.")
    (wrong-if 3 "That is the length in inches, not the number of stitches.")))
  (answer "24 stitches"))
```

```check
(number
  (ask "A backstitched seam is 2 inches long, with stitches 1/4 inch long. How many stitches are on top?")
  (answer 8) (from "2/(1/4)")
  (wrong-if 4 "4 stitches of 1/4 inch fill only 1 inch. The seam is 2 inches.")
  (wrong-if 16 "That would be stitches 1/8 inch long. These are 1/4 inch.")
  (hint "How many 1/4-inch stitches fit in 1 inch?")
  (hint "4 in each inch, and there are 2 inches."))
```

---

## Practice

```check
(choice
  (ask "Which shows a backstitch on the right side?")
  (right "One unbroken line of stitches")
  (wrong "Short stitches with even gaps"
    "That is a running stitch. In a backstitch, each stitch meets the one before, so there are no gaps.")
  (wrong "Stitches that slant across an edge"
    "Slanted stitches over an edge are another stitch, for edges. A backstitch makes a straight, unbroken line.")
  (hint "Does a backstitch leave gaps?"))
```

```check
(choice
  (ask "Why does a backstitch need more thread than a running stitch of the same length?")
  (right "Underneath, each stitch is twice as long and they overlap")
  (wrong "Its stitches on top are longer"
    "The stitches on top can be the same length. The extra thread is underneath, where each stitch runs 2 stitch lengths.")
  (wrong "It needs a double thread"
    "Either stitch can be sewn with single or double thread. The extra comes from the long stitches underneath.")
  (hint "Look at the wrong side in the figure."))
```

---

So: a backstitch goes back on top and forward underneath, making an
unbroken line that is the strongest hand stitch for a seam.

# Lecture

## No gaps

A running stitch leaves gaps between its stitches. A backstitch fills
them in. It makes one unbroken line, as strong as any hand stitch.

Each stitch goes back to meet the one before it. That is how the stitch
gets its name.

```figure
(still
  (sw-cloth 20 50 280 50 'right)
  (for-range 0 7 (lambda (i) (sw-top (+ 40 (* 36 i)) 75 (+ 58 (* 36 i)) 75)))
  (text 24 124 "running stitch: gaps" 'small 'left)
  (sw-cloth 20 140 280 50 'right)
  (sw-top 40 165 280 165)
  (for-range 0 9 (lambda (i) (sw-hole (+ 40 (* 30 i)) 165))))
(if (>= (said) 1)
  (for-range 0 8 (lambda (i) (arrow (+ 64 (* 30 i)) 153 (+ 46 (* 30 i)) 153 'ink 1))))
(text 24 212 (if (>= (said) 1) "backstitch: each goes back" "backstitch: no gaps") 'small 'left 'bold)
```

---

## The first stitch

Start one stitch length ahead of where the line begins. Come up there,
from the wrong side.

Now go back, and down at the very start of the line. That is your
first stitch.

```figure
(define p '(70 100 40 100 100 100 70 100 130 100 100 100 160 100 130 100 190 100 160 100 220 100 190 100 250 100 220 100))
(still
  (sw-cloth 20 70 280 60 'right)
  (text 280 62 "right side" 'small 'right)
  (text 70 62 "up here" 'small 'centre))
(if (= (said) 0)
  (begin
    (sw-seq p 1 #f)
    (text 30 156 "the start" 'small 'left))
  (begin
    (sw-seq p 2 #f)
    (text 30 156 "first stitch: back to the start" 'small 'left 'bold)))
```

---

## Forward under, back on top

Next, come up one stitch length ahead of where you first came up.
Underneath, the needle has gone forward two stitch lengths.

Go back, and down in the hole at the end of the last stitch. The new
stitch meets the old one, with no gap.

Then repeat: forward underneath, back on top. Watch the line grow. The
grey dots are thread on the far side.

```figure
(define p '(70 90 40 90 100 90 70 90 130 90 100 90 160 90 130 90 190 90 160 90 220 90 190 90 250 90 220 90))
(define t (seconds))
(define n (cond ((= (said) 0) 3) ((= (said) 1) 4) (else (+ 1 (modulo (floor (* 1.2 t)) 14)))))
(still
  (sw-cloth 20 60 280 60 'right)
  (text 280 52 "right side" 'small 'right))
(sw-seq p n 200)
(text 160 160
  (cond ((= (said) 0) "up, two lengths ahead")
        ((= (said) 1) "back, into the last hole")
        ((= n 14) "done: one line")
        ((odd? n) "up: next, go back and down")
        (else "down: next, forward under"))
  'small 'centre)
```

---

## The wrong side

Turn the cloth over, top to bottom. On the wrong side, the stitches
look quite different.

Each one is twice as long as a stitch on top, because underneath the
needle goes forward two stitch lengths each time.

And they overlap, each one half over the next. So a backstitch uses
more thread than a running stitch.

```figure
(define p '(70 65 40 65 100 65 70 65 130 65 100 65 160 65 130 65 190 65 160 65 220 65 190 65 250 65 220 65))
(still
  (sw-cloth 20 40 280 50 'right)
  (text 280 34 "right side" 'small 'right)
  (sw-seq p 14 #f)
  (text 24 112 "wrong side, turned over" 'small 'left)
  (sw-cloth 20 120 280 60 'wrong)
  (for-range 0 13 (lambda (i)
    (if (odd? i) (sw-top (sw-x p i) 142 (sw-x p (+ i 1)) 156))))
  (sw-knot 70 142))
(if (>= (said) 1) (text 160 198 "on top: 1 length; under: 2" 'small 'centre))
(if (>= (said) 2) (text 160 214 "they overlap: more thread" 'small 'centre 'bold))
```

---

## Like a machine's line

On the right side, a backstitch looks much like the stitching of a
sewing machine: one line of stitches, end to end.

So it is the stitch for mending a seam that has come open. Sew over the
gap by hand, starting and ending a little way into the good stitches on
each side.

```figure
(still
  (sw-cloth 20 60 280 90 'right)
  (text 160 48 "a line of machine stitches" 'small 'centre)
  (for-range 0 7 (lambda (i) (sw-top (+ 30 (* 10 i)) 105 (+ 38 (* 10 i)) 105)))
  (for-range 0 7 (lambda (i) (sw-top (+ 220 (* 10 i)) 105 (+ 228 (* 10 i)) 105))))
(if (= (said) 0)
  (begin
    (rect 120 102 80 6 'paper)
    (text 160 178 "the seam has come open" 'small 'centre))
  (begin
    (sw-top 84 105 236 105)
    (for-range 0 6 (lambda (i) (sw-hole (+ 84 (* 30 i)) 105)))
    (text 160 178 "backstitched over the gap" 'small 'centre 'bold)
    (text 160 200 "into the good stitches" 'small 'centre)))
```

---

## Why it is strong

Pull hard on a seam sewn with a running stitch, and it can open a
little at every gap.

A backstitch has no gaps, and each stitch is held by the next one. So
the seam stays closed when it is pulled.

Use it for seams that will be pulled, like the seams of clothes or of a
bag for books, and for mending them.

```figure
(define t (seconds))
(define h (* 3 (+ 1 (sin (* 3 t)))))
(still
  (sw-cloth 30 90 260 30 'right)
  (sw-cloth 30 120 260 30 'right)
  (arrow 160 86 160 62 'ink 1.5)
  (arrow 160 154 160 178 'ink 1.5))
(if (= (said) 0)
  (begin
    (for-range 0 8 (lambda (i) (sw-top (+ 44 (* 32 i)) 120 (+ 60 (* 32 i)) 120)))
    (for-range 0 8 (lambda (i) (rect (+ 62 (* 32 i)) (- 120 h) 12 (* 2 h) 'paper)))
    (text 160 46 "running stitch: opens" 'small 'centre))
  (begin
    (sw-top 44 120 276 120)
    (for-range 0 9 (lambda (i) (sw-hole (+ 44 (* 29 i)) 120)))
    (text 160 46 "backstitch: stays closed" 'small 'centre 'bold)))
(if (>= (said) 2) (text 160 204 "for seams that are pulled" 'small 'centre))
```

---

## An example, slowly

A seam 3 inches long is backstitched with stitches an eighth of an inch
long. How many stitches is that?

On top, the stitches touch end to end, so their lengths add up to the
whole seam.

Each inch holds 8 stitches of an eighth of an inch. So 3 inches hold 3
times 8, which is 24 stitches.

Do not stop at 8. That only fills the first inch.

```figure
(still
  (text 160 44 "3 in, stitches of 1/8 in" 'body 'centre 'bold)
  (line 40 128 250 128 'ink 1)
  (for-range 0 4 (lambda (i)
    (line (+ 40 (* 70 i)) 122 (+ 40 (* 70 i)) 134 'ink 1)
    (text (+ 40 (* 70 i)) 152 (if (= i 0) "0" (string-append (fmt i 0) " in")) 'small 'centre))))
(if (>= (said) 1)
  (begin
    (sw-top 40 104 250 104)
    (for-range 0 25 (lambda (i) (sw-hole (+ 40 (* 8.75 i)) 104)))))
(if (>= (said) 2)
  (begin
    (text 75 84 "8 per inch" 'small 'centre)
    (text 160 184 "3 x 8 = 24 stitches" 'body 'centre 'bold)))
(if (>= (said) 3)
  (begin
    (frame 36 96 78 16 'warm 2)
    (text 160 208 "8 is only the first inch" 'small 'centre)))
```

---

## In short

A backstitch goes back on top and forward underneath.

One unbroken line: the strongest hand stitch for a seam.

```figure
(still (text 160 40 "In short" 'centre 'body 'bold))
(text 160 100 "back on top, forward under" 'small 'centre)
(if (>= (said) 1) (text 160 140 "one line: strong seams" 'small 'centre 'bold))
```
