# Machine stitches

```lesson
(objective "Sew a straight stitch and a zigzag stitch, and backstitch at the start and end of a seam.")
(minutes 25)
(keywords "lockstitch" "straight stitch" "zigzag stitch")
```

A home sewing machine makes a **lockstitch**: at every stitch, the
needle pushes a loop of the top thread down through the cloth, and the
machine passes the bobbin thread through that loop. The 2 threads lock
together between the layers of cloth.

So the top thread shows on top, the bobbin thread shows underneath, and
both sides look like an even line.

```figure
(define (ply x y w up)
  (rect x y w 6 (sw-fill up))
  (rect x (+ y 6) w 6 (sw-fill (if (eq? up 'wrong) 'right 'wrong)))
  (frame x y w 12 'ink 1))
(ply 20 100 280 'wrong)
(ply 20 112 280 'right)
(define (sx k) (+ 40 (* k 40)))
(line 40 128 280 128 'paper 7) (line 40 128 280 128 'grey 4)
(line 40 96 280 96 'paper 7) (line 40 96 280 96 'ink 3.5)
(for-range 0 7 (lambda (k)
  (let ((x (sx k)))
    (line x 112 x 128 'paper 6) (line x 113 x 128 'grey 3.5)
    (line x 96 x 112 'paper 6) (line x 96 x 111 'ink 3)
    (circle x 112 4 'paper) (ring x 112 3.5 'ink 2))))
(sw-tag 300 88 "top thread" 'right)
(sw-tag 300 146 "bobbin thread (grey)" 'right)
(sw-tag 24 88 "2 layers, cut through" 'left)
(sw-tag 160 178 "the threads lock between the layers" 'centre)
(line 160 168 160 118 'ink 1)
(caption "A lockstitch, cut along the seam")
```

```sources
(source "Reader's Digest Complete Guide to Sewing (Reader's Digest Association, 1976): the sewing machine")
```

```check
(choice
  (ask "In a lockstitch, where do the top thread and the bobbin thread lock together?")
  (right "Between the layers of cloth")
  (wrong "On top of the cloth"
    "If they locked on top, you would see knots there. The lock is pulled in between the layers, so both sides look smooth.")
  (wrong "They do not lock: each thread makes its own stitches"
    "The bobbin thread passes through each loop of the top thread. That link is the lock, and it is why the seam holds.")
  (hint "Look at the middle of the figure."))
```

---

## Straight stitch and stitch length

The **straight stitch** is the machine's basic stitch: one straight line,
for most seams. Its **stitch length** is how long each stitch is. Most
machines set it in millimeters; about 2.5 mm suits most ordinary sewing.
Longer stitches are easier to unpick; shorter ones hold more tightly.

```check
(number
  (ask "An inch is 25.4 mm. With a stitch length of 2.5 mm, about how many stitches are in 1 inch? (Give a whole number.)")
  (answer 10) (within 0.5)
  (from "25.4/2.5")
  (wrong-if 63.5 "That multiplies 25.4 by 2.5. Each stitch takes 2.5 mm of the inch, so divide.")
  (wrong-if 2.5 "That is the length of one stitch. Divide the inch into stitches of that length.")
  (hint "How many 2.5 mm stitches fit into 25.4 mm?")
  (hint "Work out 25.4 divided by 2.5."))
```

---

## Zigzag stitch

In a **zigzag stitch**, the needle swings from side to side as the cloth
moves, so the stitches go back and forth across a line. A zigzag can
stretch a little, so it suits knitted cloth that stretches. Sewn along a
raw edge, it wraps the edge and stops it fraying, as an overcast stitch
does by hand.

```figure
(define z (choice 'kind '("straight" "zigzag") "Stitch"))
(sw-cloth 20 40 280 120 'right)
(sw-tag 24 36 "right side" 'left)
(line 20 160 300 160 'ink 3)
(if (= z 0)
    (begin (sw-top 40 100 280 100)
           (for-range 0 13 (lambda (i) (sw-hole (+ 40 (* i 20)) 100))))
    (let loop ((x 40) (up #t))
      (if (< x 280)
          (begin
            (sw-top x (if up 142 163) (+ x 12) (if up 163 142))
            (loop (+ x 12) (not up))))))
(sw-tag 300 178 "raw edge" 'right)
(caption (if (= z 0) "Straight stitch: one line" "Zigzag along the raw edge: it wraps it"))
```

