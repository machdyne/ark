# Darning a sock

```lesson
(objective "Darn a hole in a sock by weaving thread over and under across it.")
(minutes 25)
(keywords "darning" "darning egg")
```

**Darning** mends a hole by weaving new threads across it, so that the
threads make a small piece of new cloth in the hole. It suits knitted
things that rub through, such as the heel or toe of a sock.

You need yarn or thick thread about as thick as the sock's, a needle
with a big eye, and something smooth and round to stretch the sock over:
a **darning egg** is made for this, but a tennis ball works too.

Put the darning egg inside the sock, under the hole, so the sock lies
smooth and just a little stretched.

```check
(choice
  (ask "Why put a darning egg inside the sock under the hole?")
  (right "It holds the sock smooth and in shape while you weave")
  (wrong "To stop the needle going through both sides of the sock"
    "It does that too, but its main job is to keep the knitting smooth and in its shape, so the darn is flat.")
  (wrong "To make the hole bigger, so it is easier to reach"
    "The sock should be only a little stretched. Stretching the hole wide makes a darn that puckers later.")
  (hint "What shape should the mended sock be?"))
```

---

## First rows: one way

1. Start in good knitting, about 1/2 inch (1 cm) from the hole. You do
   not need a knot: take 2 or 3 small running stitches to hold the end.
2. Sew rows of small running stitches up and down, side by side,
   carrying the yarn straight across the hole and on into the good
   knitting beyond it.
3. At the end of each row, leave a tiny loop, so the darn can stretch.

Now the hole is crossed by a row of threads all going one way.

```check
(choice
  (ask "Why do the rows start and end in good knitting, past the hole?")
  (right "The knitting round a hole is weak, and the darn must hold on to strong knitting")
  (wrong "To make the darn look bigger"
    "Size is not the aim. Rows that reach into good knitting anchor the darn where the sock is still strong.")
  (wrong "It does not matter where they end"
    "Rows that end right at the hole pull out of the weak edge. Carry them into good knitting.")
  (hint "Where is the sock still strong?"))
```

---

## Then weave across

Turn the sock a quarter turn. Now weave the yarn across the first
threads: over one, under the next, over, under, all the way. On the next
row, go under the threads you went over, and over the ones you went
under. Keep going until the hole is filled.

Move the slider to weave.

```figure
(define s (slider 'rows 0 11 4 "Rows woven" 1))
(sw-cloth 20 30 280 180 'right)
(sw-tag 24 26 "the sock, over the darning egg" 'left)
(circle 160 120 46 'paper)
(ring 160 120 46 'ink 1)
(define (vx j) (+ 110 (* j 10)))
(define (ry r) (+ 70 (* r 10)))
(define (half d) (if (< (* d d) 2116) (sqrt (- 2116 (* d d))) 0))
; in the good knitting the yarn goes in small running stitches
(define (run-v x a b) (for-range 0 (/ (- b a) 10) (lambda (k) (sw-top x (+ a (* k 10)) x (+ a (* k 10) 6)))))
(define (run-h y a b) (for-range 0 (/ (- b a) 10) (lambda (k) (sw-top (+ a (* k 10)) y (+ a (* k 10) 6) y))))
(for-range 0 11 (lambda (j)
  (let* ((x (vx j)) (c (half (- x 160))))
    (run-v x 60 (- 120 c))
    (if (> c 0) (sw-top x (- 120 c) x (+ 120 c)))
    (run-v x (+ 120 c) 180))))
(for-range 0 s (lambda (r)
  (let* ((y (ry r)) (c (half (- y 120))))
    (run-h y 100 (- 160 c))
    (if (> c 0) (sw-top (- 160 c) y (+ 160 c) y))
    (run-h y (+ 160 c) 220)
    (for-range 0 11 (lambda (j)
      (let ((d (- (vx j) 160)))
        (if (and (odd? (+ r j)) (< (* d d) (* c c)))
            (sw-top (vx j) (- y 4) (vx j) (+ y 4)))))))))
(sw-tag 160 200 "the hole: woven over and under" 'centre)
(sw-tag 296 48 "dashes: small running stitches" 'right)
(caption (if (= s 0) "Threads one way across the hole" (string-append (fmt s 0) (if (= s 1) " row" " rows") " woven over and under")))
```

