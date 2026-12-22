# Position-time graphs

```lesson
(objective "Read a position-time graph and find the velocity as the slope of the line.")
(standards "HS-PS2-1" "HSF-IF.B.6")
(minutes 25)
(keywords "position-time graph" "instantaneous velocity")
```

You can read how an object moves from a graph of its position, and find its velocity as the slope.

A **position-time graph** shows an object's position (up the side) at each time (along the bottom). Each point says: at this time, the object was here.

This cart starts at +10 m and moves with a steady velocity. Move the slider.

```figure
(define v (slider 'v -3 3 2 "Velocity (m/s)" 0.5))
(graph 50 20 250 170 0 10 -20 40)
(graph-axes 1 10 "t (s)" "x (m)")
(plot (lambda (t) (+ 10 (* v t))) 'ink 2)
(plot-point 0 10 'warm)
(text 180 36 (string-append "v = " (fmt v 1) " m/s") 'small 'bold)
(caption "Steady velocity: a straight line")
```

```check
(choice
  (ask "Set the velocity to 0. What does the graph look like?")
  (right "A flat line: the position does not change")
  (wrong "A line that goes up steeply"
    "A steep line means the position changes quickly. At 0 m/s the cart stays at +10 m, so the line is flat.")
  (wrong "No line at all"
    "The cart still has a position at every time: +10 m. So there is a line, a flat one.")
  (hint "Where is the cart at each time when it does not move?"))
```

---

## The slope is the velocity

The slope of a line is its rise over its run. On a position-time graph the rise is a change in position and the run is a change in time:

$$ (Delta x)/(Delta t) = v $$

So the slope is the velocity. Steeper means faster; a line sloping down means a negative velocity.

```figure
(graph 50 20 250 170 0 8 0 40)
(graph-axes 1 10 "t (s)" "x (m)")
(plot (lambda (t) (+ 5 (* 4 t))) 'ink 2)
(path (list (gx 2) (gy 13) (gx 6) (gy 13) (gx 6) (gy 29)) 'cool 1.5)
(label (gx 4) (+ (gy 13) 14) "run 4 s")
(text (+ (gx 6) 5) (gy 21) "rise 16 m" 'small)
(plot-point 2 13 'warm)
(plot-point 6 29 'warm)
(caption "slope = 16 m / 4 s = 4 m/s")
```

```check
(number
  (ask "A position-time line goes through (1 s, 3 m) and (5 s, 23 m). What is the velocity?")
  (answer 5) (unit "m/s") (from "(23 - 3) / (5 - 1)")
  (wrong-if 0.2 "That is run over rise. The slope is the change in position over the change in time.")
  (wrong-if 4.6 "That divides 23 by 5, one point's position by its time. Use the changes between the two points.")
  (hint "Rise: 23 m - 3 m. Run: 5 s - 1 s.")
  (hint "20 m in 4 s."))
```

---

## Reading the direction

```figure
(graph 50 20 250 170 0 10 0 40)
(graph-axes 1 10 "t (s)" "x (m)")
(plot (lambda (t) (- 35 (* 3 t))) 'ink 2)
(caption "A line sloping down")
```

When the line slopes down, the position is decreasing, so the object moves in the negative direction. Here the slope is $(5 - 35)/10 = -3$ m/s.

```check
(choice
  (ask "On a position-time graph, line A is steeper than line B, and both slope up. What does that tell you?")
  (right "A moves faster than B, both in the + direction")
  (wrong "A is farther from the reference point than B"
    "Steepness is about how fast the position changes, not where the object is. A line can be steep and still be near 0.")
  (wrong "A moves in the - direction"
    "Both lines slope up, so both positions increase: both move in the + direction.")
  (hint "Steepness is slope, and slope is velocity."))
```

---

## A curved line

When the line curves, the velocity is changing. Then the velocity at one moment, the **instantaneous velocity**, is the slope of the straight line that just touches the curve at that point, called the tangent line.

This car starts from rest and speeds up steadily: $x = 0.5 t^2$ (x in meters, t in seconds). Move the slider to move the tangent.

