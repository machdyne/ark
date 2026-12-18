# Whipstitch and overcast stitch

```lesson
(objective "Sew a whipstitch to join two edges and an overcast stitch to stop a raw edge fraying.")
(minutes 25)
(keywords "raw edge" "fray" "overcast stitch" "whipstitch")
```

These stitches go over an edge, not along a line in the middle of the
cloth.

A **raw edge** is an edge of cloth just as it was cut. Most cloth is
woven from threads that cross each other. At a raw edge, the threads
nearest the edge come loose and fall out: the cloth **frays**. A raw
edge that is pulled and washed can fray a long way in.

Felt is not woven, so it does not fray.

```check
(choice
  (ask "Why does a cut edge of woven cloth fray, but the cloth in the middle does not?")
  (right "At the cut, the threads have nothing beyond them to hold them in")
  (wrong "Scissors weaken the cloth near the cut"
    "Sharp scissors cut cleanly. The trouble is that the threads at a cut edge have nothing woven beyond them to hold them in place.")
  (wrong "The middle has more thread in it"
    "Woven cloth has the same threads all through. Only at the edge are their ends free to slip out.")
  (hint "What holds a thread in place in the middle of woven cloth?"))
```

---

## The overcast stitch

An **overcast stitch** wraps the thread over a raw edge again and again,
so its threads cannot slip out.

1. Push the needle through from the wrong side to the right side, a
   little in from the edge: about 1/8 inch (3 mm).
2. Take the thread over the edge to the wrong side.
3. Push the needle through from the wrong side again, a little further
   along. Repeat.

The needle always goes in from the same side, so the thread wraps round
the edge, and the stitches slant.

```figure
(define s (slider 'step 1 7 4 "Stitches" 1))
(define (px k) (+ 46 (* k 30)))
(sw-cloth 20 70 280 60 'right)
(line 20 70 300 70 'ink 3)
(sw-tag 300 64 "raw edge" 'right)
(sw-tag 24 146 "right side" 'left)
(for-range 0 s (lambda (k)
  (sw-hole (px k) 86)
  (if (< k (- s 1))
      (sw-under (+ (px k) 15) 70 (px (+ k 1)) 86))))
(for-range 0 s (lambda (k)
  (if (< k (- s 1)) (sw-top (px k) 86 (+ (px k) 15) 70))))
(if (< s 7) (begin (sw-under (+ (px (- s 1)) 15) 70 (px s) 86) (sw-next (px s) 86) (sw-top (px (- s 1)) 86 (+ (px (- s 1)) 15) 70)))
(sw-layer 120 190 100 'right)
(sw-thread '(208 202 208 184 220 180 232 186 232 202 220 210 208 202))
(sw-tag 116 196 "cut through:" 'right)
(sw-tag 236 182 "the edge" 'left)
(caption (if (= s 7) "Slanted stitches over the edge" "Next: in from the wrong side, at the ring"))
```

```sources
(source "Reader's Digest Complete Guide to Sewing (Reader's Digest Association, 1976): hand stitches, overcasting and whipstitch")
```

```check
(choice
  (ask "Each time you overcast, the needle goes in from which side?")
  (right "The same side every time")
  (wrong "Each side in turn"
    "Going in from each side in turn takes the thread back and forth through the cloth, not round the edge. The needle always goes in from the same side, so the thread wraps over the edge.")
  (wrong "It does not matter"
    "It does: only if the needle goes in from the same side every time does the thread wrap round the edge and cover it.")
  (hint "Look at the cut-through view: how does the thread get round the edge?"))
```

---

## The whipstitch

A **whipstitch** is the same wrapping stitch, used to join two edges.
Hold the two pieces together, edges lined up, and wrap the thread over
both edges at once. Each stitch goes through both pieces, a little in
from the edge.

It is good for joining felt, for closing the opening of a stuffed toy or
a cushion, and for any edges you can hold side by side. The stitches
show over the edge, so keep them small and even.

