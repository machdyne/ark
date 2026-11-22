# Flat buttons

```lesson
(objective "Sew a two-hole or four-hole button on, with a thread shank, in line with its buttonhole.")
(minutes 25)
(keywords "sew-through button" "buttonhole" "thread shank")
```

A flat button with 2 or 4 holes right through it is a
**sew-through button**. It goes through a **buttonhole**: a slit in the
other side of the garment, its edges covered with close stitches so they
do not fray.

First, find the right place. Close the garment as it is worn, and push
a pin through the buttonhole into the cloth beneath. That marks where
the button goes, so it lines up with its buttonhole.

```check
(choice
  (ask "A shirt has lost a button. How do you find exactly where the new one goes?")
  (right "Close the shirt and mark the spot through the buttonhole")
  (wrong "Measure halfway between the buttons above and below"
    "That is often close, but the buttonhole decides. Marking through it makes sure the button lines up when the shirt is closed.")
  (wrong "Anywhere near the old place: the buttonhole will stretch"
    "A button in the wrong place pulls the shirt crooked. Mark the place through the buttonhole.")
  (hint "Which part of the shirt does the button have to meet?"))
```

---

## Sewing it on

Use a double thread with a knot at the end.

1. Come up from the wrong side, at the mark, and through one hole.
2. Go down through the next hole and the cloth.
3. Go round 4 to 6 times, then do the same in the other pair of holes.

A four-hole button can be sewn with 2 bars or with a cross. Sew it the
way the other buttons on the garment are sewn.

```figure
(define how (choice 'how '("2 bars" "a cross") "Sewn as"))
(sw-cloth 40 20 240 200 'right)
(sw-tag 44 16 "right side" 'left)
(circle 160 120 60 'paper)
(circle 160 120 58 'grey)
(ring 160 120 58 'ink 2)
(ring 160 120 48 'ink 1)
(define (hole x y) (circle x y 8 'paper) (ring x y 8 'ink 1.5))
(hole 136 96) (hole 184 96) (hole 136 144) (hole 184 144)
(if (= how 0)
    (begin (sw-top 136 96 184 96) (sw-top 136 144 184 144))
    (begin (sw-top 136 96 184 144) (sw-top 184 96 136 144)))
(caption (if (= how 0) "4 holes, sewn as 2 bars" "4 holes, sewn as a cross"))
```

```sources
(source "Reader's Digest Complete Guide to Sewing (Reader's Digest Association, 1976): buttons")
```

```check
(choice
  (ask "The other buttons on a coat are sewn with a cross. How do you sew the new four-hole button?")
  (right "With a cross, to match")
  (wrong "With 2 bars: they are always stronger"
    "Bars and a cross hold about as well when sewn the same number of times. Match the other buttons so the coat looks the same.")
  (wrong "Through only 2 of the holes: it is quicker"
    "Using only 2 of 4 holes holds the button by one side, so it tilts and wears. Use all 4.")
  (hint "Look at the buttons that are already there."))
```

---

## The thread shank

A button sewn tight against the cloth leaves no room for the cloth round
the buttonhole. It is hard to button and it pulls. So most buttons
stand on a short stem of thread: a **thread shank**.

1. Lay a pin (or a toothpick) across the top of the button, and sew over
   it.
2. Take the pin out and lift the button up: the stitches are loose
   beneath it.
3. Bring the needle out between the button and the cloth, and wind the
   thread round those stitches 3 or 4 times. That is the shank.
4. Push the needle to the wrong side and tie off there.

