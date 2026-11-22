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
