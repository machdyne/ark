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