```check
(choice
  (ask "You are sewing a T-shirt made of stretchy knit cloth. Which stitch suits its seams better?")
  (right "Zigzag, because it can stretch with the cloth")
  (wrong "Straight stitch, because it is stronger"
    "A straight stitch cannot stretch. When the knit stretches, a straight seam can snap. A zigzag stretches a little with it.")
  (wrong "Either: they behave the same"
    "They do not: the zigzag's back-and-forth shape lets it stretch, and the straight line does not.")
  (hint "Which stitch can get longer when it is pulled?"))
```

---

## Backstitching at the ends

A machine seam can come undone from its ends. So at the start of a seam,
sew 3 or 4 stitches forward, then hold the reverse button or lever and
sew back over them, then go forward again. Do the same at the end. Your
machine's manual shows where its reverse control is.

```figure
(define s (slider 'step 1 3 3 "Step" 1))
(sw-cloth 20 50 280 110 'right)
(sw-tag 24 46 "right side" 'left)
(sw-top 40 100 100 100)
(arrow 40 82 100 82 'ink 1.5)
(sw-tag 70 74 "forward" 'centre)
(if (> s 1) (begin (sw-top 40 106 100 106) (arrow 100 122 40 122 'ink 1.5) (sw-tag 70 140 "back" 'centre)))
(if (> s 2) (begin (sw-top 40 112 260 112) (arrow 120 140 260 140 'ink 1.5) (sw-tag 190 134 "forward again: the seam" 'centre)))
(sw-tag 160 186 "drawn apart here: all 3 go along one line" 'centre)
(caption (list-ref '("1: 3 or 4 stitches forward" "2: reverse over them" "3: then forward along the seam") (- s 1)))
```

```check
(choice
  (ask "Why do you sew backward over the first few stitches?")
  (right "To lock the end of the seam so it does not come undone")
  (wrong "To make the seam longer"
    "Going back and forward again covers the same short length. It is there to lock the end so it cannot unravel.")
  (wrong "Because the machine cannot start going forward"
    "The machine starts forward easily. Backstitching is a choice you make, to lock the end.")
  (hint "What can happen to the end of a machine seam?"))
```

---

## Sewing a seam

```example
(example
  (problem "Sew a straight seam with a 5/8-inch seam allowance.")
  (step "Pin the pieces right sides together. Line up their edges with the 5/8 line on the needle plate.")
  (step "Turn the handwheel toward you to put the needle into the cloth, then lower the presser foot.")
  (step "Sew 3 or 4 stitches, reverse over them, then sew forward slowly, guiding the edge along the 5/8 line.")
  (step "Pull each pin out before it reaches the foot.")
  (step (choice (ask "At the end of the seam, what do you do before you cut the threads?")
    (right "Backstitch over the last few stitches")
    (wrong "Nothing: just lift the foot and cut" "A seam with an unlocked end can come undone. Backstitch at the end, as at the start.")))
  (answer "Backstitch, raise the needle and the foot, pull the cloth out, and cut the threads."))
```

```check
(choice
  (ask "A pin is coming up to the presser foot. What do you do?")
  (right "Stop and pull the pin out before the foot reaches it")
  (wrong "Sew over it slowly"
    "Sewing over a pin can hit it and break the needle, sending pieces flying. Pull it out first.")
  (wrong "Speed up so the needle misses it"
    "Speed makes a hit more likely and more dangerous. Stop and take the pin out.")
  (hint "Read the warning in the last lesson again."))
```

---

## Practice

```check
(choice
  (ask "Which stitch would you use to stop a raw edge fraying, on a machine with no special edge stitch?")
  (right "Zigzag along the edge")
  (wrong "Straight stitch along the edge"
    "A straight line does not wrap the edge, so threads can still slip out beside it. A zigzag wraps over the edge.")
  (wrong "Backstitching along the edge"
    "Backstitching only locks the ends of a seam. A zigzag along the edge is what wraps it.")
  (hint "Which stitch works like an overcast stitch by hand?"))
```

