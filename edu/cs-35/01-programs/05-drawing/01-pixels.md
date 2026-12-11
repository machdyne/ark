# Points on the screen

```lesson
(objective "Find a point on the screen by its x and y, and light it with PLOT.")
(standards "1B-AP-10")
(minutes 20)
(keywords "pixel (on the screen)" "coordinates (on the screen)")
```

In this lesson you start to draw.

BASIC's screen is made of tiny dots: 320 across and 240 down. Each dot
is a **pixel**. A pixel can be lit or dark.

Two numbers find a pixel. They are its **coordinates**:

- x: how far across from the left edge;
- y: how far down from the top edge.

Both count from 0. So x goes from 0 to 319, and y from 0 to 239.

Drag the point on the screen below and watch its coordinates.

```figure
(cs1-screen)
(define p (drag 'p 160 104))
(define x (cs1-px (car p)))
(define y (cs1-py (car (cdr p))))
(circle (cs1-sx x) (cs1-sy y) 3 'ink)
(text 40 208 "0, 0 is the top left corner" 'small)
(text 160 230 (string-append "x = " (cs1-n x) "   y = " (cs1-n y)) 'body 'centre)
```

```sources
(source "docs/basic_app.md, The screen; Beyond BASIC 1")
```

```check
(choice
  (ask "Where is the pixel with x = 0 and y = 0?")
  (right "The top left corner")
  (wrong "The bottom left corner"
    "On this screen, y counts down from the top. So y = 0 is the top row.")
  (wrong "The middle of the screen"
    "x counts from the left edge and y from the top edge. 0 and 0 is where those edges meet.")
  (hint "x counts from the left edge, y from the top edge."))
```

---

## Down is more

On this screen, a bigger y is lower down. That is the one surprise.

```check
(choice
  (ask "Which pixel is nearest the bottom of the screen?")
  (right "x = 10, y = 200")
  (wrong "x = 200, y = 10"
    "x tells how far across. y tells how far down, and y = 10 is near the top.")
  (wrong "x = 100, y = 100"
    "y = 100 is less than half way down. y = 200 is lower.")
  (hint "Look at y. A bigger y is lower."))
```

---

## PLOT

`PLOT x, y` lights one pixel. `CLS` clears the screen first.

```basic
10 CLS
20 PLOT 160, 120
```

The screen is 320 wide, and half of 320 is 160. It is 240 high, and
half of 240 is 120. So this lights the pixel in the middle.

```check
(number
  (ask "What y is half way down the screen?")
  (answer 120) (from "240 / 2")
  (wrong-if 160 "160 is half way across. The screen is 240 pixels high, so half way down is 120.")
  (hint "The screen is 240 pixels high."))
```

```sources
(source "docs/basic_app.md, Beyond BASIC 1: CLS and PLOT")
```

---

## A row of points

A loop can plot many points. Here x goes up by 8, and y stays 60:

```basic
10 CLS
20 FOR X = 0 TO 319 STEP 8
30 PLOT X, 60
40 NEXT
```

```figure
(cs1-screen)
(for-range 0 40 (lambda (i) (cs1-plot (* 8 i) 60)))
(caption "A dotted line across the screen")
```

```check
(choice
  (ask "Line 30 is changed to 30 PLOT 60, X. What does the program draw?")
  (right "A dotted line going down")
  (wrong "A dotted line going across"
    "Now x stays 60, and y changes. When only y changes, the points go down the screen.")
  (wrong "One point"
    "The loop still plots many points. Only their direction changes.")
  (hint "In PLOT 60, X, which number changes?"))
```

---

## Worked example

```example
(example
  (problem "Light the pixel 10 across from the left and 30 down from the top.")
  (step "Across is x: x = 10.")
  (step "Down is y: y = 30.")
  (step "x comes first: PLOT 10, 30.")
  (answer "PLOT 10, 30"))
```

```example
(example
  (problem "Light the pixel in the bottom right corner.")
  (step "The last pixel across is x = 319, since x counts from 0.")
  (step (number (ask "What is y at the bottom?") (answer 239) (from "240 - 1")
    (wrong-if 240 "y counts from 0, so the 240 rows are 0 to 239.")))
  (answer "PLOT 319, 239"))
```

---

## Practice

```check
(choice
  (ask "Which line lights a pixel near the top right corner?")
  (right "PLOT 310, 5")
  (wrong "PLOT 5, 310"
    "x comes first. PLOT 5, 310 has x = 5, near the left. And y = 310 is past the bottom.")
  (wrong "PLOT 310, 230"
    "y = 230 is near the bottom. Near the top, y is small.")
  (hint "Right means a big x. Top means a small y."))
```