```figure
(define s (slider 'step 1 6 6 "Stitches" 1))
(sw-layer 60 100 160 'right)
(sw-layer 60 108 160 'wrong)
(sw-thread '(200 122 200 94 212 88 228 96 231 108 228 120 212 128 200 122))
(sw-tag 56 106 "piece 1" 'right)
(sw-tag 56 120 "piece 2" 'right)
(sw-tag 238 112 "both edges" 'left)
(define (px k) (+ 46 (* k 40)))
(sw-cloth 20 170 280 44 'right)
(line 20 170 300 170 'ink 3)
(for-range 0 s (lambda (k)
  (sw-hole (px k) 186)
  (if (< k (- s 1)) (sw-top (px k) 186 (+ (px k) 20) 170))))
(sw-tag 24 166 "seen from the front" 'left)
(caption "Cut through: one wrap holds both pieces")
```

```check
(choice
  (ask "You are closing the gap in a stuffed toy made of felt. Which stitch suits it?")
  (right "Whipstitch over the two edges")
  (wrong "Overcast stitch on each edge separately"
    "Overcasting one edge stops fraying, and felt does not fray anyway. To join the two edges, wrap over both at once: a whipstitch.")
  (wrong "Running stitch along the middle of one piece"
    "That would sew one piece to nothing. To close a gap, the stitch must go through both edges.")
  (hint "You need to join two edges."))
```

---

## Practice

```check
(choice
  (ask "What is the difference between an overcast stitch and a whipstitch?")
  (right "The same wrap; overcast goes over one raw edge, whipstitch joins two edges")
  (wrong "Overcast slants one way, whipstitch the other"
    "The direction of the slant is not the difference. Both wrap over an edge; a whipstitch goes through two pieces to join them.")
  (wrong "A whipstitch goes along the middle of the cloth"
    "Both stitches go over an edge. A whipstitch holds two edges together.")
  (hint "Count the edges each one goes over."))
```

```check
(choice
  (ask "You cut a piece of cotton for a bag, and its edge has started losing threads. What helps?")
  (right "Overcast the raw edge")
  (wrong "Pull out the loose threads and leave it"
    "Pulling them out only lets more come loose. Wrapping the edge with an overcast stitch holds them in.")
  (wrong "Sew a running stitch far from the edge"
    "The fraying edge is not held by stitches far from it. The overcast stitch wraps the edge itself.")
  (hint "Which stitch wraps a single raw edge?"))
```

```check
(text
  (ask "Threads coming loose from a raw edge: the cloth ... (one word)")
  (accept "frays") (accept "fray") (accept "is fraying") (accept "fraying")
  (wrong-if "tears" "A tear is a rip across the cloth. Threads slipping out of a cut edge is fraying.")
  (hint "It starts with f."))
```

---

So: a raw edge frays; an overcast stitch wraps it, and a whipstitch
wraps two edges together to join them.

# Lecture

## Over the edge

The stitches so far go along a line in the middle of the cloth. These
two go over an edge instead.

The overcast stitch wraps one raw edge, to stop it fraying. The
whipstitch wraps two edges together, to join them.

```figure
(still
  (text 160 60 "seen cut through" 'small 'centre)
  (sw-layer 30 120 100 'right)
  (sw-thread '(118 132 118 114 130 110 142 116 142 132 130 140 118 132))
  (sw-layer 170 116 100 'right)
  (sw-layer 170 124 100 'wrong)
  (sw-thread '(250 138 250 110 262 104 278 112 281 124 278 136 262 144 250 138)))
(if (>= (said) 1)
  (begin
    (text 86 176 "overcast" 'small 'centre 'bold)
    (text 86 196 "one edge" 'small 'centre)
    (text 226 176 "whipstitch" 'small 'centre 'bold)
    (text 226 196 "two edges" 'small 'centre)))
```

---

## Why a cut edge frays

A raw edge is an edge of cloth just as it was cut.

Most cloth is woven. Threads that run one way go over and under threads
that run the other way, so in the middle each thread is held on both
sides.

At a cut edge, the threads nearest the edge have nothing beyond them.
They come loose and fall out: the cloth frays.

Pulled and washed, a raw edge can fray a long way in. Felt is not
woven, so it does not fray.