```check
(choice
  (ask "You want stitches that are easy to unpick later. Longer or shorter stitch length?")
  (right "Longer")
  (wrong "Shorter"
    "Short stitches hold tightly and are hard to unpick. Longer stitches pull out more easily.")
  (hint "Fewer, longer stitches mean fewer to pull out."))
```

```check
(text
  (ask "The kind of stitch a home machine makes, where 2 threads lock between the layers, is a ... (one word)")
  (accept "lockstitch") (accept "lock stitch") (accept "lock-stitch")
  (wrong-if "backstitch" "A backstitch is a hand stitch that goes back on top. The machine's 2-thread stitch is a lockstitch.")
  (hint "The 2 threads lock."))
```

---

So: a machine sews a lockstitch from 2 threads; use straight stitch for
most seams, zigzag for stretch and raw edges, and backstitch at both
ends.

# Lecture

## Two threads, locked

A home sewing machine makes a lockstitch, from two threads: the top
thread, and the bobbin thread underneath.

At every stitch, the needle pushes a loop of the top thread down
through the cloth.

Underneath, the machine passes the bobbin thread through that loop. The
two threads lock together, between the layers of cloth.

```figure
(define (ply x y w up)
  (rect x y w 6 (sw-fill up))
  (rect x (+ y 6) w 6 (sw-fill (if (eq? up 'wrong) 'right 'wrong)))
  (frame x y w 12 'ink 1))
(define (sx k) (+ 40 (* k 40)))
(still
  (ply 20 100 280 'wrong)
  (ply 20 112 280 'right)
  (text 24 84 "2 layers, cut through" 'small 'left)
  (line 40 96 280 96 'paper 7) (line 40 96 280 96 'ink 3.5)
  (line 40 128 280 128 'paper 7) (line 40 128 280 128 'grey 4)
  (text 280 84 "top thread" 'small 'right)
  (text 280 150 "bobbin thread" 'small 'right))
(if (>= (said) 1)
  (for-range 0 7 (lambda (k)
    (line (sx k) 96 (sx k) 112 'paper 6)
    (line (sx k) 96 (sx k) 111 'ink 3))))
(if (>= (said) 2)
  (begin
    (for-range 0 7 (lambda (k)
      (line (sx k) 112 (sx k) 128 'paper 6)
      (line (sx k) 113 (sx k) 128 'grey 3.5)
      (circle (sx k) 112 4 'paper)
      (ring (sx k) 112 3.5 'ink 2)))
    (line 160 168 160 118 'ink 1)))
(text 160 182 (if (< (said) 2) "a loop of top thread goes down" "they lock between the layers") 'small 'centre)
```

---

## Both sides even

So the top thread shows on top, and the bobbin thread shows
underneath.

The lock is pulled in between the layers. So both sides look like an
even line, with no knots showing.

```figure
(still
  (sw-cloth 20 50 280 50 'right)
  (sw-top 40 75 280 75)
  (for-range 0 13 (lambda (i) (sw-hole (+ 40 (* 20 i)) 75)))
  (text 160 122 "on top: the top thread" 'small 'centre)
  (sw-cloth 20 136 280 50 'wrong)
  (sw-top 40 161 280 161)
  (for-range 0 13 (lambda (i) (sw-hole (+ 40 (* 20 i)) 161)))
  (text 160 208 "underneath: the bobbin thread" 'small 'centre))
(if (>= (said) 1) (text 160 40 "both sides: an even line" 'small 'centre 'bold))
```

---

## The straight stitch

The straight stitch is the machine's basic stitch: one straight line.
You use it for most seams.

Its stitch length is how long each stitch is. Most machines set it in
millimeters, and about 2.5 millimeters suits most ordinary sewing.

```figure
(still
  (sw-cloth 20 50 280 90 'right)
  (sw-top 40 95 280 95)
  (for-range 0 13 (lambda (i) (sw-hole (+ 40 (* 20 i)) 95)))
  (text 160 166 "straight stitch: one line" 'small 'centre))
(if (>= (said) 1)
  (begin
    (rect 116 70 28 16 'paper)
    (line 120 78 140 78 'ink 1)
    (line 120 73 120 83 'ink 1)
    (line 140 73 140 83 'ink 1)
    (text 160 196 "stitch length: about 2.5 mm" 'small 'centre 'bold)))
```

