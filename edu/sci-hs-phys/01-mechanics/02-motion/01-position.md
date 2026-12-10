# Position and displacement

```lesson
(objective "Give an object's position from a reference point, and find its displacement and the distance it travels.")
(standards "HSN-Q.A.1")
(minutes 20)
(keywords "position" "reference point" "displacement")
```

You can say exactly where something is on a line, and how far and which way it moved.

To say where an object is, you first choose a **reference point**: a fixed place you measure from, marked 0. Its **position** is how far it is from the reference point, with a sign for the side: + to the right, - to the left.

Move the slider. The cart's position is measured from the post at 0.

```figure
(define x (slider 'x -10 10 6 "Position (m)" 1))
(number-line 20 300 150 -10 10 1 5)
(line (nl-x 0) 150 (nl-x 0) 96 'ink 2)
(label (nl-x 0) 88 "0")
(mc-cart (nl-x x) 146 'cool)
(text 160 40 (string-append "position = " (if (> x 0) "+" "") (fmt x 0) " m") 'centre 'body 'bold)
(caption "1 mark = 1 m; + is to the right")
```

```check
(number
  (ask "Set the cart 4 m to the left of the post. What is its position, in meters?")
  (answer -4) (unit "m") (from "0 - 4")
  (wrong-if 4 "4 m is how far the cart is from the post, but it is on the left. Left of the reference point is negative.")
  (hint "Which side of 0 is the cart on?")
  (hint "Left of 0 is negative."))
```

---

## The choice of reference point

The reference point is a choice. A shop that is at +300 m from your home is at 0 m from the shop itself. Positions change with the reference point, so always say which one you use.

```check
(choice
  (ask "A school is 500 m east of a park. Taking the school as the reference point, with east as +, what is the park's position?")
  (right "-500 m")
  (wrong "+500 m"
    "+500 m is where the school is from the park. From the school, the park is to the west, which is the negative side.")
  (wrong "0 m"
    "0 m is the reference point itself, which here is the school, not the park.")
  (hint "Stand at the school. Which way is the park?"))
```

---

## Displacement

The **displacement** of an object is its change in position: where it ends minus where it started.

$$ Delta x = x_f - x_i $$

$Delta$ (the Greek letter delta) means "change in". A positive displacement means the object ended up to the right, a negative one to the left.

```figure
(define xi (slider 'xi -10 10 -3 "Start (m)" 1))
(define xf (slider 'xf -10 10 5 "End (m)" 1))
(number-line 20 300 150 -10 10 1 5)
(nl-mark xi 'cool "start")
(nl-mark xf 'warm "end")
(if (not (= xi xf)) (arrow (nl-x xi) 120 (nl-x xf) 120 'ink 2))
(text 160 50 (string-append "displacement = " (fmt xf 0) " - (" (fmt xi 0) ") = " (fmt (- xf xi) 0) " m") 'centre 'small 'bold)
(caption "1 mark = 1 m")
```

```check
(number
  (ask "A cart starts at -3 m and ends at +5 m. What is its displacement?")
  (answer 8) (unit "m") (from "5 - (-3)")
  (wrong-if 2 "That adds -3 and 5. Displacement is end minus start: 5 - (-3) = 8.")
  (wrong-if -8 "That is start minus end. Displacement is the end minus the start.")
  (hint "Use the sliders to show it.")
  (hint "5 - (-3) = 5 + 3."))
```

---

## Distance is not displacement

The **distance** an object travels counts every meter it moves, whichever way. It is never negative. Displacement only compares the start and the end.

A dog runs from 0 to +6 m, then back to +2 m. It travels 6 m + 4 m = 10 m. Its displacement is only +2 m.

```figure
(number-line 20 300 160 -2 8 1 2)
(nl-mark 0 'cool "start")
(nl-mark 2 'warm "end")
(nl-jump 0 6 'ink "+6 m")
(arrow (nl-x 6) 186 (nl-x 2) 186 'ink 2)
(label (nl-x 4) 204 "back 4 m")
(caption "distance 10 m; displacement +2 m")
```

