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