```try
(try (app "basic")
  (task "In BASIC, type NEW. Type the row of points program and run it. Then change STEP 8 to STEP 2. Run it again and come back.")
  (check (choice
    (ask "What changed?")
    (right "The points are closer together")
    (wrong "The points are farther apart" "STEP 2 moves x by 2, not 8, so the points are closer.")
    (wrong "The line moved down" "y is still 60, so the line is at the same height.")
    (hint "STEP sets how far apart the points are."))))
```

So: a pixel is found by its coordinates x and y, counted from the top left corner, and PLOT lights it.

# Lecture

## Tiny dots

Look closely at a screen. It is made of tiny dots, in rows.

BASIC's screen has 320 dots across, and 240 dots down.

Each dot is called a pixel. A pixel can be lit, or it can be dark.

```figure
(still
  (cs1-screen)
  (grid 100 52 8 5 15 'ink))
(if (>= (said) 1)
  (begin
    (arrow 50 30 270 30 'ink 1.5)
    (text 160 24 "320 across" 'centre 'small)
    (arrow 48 40 48 190 'ink 1.5)
    (text 56 160 "240 down" 'small)))
(define s (floor (seconds)))
(if (>= (said) 2)
  (for-range 0 40
    (lambda (k)
      (let ((i (modulo k 8)) (j (floor (/ k 8))))
        (if (= 0 (modulo (+ i j s) 3))
            (rect (+ 102 (* 15 i)) (+ 54 (* 15 j)) 11 11 'ink))))))
(if (>= (said) 2) (text 160 222 "each square: one pixel" 'centre 'body))
```

---

## Two numbers find a pixel

How do you tell the computer which pixel you mean? You give it two numbers. They are the pixel's coordinates.

The first number is x. It says how far across, from the left edge.

The second number is y. It says how far down, from the top edge.

```figure
(still (cs1-screen))
(circle (cs1-sx 200) (cs1-sy 80) 4 'ink)
(if (>= (said) 1)
  (begin
    (arrow 40 (cs1-sy 80) (- (cs1-sx 200) 6) (cs1-sy 80) 'ink 1.5)
    (text 110 (- (cs1-sy 80) 6) "x = 200" 'centre 'small 'bold)
    (text 160 216 "x: how far across" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (arrow (cs1-sx 200) 14 (cs1-sx 200) (- (cs1-sy 80) 6) 'ink 1.5)
    (text (+ (cs1-sx 200) 8) 44 "y = 80" 'small 'bold)
    (text 160 233 "y: how far down" 'centre 'body)))
```

---

## Counting from 0

Both numbers count from 0. The top left corner is x 0, y 0.

So x goes from 0 to 319. That is 320 pixels across. And y goes from 0 to 239. That is 240 rows.

That is why the bottom right corner is 319, 239, and not 320, 240.

```figure
(still (cs1-screen))
(circle (cs1-sx 0) (cs1-sy 0) 3 'ink)
(text 46 34 "0, 0" 'small 'bold)
(if (>= (said) 1)
  (begin
    (circle (cs1-sx 319) (cs1-sy 0) 3 'ink)
    (text 274 34 "319, 0" 'right 'small)
    (circle (cs1-sx 0) (cs1-sy 239) 3 'ink)
    (text 46 186 "0, 239" 'small)))
(if (>= (said) 2)
  (begin
    (circle (cs1-sx 319) (cs1-sy 239) 3 'ink)
    (text 274 186 "319, 239" 'right 'small 'bold)
    (text 160 222 "not 320, 240" 'centre 'body)))
```

---

## Down is more

Here is the one surprise. On this screen, a bigger y is lower down.

Watch the point slide down. Its y gets bigger and bigger.

In math class, graphs often go the other way, with up as more. On the screen, y starts at the top. Mixing these up is a common mistake.

```figure
(still (cs1-screen))
(define y (if (>= (said) 1) (floor (modulo (* 40 (seconds)) 240)) 20))
(circle (cs1-sx 160) (cs1-sy y) 4 'ink)
(text 160 222 (string-append "x = 160    y = " (cs1-n y)) 'centre 'body 'bold)
(if (>= (said) 2) (text 160 40 "bigger y: lower" 'centre 'small))
```

---

## PLOT

To light a pixel, BASIC has PLOT. You write PLOT, then x, then y.

CLS clears the screen first, so it starts all dark.

PLOT 160, 120 lights the middle. Half of 320 is 160, and half of 240 is 120.