```figure
(define t0 (slider 't0 1 9 3 "Time (s)" 1))
(graph 50 20 250 170 0 10 0 50)
(graph-axes 1 10 "t (s)" "x (m)")
(plot (lambda (t) (* 0.5 t t)) 'ink 2)
(define ta (max (/ t0 2) (- t0 2)))
(define tb (min 10 (+ t0 2)))
(line (gx ta) (gy (+ (* 0.5 t0 t0) (* t0 (- ta t0)))) (gx tb) (gy (min 50 (+ (* 0.5 t0 t0) (* t0 (- tb t0))))) 'ink 1)
(plot-point t0 (* 0.5 t0 t0) 'warm)
(text 110 48 (string-append "slope at " (fmt t0 0) " s = " (fmt t0 0) " m/s") 'small 'bold)
(caption "The tangent touches the curve at one point")
```

```check
(number
  (ask "Use the figure. What is the car's instantaneous velocity at t = 6 s?")
  (answer 6) (unit "m/s") (from "6")
  (wrong-if 18 "18 m is the car's position at 6 s, not its velocity. The velocity is the tangent's slope.")
  (wrong-if 3 "3 m/s is the average velocity from 0 to 6 s (18 m / 6 s). At 6 s itself the car is going faster.")
  (hint "Set the slider to 6 and read the slope."))
```

---

## A worked example

```example
(example
  (problem "A walker's position-time graph is a straight line from (0 s, 40 m) to (20 s, 10 m). Find her velocity.")
  (step "Rise: Delta x = 10 m - 40 m = -30 m.")
  (step "Run: Delta t = 20 s - 0 s = 20 s.")
  (step "Slope: v = -30 m / 20 s.")
  (answer "v = -1.5 m/s: she walks toward the reference point"))
```

Now you finish one.

```check
(number
  (ask "A line goes from (2 s, 50 m) to (7 s, 20 m). What is the velocity?")
  (answer -6) (unit "m/s") (from "(20 - 50) / (7 - 2)")
  (wrong-if 6 "The position goes down from 50 m to 20 m, so the velocity is negative.")
  (hint "Rise: 20 - 50. Run: 7 - 2."))
```

---

## Practice

```check
(choice
  (ask "A position-time graph is a flat line at x = -5 m from 0 s to 10 s. What is the object doing?")
  (right "Standing still at -5 m")
  (wrong "Moving at -5 m/s"
    "-5 m is the position, read up the side. The slope is 0, so the velocity is 0.")
  (wrong "Moving backward slowly"
    "The line is flat, so the position never changes. The object is at rest.")
  (hint "What is the slope of a flat line?"))
```

```check
(number
  (ask "A bike's position-time line rises 45 m in 9 s. What is its velocity?")
  (answer 5) (unit "m/s") (from "45 / 9")
  (wrong-if 405 "Velocity is the rise divided by the run, not multiplied.")
  (hint "Slope = rise / run."))
```

```check
(choice
  (ask "A position-time graph curves upward, getting steeper and steeper. What is happening?")
  (right "The object is speeding up")
  (wrong "The object is slowing down"
    "A steeper line means a larger slope, so a larger velocity. Getting steeper means getting faster.")
  (wrong "The object is moving at a steady velocity"
    "A steady velocity gives a straight line. A curve means the slope, the velocity, is changing.")
  (hint "Slope is velocity. What happens to the slope?"))
```

---

So on a position-time graph, the slope is the velocity: a straight line means a steady velocity, and on a curve the tangent's slope gives the instantaneous velocity.

# Lecture

## A trip, written down

A cart rolls along a straight track. It starts 10 meters from the
reference point and moves away at a steady 2 meters per second.

Now record where it is at every moment. Time goes along the bottom.
Position goes up the side. Each point says: at this time, the cart was
here.

The points join into a line. That line is a position-time graph: the
whole trip, in one picture.

```figure
(still
  (line 40 60 290 60 'ink 1.5)
  (line 50 60 50 42 'ink 2)
  (text 50 34 "0" 'centre 'small))
(define tt (min 10 (mc-mod (seconds) 12)))
(define x (+ 10 (* 2 tt)))
(mc-cart (+ 50 (* 6 x)) 60 'cool)
(text 290 34 (string-append "t = " (fmt tt 0) " s   x = " (fmt x 0) " m") 'right 'small)
(if (>= (said) 1)
  (begin
    (graph 50 90 240 100 0 10 0 40)
    (graph-axes 1 10 "t (s)" "x (m)")
    (line (gx 0) (gy 10) (gx tt) (gy x) 'ink 2)
    (plot-point tt x 'warm)))
(if (>= (said) 2) (text 175 110 "a position-time graph" 'centre 'small 'bold))
```