---

## Longer or shorter

Longer stitches are easier to unpick, because there are fewer of them
to pull out.

Shorter stitches hold more tightly.

How many stitches of 2.5 millimeters fit in an inch? An inch is 25.4
millimeters, and 25.4 divided by 2.5 is about 10.

The slip here is to multiply instead. Each stitch uses up 2.5
millimeters of the inch, so you divide.

```figure
(still
  (text 24 64 "longer" 'small 'left)
  (sw-top 90 60 280 60)
  (for-range 0 6 (lambda (i) (sw-hole (+ 90 (* 38 i)) 60)))
  (text 24 104 "shorter" 'small 'left)
  (sw-top 90 100 280 100)
  (for-range 0 20 (lambda (i) (sw-hole (+ 90 (* 10 i)) 100))))
(text 185 84 "easy to unpick" 'small 'centre)
(if (>= (said) 1) (text 185 124 "holds tightly" 'small 'centre))
(if (>= (said) 2)
  (begin
    (line 40 164 40 176 'ink 1) (line 280 164 280 176 'ink 1)
    (text 160 158 "1 in = 25.4 mm" 'small 'centre)
    (sw-top 40 180 280 180)
    (for-range 0 11 (lambda (i) (sw-hole (+ 40 (* 24 i)) 180)))))
(if (= (said) 2) (text 160 208 "25.4 / 2.5 = about 10" 'small 'centre 'bold))
(if (>= (said) 3) (text 160 208 "divide, do not multiply" 'small 'centre 'bold))
```

---

## The zigzag

In a zigzag stitch, the needle swings from side to side as the cloth
moves along. So the stitches go back and forth across a line.

A zigzag can stretch a little, so it suits knitted cloth, which
stretches. A straight seam in a knit can snap when the cloth is
stretched.

```figure
(define t (seconds))
(define sc (if (>= (said) 1) (+ 1 (* 0.11 (+ 1 (sin (* 2 t))))) 1))
(sw-cloth (- 160 (* 110 sc)) 60 (* 220 sc) 80 'right)
(for-range 0 16 (lambda (i)
  (sw-top (+ 160 (* (- i 8) 12.5 sc)) (if (even? i) 85 115)
          (+ 160 (* (- i 7) 12.5 sc)) (if (even? i) 115 85))))
(text 160 170 "zigzag stitch" 'small 'centre)
(text 160 196 (if (= (said) 0) "the needle swings side to side" "it stretches: good for knits") 'small 'centre 'bold)
```

---

## Over a raw edge

Sewn along a raw edge, a zigzag wraps over the edge and stops it
fraying, just as an overcast stitch does by hand.

A straight stitch along the edge cannot do that. Threads can still slip
out beside it.

```figure
(still
  (sw-cloth 20 40 280 120 'right)
  (line 20 160 300 160 'ink 3)
  (text 280 182 "raw edge" 'small 'right)
  (for-range 0 20 (lambda (i)
    (let ((x (+ 40 (* 12 i))))
      (sw-top x (if (even? i) 142 163) (+ x 12) (if (even? i) 163 142))))))
(if (>= (said) 1)
  (begin
    (sw-top 40 90 280 90)
    (for-range 0 13 (lambda (i) (sw-hole (+ 40 (* 20 i)) 90)))))
(text 150 206 (if (= (said) 0) "zigzag: it wraps the edge" "straight: it cannot wrap") 'small 'centre 'bold)
```

---

## Lock the ends

A machine seam can come undone from its ends. So you lock them.

At the start, sew 3 or 4 stitches forward. Then hold the reverse
button or lever, and sew back over them.

Then go forward again, along the seam. Do the same at the end. Your
machine's manual shows where its reverse control is.

