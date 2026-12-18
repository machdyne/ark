# Knots to start and finish

```lesson
(objective "Tell the right side of cloth from the wrong side, tie a knot at the end of the thread, and tie off when you finish.")
(minutes 25)
(keywords "right side (of cloth)" "wrong side (of cloth)" "quilter's knot" "tie off (sewing)")
```

Before you sew, you need a knot at the end of the thread, and you need
to know which side of the cloth it goes on.

Most cloth has two sides. The **right side** is the side meant to be
seen: the outside of a shirt, often the brighter side of a print. The
**wrong side** is the side that faces in. Knots and loose ends go on
the wrong side, where they do not show.

In the figures of this course the right side is drawn with dots and the
wrong side with slanted lines.

```figure
(poly '(30 30 290 30 290 150 170 210 30 210) 'cool)
(path '(30 30 290 30 290 150) 'ink 1.5)
(path '(170 210 30 210 30 30) 'ink 1.5)
(poly '(290 150 170 210 210 110) 'plant)
(path '(290 150 210 110 170 210 290 150) 'ink 1.5)
(sw-tag 100 110 "right side" 'centre)
(sw-tag 214 160 "wrong side" 'centre)
(caption "A corner folded back shows the wrong side")
```

```check
(choice
  (ask "You are mending a shirt. On which side should the knot in your thread end up?")
  (right "The wrong side, inside the shirt")
  (wrong "The right side, so you can find it again"
    "A knot on the right side shows, and it catches on things. Put it on the wrong side, inside, where nobody sees it.")
  (wrong "It does not matter"
    "It does: a knot on the outside is seen and can rub. Knots and ends go on the wrong side.")
  (hint "Which side of a shirt do other people see?"))
```

---

## A knot at the end

A plain knot tied with your fingers is often too small and slips through
the cloth. The **quilter's knot** is a neat knot that is easy to tie:

1. Thread the needle. Hold the end of the long thread against the
   needle, near its point.
2. Wrap the thread round the needle 3 times.
3. Pinch the wraps between thumb and finger, and pull the needle up
   through them, all the way along the thread.
4. The wraps tighten into a knot at the end.

```figure
(define s (slider 'step 1 4 1 "Step" 1))
(define (nd x)
  (poly (list x 116 (+ x 196) 116 (+ x 222) 120 (+ x 196) 124 x 124 (- x 4) 120) 'ink)
  (poly (list (+ x 8) 118.6 (+ x 40) 118.6 (+ x 42) 120 (+ x 40) 121.4 (+ x 8) 121.4 (+ x 6) 120) 'paper))
(define (wraps x)
  (for-range 0 3 (lambda (i) (sw-top (+ x (* i 8)) 128 (+ x (* i 8) 8) 112))))
(cond ((= s 1)
       (sw-thread '(56 120 40 150 60 200 150 214 220 200 226 150 222 122 214 116))
       (nd 30)
       (sw-tag 212 104 "the end, held here" 'centre))
      ((= s 2)
       (sw-thread '(56 120 40 150 60 200 150 214 220 200 230 160 220 128))
       (nd 30)
       (wraps 196)
       (sw-tag 210 100 "3 wraps" 'centre))
      ((= s 3)
       (sw-thread '(56 120 40 150 60 200 150 214 220 200 230 160 220 128))
       (nd 30)
       (wraps 196)
       (circle 212 120 16 'paper) (ring 212 120 16 'ink 1.2) (wraps 196)
       (sw-tag 212 96 "pinch" 'centre)
       (arrow 256 120 300 120 'ink 1.5)
       (sw-tag 290 140 "pull the needle" 'right))
      (else
       (nd 80)
       (sw-thread '(106 120 100 150 120 200 150 214 220 200 230 170 228 150))
       (sw-knot 228 148)
       (sw-tag 232 136 "the knot" 'left)))
(caption (list-ref '("1: hold the end against the needle" "2: wrap the thread round 3 times" "3: pinch the wraps, pull the needle through" "4: a knot at the end") (- s 1)))
```

```check
(choice
  (ask "Your quilter's knot pulls straight through the cloth. What should you try next time?")
  (right "More wraps round the needle, so the knot is bigger")
  (wrong "Fewer wraps, so the knot is tighter"
    "Fewer wraps make a smaller knot, which slips through even more easily. Add a wrap or two.")
  (wrong "Pull the needle through faster"
    "Speed does not change the knot's size. The number of wraps does: more wraps, bigger knot.")
  (hint "What decides how big the knot is?"))
```

---

## Starting to sew

Bring the needle up from the **wrong side** for the first stitch. The
knot then stops against the wrong side, out of sight.

The figure shows the cloth cut through, as if you looked at its edge.