```check
(choice
  (ask "A swimmer swims 50 m across a pool and 50 m back to the start. Which is true?")
  (right "The distance is 100 m and the displacement is 0 m")
  (wrong "The distance and the displacement are both 100 m"
    "The swimmer ends where she started, so her position did not change. Displacement compares only the start and the end: 0 m.")
  (wrong "The distance is 0 m and the displacement is 100 m"
    "That is the wrong way round. Distance adds every meter swum: 100 m. Displacement is end minus start: 0 m.")
  (hint "Where does the swimmer end up?"))
```

---

## A worked example

```example
(example
  (problem "A bus starts at +200 m, drives to +900 m, then backs up to +700 m. Find its distance and its displacement.")
  (step "First part: from 200 m to 900 m is 700 m.")
  (step "Second part: from 900 m back to 700 m is 200 m.")
  (step "Distance = 700 m + 200 m = 900 m.")
  (step "Displacement = end - start = 700 m - 200 m = +500 m.")
  (answer "Distance 900 m, displacement +500 m"))
```

Now you finish one.

```check
(number
  (ask "A runner goes from +10 m to +60 m, then back to +40 m. What distance does she travel?")
  (answer 70) (unit "m") (from "(60 - 10) + (60 - 40)")
  (wrong-if 30 "30 m is her displacement, end minus start. Distance counts both parts of the run: 50 m out and 20 m back.")
  (wrong-if 110 "That adds the positions. Add the lengths of the two parts instead: 50 m and 20 m.")
  (hint "How long is each part of the run?")
  (hint "50 m out, then 20 m back."))
```

---

## Practice

```check
(number
  (ask "A ball rolls from +4 m to -6 m. What is its displacement?")
  (answer -10) (unit "m") (from "-6 - 4")
  (wrong-if 10 "The ball ends to the left of where it started, so the displacement is negative.")
  (wrong-if -2 "That adds 4 and -6. Displacement is end minus start: -6 - 4.")
  (hint "End minus start."))
```

```check
(number
  (ask "A cat walks from 0 m to +3 m, then to -2 m, then to +1 m. What distance does it travel?")
  (answer 11) (unit "m") (from "3 + 5 + 3")
  (wrong-if 1 "1 m is the displacement. Distance adds the length of every part: 3 m, 5 m and 3 m.")
  (hint "Find the length of each of the three parts."))
```

```check
(choice
  (ask "Can a displacement be larger than the distance traveled?")
  (right "No: the distance is always at least as large")
  (wrong "Yes, if the object turns back"
    "Turning back adds to the distance but takes away from the displacement. The distance is never smaller than the size of the displacement.")
  (wrong "Yes, if the displacement is negative"
    "The sign gives only the direction. Its size is never more than the distance traveled.")
  (hint "Displacement is the straight line from start to end. Can any path be shorter?"))
```

---

So position is measured from a reference point with a sign, displacement is the change in position, and distance counts every meter moved.

# Lecture

## From what?

Imagine a friend calls and asks where you are. You say: three hundred
meters. Three hundred meters from what?

A position only means something once you say where you measure from.
That place is the reference point. We mark it zero.

In this lesson, things move along one straight line, like a cart on a
track. So one number, with a sign, is enough to say where something is.

```figure
(number-line 20 300 170 -10 10 1 5)
(define x (if (>= (said) 2) (* 7 (sin (/ (* 2 pi (seconds)) 8))) 3))
(mc-cart (nl-x x) 166 'cool)
(if (= (said) 0) (text 160 50 "300 m ... from what?" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (line (nl-x 0) 170 (nl-x 0) 112 'ink 2)
    (text (nl-x 0) 104 "reference point: 0" 'centre 'small)))
(if (>= (said) 2) (text 160 50 "one line, one number, a sign" 'centre 'body 'bold))
```

---

## Plus and minus

First, choose one direction to be positive. Here, to the right is plus,
and to the left is minus.

Watch the cart roll along the track. Its position is how far it is from
zero, with a sign for the side it is on.

Six meters to the right of zero, it is at plus six. Four meters to the
left, it is at minus four.

The minus sign does not mean a smaller distance. It means a direction:
the left side of zero.

