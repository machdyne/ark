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

# Lecture

## A button and its hole

A flat button with two or four holes right through it is called a
sew-through button.

It goes through a buttonhole: a slit in the other side of the garment.

The edges of the slit are covered with close stitches, so the cut
cloth does not fray.

In this lesson you sew one on so that it lines up, stays on, and
buttons easily.

```figure
(define (hole x y r) (circle x y r 'paper) (ring x y r 'ink 1.5))
(still
  (text 230 52 "sew-through" 'centre 'small)
  (circle 230 100 34 'grey) (ring 230 100 34 'ink 2) (ring 230 100 27 'ink 1)
  (hole 220 90 5) (hole 240 90 5) (hole 220 110 5) (hole 240 110 5)
  (circle 230 172 18 'grey) (ring 230 172 18 'ink 2)
  (hole 223 172 4) (hole 237 172 4))
(if (>= (said) 1)
  (begin
    (text 90 40 "buttonhole" 'centre 'small)
    (sw-cloth 30 50 120 140 'right)
    (rect 82 86 16 68 'paper)
    (line 90 90 90 150 'ink 1)
    (if (>= (said) 2)
      (begin
        (for-range 0 16 (lambda (i)
          (line 84 (+ 90 (* 4 i)) 89 (+ 90 (* 4 i)) 'ink 1.5)
          (line 91 (+ 90 (* 4 i)) 96 (+ 90 (* 4 i)) 'ink 1.5)))
        (rect 82 86 16 3 'ink) (rect 82 151 16 3 'ink)
        (sw-tag 90 212 "stitched edges" 'centre)))))
```

---

## Finding the place

First, find exactly the right place. Close the garment as it is worn.

Push a pin through the buttonhole into the cloth beneath.

Open it up. The pin marks where the button goes, so it meets its
buttonhole when the garment is closed.

Measuring halfway between the other buttons is often close, but the
buttonhole decides. A button a little off pulls the garment crooked.

```figure
(still (sw-cloth 40 40 240 150 'right))
(if (< (said) 2)
  (begin
    (sw-cloth 40 40 160 150 'right)
    (line 200 40 200 190 'ink 3)
    (rect 136 108 48 14 'paper)
    (line 140 115 180 115 'ink 1)
    (for-range 0 11 (lambda (i)
      (line (+ 140 (* 4 i)) 110 (+ 140 (* 4 i)) 113.5 'ink 1.2)
      (line (+ 140 (* 4 i)) 116.5 (+ 140 (* 4 i)) 120 'ink 1.2)))
    (rect 137 109 3 12 'ink) (rect 180 109 3 12 'ink)
    (sw-tag 44 36 "closed, as worn" 'left)
    (if (>= (said) 1)
      (begin
        (circle 176 115 4 'ink)
        (sw-tag 120 150 "a pin through the hole" 'centre))))
  (begin
    (sw-tag 44 36 "opened" 'left)
    (sw-next 176 115)
    (sw-tag 176 100 "the mark" 'centre)))
(if (>= (said) 3) (text 160 214 "the buttonhole decides" 'centre 'small 'bold))
```

---

## A double thread

Use a double thread: pull the thread through the eye until the two
ends meet, and knot them together.

Every pass of the needle now lays two strands at once, so the button is
held firmly with fewer passes.

Come up from the wrong side, at the mark, and through one hole of the
button. The knot stays hidden underneath.

```figure
(sw-thread '(60 74 140 66 226 70))
(sw-thread '(60 74 140 82 226 70))
(sw-needle 270 70 0)
(sw-knot 58 74)
(sw-tag 140 52 "double thread" 'centre)
(text 58 100 "knot" 'centre 'small)
(if (>= (said) 1) (text 160 122 "two strands in every pass" 'centre 'small))
(if (>= (said) 2)
  (begin
    (sw-layer 40 180 240 'right)
    (rect 120 166 80 12 'grey) (frame 120 166 80 12 'ink 1.5)
    (rect 134 166 10 12 'paper) (rect 176 166 10 12 'paper)
    (sw-thread '(139 194 139 146))
    (sw-knot 139 194)
    (text 40 156 "up from below" 'left 'tiny)
    (text 160 212 "knot on the wrong side" 'centre 'tiny)))
```

---

## Round and round

Go down through the next hole and the cloth. Then come back up through
the first hole.