```figure
(sw-layer 20 110 280 'right)
(line 20 110 300 110 'ink 1.5)
(sw-thread '(100 121 100 100 120 80 150 70 190 66))
(sw-knot 100 123)
(sw-needle 236 64 0)
(sw-tag 24 98 "right side (on top)" 'left)
(sw-tag 24 140 "wrong side (underneath)" 'left)
(sw-tag 108 150 "the knot" 'left)
(caption "The cloth seen cut through: the knot stays underneath")
```

```check
(choice
  (ask "For the first stitch, where does the needle go in?")
  (right "Into the wrong side, coming up through to the right side")
  (wrong "Into the right side, going down to the wrong side"
    "Then the knot would stop on the right side, where it shows. Start from the wrong side.")
  (hint "The knot stops on the side where the needle went in."))
```

---

## Tying off

When you finish, or when the thread runs short, you **tie off**: you
knot the thread on the wrong side so the stitches cannot pull out.

1. On the wrong side, take a tiny stitch through a few threads of the
   cloth, next to your last stitch. Do not pull it tight: leave a small
   loop.
2. Pass the needle through the loop, and pull it tight.
3. Do it once more, then cut the thread, leaving an end of about 1/4
   inch (6 mm).

```figure
(define s (slider 'step 1 3 1 "Step" 1))
(sw-cloth 20 40 280 150 'wrong)
(sw-tag 24 36 "wrong side" 'left)
(sw-under 70 150 90 150) (sw-under 110 150 130 150)
(sw-top 30 150 70 150) (sw-top 90 150 110 150)
(sw-hole 130 150) (sw-hole 170 112) (sw-hole 190 112)
(cond ((= s 1)
       (sw-needle-thread 200 112 0 130 150)
       (rect 173 106 14 12 'plant))
      ((= s 2)
       (sw-thread '(130 150 96 130 100 92 140 82 166 96 170 112))
       (sw-top 190 112 132 98)
       (sw-needle 92 78 150)
       (sw-thread '(100 92 140 82)))
      (else
       (sw-top 130 150 174 112)
       (sw-knot 180 112)
       (sw-top 182 114 194 128)))
(sw-tag 130 172 "last stitch" 'centre)
(caption (list-ref '("1: a tiny stitch beside the last one" "2: the needle through the loop" "3: pulled tight, then cut") (- s 1)))
```

```check
(choice
  (ask "Why do you leave a small loop on the tiny stitch?")
  (right "So the needle can go through it to make a knot")
  (wrong "So the stitch is loose and easy to undo later"
    "The loop is not left there. The needle goes through it and you pull it tight, which makes a knot that holds.")
  (wrong "To save thread"
    "A loop uses a little more thread, not less. It is there so the needle can pass through it and form the knot.")
  (hint "What does the needle do with the loop in step 2?"))
```

---

## Practice

```check
(choice
  (ask "You tie off on the right side of a pillow cover. What is wrong with that?")
  (right "The knot shows and can catch on things")
  (wrong "Nothing: a knot holds the same on either side"
    "It holds, but it shows. Knots belong on the wrong side, where they are hidden.")
  (wrong "Knots on the right side come undone"
    "A knot is just as strong on either side. The reason is that it shows on the right side.")
  (hint "Which side of the pillow cover do people see?"))
```

```check
(text
  (ask "To tie off, you pass the needle through a small ... (one word)")
  (accept "loop")
  (wrong-if "knot" "The knot is what you make. First you leave a loop in a tiny stitch, then pass the needle through it.")
  (hint "You leave it on purpose when you do not pull the tiny stitch tight."))
```

```check
(number
  (ask "You leave a 1/4-inch end each time you tie off. You tie off 8 times. How many inches of thread is that in ends?")
  (answer 2) (unit "in") (from "8*(1/4)")
  (wrong-if 32 "That is 8 times 4. Each end is a quarter of an inch, so 4 ends make 1 inch.")
  (hint "4 quarter-inches make 1 inch.")
  (hint "Work out 8 times 1/4."))
```

---

So: knots go on the wrong side; a quilter's knot starts the thread; and
a tiny stitch with the needle through its loop ties it off.

# Lecture

## Two sides of the cloth

Before you sew, you need a knot at the end of your thread. And you need
to know which side of the cloth it goes on.

Most cloth has two sides. The right side is the side meant to be seen:
the outside of a shirt, and often the brighter side of a print.

The wrong side faces in. Knots and loose ends go there, where they do
not show and cannot rub or catch on things.

In these figures, the right side has dots, and the wrong side has
slanted lines.