```check
(choice
  (ask "Your first woven row went over thread 1, under thread 2, over thread 3. How does the next row start at thread 1?")
  (right "Under thread 1")
  (wrong "Over thread 1, the same as before"
    "If every row goes the same way, the rows are not locked together and slide apart. Each row does the opposite of the one before.")
  (wrong "Over threads 1 and 2"
    "Going over two threads leaves loose floats. Weave over one, under one, starting the opposite way to the row before.")
  (hint "Look at two rows next to each other in the figure."))
```

---

## Worked example

```example
(example
  (problem "A woven row goes under the 1st thread, over the 2nd, under the 3rd, and so on. What does it do at the 6th thread?")
  (step "Under on odd threads: 1st, 3rd, 5th.")
  (step "Over on even threads: 2nd, 4th, 6th.")
  (step (choice (ask "So at the 6th thread, the row goes ...")
    (right "Over it")
    (wrong "Under it" "The 6th is an even thread, and this row goes over the even ones.")))
  (answer "Over the 6th thread."))
```

```check
(choice
  (ask "The next row starts over the 1st thread. What does it do at the 4th thread?")
  (right "Under it")
  (wrong "Over it"
    "This row goes over the odd threads (1st, 3rd, 5th) and under the even ones. The 4th is even.")
  (hint "Over, under, over: count to 4."))
```

---

## Practice

```check
(choice
  (ask "You pull every row of a darn tight. When the sock is worn, the darn feels hard and the knitting round it puckers. What went wrong?")
  (right "The rows were pulled too tight, with no loops to let it stretch")
  (wrong "The yarn was too thick"
    "Thick yarn makes a thick darn, but the puckering comes from rows pulled tight. Leave small loops at the turns.")
  (wrong "There were too many rows"
    "The hole needs to be filled. The trouble is the tension: tight rows cannot stretch with the knitting.")
  (hint "Knitting stretches. Does a tight darn?"))
```

```check
(choice
  (ask "Which hole suits darning best?")
  (right "A hole worn through the heel of a wool sock")
  (wrong "A long split along the seam of a shirt"
    "A split seam is mended by sewing the seam again, with a backstitch. Darning fills holes in knitting.")
  (wrong "A torn-off button"
    "A button is sewn back on. Darning weaves new threads across a hole.")
  (hint "Darning makes new cloth in a hole."))
```

---

So: darning weaves yarn across a hole, first rows one way into good
knitting, then over and under the other way, each row the opposite of the
last.

# Lecture

## New cloth in a hole

Darning mends a hole by weaving new threads across it. The threads make
a small piece of new cloth, right in the hole.

It suits knitted things that rub through, like the heel or the toe of a
sock.

```figure
(still
  (poly '(120 40 180 40 180 120 256 120 278 136 274 160 130 160 114 146) 'cool)
  (path '(120 40 180 40 180 120 256 120 278 136 274 160 130 160 114 146 120 40) 'ink 1.5)
  (circle 134 144 10 'paper)
  (ring 134 144 10 'ink 1))
(if (>= (said) 1)
  (begin
    (circle 262 142 8 'paper)
    (ring 262 142 8 'ink 1)
    (text 134 190 "heel" 'small 'centre)
    (text 262 190 "toe" 'small 'centre)))
(text 160 212 (if (= (said) 0) "weave across the hole" "they rub through") 'small 'centre 'bold)
```

---

## What you need

You need yarn or thick thread, about as thick as the sock's own, and a
needle with a big eye for it.

You also need something smooth and round to stretch the sock over. A
darning egg is made for this, but a tennis ball works too.

Put it inside the sock, under the hole. The sock should lie smooth, and
just a little stretched.

```figure
(still
  (poly '(30 70 170 70 194 74 170 78 30 78 24 74) 'ink)
  (poly '(36 72 70 72 74 74 70 76 36 76 34 74) 'paper)
  (sw-thread '(52 74 40 100 30 130))
  (text 100 56 "a big eye" 'small 'centre))
(if (>= (said) 1)
  (begin
    (circle 230 130 36 'grey)
    (ring 230 130 36 'ink 1.5)
    (text 230 196 "darning egg" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (arc 230 130 41 10 80 'ink 4)
    (arc 230 130 41 100 170 'ink 4)
    (text 110 160 "smooth, a little" 'small 'centre)
    (text 110 178 "stretched" 'small 'centre)))
```