```figure
(number-line 20 300 170 -10 10 1 5)
(line (nl-x 0) 170 (nl-x 0) 120 'ink 2)
(text (nl-x 0) 112 "0" 'centre 'small)
(text 300 112 "+" 'right 'big 'bold)
(text 20 112 "-" 'big 'bold)
(define x (if (>= (said) 2)
  (if (< (mc-mod (seconds) 6) 3) 6 -4)
  (if (>= (said) 1) (* 8 (sin (/ (* 2 pi (seconds)) 8))) 3)))
(mc-cart (nl-x x) 166 'cool)
(if (>= (said) 1)
  (text 160 50 (string-append "position = " (if (> x 0.5) "+" "") (fmt x 0) " m") 'centre 'body 'bold))
(if (>= (said) 3) (text 160 76 "minus: the left side of 0" 'centre 'small))
```

---

## Zero is a choice

Here are a home and a shop on one street. The shop is three hundred
meters east of the home.

Measure from the home, with east as plus. The shop is at plus three
hundred meters.

Now measure from the shop instead. The shop is at zero, and the home is
at minus three hundred.

Nothing moved. Only the zero moved. So always say which reference point
you are using.

```figure
(still
  (line 20 150 300 150 'ink 2)
  (frame 66 126 28 24 'ink 1.5)
  (poly '(62 126 80 112 98 126) 'ink)
  (text 80 168 "home" 'centre 'small)
  (frame 224 126 32 24 'ink 1.5)
  (rect 220 120 40 6 'grey)
  (text 240 168 "shop" 'centre 'small)
  (text 300 140 "east +" 'right 'tiny))
(define z (if (>= (said) 2) 240 80))
(if (= (said) 0)
  (begin
    (arrow 96 200 222 200 'ink 1.5)
    (text 160 194 "300 m east" 'centre 'small)))
(if (>= (said) 1)
  (begin
    (line z 140 z 160 'ink 3)
    (text 160 40 (if (>= (said) 2) "measured from the shop" "measured from home") 'centre 'body 'bold)
    (text 80 194 (if (>= (said) 2) "-300 m" "0 m") 'centre 'body)
    (text 240 194 (if (>= (said) 2) "0 m" "+300 m") 'centre 'body)))
(if (>= (said) 3) (text 160 226 "nothing moved: only the zero" 'centre 'small 'bold))
```

---

## Displacement

Now let something move. Its displacement is its change in position:
where it ends, minus where it started.

In symbols, $Delta x = x_f - x_i$.

```say
(say "In symbols, delta x equals x f minus x i.")
```

Delta, a Greek letter, means change in. x f is the final position, and
x i is the initial one, where it began.

A positive displacement means the object ended up to the right of where
it began. A negative one means it ended up to the left.

```figure
(number-line 20 300 170 -10 10 1 5)
(define p (mc-mod (seconds) 6))
(define x (+ -3 (* 8 (clamp (/ p 4) 0 1))))
(line (nl-x -3) 160 (nl-x -3) 180 'ink 2)
(text (nl-x -3) 118 "start" 'centre 'small)
(mc-cart (nl-x x) 166 'cool)
(if (>= (said) 1) (math 160 46 "Delta x = x_f - x_i" 22))
(if (>= (said) 2)
  (begin
    (line (nl-x 5) 160 (nl-x 5) 180 'ink 2)
    (text (nl-x 5) 118 "end" 'centre 'small)
    (if (> x -2.5) (arrow (nl-x -3) 100 (nl-x x) 100 'ink 2))))
(if (>= (said) 3) (text 160 226 "ends to the right: + ; to the left: -" 'centre 'small 'bold))
```

---

## A sign to watch

A cart starts at minus three meters and ends at plus five. What is its
displacement?

End minus start: five, minus minus three.

Taking away a negative is the same as adding. Five plus three is eight.
The displacement is plus eight meters.

A common slip is to add the two positions and get two. But look at the
track. The cart rolled three meters to reach zero, then five more. That
is eight.

```figure
(number-line 20 300 190 -10 10 1 5)
(nl-mark -3 'cool "start")
(nl-mark 5 'warm "end")
(text 20 34 "start -3 m, end +5 m" 'body)
(if (>= (said) 1) (text 20 58 "5 - (-3)" 'body))
(if (>= (said) 2) (text 20 82 "= 5 + 3 = +8 m" 'body 'bold))
(if (>= (said) 3)
  (begin
    (nl-jump -3 0 'ink "3 m")
    (nl-jump 0 5 'ink "5 m")
    (text 300 82 "not -3 + 5 = 2" 'right 'small)))
```

