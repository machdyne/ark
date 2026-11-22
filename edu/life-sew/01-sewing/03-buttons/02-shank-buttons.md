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