```figure
(still
  (cs1-screen)
  (text 160 222 "10 CLS     20 PLOT 160, 120" 'centre 'body))
(if (>= (said) 2)
  (begin
    (line (cs1-sx 160) 14 (cs1-sx 160) 194 'grey 1)
    (line 40 (cs1-sy 120) 280 (cs1-sy 120) 'grey 1)
    (circle (cs1-sx 160) (cs1-sy 120) 3 'ink)
    (text (+ (cs1-sx 160) 8) (- (cs1-sy 120) 6) "160, 120" 'small 'bold)))
```

---

## A row of points

A loop can plot many points. FOR X equals 0 TO 319 STEP 8 makes X go up by 8 each time.

Inside the loop, PLOT X, 60 lights a point. Each new point is 8 pixels to the right. And y stays at 60.

Together, the points make a dotted line across the screen.

```figure
(still
  (cs1-screen)
  (text 16 214 "20 FOR X = 0 TO 319 STEP 8" 'small)
  (text 16 232 "30 PLOT X, 60" 'small))
(define n (if (>= (said) 1) (min 40 (floor (* 8 (seconds)))) 0))
(for-range 0 n (lambda (i) (circle (cs1-sx (* 8 i)) (cs1-sy 60) 1.5 'ink)))
(if (> n 0) (text 280 232 (string-append "X = " (cs1-n (* 8 (- n 1)))) 'right 'small 'bold))
```

---

## x comes first

In PLOT, x always comes first, and then y.

Now change the line to PLOT 60, X. Here x stays at 60, and y changes.

So the dots go down the screen, not across. Swap the two numbers, and you get a different picture.

```figure
(still (cs1-screen))
(for-range 0 40 (lambda (i) (circle (cs1-sx (* 8 i)) (cs1-sy 60) 1.5 'grey)))
(text 160 214 "PLOT X, 60: across" 'centre 'small)
(define n (if (>= (said) 1) (min 30 (floor (* 8 (seconds)))) 0))
(for-range 0 n (lambda (i) (circle (cs1-sx 60) (cs1-sy (* 8 i)) 1.5 'ink)))
(if (>= (said) 1) (text 160 232 "PLOT 60, X: down" 'centre 'small 'bold))
```

---

## An example, slowly

Let's find one together. We want the pixel 40 across from the left, and 200 down from the top.

Across is x. So x is 40.

Down is y. So y is 200. That is a big y, so the pixel is near the bottom.

And x comes first. So the line is PLOT 40, 200.

```figure
(still (cs1-screen))
(if (= (said) 0) (text 160 100 "40 across, 200 down" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (arrow 40 (cs1-sy 200) (- (cs1-sx 40) 5) (cs1-sy 200) 'ink 1.5)
    (text 30 214 "x = 40" 'small 'bold)))
(if (>= (said) 2)
  (begin
    (arrow (cs1-sx 40) 14 (cs1-sx 40) (- (cs1-sy 200) 5) 'ink 1.5)
    (text 110 214 "y = 200" 'small 'bold)))
(if (>= (said) 3)
  (begin
    (circle (cs1-sx 40) (cs1-sy 200) 3 'ink)
    (text 160 234 "PLOT 40, 200" 'centre 'body 'bold)))
```

---

## Pixels everywhere

Every picture on a screen is made of pixels. Letters are, and photos, and games too.

This screen has 320 times 240 pixels. That is 76,800 tiny dots!

```figure
(still (cs2-pixels 104 24 8 14 '(102 255 255 255 126 60 24)))
(if (>= (said) 1) (text 160 170 "320 x 240 = 76,800" 'centre 'body 'bold))
(text 160 214 "a heart, made of pixels" 'centre 'small)
```

---

## In short

A pixel is one tiny dot on the screen.

Two numbers find it: x, how far across, and y, how far down. Both count from 0, at the top left corner.

PLOT x, y lights that pixel. And a bigger y is lower down.

```figure
(still (cs1-screen))
(circle (cs1-sx 0) (cs1-sy 0) 3 'ink)
(if (>= (said) 1)
  (begin
    (text 46 34 "0, 0" 'small 'bold)
    (arrow 50 60 150 60 'ink 1.5)
    (text 156 64 "x" 'body 'bold)
    (arrow 50 60 50 140 'ink 1.5)
    (text 46 158 "y" 'body 'bold)))
(if (>= (said) 2)
  (begin
    (circle (cs1-sx 260) (cs1-sy 160) 3 'ink)
    (text 160 222 "PLOT x, y" 'centre 'body 'bold)))
```