---

## Reading a point

Read one point. Go along the bottom to 5 seconds, then up to the line,
then across to the side: 20 meters. At 5 seconds, the cart was 20
meters from the reference point.

Here is a mistake people make. The line climbs, so it looks like a hill
the cart drove up. But the track is flat and straight. The line rises
because the position grows as time goes on.

```figure
(still
  (line 40 60 290 60 'ink 1.5)
  (line 50 60 50 42 'ink 2)
  (text 50 34 "0" 'centre 'small)
  (graph 50 90 240 100 0 10 0 40)
  (graph-axes 1 10 "t (s)" "x (m)")
  (line (gx 0) (gy 10) (gx 10) (gy 30) 'ink 2))
(graph 50 90 240 100 0 10 0 40)
(define tt (if (>= (said) 1) (min 10 (mc-mod (seconds) 12)) 5))
(define x (+ 10 (* 2 tt)))
(mc-cart (+ 50 (* 6 x)) 60 'cool)
(plot-point tt x 'warm)
(if (= (said) 0)
  (begin
    (path (list (gx 5) (gy 0) (gx 5) (gy 20) (gx 0) (gy 20)) 'cool 1.5)
    (text (+ (gx 5) 8) (+ (gy 20) 16) "5 s, 20 m" 'small 'bold)))
(if (>= (said) 1) (text 290 34 "a flat track, not a hill" 'right 'small 'bold))
```

---

## The slope is the velocity

How steep is the line? The slope of a line is its rise over its run.

Take two points. At 2 seconds this object is at 13 meters, and at 6
seconds it is at 29. The run is 4 seconds. The rise is 16 meters.

So the slope is 16 meters over 4 seconds: 4 meters per second. Rise
over run is a change in position over a change in time. That is
exactly the velocity from the last lesson.

So the slope is the velocity: $(Delta x)/(Delta t) = v$.

```say
(say "So the slope is the velocity: delta x over delta t equals v.")
```

```figure
(still
  (graph 50 40 220 140 0 8 0 70)
  (graph-axes 1 10 "t (s)" "x (m)")
  (line (gx 0) (gy 5) (gx 8) (gy 37) 'ink 2))
(graph 50 40 220 140 0 8 0 70)
(if (>= (said) 1)
  (begin
    (path (list (gx 2) (gy 13) (gx 6) (gy 13) (gx 6) (gy 29)) 'cool 1.5)
    (text (gx 4) (+ (gy 13) 14) "run 4 s" 'centre 'small)
    (text (+ (gx 6) 6) (gy 21) "rise 16 m" 'small)
    (plot-point 2 13 'warm)
    (plot-point 6 29 'warm)))
(if (>= (said) 2) (text 290 40 "16 m / 4 s = 4 m/s" 'right 'small 'bold))
(if (>= (said) 3) (math 200 82 "(Delta x)/(Delta t) = v" 20))
```

---

## Steep, flat and falling

Steeper means faster. These three carts all start at 10 meters, at 1,
2 and 4 meters per second. The fastest one has the steepest line.

A flat line means the position does not change. Its slope is zero, so
the velocity is zero: the cart is at rest.

A line that slopes down means the position is getting smaller. This
one falls from 35 meters to 5 in 10 seconds. Its slope is minus 30
over 10: a velocity of minus 3 meters per second.