---

## Distance

Distance is something else. It counts every meter the object moves,
whichever way it goes. It is never negative.

A dog runs from zero out to plus six meters. Then it turns and trots
back to plus two.

It ran six meters out and four meters back. That is ten meters of
distance.

But it ended only two meters from where it started. Its displacement is
plus two meters.

```figure
(number-line 20 300 170 -2 8 1 2)
(define p (mc-mod (seconds) 7))
(define x (if (< p 3) (* 2 p) (if (< p 5) (- 6 (* 2 (- p 3))) 2)))
(define d (if (< p 3) (* 2 p) (if (< p 5) (+ 6 (* 2 (- p 3))) 10)))
(circle (nl-x x) 158 7 'warm)
(ring (nl-x x) 158 7 'ink 1)
(if (>= (said) 1)
  (begin
    (nl-jump 0 6 'ink "+6 m")
    (arrow (nl-x 6) 200 (nl-x 2) 200 'ink 2)
    (text (nl-x 4) 218 "back 4 m" 'centre 'small)))
(if (>= (said) 2) (text 20 36 (string-append "distance so far: " (fmt d 0) " m") 'body))
(if (>= (said) 3) (text 20 60 "displacement at the end: +2 m" 'body 'bold))
```

---

## There and back

Take it further. A swimmer swims fifty meters across a pool, and fifty
meters back.

She has swum a hundred meters. That is her distance.

But she ends exactly where she began. Her displacement is zero.

So distance can be far more than displacement. It can never be less: no
path is shorter than the straight line from start to end.

```figure
(still
  (frame 40 96 240 48 'ink 2)
  (line 40 120 280 120 'grey 1)
  (text 40 164 "0 m" 'centre 'small)
  (text 280 164 "50 m" 'centre 'small))
(define p (mc-mod (seconds) 8))
(define s (if (< p 4) (* 12.5 p) (- 100 (* 12.5 p))))
(define sx (+ 40 (* 4.8 s)))
(circle sx 120 6 'cool)
(ring sx 120 6 'ink 1)
(if (>= (said) 1) (text 160 46 (string-append "distance: " (fmt (* 12.5 p) 0) " m") 'centre 'body))
(if (>= (said) 2) (text 160 70 (string-append "displacement: " (fmt s 0) " m") 'centre 'body 'bold))
(if (>= (said) 3) (text 160 210 "distance is never less than displacement" 'centre 'small 'bold))
```

---

## Every day

You meet both every day. A car's odometer counts distance. It goes up
whether you drive to the shop or back home again.

A map that says the shop is three hundred meters east gives a
displacement: a size, and a direction from you.

Soon, speed will be built from distance, and velocity from
displacement. Keeping the two apart now makes that easy.

```figure
(define t (seconds))
(frame 30 60 120 40 'ink 2)
(text 90 50 "odometer" 'centre 'small)
(text 90 88 (string-append (fmt (+ 1200 (floor (* 10 t))) 0) " m") 'centre 'big 'bold)
(text 90 120 "counts distance" 'centre 'small)
(if (>= (said) 1)
  (begin
    (circle 190 160 5 'ink)
    (text 190 182 "you" 'centre 'small)
    (arrow 190 160 290 160 'ink 2.5)
    (text 240 150 "300 m east" 'centre 'small)
    (text 240 198 "a size and a direction" 'centre 'tiny)))
(if (>= (said) 2) (text 160 228 "speed: distance   velocity: displacement" 'centre 'small 'bold))
```

---

## In short

Position is how far something is from the reference point, with a sign
for the side.

Displacement is the change in position: the end minus the start.

Distance counts every meter moved, whichever way. Now try them
yourself.

```figure
(number-line 30 290 200 -2 8 1 2)
(text 160 40 "position: from 0, with a sign" 'centre 'body)
(nl-mark 0 'cool "start")
(if (>= (said) 1)
  (begin
    (text 160 70 "displacement = end - start" 'centre 'body 'bold)
    (nl-mark 2 'warm "end")))
(if (>= (said) 2)
  (begin
    (text 160 100 "distance: every meter moved" 'centre 'body)
    (nl-jump 0 6 'ink "6 m")
    (nl-jump 6 2 'ink "4 m")))
```