```figure
(still
  (text 152 44 "woven cloth, close up" 'small 'centre)
  (for-range 0 14 (lambda (j) (line (+ 48 (* 16 j)) 56 (+ 48 (* 16 j)) 184 'ink 2.5)))
  (for-range 0 8 (lambda (i)
    (let ((y (+ 64 (* 16 i))))
      (line 40 y 264 y 'paper 7)
      (line 40 y 264 y 'grey 5)
      (for-range 0 14 (lambda (j)
        (if (even? (+ i j)) (line (+ 48 (* 16 j)) (- y 5) (+ 48 (* 16 j)) (+ y 5) 'ink 2.5))))))))
(if (= (said) 0) (line 266 54 266 186 'ink 3))
(if (>= (said) 2)
  (for-range 0 4 (lambda (i)
    (let ((y (+ 80 (* 32 i))))
      (line 264 y 280 (+ y 10) 'paper 6)
      (line 264 y 280 (+ y 10) 'grey 4)))))
(text 160 208
  (cond ((= (said) 0) "the raw edge, just as cut")
        ((= (said) 1) "each thread held on both sides")
        ((= (said) 2) "at the edge: nothing beyond")
        (else "felt is not woven: no fray"))
  'small 'centre)
```

---

## The overcast stitch

An overcast stitch wraps the thread over a raw edge again and again, so
that its threads cannot slip out.

Push the needle through from the wrong side to the right side, a little
in from the edge: about an eighth of an inch, or 3 millimeters.

Take the thread over the edge, to the wrong side. Push the needle
through from the wrong side again, a little further along, and repeat.

```figure
(define n (cond ((= (said) 0) 7) ((= (said) 1) 1) (else (+ 1 (modulo (floor (* 1.2 (seconds))) 7)))))
(define (px k) (+ 46 (* k 30)))
(still
  (sw-cloth 20 70 280 60 'right)
  (line 20 70 300 70 'ink 3)
  (text 280 60 "raw edge" 'small 'right)
  (text 24 150 "right side" 'small 'left)
  (sw-layer 100 176 100 'right)
  (sw-thread '(188 188 188 170 200 166 212 172 212 188 200 196 188 188))
  (text 150 214 "cut through" 'small 'centre))
(for-range 0 n (lambda (k)
  (sw-hole (px k) 86)
  (if (< k (- n 1)) (sw-under (+ (px k) 15) 70 (px (+ k 1)) 86))))
(for-range 0 n (lambda (k)
  (if (< k (- n 1)) (sw-top (px k) 86 (+ (px k) 15) 70))))
(if (< n 7)
  (begin
    (sw-under (+ (px (- n 1)) 15) 70 (px n) 86)
    (sw-next (px n) 86)
    (sw-top (px (- n 1)) 86 (+ (px (- n 1)) 15) 70)))
(if (= (said) 1) (text 280 150 "1/8 in from the edge" 'small 'right))
```

---

## Same side, every time

Notice one thing: the needle always goes in from the same side.

That is what makes the thread wrap round the edge. Each stitch comes
over the top, and goes in from behind again.

The needle also moves along a little each time, so the stitches on top
slant.

If the needle went in from each side in turn, the thread would only go
back and forth through the cloth. It would never cover the edge.

```figure
(define t (seconds))
(define a (- pi (* 2 pi (/ (modulo t 3) 3))))
(still
  (sw-layer 60 70 160 'right)
  (ring 214 74 20 'paper 6)
  (ring 214 74 20 'ink 3)
  (text 64 60 "right side" 'small 'left)
  (text 64 100 "wrong side" 'small 'left))
(circle (+ 214 (* 20 (cos a))) (- 74 (* 20 (sin a))) 4 'warm)
(text 160 126 (if (= (said) 0) "in from below, every time" "so it wraps round the edge") 'small 'centre)
(if (>= (said) 2)
  (begin
    (sw-cloth 20 140 280 50 'right)
    (line 20 140 300 140 'ink 3)
    (for-range 0 8 (lambda (k)
      (let ((x (+ 40 (* 32 k))))
        (sw-hole x 156)
        (if (< k 7) (sw-under (+ x 16) 140 (+ x 32) 156))
        (sw-top x 156 (+ x 16) 140))))
    (text 160 210 (if (= (said) 2) "the stitches slant" "in turn, it would not wrap") 'small 'centre)))
```