```figure
(still
  (graph 50 30 240 150 0 10 0 40)
  (graph-axes 1 10 "t (s)" "x (m)"))
(graph 50 30 240 150 0 10 0 40)
(define tt (mc-mod (seconds) 10))
(if (= (said) 0)
  (let ((t4 (min tt 7.5)))
    (line (gx 0) (gy 10) (gx 10) (gy 20) 'ink 1.5)
    (line (gx 0) (gy 10) (gx 10) (gy 30) 'ink 1.5)
    (line (gx 0) (gy 10) (gx 7.5) (gy 40) 'ink 1.5)
    (text 290 99 "1 m/s" 'right 'tiny)
    (text 290 63 "2 m/s" 'right 'tiny)
    (text (+ (gx 7.5) 6) (+ (gy 40) 10) "4 m/s" 'tiny)
    (plot-point tt (+ 10 tt) 'warm)
    (plot-point tt (+ 10 (* 2 tt)) 'warm)
    (plot-point t4 (+ 10 (* 4 t4)) 'warm)))
(if (= (said) 1)
  (begin
    (line (gx 0) (gy 20) (gx 10) (gy 20) 'ink 2)
    (plot-point tt 20 'warm)
    (text (gx 5) (- (gy 20) 10) "slope 0: at rest" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (line (gx 0) (gy 35) (gx 10) (gy 5) 'ink 2)
    (plot-point tt (- 35 (* 3 tt)) 'warm)
    (text 290 52 "(5 - 35) / 10 = -3 m/s" 'right 'small 'bold)))
```

---

## Height is not speed

Another common slip is to read the height of the line as the speed.
The height is the position: where the object is. The slope is the
velocity: how fast that position changes.

This flat line sits at minus 5 meters. The object is not moving at
minus 5 meters per second. It is standing still, 5 meters on the minus
side.

And this line is high but nearly flat. That object is far away, and
moving slowly.

```figure
(still
  (graph 50 30 240 160 0 10 -10 30)
  (graph-axes 1 10 "t (s)" "x (m)"))
(graph 50 30 240 160 0 10 -10 30)
(if (= (said) 0)
  (begin
    (text 170 92 "height: where it is" 'centre 'small)
    (text 170 112 "slope: how fast" 'centre 'small 'bold)))
(if (>= (said) 1)
  (begin
    (line (gx 0) (gy -5) (gx 10) (gy -5) 'ink 2)
    (text (gx 5) 186 "at rest at -5 m" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (line (gx 0) (gy 24) (gx 10) (gy 29) 'ink 2)
    (text (gx 5) 76 "far away, slow: 0.5 m/s" 'centre 'small 'bold)))
```

---

## The bus, as a graph

In the last lesson, a bus went 15 meters per second for 8 seconds,
stopped at a light for 4 seconds, then went 10 meters per second for 8
more.

Here is that trip as a graph: a steep piece, a flat piece for the stop,
and a less steep piece. Each slope is the velocity during that piece.

Its average velocity was 200 meters over 20 seconds: 10 meters per
second. On the graph, that is the slope of the straight line from the
start to the end. The last piece, also at 10 meters per second, lies
right along it.

```figure
(define tt (min 20 (mc-mod (seconds) 24)))
(define x (if (< tt 8) (* 15 tt) (if (< tt 12) 120 (+ 120 (* 10 (- tt 12))))))
(if (= (said) 0)
  (begin
    (text 160 70 "15 m/s for 8 s" 'centre 'body)
    (text 160 100 "stopped for 4 s" 'centre 'body)
    (text 160 130 "10 m/s for 8 s" 'centre 'body)))
(if (>= (said) 1)
  (begin
    (graph 50 30 240 150 0 20 0 200)
    (graph-axes 4 50 "t (s)" "x (m)")
    (path (list (gx 0) (gy 0) (gx 8) (gy 120) (gx 12) (gy 120) (gx 20) (gy 200)) 'ink 2)
    (text (+ (gx 4) 8) (+ (gy 60) 12) "15 m/s" 'small)
    (text (gx 10) (- (gy 120) 8) "0 m/s" 'centre 'small)
    (text 250 76 "10 m/s" 'small)
    (plot-point tt x 'warm)))
(if (>= (said) 2)
  (begin
    (line (gx 0) (gy 0) (gx 20) (gy 200) 'cool 1.5)
    (text 100 66 "average: 10 m/s" 'small 'bold)))
```

---

## A curved line

Not every graph is straight. A car starts from rest and speeds up
steadily. Its graph curves upward, steeper and steeper.

A curve has no single slope. So what is the velocity at one moment?
Draw the straight line that just touches the curve there: the tangent
line. Its slope is the instantaneous velocity, the velocity at that
instant.

Watch the tangent slide along. As the curve gets steeper, so does the
tangent. For this car, the slope in meters per second equals the time
in seconds: 3 meters per second at 3 seconds, and 6 at 6 seconds.

