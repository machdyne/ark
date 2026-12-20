# The speed of sound

```lesson
(objective "Compute with the speed of sound in air, water and steel, and find a distance from an echo.")
(standards "HS-PS4-1" "HSA-CED.A.4")
(minutes 25)
(keywords "echo")
```

You learn how fast sound travels in different materials, and how to
measure a distance with a sound that bounces back.

The speed of sound depends on the medium. In dry air at 20 °C it is
343 m/s, about 1,125 ft/s. It is faster in warmer air, and much faster
in liquids and solids, where the particles are closely linked:

| Medium | speed of sound |
|---|---|
| air, 0 °C | 331 m/s |
| air, 20 °C | 343 m/s |
| fresh water | 1,480 m/s |
| steel | 5,960 m/s |

Sound covers a distance $d$ in a time $t = d / v$.

```sources
(source "OpenStax, College Physics 2e (2022), section 17.2, Speed of Sound, Frequency, and Wavelength, table 17.1")
```

```check
(number
  (ask "Thunder is heard 3.0 s after a lightning flash. The light arrives almost at once. About how far away was the strike, in meters? Use 343 m/s.")
  (answer 1029) (within 1) (unit "m") (from "343 * 3.0")
  (wrong-if 114 "That is 343 / 3.0. Distance is speed times time.")
  (hint "d = v t."))
```

---

## Echoes

Sound reflects from hard surfaces such as cliffs and walls. A
reflected sound that you hear back is an **echo**. The sound goes to
the wall and back, so it travels twice the distance to the wall:

$$ d = v t / 2 $$

Change the distance to the cliff and watch the sound go out and come
back.

```figure
(define D (slider 'd 50 300 150 "Cliff (m)" 25))
(define x1 (+ 30 (* 0.9 D)))
(define tt (/ (* 2 D) 343))
(define t (modulo (seconds) (+ tt 1)))
(define r (* 0.9 343 t))
(still
  (wv-surface 10 310 170 #f)
  (circle 30 150 7 'warm)
  (rect x1 50 16 120 'grey)
  (text (/ (+ 30 x1) 2) 200 (string-append (fmt D 0) " m") 'centre 'small)
  (text 160 30 (string-append "there and back: " (fmt tt 2) " s") 'centre 'small 'bold))
(define (half r) (min 40 (rad->deg (asin (min 1 (/ 70 (max r 1)))))))
(define rb (* 0.9 D))
(if (and (> r 1) (< r rb)) (arc 30 150 r (- (half r)) (half r) 'ink 2))
(if (and (>= r rb) (< r (* 2 rb)))
    (let ((h (min (half r) (rad->deg (acos (min 1 (/ rb r)))))))
      (if (> h 0.5) (arc (+ x1 rb) 150 r (- 180 h) (+ 180 h) 'ink 2))))
(caption "Real time. Sound at 343 m/s.")
```

```check
(number
  (ask "You shout toward a cliff and hear the echo 2.0 s later. How far away is the cliff, in meters? Use 343 m/s.")
  (answer 343) (unit "m") (from "343 * 2.0 / 2")
  (wrong-if 686 "That is the whole path, there and back. The cliff is half that distance away.")
  (hint "The sound goes there and back in 2.0 s.")
  (hint "d = 343 * 2.0 / 2."))
```

---

## Worked example

```example
(example
  (problem "A hammer strikes one end of a steel rail 1,000 m long. How much sooner does the sound arrive at the far end through the steel than through the air at 20 °C?")
  (step "Through steel: t = 1,000 / 5,960 = 0.17 s.")
  (step "Through air: t = 1,000 / 343 = 2.92 s.")
  (step "Difference: 2.92 - 0.17 = 2.75 s.")
  (answer "about 2.75 s sooner"))
```

```example
(example
  (problem "A diver hears an echo from an underwater rock face 0.40 s after clapping two stones together. Use 1,480 m/s for fresh water. How far away is the rock?")
  (step "d = v t / 2.")
  (step (number (ask "d, in meters?") (answer 296) (unit "m") (from "1480 * 0.40 / 2")
    (wrong-if 592 "That is the whole path, there and back. Divide by 2.")
    (wrong-if 69 "That uses the speed in air. The sound travels through water, at 1,480 m/s.")
    (hint "1,480 * 0.40 / 2.")))
  (answer "296 m"))
```

---

## Practice