---

## Start in good knitting

Start in good knitting, about half an inch from the hole. That is
about 1 centimeter.

You do not need a knot. Take two or three small running stitches to
hold the end.

The knitting right round a hole is weak. The darn must hold on to
strong knitting.

```figure
(still
  (sw-cloth 20 30 280 160 'right)
  (circle 160 110 46 'paper)
  (ring 160 110 46 'ink 1))
(sw-next 110 50)
(if (>= (said) 1)
  (for-range 0 3 (lambda (k) (sw-top 98 (+ 38 (* 7 k)) 98 (+ 42 (* 7 k))))))
(if (>= (said) 2) (ring 160 110 56 'grey 3))
(text 160 212
  (cond ((= (said) 0) "start 1/2 in from the hole")
        ((= (said) 1) "no knot: small stitches")
        (else "weak round the hole"))
  'small 'centre)
```

---

## Rows one way

Sew rows of small running stitches up and down, side by side.

Carry the yarn straight across the hole, and on into the good knitting
beyond it.

At the end of each row, leave a tiny loop as you turn. Then the darn
can stretch, as the knitting does.

Now the hole is crossed by rows of yarn, all going one way.

```figure
(define (half d) (if (< (* d d) 2116) (sqrt (- 2116 (* d d))) 0))
(define (vx j) (+ 110 (* j 10)))
(define (run-v x a b) (for-range 0 (/ (- b a) 10) (lambda (k) (sw-top x (+ a (* k 10)) x (+ a (* k 10) 6)))))
(define nr (cond ((= (said) 0) 3) ((= (said) 1) 6) (else 11)))
(still
  (sw-cloth 20 30 280 160 'right)
  (circle 160 110 46 'paper)
  (ring 160 110 46 'ink 1))
(for-range 0 nr (lambda (j)
  (let* ((x (vx j)) (c (half (- x 160))))
    (run-v x 50 (- 110 c))
    (if (> c 0) (sw-top x (- 110 c) x (+ 110 c)))
    (run-v x (+ 110 c) 170))))
(if (>= (said) 2)
  (for-range 0 (- nr 1) (lambda (j)
    (if (even? j)
      (arc (+ (vx j) 5) 172 5 180 360 'ink 2)
      (arc (+ (vx j) 5) 48 5 0 180 'ink 2)))))
(text 160 212
  (cond ((= (said) 0) "rows of small running stitches")
        ((= (said) 1) "straight across the hole")
        ((= (said) 2) "a tiny loop at each turn")
        (else "all one way"))
  'small 'centre)
```

---

## Then weave across

Now turn the sock a quarter turn. The new rows go across the first
ones.

Weave the yarn over one thread, under the next, over, under, all the
way across.

On the next row, go under the threads you went over, and over the ones
you went under. Keep going until the hole is filled.

```figure
(define (half d) (if (< (* d d) 2116) (sqrt (- 2116 (* d d))) 0))
(define (vx j) (+ 110 (* j 10)))
(define (ry r) (+ 60 (* r 10)))
(define (run-v x a b) (for-range 0 (/ (- b a) 10) (lambda (k) (sw-top x (+ a (* k 10)) x (+ a (* k 10) 6)))))
(define (run-h y a b) (for-range 0 (/ (- b a) 10) (lambda (k) (sw-top (+ a (* k 10)) y (+ a (* k 10) 6) y))))
(define s (cond ((= (said) 0) 0) ((= (said) 1) 1) (else (+ 1 (modulo (floor (* 1.5 (seconds))) 11)))))
(still
  (sw-cloth 20 30 280 160 'right)
  (circle 160 110 46 'paper)
  (ring 160 110 46 'ink 1)
  (for-range 0 11 (lambda (j)
    (let* ((x (vx j)) (c (half (- x 160))))
      (run-v x 50 (- 110 c))
      (if (> c 0) (sw-top x (- 110 c) x (+ 110 c)))
      (run-v x (+ 110 c) 170)))))
(for-range 0 s (lambda (r)
  (let* ((y (ry r)) (c (half (- y 110))))
    (run-h y 100 (- 160 c))
    (if (> c 0) (sw-top (- 160 c) y (+ 160 c) y))
    (run-h y (+ 160 c) 220)
    (for-range 0 11 (lambda (j)
      (let ((d (- (vx j) 160)))
        (if (and (odd? (+ r j)) (< (* d d) (* c c)))
            (sw-top (vx j) (- y 4) (vx j) (+ y 4)))))))))
(text 160 212
  (cond ((= (said) 0) "a quarter turn")
        ((= (said) 1) "over one, under one")
        (else "each row the opposite"))
  'small 'centre)
```