```figure
(define (lb x y s)
  (rect (- x (* 3.5 (string-length s)) 4) (- y 12) (+ 8 (* 7 (string-length s))) 16 'paper)
  (text x y s 'small 'centre))
(still
  (poly '(30 30 290 30 290 150 170 210 30 210) 'cool)
  (path '(30 30 290 30 290 150) 'ink 1.5)
  (path '(170 210 30 210 30 30) 'ink 1.5)
  (poly '(290 150 170 210 210 110) 'plant)
  (path '(290 150 210 110 170 210 290 150) 'ink 1.5))
(if (>= (said) 1) (lb 100 130 "right side"))
(if (>= (said) 2)
  (begin
    (lb 238 150 "wrong side")
    (sw-knot 226 170)))
(if (>= (said) 3)
  (begin
    (lb 110 60 "dots: right side")
    (lb 110 86 "slanted lines: wrong")))
```

---

## Why a plain knot slips

A plain knot tied with your fingers is often too small. The needle
makes a hole, and a small knot slips straight through it.

The quilter's knot is neat, a good size, and easy to tie. It is made by
wrapping the thread round the needle.

```figure
(define t (seconds))
(define ky (- 170 (* 80 (/ (modulo t 2.5) 2.5))))
(still
  (sw-band 30 110 130 'right)
  (text 95 186 "a small knot" 'small 'centre)
  (text 95 206 "slips through" 'small 'centre))
(sw-thread (list 95 40 95 ky))
(sw-knot 95 ky)
(if (>= (said) 1)
  (begin
    (sw-band 180 110 110 'right)
    (sw-thread '(235 40 235 118))
    (circle 235 124 8.5 'paper)
    (circle 235 124 7 'ink)
    (text 228 186 "quilter's knot" 'small 'centre)
    (text 228 206 "stops" 'small 'centre 'bold)))
```

---

## Hold and wrap

Thread the needle first. Then hold the end of the long thread against
the needle, near its point.

Wrap the thread round the needle three times, close together.

```figure
(define (nd x)
  (poly (list x 116 (+ x 196) 116 (+ x 222) 120 (+ x 196) 124 x 124 (- x 4) 120) 'ink)
  (poly (list (+ x 8) 118.6 (+ x 40) 118.6 (+ x 42) 120 (+ x 40) 121.4 (+ x 8) 121.4 (+ x 6) 120) 'paper))
(define (wraps x)
  (for-range 0 3 (lambda (i) (sw-top (+ x (* i 8)) 128 (+ x (* i 8) 8) 112))))
(if (= (said) 0)
  (begin
    (sw-thread '(56 120 40 150 60 200 150 214 220 200 226 150 222 122 214 116))
    (nd 30)
    (text 212 96 "the end, held here" 'small 'centre))
  (begin
    (sw-thread '(56 120 40 150 60 200 150 214 220 200 230 160 220 128))
    (nd 30)
    (wraps 196)
    (text 212 96 "3 wraps" 'small 'centre 'bold)))
```

---

## Pinch and pull

Pinch the wraps between your thumb and finger, and keep pinching.

Pull the needle up through the wraps. Keep pulling, all the way along
the thread.

The wraps slide down the thread and tighten into a neat knot at the
very end.

If the knot pulls through the cloth, it is too small. Next time, add a
wrap or two: more wraps make a bigger knot.

```figure
(define (nd x)
  (poly (list x 116 (+ x 196) 116 (+ x 222) 120 (+ x 196) 124 x 124 (- x 4) 120) 'ink)
  (poly (list (+ x 8) 118.6 (+ x 40) 118.6 (+ x 42) 120 (+ x 40) 121.4 (+ x 8) 121.4 (+ x 6) 120) 'paper))
(define (wraps x)
  (for-range 0 3 (lambda (i) (sw-top (+ x (* i 8)) 128 (+ x (* i 8) 8) 112))))
(if (< (said) 2)
  (begin
    (sw-thread '(56 120 40 150 60 200 150 214 220 200 230 160 220 128))
    (nd 30)
    (circle 212 120 16 'paper) (ring 212 120 16 'ink 1.2) (wraps 196)
    (text 170 160 "pinch" 'small 'centre)
    (if (>= (said) 1)
      (begin
        (arrow 250 104 290 104 'ink 1.5)
        (text 290 90 "pull the needle" 'small 'right))))
  (begin
    (nd 70)
    (sw-thread '(96 120 90 150 110 200 150 210 220 196 230 170 228 150))
    (sw-knot 228 148)
    (text 200 150 "the knot" 'small 'right)))
(if (>= (said) 3) (text 130 60 "more wraps: a bigger knot" 'small 'centre 'bold))
```

---

## Start from the wrong side

For the first stitch, bring the needle up from the wrong side.

The knot stays on the side where the needle went in. So it stops
against the wrong side, out of sight.

If you started from the right side, the knot would sit on the outside,
where everyone sees it.