```figure
(still
  (graph 50 30 240 150 0 10 0 50)
  (graph-axes 1 10 "t (s)" "x (m)")
  (plot (lambda (t) (* 0.5 t t)) 'ink 2))
(graph 50 30 240 150 0 10 0 50)
(define t0 (if (>= (said) 2) (+ 1 (mc-mod (* 0.8 (seconds)) 8)) 3))
(define ta (max (/ t0 2) (- t0 2)))
(define tb (min 10 (+ t0 2)))
(define y0 (* 0.5 t0 t0))
(if (>= (said) 1)
  (begin
    (line (gx ta) (gy (+ y0 (* t0 (- ta t0)))) (gx tb) (gy (+ y0 (* t0 (- tb t0)))) 'cool 1.5)
    (plot-point t0 y0 'warm)
    (text 70 60 (string-append "slope at " (fmt t0 1) " s: " (fmt t0 1) " m/s") 'small 'bold)))
```

---

## Not the position, not the average

Take 6 seconds. The car is at 18 meters. That is a position, not a
velocity.

Divide 18 meters by 6 seconds and you get 3 meters per second. That is
the average velocity since the start: the slope of a straight line from
the start to this point.

But the tangent at 6 seconds has a slope of 6 meters per second. The
car has been speeding up, so right now it is going twice as fast as its
average so far.

```figure
(still
  (graph 50 30 240 150 0 10 0 50)
  (graph-axes 1 10 "t (s)" "x (m)")
  (plot (lambda (t) (* 0.5 t t)) 'ink 2))
(graph 50 30 240 150 0 10 0 50)
(path (list (gx 6) (gy 0) (gx 6) (gy 18) (gx 0) (gy 18)) 'grey 1)
(plot-point 6 18 'warm)
(text 70 60 "at 6 s: x = 18 m" 'small)
(if (>= (said) 1)
  (begin
    (line (gx 0) (gy 0) (gx 6) (gy 18) 'cool 1.5)
    (text 70 80 "average: 18 / 6 = 3 m/s" 'small)))
(if (>= (said) 2)
  (begin
    (line (gx 4) (gy 6) (gx 8) (gy 30) 'ink 1.5)
    (text 70 100 "tangent: 6 m/s" 'small 'bold)))
```

---

## An example, slowly

A walker's graph is a straight line from 40 meters at 0 seconds to 10
meters at 20 seconds. What is the velocity?

The rise is the end minus the start: 10 minus 40 is minus 30 meters.
It is negative, because the line goes down.

The run is 20 seconds minus 0: 20 seconds.

The slope is minus 30 over 20: minus 1.5 meters per second. The walker
is heading back toward the reference point at 1.5 meters per second.

```figure
(still
  (graph 60 100 220 90 0 20 0 50)
  (graph-axes 2 10 "t (s)" "x (m)")
  (line (gx 0) (gy 40) (gx 20) (gy 10) 'ink 2)
  (text 24 34 "from (0 s, 40 m) to (20 s, 10 m)" 'small))
(graph 60 100 220 90 0 20 0 50)
(define tt (min 20 (mc-mod (seconds) 24)))
(plot-point tt (- 40 (* 1.5 tt)) 'warm)
(if (>= (said) 1)
  (begin
    (line (gx 20) (gy 40) (gx 20) (gy 10) 'cool 1.5)
    (text (- (gx 20) 6) (gy 25) "rise -30 m" 'right 'small)
    (text 24 54 "rise: 10 - 40 = -30 m" 'small)))
(if (>= (said) 2)
  (begin
    (line (gx 0) (gy 40) (gx 20) (gy 40) 'cool 1.5)
    (text 24 74 "run: 20 - 0 = 20 s" 'small)))
(if (>= (said) 3) (text 290 92 "v = -30 / 20 = -1.5 m/s" 'right 'small 'bold))
```

---

## In short

On a position-time graph, the slope is the velocity.

A straight line means a steady velocity. Flat means at rest, and
sloping down means a negative velocity.

On a curve, the slope of the tangent gives the instantaneous velocity.
Next, you practice.

```figure
(still (text 160 60 "slope = velocity" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 104 "straight: steady velocity" 'centre 'body)
    (text 160 128 "flat: at rest" 'centre 'body)
    (text 160 152 "down: negative velocity" 'centre 'body)))
(if (>= (said) 2) (text 160 194 "curve: the tangent's slope" 'centre 'body 'bold))
```