---

## Why opposite?

Why must each row do the opposite of the one before?

If every row went the same way, the rows would only lie side by side.
Nothing would lock them together, and they would slide apart.

Opposite rows grip each thread from both sides. That is what holds
woven cloth together.

```figure
(define (row y over-odd)
  (sw-top 50 y 270 y)
  (for-range 0 5 (lambda (j)
    (if (eq? over-odd (odd? j))
      (sw-top (+ 80 (* 40 j)) (- y 9) (+ 80 (* 40 j)) (+ y 9))))))
(still
  (text 160 40 "close up" 'small 'centre)
  (for-range 0 5 (lambda (j) (sw-top (+ 80 (* 40 j)) 56 (+ 80 (* 40 j)) 180))))
(row 100 #t)
(if (= (said) 1) (row 140 #t))
(if (>= (said) 2) (row 140 #f))
(text 160 210
  (cond ((= (said) 0) "the next row: which way?")
        ((= (said) 1) "the same way: it slides")
        (else "opposite: locked"))
  'small 'centre 'bold)
```

---

## An example, slowly

A row goes under the first thread, over the second, under the third,
and so on. What does it do at the sixth thread?

It goes under the odd threads: the first, third and fifth. And it goes
over the even ones: the second, fourth and sixth.

So at the sixth thread, it goes over.

```figure
(still
  (for-range 0 6 (lambda (i)
    (sw-top (+ 60 (* 40 i)) 56 (+ 60 (* 40 i)) 136)
    (text (+ 60 (* 40 i)) 46 (fmt (+ i 1) 0) 'small 'centre)))
  (sw-top 40 96 280 96)
  (for-range 0 3 (lambda (i)
    (sw-top (+ 60 (* 80 i)) 86 (+ 60 (* 80 i)) 106))))
(if (>= (said) 1)
  (for-range 0 6 (lambda (i)
    (text (+ 60 (* 40 i)) (if (even? i) 158 176) (if (even? i) "under" "over") 'small 'centre))))
(if (>= (said) 2)
  (begin
    (ring 260 96 13 'ink 2)
    (text 160 206 "the 6th: over" 'small 'centre 'bold)))
```

---

## Not too tight

Pull every row tight, and the darn ends up hard. When the sock is worn,
the knitting round it puckers.

The tiny loops at the turns stop that. Knitting stretches, and the darn
must stretch with it.

```figure
(still
  (sw-cloth 30 50 120 120 'right)
  (rect 65 85 50 50 'grey) (frame 65 85 50 50 'ink 1.5)
  (for-range 0 4 (lambda (i)
    (path (list (+ 70 (* 12 i)) 85 (+ 66 (* 12 i)) 74 (+ 72 (* 12 i)) 64 (+ 68 (* 12 i)) 54) 'ink 1)
    (path (list (+ 70 (* 12 i)) 135 (+ 66 (* 12 i)) 146 (+ 72 (* 12 i)) 156 (+ 68 (* 12 i)) 166) 'ink 1)))
  (text 90 196 "tight: puckers" 'small 'centre))
(if (>= (said) 1)
  (begin
    (sw-cloth 170 50 120 120 'right)
    (rect 205 85 50 50 'grey) (frame 205 85 50 50 'ink 1.5)
    (for-range 0 4 (lambda (i)
      (arc (+ 211 (* 12 i)) 85 4 0 180 'ink 1.5)
      (arc (+ 211 (* 12 i)) 135 4 180 360 'ink 1.5)))
    (text 230 196 "loops: flat" 'small 'centre 'bold)))
```

---

## In short

Rows go one way first, into good knitting.

Then weave over and under, each row the opposite of the last.

```figure
(still (text 160 40 "In short" 'centre 'body 'bold))
(text 160 100 "first rows: into good knitting" 'small 'centre)
(if (>= (said) 1) (text 160 140 "then over, under, opposite" 'small 'centre 'bold))
```