```figure
(still
  (sw-layer 20 110 280 'right)
  (line 20 110 300 110 'ink 1.5)
  (sw-thread '(100 121 100 100 120 80 150 70 190 66))
  (sw-knot 100 123)
  (sw-needle 236 64 0)
  (text 280 98 "right side, on top" 'small 'right)
  (text 280 142 "wrong side, under" 'small 'right))
(if (>= (said) 1) (text 90 160 "the knot stops here" 'small 'centre 'bold))
(if (>= (said) 2) (text 160 204 "from the right side: it shows" 'small 'centre))
```

---

## Tying off: a tiny stitch

When you finish, or when the thread runs short, you tie off. You knot
the thread on the wrong side, so the stitches cannot pull out.

On the wrong side, take a tiny stitch through a few threads of the
cloth, right next to your last stitch.

Do not pull it tight. Leave a small loop.

```figure
(define (lb x y s)
  (rect (- x (* 3.5 (string-length s)) 4) (- y 12) (+ 8 (* 7 (string-length s))) 16 'paper)
  (text x y s 'small 'centre))
(still
  (sw-cloth 20 50 280 140 'wrong)
  (text 24 42 "wrong side" 'small 'left)
  (sw-under 70 150 90 150) (sw-under 110 150 130 150)
  (sw-top 30 150 70 150) (sw-top 90 150 110 150)
  (lb 110 178 "last stitch"))
(cond ((= (said) 1)
       (sw-hole 130 150) (sw-hole 170 112) (sw-hole 190 112)
       (sw-needle-thread 200 112 0 130 150)
       (rect 173 106 14 12 'plant)
       (lb 230 80 "a tiny stitch"))
      ((>= (said) 2)
       (sw-hole 130 150) (sw-hole 170 112) (sw-hole 190 112)
       (sw-thread '(130 150 96 130 100 92 140 82 166 96 170 112))
       (sw-top 190 112 132 98)
       (lb 236 80 "a small loop")))
```

---

## Through the loop

Pass the needle through the loop, and pull it tight. That makes a
knot.

Do it once more, so that there are two knots.

Then cut the thread, leaving an end about a quarter of an inch long:
6 millimeters.

```figure
(define (lb x y s)
  (rect (- x (* 3.5 (string-length s)) 4) (- y 12) (+ 8 (* 7 (string-length s))) 16 'paper)
  (text x y s 'small 'centre))
(still
  (sw-cloth 20 50 280 140 'wrong)
  (text 24 42 "wrong side" 'small 'left)
  (sw-under 70 150 90 150) (sw-under 110 150 130 150)
  (sw-top 30 150 70 150) (sw-top 90 150 110 150)
  (sw-hole 130 150) (sw-hole 170 112) (sw-hole 190 112)
  (lb 110 178 "last stitch"))
(if (= (said) 0)
  (begin
    (sw-thread '(130 150 96 130 100 92 140 82 166 96 170 112))
    (sw-top 190 112 132 98)
    (sw-needle 92 78 150)
    (sw-thread '(100 92 140 82))
    (lb 222 80 "through the loop"))
  (begin
    (sw-top 130 150 174 112)
    (sw-knot 180 112)
    (lb 230 80 "pulled: a knot")))
(if (>= (said) 1) (lb 236 104 "twice"))
(if (>= (said) 2)
  (begin
    (sw-top 182 114 194 128)
    (lb 236 146 "a 1/4 in end")))
```

---

## A small sum

You tie off 8 times, and each time you leave an end a quarter of an
inch long. How much thread is that, in ends?

Four quarters make one inch. So 8 quarters make 2 inches.

A common slip is to multiply 8 by 4 and get 32. But each end is a
quarter of an inch, not 4 inches.

```figure
(still
  (text 160 44 "8 ends, 1/4 in each" 'body 'centre 'bold)
  (for-range 0 8 (lambda (i)
    (let ((x (+ 50 (* 28 i) (if (> i 3) 20 0))))
      (sw-top x 100 (+ x 18) 100)))))
(if (>= (said) 1)
  (begin
    (text 100 132 "1 in" 'small 'centre)
    (text 232 132 "1 in" 'small 'centre)
    (text 160 168 "8 x 1/4 = 2 in" 'body 'centre 'bold)))
(if (>= (said) 2) (text 160 204 "not 8 x 4 = 32" 'small 'centre))
```

---

## In short

Knots go on the wrong side.

A quilter's knot starts the thread, and a knot through a loop ties it
off.

```figure
(still (text 160 40 "In short" 'centre 'body 'bold))
(text 160 100 "knots on the wrong side" 'small 'centre)
(if (>= (said) 1)
  (begin
    (text 160 140 "start: a quilter's knot" 'small 'centre)
    (text 160 170 "finish: through a loop, twice" 'small 'centre)))
```