Go round like this four to six times. Each pass adds two more strands
to the bar.

Then do the same in the other pair of holes.

```figure
(define (hole x y) (circle x y 8 'paper) (ring x y 8 'ink 1.5))
(still
  (sw-cloth 40 40 240 170 'right)
  (sw-tag 44 36 "right side" 'left)
  (circle 160 125 60 'paper)
  (circle 160 125 58 'grey)
  (ring 160 125 58 'ink 2)
  (ring 160 125 48 'ink 1)
  (hole 136 101) (hole 184 101) (hole 136 149) (hole 184 149))
(sw-top 136 101 184 101)
(if (>= (said) 1) (sw-tag 160 200 "4 to 6 times" 'centre))
(if (>= (said) 2) (sw-top 136 149 184 149))
```

---

## Bars or a cross

A four-hole button can be sewn with two bars, or with a cross. Sewn the
same number of times, they hold about as well.

So choose the way the other buttons on the garment are sewn. Then the
new one looks as if it belongs.

Do not use only two of the four holes to save time. Then the button is
held by one side only, so it tilts and wears.

```figure
(define (hole x y) (circle x y 6 'paper) (ring x y 6 'ink 1.5))
(define (btn cx cy cross)
  (circle cx cy 40 'grey) (ring cx cy 40 'ink 2) (ring cx cy 32 'ink 1)
  (hole (- cx 14) (- cy 14)) (hole (+ cx 14) (- cy 14))
  (hole (- cx 14) (+ cy 14)) (hole (+ cx 14) (+ cy 14))
  (if cross
    (begin (sw-top (- cx 14) (- cy 14) (+ cx 14) (+ cy 14)) (sw-top (+ cx 14) (- cy 14) (- cx 14) (+ cy 14)))
    (begin (sw-top (- cx 14) (- cy 14) (+ cx 14) (- cy 14)) (sw-top (- cx 14) (+ cy 14) (+ cx 14) (+ cy 14)))))
(still
  (sw-cloth 30 50 260 140 'right)
  (btn 100 116 #f) (btn 220 116 #t)
  (sw-tag 100 180 "2 bars" 'centre)
  (sw-tag 220 180 "a cross" 'centre))
(if (>= (said) 1) (text 160 212 "match the others" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 40 "use all 4 holes" 'centre 'small))
```

---

## Why a shank

Sew a button tight against the cloth, and there is no room under it
for the cloth round the buttonhole.

Then it is hard to button, and once it is done up, it pulls the cloth
into a bump.

So most buttons stand on a short stem of thread, called a thread
shank. The cloth round the buttonhole fits under the button, round the
stem.

```figure
(still
  (text 160 52 "cut through, from the side" 'centre 'small)
  (sw-band 30 150 120 'right)
  (rect 60 138 60 12 'grey) (frame 60 138 60 12 'ink 1.5)
  (sw-band 30 126 28 'right)
  (text 90 190 "tight: no room" 'centre 'small))
(if (>= (said) 1) (text 90 210 "hard to button" 'centre 'tiny))
(if (>= (said) 2)
  (begin
    (sw-band 170 150 120 'right)
    (rect 227 124 6 26 'ink)
    (for-range 0 4 (lambda (i) (line 226 (+ 128 (* 6 i)) 234 (+ 130 (* 6 i)) 'paper 1)))
    (rect 200 112 60 12 'grey) (frame 200 112 60 12 'ink 1.5)
    (sw-band 170 132 52 'right)
    (text 230 190 "on a shank" 'centre 'small 'bold)))
```

---

## Sewing over a pin

Now the trick that makes the shank. Lay a pin across the top of the
button, and sew over it, through the holes, four to six times.

The pin holds the stitches up, a little loose. That slack is what the
shank is made from.

Take the pin out and lift the button up, away from the cloth. Now the
stitches are loose beneath it.