```figure
(define s (slider 'step 1 4 1 "Step" 1))
(define by (if (= s 1) 134 98))
(rect 30 150 260 7 'cool) (rect 30 157 260 7 'plant) (frame 30 150 260 14 'ink 1.5)
(define (button y)
  (rect 80 y 160 16 'grey) (frame 80 y 160 16 'ink 1.5)
  (rect 134 y 12 16 'paper) (rect 174 y 16 16 'paper)
  (line 134 y 134 (+ y 16) 'ink 1) (line 146 y 146 (+ y 16) 'ink 1)
  (line 174 y 174 (+ y 16) 'ink 1) (line 186 y 186 (+ y 16) 'ink 1))
(button by)
(sw-thread (list 140 172 140 (- by 4) 160 (- by 12) 180 (- by 4) 180 172 160 178 140 172))
(if (= s 1) (begin (circle 160 (- by 12) 6 'ink) (sw-tag 300 110 "pin, seen end on" 'right) (line 220 112 166 (- by 13) 'ink 1)))
(if (> s 2)
    (for-range 0 5 (lambda (i) (sw-top 132 (+ 120 (* i 6)) 188 (+ 123 (* i 6))))))
(if (= s 4) (sw-knot 160 178))
(sw-tag 76 (+ by 12) "button" 'right)
(sw-tag 300 186 "cloth: right side up" 'right)
(if (> s 2) (begin (sw-tag 240 132 "shank" 'left) (line 238 130 192 130 'ink 1)))
(caption (list-ref '("1: sew over a pin" "2: pin out, button lifted" "3: wind the thread round the stem" "4: down to the wrong side, tie off") (- s 1)))
```

```check
(choice
  (ask "Why do you sew over a pin and then take it out?")
  (right "To leave slack in the stitches for the shank")
  (wrong "To hold the button still while you sew"
    "The thread holds the button. The pin keeps the stitches loose, so the button can be lifted to make a shank.")
  (wrong "So the stitches are tighter"
    "It does the opposite: it leaves them a little loose. That slack becomes the stem the button stands on.")
  (hint "What happens to the stitches when the pin comes out?"))
```

---

## Worked example

```example
(example
  (problem "Sew a two-hole button onto a shirt, at a mark made through the buttonhole.")
  (step "Thread a double thread and knot it. Come up from the wrong side at the mark, through one hole.")
  (step "Lay a pin across the button. Go down the other hole, over the pin, and back up: 4 to 6 times.")
  (step "Take the pin out, lift the button, and wind the thread round the stitches beneath it.")
  (step (choice (ask "Where do you tie off?")
    (right "On the wrong side of the shirt")
    (wrong "On top of the button" "A knot on top of the button shows and rubs. Take the needle to the wrong side and tie off there.")))
  (answer "Tie off on the wrong side."))
```

```check
(choice
  (ask "You have wound the thread round the shank. What do you do next?")
  (right "Push the needle through to the wrong side and tie off")
  (wrong "Cut the thread at the shank"
    "A cut thread with no knot unwinds, and the button falls off. Take the needle to the wrong side and tie off.")
  (wrong "Sew through the holes once more, tightly, to flatten it"
    "Pulling it flat undoes the shank you just made. Finish on the wrong side instead.")
  (hint "Where do knots go?"))
```

---

## Practice

```check
(choice
  (ask "A coat button is sewn flat against thick wool, and it is hard to button. What is missing?")
  (right "A thread shank, to give the thick cloth room")
  (wrong "More stitches through the holes"
    "More stitches hold it tighter against the wool, which makes it worse. A shank lifts it so the buttonhole fits under it.")
  (wrong "A bigger button"
    "A bigger button still sits flat. It needs a stem of thread so the thick cloth round the buttonhole fits beneath.")
  (hint "The cloth round the buttonhole needs space under the button."))
```

```check
(choice
  (ask "About how long should a thread shank be?")
  (right "About as thick as the cloth round the buttonhole")
  (wrong "As long as possible, so the button is easy to reach"
    "A very long shank lets the button flop and droop. It needs only to be as long as the cloth round the buttonhole is thick.")
  (wrong "It does not matter, as long as there is one"
    "Too short and the button pulls; too long and it droops. Match the thickness of the cloth.")
  (hint "The shank makes room for something. What?"))
```

```check
(text
  (ask "A slit with stitched edges that a button goes through is a ... (one word)")
  (accept "buttonhole") (accept "button hole") (accept "button-hole")
  (wrong-if "hole" "A plain hole would fray. The slit with stitched edges made for a button is a buttonhole.")
  (hint "It is a hole, made for a button."))
```

---

So: mark the place through the buttonhole, sew through the holes over a
pin, wind a thread shank, and tie off on the wrong side.
