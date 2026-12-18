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

# Lecture

## A stitch to be seen

The blanket stitch covers an edge with a row of upright stitches. A
line of thread joins them, lying along the edge.

It finishes the edge of a blanket or a piece of felt. And it looks
good, so it is often sewn in a bright thread, on purpose, to be seen.

You may have seen it round the edge of a fleece blanket, or holding the
edges of a felt toy. Here is how it is made, one stitch at a time.

```figure
(define (lx k) (+ 40 (* 36 k)))
(still
  (sw-cloth 20 40 280 110 'right)
  (line 20 150 300 150 'ink 3)
  (sw-hole 22 150)
  (for-range 0 7 (lambda (k)
    (sw-hole (lx k) 124)
    (sw-top (if (= k 0) 22 (lx (- k 1))) 150 (lx k) 150)
    (sw-top (lx k) 150 (lx k) 124)))
  (text 160 180 "upright stitches, joined" 'small 'centre))
(if (>= (said) 1) (text 160 204 "often a bright thread" 'small 'centre 'bold))
```

---

## Getting started

Here the edge is at the bottom, and you sew from left to right.

Come out right at the edge, from the wrong side. The knot stays behind
the cloth, out of sight.

```figure
(still
  (sw-cloth 20 40 280 110 'right)
  (line 20 150 300 150 'ink 3)
  (text 280 176 "the edge" 'small 'right)
  (arrow 40 176 180 176 'ink 1.5)
  (text 110 200 "left to right" 'small 'centre))
(if (>= (said) 1)
  (begin
    (sw-thread '(22 150 18 176))
    (sw-hole 22 150)
    (rect 46 86 154 16 'paper)
    (text 52 98 "out at the edge" 'small 'left 'bold)
    (line 50 104 26 146 'ink 1)))
```

---

## In, out, under, pull

A little to the right, push the needle in from the right side, about a
quarter of an inch in from the edge.

Bring its point out beyond the edge, behind the cloth.

Pass the thread under the point of the needle.

Pull the needle through. The loop tightens, and the thread lies along
the edge.

```figure
(still
  (sw-cloth 20 40 280 110 'right)
  (line 20 150 300 150 'ink 3)
  (sw-hole 22 150)
  (text 280 176 "edge" 'small 'right))
(if (< (said) 3)
  (begin
    (if (>= (said) 2)
      (sw-thread '(22 150 50 160 54 140 43 121))
      (sw-thread '(22 150 18 176)))
    (sw-needle 40 164 -90)
    (rect 35 127 10 20 'cool)
    (line 35 150 45 150 'ink 3)
    (sw-hole 40 124))
  (begin
    (sw-top 22 150 40 150)
    (sw-top 40 150 40 124)
    (sw-hole 40 124)))
(text 160 204
  (cond ((= (said) 0) "in from the front, 1/4 in up")
        ((= (said) 1) "point out past the edge")
        ((= (said) 2) "thread under the point")
        (else "pulled: along the edge"))
  'small 'centre)
```

---

## Again and again

Then repeat, moving a little to the right each time: in from the front,
out past the edge, thread under the point, and pull.

Only the first stitch comes up from the wrong side. Every other one
goes in from the right side, the side you are looking at.

Each pull lays down one more piece of the line along the edge, from the
last upright to the new one.

```figure
(define s (+ 1 (modulo (floor (* 0.8 (seconds))) 7)))
(define (lx k) (+ 40 (* 36 k)))
(still
  (sw-cloth 20 40 280 110 'right)
  (line 20 150 300 150 'ink 3)
  (sw-hole 22 150))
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
(text 160 204
  (cond ((= (said) 0) "in, out, under, pull")
        ((= (said) 1) "in from the front, every time")
        (else "each pull: more of the line"))
  'small 'centre)
```

---

## Even stitches

Keep the upright stitches all the same height, and the same distance
apart.

A light pencil line, a quarter of an inch from the edge, helps you keep
the height.

Pull each stitch just snug. The line of thread should sit on the edge,
not curl it up.

```figure
(define (lx k) (+ 40 (* 36 k)))
(still
  (sw-cloth 20 40 280 110 'right)
  (line 20 150 300 150 'ink 3)
  (sw-hole 22 150)
  (for-range 0 7 (lambda (k)
    (sw-hole (lx k) 124)
    (sw-top (if (= k 0) 22 (lx (- k 1))) 150 (lx k) 150)
    (sw-top (lx k) 150 (lx k) 124))))
(if (>= (said) 1)
  (for-range 0 28 (lambda (i) (line (+ 22 (* 10 i)) 124 (+ 27 (* 10 i)) 124 'ink 1))))
(text 160 190
  (cond ((= (said) 0) "same height, same spacing")
        ((= (said) 1) "a pencil line, 1/4 in up")
        (else "snug: it sits on the edge"))
  'small 'centre)
```

---

## Counting stitches

Here is a sum. An edge 2 inches long gets upright stitches half an
inch apart, with one at each end. How many uprights?

Two inches hold 4 spaces of half an inch.

There is an upright at each end of every space, and spaces side by side
share one. So there is one more upright than spaces: 5.

The common slip is to answer 4. That counts the spaces, not the
stitches.

```figure
(still
  (text 160 44 "2 in, every 1/2 in" 'body 'centre 'bold)
  (line 40 150 280 150 'ink 3))
(if (>= (said) 1)
  (for-range 0 4 (lambda (i) (text (+ 70 (* 60 i)) 172 (fmt (+ i 1) 0) 'small 'centre))))
(if (>= (said) 2)
  (begin
    (sw-top 40 150 280 150)
    (for-range 0 5 (lambda (i)
      (let ((x (+ 40 (* 60 i))))
        (sw-top x 150 x 104)
        (sw-hole x 104)
        (text x 90 (fmt (+ i 1) 0) 'small 'centre 'bold))))))
(text 160 204
  (cond ((= (said) 0) "how many uprights?")
        ((= (said) 1) "4 spaces")
        ((= (said) 2) "5 uprights: one more")
        (else "not 4: that counts spaces"))
  'small 'centre)
```

---

## Not an overcast

Do not mix it up with the overcast stitch. That one wraps over the edge
in slants, with nothing lying along the edge.

In the blanket stitch, the thread you pass under the needle's point is
what becomes the line along the edge.

```figure
(still
  (sw-cloth 20 40 280 50 'right)
  (line 20 90 300 90 'ink 3)
  (for-range 0 8 (lambda (k)
    (let ((x (+ 40 (* 32 k)))) (sw-top x 74 (+ x 14) 90))))
  (sw-cloth 20 130 280 50 'right)
  (line 20 180 300 180 'ink 3)
  (sw-top 22 180 256 180)
  (for-range 0 7 (lambda (k)
    (let ((x (+ 40 (* 36 k)))) (sw-top x 180 x 154) (sw-hole x 154)))))
(text 160 114 "overcast: slants only" 'small 'centre)
(if (>= (said) 1) (text 160 206 "blanket: a line along the edge" 'small 'centre 'bold))
```

---

## In short

In from the front, out past the edge, thread under the point.

Upright stitches, joined along the edge.

```figure
(still (text 160 40 "In short" 'centre 'body 'bold))
(text 160 100 "in front, out past, thread under" 'small 'centre)
(if (>= (said) 1) (text 160 140 "uprights, joined along the edge" 'small 'centre 'bold))
```
