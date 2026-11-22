# Blanket stitch

```lesson
(objective "Sew a blanket stitch along an edge, with the thread looped along the edge.")
(minutes 20)
(keywords "blanket stitch")
```

The **blanket stitch** covers an edge with a row of upright stitches,
joined by a line of thread that lies along the edge. It finishes the
edge of a blanket or a piece of felt, and it looks good, so it is often
sewn in a bright thread on purpose.

Here the edge is at the bottom, and you sew from left to right:

1. Come out at the edge, from the wrong side.
2. A little to the right, push the needle in from the right side, about
   1/4 inch (6 mm) in from the edge. Bring its point out beyond the
   edge, behind the cloth.
3. Pass the thread under the point of the needle.
4. Pull the needle through: the thread lies along the edge. Repeat.

```figure
(define s (slider 'step 1 7 4 "Stitches" 1))
(define (lx k) (+ 40 (* 36 k)))
(sw-cloth 20 40 280 110 'right)
(line 20 150 300 150 'ink 3)
(sw-tag 24 36 "right side" 'left)
(sw-tag 300 172 "edge" 'right)
(sw-hole 22 150)
(for-range 0 s (lambda (k)
  (sw-hole (lx k) 124)
  (sw-top (if (= k 0) 22 (lx (- k 1))) 150 (lx k) 150)
  (sw-top (lx k) 150 (lx k) 124)))
(if (< s 7)
    (let ((x (lx s)) (b (lx (- s 1))))
      (sw-thread (list b 150 (+ x 10) 160 (+ x 14) 140 (+ x 3) 121))
      (sw-needle x 164 -90)
      (rect (- x 5) 127 10 20 'cool)
      (line (- x 5) 150 (+ x 5) 150 'ink 3)
      (sw-hole x 124)))
(caption (if (= s 7) "Upright stitches, joined along the edge" "In from the front, out past the edge, thread under the point"))
```

```sources
(source "Reader's Digest Complete Guide to Sewing (Reader's Digest Association, 1976): hand stitches, the blanket stitch")
```

```check
(choice
  (ask "What makes the line of thread that lies along the edge?")
  (right "Passing the thread under the needle's point before pulling through")
  (wrong "A second row of running stitch along the edge"
    "There is only one thread and one row. The thread passed under the needle's point is what gets pulled into a line along the edge.")
  (wrong "Wrapping the thread over the edge, as in overcasting"
    "Overcasting gives slanted stitches with nothing along the edge. In a blanket stitch, the thread under the point forms a loop that becomes the line along the edge.")
  (hint "Look at step 3 of the list."))
```

---

## Even stitches

Keep the upright stitches the same height and the same distance apart.
A light pencil line, 1/4 inch from the edge, helps you keep the height.
Pull each stitch just snug: the line along the edge should sit on the
edge, not curl it.

```check
(choice
  (ask "Your blanket stitch makes the edge curl up. What is the likely cause?")
  (right "The stitches are pulled too tight")
  (wrong "The stitches are too far apart"
    "Wide spacing looks uneven, but it does not curl the edge. Pulling too tight draws the edge in and makes it curl.")
  (wrong "The thread is too thick"
    "Thick thread is fine for a blanket stitch. Curling comes from pulling each stitch too tight.")
  (hint "What does a tight thread do to cloth?"))
```

---

## Counting stitches

```example
(example
  (problem "You blanket stitch along an edge 2 inches long, with upright stitches 1/2 inch apart and one at each end. How many upright stitches?")
  (step "2 inches holds 4 spaces of 1/2 inch.")
  (step "There is an upright stitch at each end of every space, and neighboring spaces share one.")
  (step (number (ask "How many upright stitches?") (answer 5) (from "2/(1/2)+1")
    (wrong-if 4 "4 is the number of spaces. With a stitch at each end, there is one more stitch than spaces.")))
  (answer "5 upright stitches"))
```

```check
(number
  (ask "An edge is 6 inches long. Upright stitches go every 1/4 inch, with one at each end. How many upright stitches?")
  (answer 25) (from "6/(1/4)+1")
  (wrong-if 24 "24 is the number of spaces. With a stitch at each end, there is one more stitch than spaces.")
  (wrong-if 6 "That is the number of inches. Each inch has 4 spaces of 1/4 inch.")
  (hint "First count the 1/4-inch spaces in 6 inches.")
  (hint "24 spaces. How many stitches mark their ends?"))
```

---

## Practice

```check
(choice
  (ask "Which side does the needle go into the cloth from, for each upright stitch?")
  (right "The right side, the side you are looking at")
  (wrong "The wrong side, coming up toward you"
    "The needle goes in from the front, a little in from the edge, and its point comes out beyond the edge. Only the first stitch comes up from the wrong side.")
  (hint "Look at the needle in the figure, between steps."))
```

```check
(choice
  (ask "You want to finish the edge of a fleece blanket so that it looks decorative. Which stitch?")
  (right "Blanket stitch")
  (wrong "Ladder stitch"
    "A ladder stitch is hidden inside two folds; it does not show or cover an edge. A blanket stitch is made to be seen along an edge.")
  (wrong "Running stitch"
    "A running stitch goes along a line in the cloth and does not cover the edge. A blanket stitch covers it.")
  (hint "The stitch is named after the job."))
```

---

So: a blanket stitch goes in from the front, out past the edge, with the
thread under the needle's point, making upright stitches joined along the
edge.
