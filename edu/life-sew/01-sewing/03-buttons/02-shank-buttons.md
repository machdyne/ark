# Shank buttons

```lesson
(objective "Sew on a shank button, and choose between a shank button and a thread shank.")
(minutes 15)
(keywords "shank button")
```

A **shank button** has no holes through its face. Instead it has a small
loop on its back, made of metal, plastic or the button's own material,
that the thread goes through. Coats, jackets and dressy clothes often
have them.

The loop already lifts the button off the cloth, so a shank button does
not need a thread shank.

```figure
(sw-layer 40 160 240 'right)
(poly '(100 128 108 112 124 102 160 98 196 102 212 112 220 128) 'grey)
(path '(100 128 108 112 124 102 160 98 196 102 212 112 220 128 100 128) 'ink 1.5)
(rect 154 128 12 8 'ink)
(sw-thread '(148 174 150 150 158 144))
(sw-thread '(162 144 170 150 172 174))
(ring 160 143 7 'ink 3)
(path '(148 174 160 178 172 174) 'ink 2)
(sw-tag 96 116 "button" 'right)
(sw-tag 300 146 "the loop on its back" 'right)
(line 192 143 170 143 'ink 1)
(sw-tag 36 166 "cloth" 'right)
(sw-tag 230 190 "thread" 'left)
(line 228 188 174 176 'ink 1)
(caption "A shank button, seen from the side")
```

```check
(choice
  (ask "Why does a shank button not need a thread shank?")
  (right "Its loop already holds it up off the cloth")
  (wrong "It is too heavy to need one"
    "Weight has nothing to do with it. The loop on its back lifts it, just as a thread shank would.")
  (wrong "It has no holes, so you cannot make one"
    "You could wind thread under it, but there is no need: its loop already makes the space.")
  (hint "What does a thread shank do for a flat button?"))
```

---

## Sewing it on

1. Mark the place through the buttonhole, as for any button.
2. Use a double thread with a knot. Come up from the wrong side at the
   mark.
3. Go through the loop, then down into the cloth right beside where you
   came up.
4. Go round 4 to 6 times, then tie off on the wrong side.

Keep each stitch small and close to the mark, so the button does not
wobble.

```sources
(source "Reader's Digest Complete Guide to Sewing (Reader's Digest Association, 1976): buttons")
```

```check
(choice
  (ask "With a shank button, where does the needle go each time it is on top of the cloth?")
  (right "Through the loop on the back of the button")
  (wrong "Through the face of the button"
    "A shank button has no holes in its face. The thread goes through the loop on its back.")
  (wrong "Round the edge of the button"
    "Thread round the edge would show and slip off. It goes through the loop.")
  (hint "Where is the only opening on a shank button?"))
```

---

## Worked example

```example
(example
  (problem "A jacket's shank button has come off, but you still have it. Sew it back on.")
  (step "Close the jacket and mark the place through the buttonhole.")
  (step "Thread a double thread and knot it. Come up from the wrong side at the mark.")
  (step "Go through the loop and back down beside the mark, 4 to 6 times.")
  (step (choice (ask "Do you need to sew over a pin and wind a thread shank?")
    (right "No: the loop does that job")
    (wrong "Yes: every button needs one" "A flat button needs a thread shank. A shank button's loop already lifts it.")))
  (answer "Tie off on the wrong side: done."))
```

```check
(choice
  (ask "You have finished going through the loop 5 times. What next?")
  (right "Tie off on the wrong side")
  (wrong "Wind the thread round the loop to make a stem"
    "The loop is already the stem. Take the needle to the wrong side and tie off.")
  (wrong "Cut the thread on top, next to the button"
    "An end with no knot works loose. Tie off on the wrong side.")
  (hint "How do you finish every piece of sewing?"))
```

---

## Practice

```check
(choice
  (ask "Which button needs a thread shank when sewn on a thick coat?")
  (right "A four-hole sew-through button")
  (wrong "A shank button"
    "A shank button has its own loop to lift it. A sew-through button needs a thread shank to stand off thick cloth.")
  (hint "Which kind has no loop of its own?"))
```

```check
(choice
  (ask "You have a shank button and the thread keeps showing round the loop. What may be wrong?")
  (right "The stitches go too far from the mark")
  (wrong "The button needs a thread shank as well"
    "It needs no thread shank. Stitches that stay small and close to the mark hide under the button.")
  (wrong "It should be sewn with a single thread"
    "Double thread is right for a button. Keep the stitches small and close to the mark, under the button.")
  (hint "Where should each stitch go into the cloth?"))
```

---