```check
(number
  (ask "Sound travels 1 mile (1,609 m) through air at 20 °C. How long does it take, to the nearest tenth of a second?")
  (answer 4.7) (within 0.05) (unit "s") (from "1609 / 343")
  (wrong-if 551887 "That multiplies. Time is distance divided by speed.")
  (hint "t = d / v."))
```

```check
(choice
  (ask "Why is sound faster in steel than in air?")
  (right "The particles of steel are tightly linked, so a push passes on very quickly")
  (wrong "Steel is denser, and denser things always carry sound faster"
    "Density alone does not decide it: the stiffness of the links matters most. Steel is very stiff, so it carries sound fast.")
  (wrong "Sound in steel has a higher frequency"
    "The frequency is set by the source, not the medium. The medium sets the speed.")
  (hint "Think about how a push passes from particle to particle."))
```

So: sound travels at 343 m/s in air at 20 °C and faster in water and
steel, and an echo's distance is $d = v t / 2$.

# Lecture

## A race over a kilometer

Send a sound one kilometer through air, through water and through
steel, and race them. This is in real time.

In air at 20 degrees Celsius, sound takes almost 3 seconds. In fresh
water, about two thirds of a second. In steel, under a fifth of a
second.

The speeds are 343, 1,480 and 5,960 meters per second. So the medium
matters a great deal.

```figure
(define t (mc-mod (seconds) 4))
(define (lane y v name)
  (line 80 y 280 y 'grey 1)
  (circle (+ 80 (* 200 (min 1 (/ (* v t) 1000)))) y 5 'warm)
  (text 72 (+ y 4) name 'right 'small))
(still
  (text 80 200 "0" 'centre 'small)
  (text 280 200 "1 km" 'centre 'small))
(lane 70 343 "air")
(lane 120 1480 "water")
(lane 170 5960 "steel")
(text 300 40 (string-append "t = " (fmt t 2) " s") 'right 'small)
(if (>= (said) 1)
  (begin
    (text 280 90 "2.92 s" 'right 'tiny)
    (text 280 140 "0.68 s" 'right 'tiny)
    (text 280 190 "0.17 s" 'right 'tiny)))
```

---

## Stiff links

Why is sound so fast in steel? Sound is a push passed from particle to
particle.

In steel, the particles are tightly linked, as if by very stiff
springs. A push on one passes to the next almost at once.

It is not just being dense. Steel is denser than water, and that alone
would slow sound down. The stiffness of the links matters most.

```figure
(define t (seconds))
(define (row y v)
  (let ((c (- (mc-mod (* v t) 360) 40)))
    (for-range 0 12
      (lambda (i)
        (let* ((x (+ 40 (* 22 i)))
               (d (* 8 (exp (- (* (/ (- x c) 24) (/ (- x c) 24)))))))
          (circle (+ x d) y 5 'grey)
          (ring (+ x d) y 5 'ink 1))))))
(still (line 40 120 280 120 'grey 1))
(if (>= (said) 1)
  (begin
    (row 80 60)
    (text 24 56 "loose links: slow" 'small)
    (row 170 240)
    (text 24 146 "stiff links: fast" 'small 'bold)))
(if (>= (said) 2) (text 300 214 "stiffness counts most" 'right 'small 'bold))
```

---

## Warmer air, faster sound

Temperature matters too. At 0 degrees Celsius, sound in air goes 331
meters per second. At 20 degrees, 343.

That is about 0.6 meters per second faster for each degree. In warmer
air the particles move faster, and pass a push along sooner.

So 343 is a number for a mild day. On a cold winter day, sound is a
little slower.

```figure
(still
  (graph 80 40 200 130 -20 40 310 360)
  (graph-axes 20 25 "T (°C)" "v (m/s)")
  (plot (lambda (x) (+ 331 (* 0.6 x))) 'ink 2))
(plot-point 0 331 'cool)
(text (gx 0) (- (gy 331) -18) "331" 'centre 'small)
(if (>= (said) 0)
  (begin
    (plot-point 20 343 'warm)
    (text (gx 20) (- (gy 343) 10) "343" 'centre 'small)))
(if (>= (said) 1) (text 300 214 "+0.6 m/s per degree" 'right 'small 'bold))
```

---

## Echoes

Sound bounces off hard surfaces such as cliffs and walls. A reflected
sound that you hear back is an echo.

The sound goes to the wall and back. So in the time t, it covers twice
the distance to the wall: $d = v t / 2$.

```say
(say "The sound goes to the wall and back. So in the time t, it covers twice the distance to the wall: d equals v t over 2.")
```

