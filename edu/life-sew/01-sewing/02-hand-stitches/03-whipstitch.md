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