So: a shank button is sewn through the loop on its back, which lifts it
off the cloth, so it needs no thread shank.

# Lecture

## A button with a loop

Some buttons have no holes through their face. Instead, they have a
small loop on the back.

The loop may be metal, plastic, or the button's own material. The
thread goes through it.

These are shank buttons. Coats, jackets and dressy clothes often have
them.

```figure
(still
  (sw-layer 40 160 240 'right)
  (poly '(100 128 108 112 124 102 160 98 196 102 212 112 220 128) 'grey)
  (path '(100 128 108 112 124 102 160 98 196 102 212 112 220 128 100 128) 'ink 1.5)
  (rect 154 128 12 8 'ink)
  (sw-thread '(148 174 150 150 158 144))
  (sw-thread '(162 144 170 150 172 174))
  (ring 160 143 7 'ink 3)
  (path '(148 174 160 178 172 174) 'ink 2)
  (text 96 116 "button" 'small 'right)
  (text 44 196 "cloth" 'small 'left)
  (text 160 60 "seen from the side" 'small 'centre)
  (text 196 146 "the loop" 'small 'left)
  (line 192 142 169 143 'ink 1))
(if (>= (said) 1) (text 160 84 "metal, plastic or its own" 'small 'centre))
(if (>= (said) 2) (text 210 196 "coats and jackets" 'small 'centre 'bold))
```

---

## Why it needs no thread shank

A button needs a little room under it. When it is buttoned, the cloth
round the buttonhole sits in that room.

On a flat button, you make the room yourself, by winding thread into a
thread shank under the button.

A shank button's loop already lifts it off the cloth. So it needs no
thread shank.

```figure
(still
  (sw-layer 20 170 130 'right)
  (sw-layer 170 170 130 'right)
  (poly '(185 126 192 114 205 106 235 103 265 106 278 114 285 126) 'grey)
  (path '(185 126 192 114 205 106 235 103 265 106 278 114 285 126 185 126) 'ink 1.5)
  (rect 230 126 10 10 'ink)
  (sw-top 231 150 229 170)
  (sw-top 239 150 241 170)
  (ring 235 145 8 'ink 3))
(if (= (said) 0)
  (begin
    (arrow 292 148 292 128 'ink 1)
    (arrow 292 148 292 168 'ink 1)
    (text 160 60 "room for the buttonhole" 'small 'centre)))
(if (>= (said) 1)
  (begin
    (rect 40 110 90 10 'grey) (frame 40 110 90 10 'ink 1.5)
    (sw-top 80 120 80 170) (sw-top 90 120 90 170)
    (for-range 0 6 (lambda (i) (sw-top 76 (+ 126 (* 7 i)) 94 (+ 130 (* 7 i)))))
    (text 85 196 "flat button" 'small 'centre)
    (text 85 214 "+ thread shank" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (text 230 196 "shank button" 'small 'centre)
    (text 230 214 "loop lifts it" 'small 'centre 'bold)))
```

---

## Mark the place

First, mark the place. Close the garment, and mark through the
buttonhole, as for any button.

Then thread a double thread and knot it. Two strands are stronger, and
a coat button gets pulled a lot.

```figure
(still
  (sw-cloth 30 50 170 140 'right)
  (rect 70 96 60 7 'paper)
  (frame 70 96 60 7 'ink 1.5)
  (text 115 210 "the closed jacket" 'small 'centre))
(if (>= (said) 0)
  (begin
    (line 96 95 104 104 'ink 2)
    (line 104 95 96 104 'ink 2)
    (rect 60 120 112 16 'paper)
    (text 116 132 "mark through it" 'small 'centre 'bold)))
(if (>= (said) 1)
  (begin
    (sw-thread '(250 76 266 90 272 140 264 186))
    (sw-thread '(250 76 234 90 228 140 262 186))
    (sw-needle 250 120 -90)
    (sw-knot 263 188)
    (text 232 210 "double thread" 'small 'centre)))
```

---

## Through the loop

Come up from the wrong side, at the mark.

Go through the loop on the back of the button.

Then go down into the cloth, right beside where you came up.

Go round like this, 4 to 6 times.