```figure
(define t (mc-mod (seconds) 4))
(define x (if (< t 1.5) (+ 50 (* 140 t)) (max 50 (- 260 (* 140 (- t 1.5))))))
(still
  (wv-surface 20 300 170 #f)
  (rect 266 60 20 110 'grey)
  (circle 40 150 6 'ink)
  (line 40 156 40 170 'ink 2))
(circle x 130 4 'warm)
(if (>= (said) 1)
  (begin
    (arrow 50 196 260 196 'ink 1)
    (text 155 212 "d" 'centre 'small)
    (math 160 60 "d = v t / 2" 22)))
```

---

## An echo, slowly

You clap at a canyon wall and hear the echo 1.5 seconds later. How far
away is the wall?

In 1.5 seconds, sound in air goes 343 times 1.5: about 515 meters.

But that is the trip there and back. The wall is half that: about 257
meters away.

The usual slip is to stop at 515. Ask yourself: did the sound go once,
or twice?

```figure
(text 24 36 "t = 1.5 s, v = 343 m/s" 'body)
(if (>= (said) 1) (text 24 66 "343 x 1.5 = 515 m, there and back" 'small))
(if (>= (said) 2) (text 24 96 "d = 515 / 2 = 257 m" 'body 'bold))
(if (>= (said) 3)
  (begin
    (arrow 40 150 260 150 'ink 1.5)
    (arrow 260 166 40 166 'ink 1.5)
    (text 150 190 "once out, once back" 'centre 'small)))
```

---

## Measuring with echoes

Echoes are a way to measure distances you cannot reach. A ship sends a
short sound pulse down, and times the echo from the sea floor.

Sound in sea water goes about 1,500 meters per second. If the echo
comes back after 2.0 seconds, the floor is 1,500 times 2.0, over 2:
1,500 meters down.

Bats do something like this in the air. They find insects in the dark
by the echoes of their own calls.

```figure
(define t (mc-mod (seconds) 4))
(define y (if (< t 1.5) (+ 70 (* 80 t)) (max 70 (- 190 (* 80 (- t 1.5))))))
(still
  (line 20 60 300 60 'cool 1.5)
  (poly '(40 50 100 50 90 62 50 62) 'grey)
  (path '(20 200 80 196 140 204 200 198 260 202 300 199) 'ink 2)
  (text 160 215 "sea floor" 'centre 'small))
(circle 70 y 4 'warm)
(if (>= (said) 1)
  (begin
    (text 300 100 "2.0 s, there and back" 'right 'small)
    (text 300 120 "1,500 x 2.0 / 2 = 1,500 m" 'right 'small 'bold)))
(if (>= (said) 2) (text 300 160 "bats use echoes too" 'right 'small))
```

```sources
(source "NOAA Ocean Exploration: echo sounding")
```

---

## Two knocks

You can hear the difference in speed yourself. Have someone knock once
on the far end of a long metal railing, 200 meters away, while you
listen at the near end.

You hear two knocks. The first came through the metal, in about three
hundredths of a second. The second came through the air, more than half
a second later.

```figure
(define t (mc-mod (seconds) 3))
(still
  (line 40 120 280 120 'ink 3)
  (for-range 0 7 (lambda (i) (line (+ 40 (* 40 i)) 120 (+ 40 (* 40 i)) 160 'ink 1.5)))
  (text 280 180 "knock" 'centre 'small)
  (text 40 180 "you" 'centre 'small))
(if (< t 0.2) (circle 280 110 6 'warm))
(if (>= (said) 1)
  (begin
    (if (and (> t 0.03) (< t 0.3)) (text 40 100 "knock 1" 'centre 'small 'bold))
    (if (< t 0.58) (circle (- 280 (* 412 t)) 90 3 'cool))
    (if (and (> t 0.58) (< t 0.9)) (text 40 70 "knock 2" 'centre 'small 'bold))
    (text 160 210 "metal: 0.03 s    air: 0.58 s" 'centre 'small)))
```

---

## In short

The speed of sound depends on the medium: 343 meters per second in air
at 20 degrees, faster in water, and much faster in steel.

Warmer air carries sound a little faster.

An echo goes there and back, so the distance is v t over 2. Now you
practice.

```figure
(text 160 50 "air 343   water 1,480   steel 5,960" 'centre 'small 'bold)
(text 160 70 "m/s" 'centre 'small)
(if (>= (said) 1) (text 160 120 "warmer air: faster" 'centre 'body))
(if (>= (said) 2) (math 160 170 "d = v t / 2" 24))
```