```figure
(define (lb x y s)
  (rect (- x (* 3.5 (string-length s)) 4) (- y 12) (+ 8 (* 7 (string-length s))) 16 'paper)
  (text x y s 'small 'centre))
(still (sw-cloth 20 50 280 110 'right))
(if (= (said) 0)
  (begin
    (sw-top 40 106 260 106)
    (sw-top 40 106 28 120)
    (lb 150 80 "an end can come undone")))
(if (>= (said) 1)
  (begin
    (sw-top 40 100 100 100)
    (arrow 40 82 100 82 'ink 1.5)
    (lb 70 74 "forward")
    (sw-top 40 106 100 106)
    (arrow 100 122 40 122 'ink 1.5)
    (lb 70 142 "back")))
(if (>= (said) 2)
  (begin
    (sw-top 40 112 260 112)
    (arrow 120 140 260 140 'ink 1.5)
    (lb 190 156 "forward again")))
(if (>= (said) 1) (text 160 186 "drawn apart: all on one line" 'small 'centre))
(if (>= (said) 2) (text 160 206 "the same at the end" 'small 'centre 'bold))
```

---

## A whole seam

Here is a whole seam, with a five eighths inch seam allowance. Pin the
pieces right sides together. Line up their edges with the five eighths
line on the needle plate.

Turn the handwheel toward you to put the needle into the cloth. Then
lower the presser foot.

Sew 3 or 4 stitches, reverse over them, then sew forward slowly, guiding
the edge along the line. Keep your fingers at the sides of the presser
foot, never in front of the needle.

At the end, backstitch. Raise the needle and the foot, pull the cloth
out, and cut the threads.

```figure
(still
  (rect 40 60 126 140 'paper) (frame 40 60 126 140 'ink 1)
  (sw-cloth 30 40 130 150 'wrong)
  (line 160 60 160 200 'ink 2)
  (text 160 214 "5/8 line" 'small 'centre)
  (rect 106 86 10 40 'grey) (frame 106 86 10 40 'ink 1.5)
  (rect 124 86 10 40 'grey) (frame 124 86 10 40 'ink 1.5)
  (circle 120 104 3 'ink)
  (text 176 60 "pinned, edge" 'small 'left)
  (text 176 78 "on the line" 'small 'left))
(if (< (said) 2)
  (begin
    (line 96 150 146 150 'ink 1.5) (circle 94 150 3.5 'ink)
    (line 96 176 146 176 'ink 1.5) (circle 94 176 3.5 'ink)))
(if (>= (said) 1)
  (begin
    (text 176 108 "needle down," 'small 'left)
    (text 176 126 "then the foot" 'small 'left)))
(if (>= (said) 2)
  (begin
    (sw-top 120 44 120 100)
    (circle 80 120 10 'grey) (ring 80 120 10 'ink 1.5)
    (circle 148 132 9 'grey) (ring 148 132 9 'ink 1.5)
    (text 176 152 "slow; fingers" 'small 'left)
    (text 176 170 "at the sides" 'small 'left 'bold)))
(if (>= (said) 3) (text 176 192 "backstitch end" 'small 'left))
```

---

## Pins out first

One rule matters most. When a pin comes up to the presser foot, stop,
and pull it out.

Sewing over a pin can hit it and break the needle, sending pieces
flying. Going faster only makes a hit more likely, and more dangerous.

And switch the machine off before you thread it, change the needle or
the foot, or reach under the foot.

```figure
(still
  (sw-cloth 30 60 260 110 'wrong)
  (rect 146 40 12 60 'grey) (frame 146 40 12 60 'ink 1.5)
  (rect 166 40 12 60 'grey) (frame 166 40 12 60 'ink 1.5)
  (circle 162 70 3 'ink))
(line 120 120 200 120 'ink 2)
(circle 118 120 4 'ink)
(arrow 112 140 64 140 'ink 1.5)
(text 160 196
  (cond ((= (said) 0) "stop: pull the pin out")
        ((= (said) 1) "a hit can break the needle")
        (else "switch off: thread, needle, foot"))
  'small 'centre 'bold)
```

---

## In short

Two threads lock between the layers.

Straight stitch for most seams, zigzag for stretch and raw edges.

Backstitch at both ends, and pins out first.

```figure
(still (text 160 40 "In short" 'centre 'body 'bold))
(text 160 90 "two threads, locked" 'small 'centre)
(if (>= (said) 1)
  (begin
    (text 160 126 "straight: most seams" 'small 'centre)
    (text 160 150 "zigzag: stretch, raw edges" 'small 'centre)))
(if (>= (said) 2) (text 160 186 "lock both ends; pins out" 'small 'centre 'bold))
```