```figure
(still
  (sw-layer 40 160 240 'right)
  (poly '(100 128 108 112 124 102 160 98 196 102 212 112 220 128) 'grey)
  (path '(100 128 108 112 124 102 160 98 196 102 212 112 220 128 100 128) 'ink 1.5)
  (rect 154 128 12 8 'ink)
  (text 44 196 "cloth" 'small 'left)
  (text 280 212 "wrong side below" 'small 'right))
(cond ((= (said) 0) (sw-thread '(150 180 150 152)))
      ((= (said) 1) (sw-thread '(150 180 150 150 158 144)))
      (else
       (sw-thread '(150 180 150 150 158 144))
       (sw-thread '(162 144 170 150 170 180))))
(if (>= (said) 3)
  (begin
    (sw-thread '(146 180 148 150 157 141))
    (sw-thread '(163 141 172 150 174 180))))
(sw-knot 150 182)
(ring 160 143 7 'ink 3)
(text 160 60
  (cond ((= (said) 0) "up at the mark")
        ((= (said) 1) "through the loop")
        ((= (said) 2) "down beside it")
        (else "4 to 6 times round"))
  'small 'centre 'bold)
```

---

## Small and close

Keep each stitch small, and close to the mark.

Then the button sits firmly and does not wobble, and the thread hides
under the button.

If the stitches go too far from the mark, the thread shows round the
loop, and the button flops about.

```figure
(define (sb cx)
  (poly (list (- cx 50) 120 (- cx 44) 108 (- cx 30) 100 cx 97 (+ cx 30) 100 (+ cx 44) 108 (+ cx 50) 120) 'grey)
  (path (list (- cx 50) 120 (- cx 44) 108 (- cx 30) 100 cx 97 (+ cx 30) 100 (+ cx 44) 108 (+ cx 50) 120 (- cx 50) 120) 'ink 1.5)
  (rect (- cx 5) 120 10 7 'ink))
(still
  (sw-layer 20 150 120 'right)
  (sb 80)
  (sw-thread '(74 156 77 138))
  (sw-thread '(83 138 86 156))
  (ring 80 134 6 'ink 3))
(text 80 186 (if (= (said) 0) "small, close" "firm, hidden") 'small 'centre 'bold)
(if (>= (said) 2)
  (begin
    (sw-layer 180 150 120 'right)
    (sb 240)
    (sw-thread '(202 156 237 138))
    (sw-thread '(243 138 278 156))
    (ring 240 134 6 'ink 3)
    (text 240 186 "too far" 'small 'centre 'bold)
    (text 236 206 "thread shows" 'small 'centre)))
```

---

## Tie off below

When you have gone round enough times, take the needle to the wrong
side, and tie off there.

Do not wind thread round the loop to make a stem. The loop is the stem
already.

And do not just cut the thread on top. An end with no knot soon works
loose.

```figure
(still
  (sw-layer 40 160 240 'right)
  (poly '(100 128 108 112 124 102 160 98 196 102 212 112 220 128) 'grey)
  (path '(100 128 108 112 124 102 160 98 196 102 212 112 220 128 100 128) 'ink 1.5)
  (rect 154 128 12 8 'ink)
  (sw-thread '(150 180 150 150 158 144))
  (sw-thread '(162 144 170 150 170 180))
  (sw-thread '(146 180 148 150 157 141))
  (sw-thread '(163 141 172 150 174 180))
  (ring 160 143 7 'ink 3)
  (sw-knot 172 184)
  (text 280 206 "tied off below" 'small 'right))
(text 160 60
  (cond ((= (said) 0) "to the wrong side, tie off")
        ((= (said) 1) "no stem: the loop is one")
        (else "no loose end on top"))
  'small 'centre 'bold)
```

---

## Back on the jacket

A jacket's shank button has come off, but you still have it. Here is
the whole job, slowly.

Close the jacket, and mark the place through the buttonhole.

Thread a double thread and knot it. Come up from the wrong side at the
mark.

Go through the loop and back down beside the mark, round and round, 4
to 6 times. No thread shank: the loop does that job.

Tie off on the wrong side. Done.

```figure
(still (text 160 40 "back on the jacket" 'body 'centre 'bold))
(if (>= (said) 1) (text 40 80 "mark through the buttonhole" 'small 'left))
(if (>= (said) 2)
  (begin
    (text 40 106 "double thread, knotted" 'small 'left)
    (text 40 132 "up at the mark" 'small 'left)))
(if (>= (said) 3) (text 40 158 "through the loop, 4 to 6 times" 'small 'left))
(if (>= (said) 4) (text 40 184 "tie off on the wrong side" 'small 'left 'bold))
```

---

## In short

A shank button is sewn through the loop on its back.

The loop lifts it, so it needs no thread shank.

```figure
(still (text 160 40 "In short" 'centre 'body 'bold))
(text 160 100 "sew through the loop" 'small 'centre)
(if (>= (said) 1) (text 160 140 "the loop lifts it: no shank" 'small 'centre 'bold))
```