---

## The whipstitch

A whipstitch is the same wrapping stitch, used to join two edges.

Hold the two pieces together, with their edges lined up. Wrap the
thread over both edges at once.

Each stitch goes through both pieces, a little in from the edge. One
wrap holds them both.

```figure
(still
  (sw-cloth 20 160 280 44 'right)
  (line 20 160 300 160 'ink 3)
  (for-range 0 6 (lambda (k)
    (sw-hole (+ 46 (* k 40)) 176)
    (if (< k 5) (sw-top (+ 46 (* k 40)) 176 (+ 66 (* k 40)) 160))))
  (text 24 152 "seen from the front" 'small 'left))
(if (>= (said) 1)
  (begin
    (sw-layer 90 100 160 'right)
    (sw-layer 90 108 160 'wrong)
    (text 84 108 "piece 1" 'small 'right)
    (text 84 126 "piece 2" 'small 'right)))
(if (>= (said) 2)
  (begin
    (sw-thread '(230 122 230 94 242 88 258 96 261 108 258 120 242 128 230 122))
    (text 240 76 "both edges" 'small 'centre 'bold)))
```

---

## Where to use it

The whipstitch is good for joining felt. Felt does not fray, so its
edges can stay on the outside.

It is also good for closing the opening of a stuffed toy or a cushion,
or any two edges you can hold side by side.

The stitches show over the edge, so keep them small and even.

```figure
(still
  (rect 60 60 140 110 'grey) (frame 60 60 140 110 'ink 1.5)
  (for-range 0 11 (lambda (i)
    (let ((x (+ 68 (* 12 i)))) (sw-top x 67 (+ x 6) 54) (sw-top x 163 (+ x 6) 176))))
  (for-range 0 9 (lambda (i)
    (let ((y (+ 68 (* 12 i)))) (sw-top 67 y 54 (+ y 6)))))
  (for-range 0 4 (lambda (i)
    (let ((y (+ 116 (* 12 i)))) (sw-top 193 y 206 (+ y 6))))))
(if (= (said) 1) (text 245 92 "opening" 'small 'centre 'bold))
(if (>= (said) 2)
  (for-range 0 4 (lambda (i)
    (let ((y (+ 68 (* 12 i)))) (sw-top 193 y 206 (+ y 6))))))
(text 130 206
  (cond ((= (said) 0) "felt: it does not fray")
        ((= (said) 1) "a toy or cushion: close it")
        (else "small and even"))
  'small 'centre)
```

---

## Catch it early

If a cut edge starts losing threads, do not pull them out. That only
lets more come loose.

Overcast the edge instead. A line of stitches far in from the edge does
not help: the overcast stitch wraps the edge itself.

```figure
(still
  (sw-cloth 40 50 200 110 'right)
  (line 240 50 240 160 'ink 3))
(if (= (said) 0)
  (begin
    (for-range 0 9 (lambda (i)
      (let ((y (+ 58 (* 12 i))))
        (line 240 y 258 (+ y 5) 'paper 6)
        (line 240 y 258 (+ y 5) 'grey 4))))
    (text 140 190 "losing threads" 'small 'centre)
    (text 140 210 "do not pull them out" 'small 'centre 'bold))
  (begin
    (for-range 0 9 (lambda (i)
      (let ((y (+ 58 (* 12 i))))
        (sw-hole 226 y)
        (sw-top 226 y 242 (+ y 7)))))
    (text 140 190 "overcast the edge" 'small 'centre 'bold)
    (text 140 210 "it wraps the edge itself" 'small 'centre)))
```

---

## In short

An overcast stitch wraps one raw edge, so it cannot fray.

A whipstitch wraps two edges together to join them.

```figure
(still (text 160 40 "In short" 'centre 'body 'bold))
(text 160 100 "overcast: one raw edge" 'small 'centre)
(if (>= (said) 1) (text 160 140 "whipstitch: two edges joined" 'small 'centre 'bold))
```