```figure
(define s (if (>= (said) 2) 2 1))
(define by (if (= s 1) 134 98))
(define (button y)
  (rect 80 y 160 16 'grey) (frame 80 y 160 16 'ink 1.5)
  (rect 134 y 12 16 'paper) (rect 174 y 16 16 'paper)
  (line 134 y 134 (+ y 16) 'ink 1) (line 146 y 146 (+ y 16) 'ink 1)
  (line 174 y 174 (+ y 16) 'ink 1) (line 186 y 186 (+ y 16) 'ink 1))
(still
  (rect 30 150 260 7 'cool) (rect 30 157 260 7 'plant) (frame 30 150 260 14 'ink 1.5)
  (sw-tag 290 186 "cloth: right side up" 'right))
(button by)
(sw-thread (list 140 172 140 (- by 4) 160 (- by 12) 180 (- by 4) 180 172 160 178 140 172))
(sw-tag 76 (+ by 12) "button" 'right)
(if (= s 1)
  (begin
    (circle 160 (- by 12) 6 'ink)
    (sw-tag 290 110 "pin, seen end on" 'right)
    (line 206 108 166 (- by 13) 'ink 1)))
(if (>= (said) 1) (text 160 214 (if (= s 1) "sewn over a pin: slack" "pin out, button lifted") 'centre 'small))
```

---

## Winding the shank

Bring the needle out between the button and the cloth. Wind the thread
round those loose stitches three or four times. That firm little stem
is the shank.

Then push the needle through to the wrong side and tie off there, where
the knot is hidden and does not rub.

Two slips undo the work. Cutting the thread at the shank lets it
unwind. Sewing through the holes again, tightly, pulls the shank flat.

```figure
(define by 98)
(define (button y)
  (rect 80 y 160 16 'grey) (frame 80 y 160 16 'ink 1.5)
  (rect 134 y 12 16 'paper) (rect 174 y 16 16 'paper)
  (line 134 y 134 (+ y 16) 'ink 1) (line 146 y 146 (+ y 16) 'ink 1)
  (line 174 y 174 (+ y 16) 'ink 1) (line 186 y 186 (+ y 16) 'ink 1))
(still
  (rect 30 150 260 7 'cool) (rect 30 157 260 7 'plant) (frame 30 150 260 14 'ink 1.5)
  (sw-tag 290 186 "cloth: right side up" 'right)
  (button by)
  (sw-thread (list 140 172 140 (- by 4) 160 (- by 12) 180 (- by 4) 180 172 160 178 140 172))
  (sw-tag 76 (+ by 12) "button" 'right)
  (for-range 0 5 (lambda (i) (sw-top 132 (+ 120 (* i 6)) 188 (+ 123 (* i 6)))))
  (sw-tag 240 132 "shank" 'left)
  (line 238 130 192 130 'ink 1))
(if (>= (said) 1) (sw-knot 160 178))
(text 160 214 (if (>= (said) 1) "tied off on the wrong side" "wound 3 or 4 times") 'centre 'small)
(if (>= (said) 2) (text 160 56 "do not cut it; do not pull it flat" 'centre 'small 'bold))
```

---

## How long a shank

A shank should be about as long as the cloth round the buttonhole is
thick.

A coat of thick wool needs a longer shank. A thin shirt needs only a
short one.

Too short, and the button pulls. Too long, and it flops and droops.

```figure
(still
  (text 160 56 "shank: as long as the cloth is thick" 'centre 'small)
  (sw-band 30 160 132 'right)
  (sw-band 30 150 56 'right)
  (rect 93 150 6 10 'ink)
  (rect 66 140 60 10 'grey) (frame 66 140 60 10 'ink 1.5)
  (sw-band 168 160 124 'right)
  (sw-band 168 152 58 'right)
  (sw-band 168 144 58 'right)
  (rect 229 142 6 18 'ink)
  (rect 202 132 60 10 'grey) (frame 202 132 60 10 'ink 1.5))
(if (>= (said) 1)
  (begin
    (text 96 196 "thin shirt: short" 'centre 'tiny)
    (text 236 196 "thick coat: longer" 'centre 'tiny)))
(if (>= (said) 2) (text 160 90 "too short pulls; too long droops" 'centre 'small 'bold))
```

---

## In short

Mark the place through the buttonhole, with the garment closed.

Sew through the holes with a double thread, over a pin, matching the
other buttons.

Wind a shank as long as the cloth is thick, and tie off on the wrong
side. Next, the practice.

```figure
(still (text 160 36 "In short" 'centre 'body 'bold))
(text 160 80 "mark it through the buttonhole" 'centre 'small)
(if (>= (said) 1) (text 160 120 "double thread, over a pin" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 160 "wind a shank" 'centre 'small)
    (text 160 190 "tie off on the wrong side" 'centre 'small)))
```
