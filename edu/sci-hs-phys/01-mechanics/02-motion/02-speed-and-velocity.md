# Speed and velocity

```lesson
(objective "Compute average speed and average velocity, and tell them apart by direction.")
(standards "HSN-Q.A.1" "HSA-CED.A.4")
(minutes 25)
(keywords "average speed" "velocity" "average velocity")
```

You can say how fast something moves on average, and which way, from a distance or a displacement and a time.

The **average speed** of a trip is the distance traveled divided by the time it took:

$$ s = d / t $$

Here $s$ is the average speed, $d$ the distance and $t$ the time. A cyclist rides 120 m in 15 s. Her average speed is 120 m / 15 s = 8 m/s. That is about 18 mph.

```check
(number
  (ask "A train travels 600 m in 40 s. What is its average speed?")
  (answer 15) (unit "m/s") (from "600 / 40")
  (wrong-if 24000 "That multiplies distance and time. Speed is distance divided by time: meters per second.")
  (wrong-if 0.067 "That is time divided by distance. Speed is meters per second, so the distance goes on top.")
  (hint "Divide the distance by the time."))
```

---

## Velocity

Speed says how fast. **Velocity** says how fast and in which direction. On a line, the sign gives the direction: +5 m/s to the right, -5 m/s to the left.

Two cars both doing 20 m/s on the same road, one each way, have the same speed but different velocities: +20 m/s and -20 m/s.

The dots show where each cart is every second.

```figure
(define v (slider 'v -4 4 3 "Velocity (m/s)" 1))
(number-line 20 300 170 -16 16 1 4)
(for-range 0 5 (lambda (t) (circle (nl-x (* v t)) (- 170 (* 14 (+ t 1))) 4 (if (= t 4) 'warm 'ink))
  (text 14 (- 166 (* 14 (+ t 1))) (string-append (fmt t 0) " s") 'tiny)))
(text 160 40 (string-append "after 4 s: x = " (fmt (* 4 v) 0) " m") 'centre 'body 'bold)
(caption "One dot a second, each row higher, from x = 0")
```

```check
(choice
  (ask "A ball rolls left at 3 m/s. Taking right as +, what is its velocity?")
  (right "-3 m/s")
  (wrong "+3 m/s"
    "+3 m/s would be rolling to the right. Moving left, the velocity is negative, though the speed is still 3 m/s.")
  (wrong "3 m/s with no sign"
    "With no sign, you have given only the speed. Velocity includes the direction, here the minus sign for left.")
  (hint "Which direction is negative?"))
```

---

## Average velocity

The **average velocity** is the displacement divided by the time:

$$ v = (Delta x)/(Delta t) $$

where $Delta t$ is the time it took. It can be negative, and it can be 0 even when the object moved a lot.

A runner does one lap of a 400 m track in 80 s and stops where she started. Her average speed is 400 m / 80 s = 5 m/s. Her displacement is 0, so her average velocity is 0 m/s.

```check
(number
  (ask "A car drives from +50 m to -250 m in 20 s. What is its average velocity?")
  (answer -15) (unit "m/s") (from "(-250 - 50) / 20")
  (wrong-if 15 "15 m/s is the speed. The car ends to the left of where it started, so its velocity is negative.")
  (wrong-if -10 "That divides -250 + 50 = -200 by 20. The displacement is -250 - 50 = -300 m.")
  (hint "First find the displacement: end minus start.")
  (hint "-300 m in 20 s."))
```

---

## Speed and velocity differ when you turn back

When an object moves in one direction only, its average speed is the size of its average velocity. When it turns back, the distance is larger than the displacement, so the average speed is larger.

```check
(choice
  (ask "A dog runs 30 m out and 30 m back in 12 s. Which is true?")
  (right "Average speed 5 m/s, average velocity 0 m/s")
  (wrong "Average speed 0 m/s, average velocity 5 m/s"
    "That is the wrong way round. Speed uses the distance, 60 m. Velocity uses the displacement, 0 m.")
  (wrong "Both are 5 m/s"
    "The dog ends where it began, so its displacement is 0, and so is its average velocity.")
  (hint "What is the dog's displacement?"))
```

---

## Solving for time or distance

You can rearrange $v = (Delta x)/(Delta t)$ to find the others:

$$ Delta x = v Delta t $$

$$ Delta t = (Delta x)/v $$

```example
(example
  (problem "A plane flies at 250 m/s. How long does it take to fly 90 km?")
  (step "Change the distance into meters: 90 km = 90,000 m.")
  (step "Delta t = Delta x / v = 90,000 m / 250 m/s.")
  (step "90,000 / 250 = 360 s.")
  (answer "360 s, which is 6 minutes"))
```

Now you finish one.

```check
(number
  (ask "A boat moves at 12 m/s for 45 s in one direction. How far does it go?")
  (answer 540) (unit "m") (from "12 * 45")
  (wrong-if 3.75 "That divides 45 by 12. Distance is velocity times time.")
  (wrong-if 57 "That adds 12 and 45. Each second the boat goes 12 m, so multiply.")
  (hint "Delta x = v Delta t."))
```

---

## Practice

```check
(number
  (ask "A snail crawls 0.6 m in 4 minutes. What is its average speed in m/s? Give the exact decimal.")
  (answer 0.0025) (unit "m/s") (from "0.6 / (4 * 60)")
  (wrong-if 0.15 "That is meters per minute. Change 4 minutes into 240 seconds first.")
  (hint "4 minutes = 240 s.")
  (hint "0.6 / 240."))
```

```check
(number
  (ask "An elevator goes from the 10th floor, 30 m up, to the ground, 0 m, in 15 s. What is its average velocity, with up as +?")
  (answer -2) (unit "m/s") (from "(0 - 30) / 15")
  (wrong-if 2 "That is the speed. The elevator moves down, which is the negative direction here.")
  (hint "Displacement = 0 m - 30 m."))
```

```check
(number
  (ask "A runner keeps 4 m/s. How long does she take to run 1,000 m?")
  (answer 250) (unit "s") (from "1000 / 4")
  (wrong-if 4000 "That multiplies. Time = distance / velocity.")
  (hint "Delta t = Delta x / v."))
```

---

So average speed is distance over time, while average velocity is displacement over time and carries a sign for the direction.

# Lecture

## How fast?

A cyclist rides 120 meters in 15 seconds. Another rides the same 120
meters in 20 seconds. Who is faster?

The first, of course: the same distance in less time. But how much
faster? To compare, ask how far each one goes in one second.

120 meters in 15 seconds is 8 meters each second. 120 meters in 20
seconds is 6 meters each second.

That is speed: the distance covered in each unit of time.

```figure
(define t (mc-mod (seconds) 24))
(define d1 (min 120 (* 8 t)))
(define d2 (min 120 (* 6 t)))
(still
  (line 40 90 280 90 'ink 1.5)
  (line 40 160 280 160 'ink 1.5)
  (text 40 108 "0" 'centre 'small)
  (text 280 108 "120 m" 'right 'small)
  (text 40 178 "0" 'centre 'small)
  (text 280 178 "120 m" 'right 'small))
(circle (+ 40 (* 2 d1)) 82 6 'warm)
(circle (+ 40 (* 2 d2)) 152 6 'cool)
(text 160 40 (string-append "t = " (fmt (min t 20) 0) " s") 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (for-range 1 (+ 1 (floor (min t 15))) (lambda (i) (line (+ 40 (* 16 i)) 90 (+ 40 (* 16 i)) 96 'ink 1)))
    (for-range 1 (+ 1 (floor (min t 20))) (lambda (i) (line (+ 40 (* 12 i)) 160 (+ 40 (* 12 i)) 166 'ink 1)))))
(if (>= (said) 2)
  (begin
    (text 40 66 "8 m each second" 'small)
    (text 40 136 "6 m each second" 'small)))
(if (>= (said) 3) (text 160 210 "speed: distance per unit time" 'centre 'small 'bold))
```

---

## Average speed

So average speed is distance divided by time: $s = d / t$.

```say
(say "So average speed is distance divided by time: s equals d over t.")
```

The unit says the same thing. Meters per second means meters divided
by seconds.

Why average? A real cyclist speeds up and slows down along the way.
The average speed is the steady speed that would cover the same
distance in the same time.

Here, the steady rider and the uneven rider both cover 120 meters in
15 seconds. Both average 8 meters per second.

```figure
(define t (mc-mod (seconds) 18))
(define u (min 1 (/ t 15)))
(define d1 (* 120 u))
(define d2 (* 120 (- u (/ (sin (* 6 pi u)) (* 6 pi)))))
(math 160 50 "s = d / t" 24)
(if (>= (said) 1) (text 160 90 "m/s: meters divided by seconds" 'centre 'small))
(if (>= (said) 2)
  (begin
    (line 40 140 280 140 'ink 1.5)
    (line 40 190 280 190 'ink 1.5)
    (circle (+ 40 (* 2 d1)) 132 6 'warm)
    (circle (+ 40 (* 2 d2)) 182 6 'cool)
    (text 290 124 "steady" 'right 'small)
    (text 290 174 "uneven" 'right 'small)))
(if (>= (said) 3) (text 160 212 "120 m / 15 s = 8 m/s for both" 'centre 'small 'bold))
```

---

## Which way

Speed says how fast. Velocity says how fast and which way.

On a straight road, a sign gives the way. Take right as plus. A car
going right at 20 meters per second has a velocity of plus 20. A car
going left at the same speed has a velocity of minus 20.

Same speed, different velocities. If the two are heading toward each
other, that difference matters a great deal.

```figure
(define a (+ 40 (mc-mod (* 40 (seconds)) 240)))
(define b (- 280 (mc-mod (* 40 (seconds)) 240)))
(still
  (line 20 112 300 112 'ink 1.5)
  (line 20 182 300 182 'ink 1.5)
  (text 300 40 "+ is right" 'right 'small))
(mc-cart a 112 'warm)
(mc-cart b 182 'cool)
(if (>= (said) 1)
  (begin
    (text 160 70 "v = +20 m/s" 'centre 'body 'bold)
    (text 160 140 "v = -20 m/s" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 212 "speed 20 m/s for both" 'centre 'small))
```

---

## Average velocity

Average velocity uses displacement instead of distance: $v = (Delta x)/(Delta t)$.

```say
(say "Average velocity uses displacement instead of distance: v equals delta x over delta t.")
```

Say a cart rolls from plus 40 meters to minus 20 meters in 12 seconds.

Displacement first: end minus start. Minus 20, minus 40, is minus 60
meters.

Divide by 12 seconds: minus 5 meters per second. The minus says it
went left. Its speed was 5 meters per second.

```figure
(define t (mc-mod (seconds) 15))
(define x (- 40 (* 5 (min t 12))))
(still (number-line 30 290 170 -40 60 10 20))
(math 160 46 "v = (Delta x)/(Delta t)" 20)
(if (>= (said) 1) (mc-cart (nl-x x) 166 'cool))
(if (>= (said) 1) (text 300 120 (string-append "t = " (fmt (min t 12) 0) " s") 'right 'small))
(if (>= (said) 2) (text 30 120 "-20 - 40 = -60 m" 'small 'bold))
(if (>= (said) 3) (text 160 212 "-60 m / 12 s = -5 m/s" 'centre 'body 'bold))
```

---

## When they differ

Speed and velocity agree in size as long as the motion goes one way.
They part when something turns back.

Take a dog that runs out to plus 6 meters, then back to plus 2. Say
it took 5 seconds in all.

It ran 10 meters, so its average speed was 2 meters per second.

But its displacement was only plus 2 meters. So its average velocity
was plus 0.4 meters per second.

Run once round a track and back to the start, and your average
velocity is zero, however fast you went.

```figure
(define p (mc-mod (seconds) 7))
(define x (if (< p 3) (* 2 p) (if (< p 5) (- 6 (* 2 (- p 3))) 2)))
(still (number-line 20 300 170 -2 8 1 2))
(circle (nl-x x) 158 7 'warm)
(ring (nl-x x) 158 7 'ink 1)
(if (>= (said) 1) (text 300 40 (string-append "t = " (fmt (min p 5) 0) " s") 'right 'small))
(if (>= (said) 2) (text 24 64 "speed: 10 m / 5 s = 2 m/s" 'body))
(if (>= (said) 3) (text 24 90 "velocity: +2 m / 5 s = +0.4 m/s" 'small 'bold))
(if (>= (said) 4) (text 160 212 "back to the start: velocity 0" 'centre 'small 'bold))
```

---

## What an average hides

An average hides what happened in between. A bus covers 200 meters in
20 seconds: an average of 10 meters per second.

But it went 15 meters per second for 8 seconds, stopped at a light for
4 seconds, then went 10 meters per second for the last 8.

A speedometer shows the speed at each moment. The average is one
number for the whole trip.

```figure
(define t (mc-mod (seconds) 24))
(define d (if (< t 8) (* 15 t) (if (< t 12) 120 (min 200 (+ 120 (* 10 (- t 12)))))))
(define now (if (< t 8) 15 (if (< t 12) 0 (if (< t 20) 10 0))))
(still
  (line 40 130 280 130 'ink 1.5)
  (text 40 148 "0" 'centre 'small)
  (text 280 148 "200 m" 'right 'small)
  (line 184 116 184 130 'ink 2)
  (text 184 110 "light" 'centre 'small))
(mc-cart (+ 40 (* 1.2 d)) 130 'grey)
(text 160 46 (string-append "t = " (fmt (min t 20) 0) " s") 'centre 'body)
(if (>= (said) 1) (text 40 184 (string-append "now: " (fmt now 0) " m/s") 'body 'bold))
(if (>= (said) 2) (text 40 208 "average: 200 m / 20 s = 10 m/s" 'small))
```

---

## Turned around

The same formula can be turned around: $Delta x = v Delta t$, and
$Delta t = (Delta x)/v$.

```say
(say "The same formula can be turned around: delta x equals v times delta t, and delta t equals delta x over v.")
```

Light from the Sun travels about 150 billion meters to reach us. It
goes at about 300 million meters per second.

Time is distance over speed. 150 billion divided by 300 million is 500
seconds. The sunlight on you now left the Sun a little over 8 minutes
ago.

```figure
(define f (/ (mc-mod (seconds) 6) 5))
(math 90 50 "Delta x = v Delta t" 18)
(math 230 50 "Delta t = (Delta x)/v" 18)
(if (>= (said) 1)
  (begin
    (circle 40 140 16 'accent)
    (ring 40 140 16 'ink 1)
    (circle 280 140 6 'cool)
    (ring 280 140 6 'ink 1)
    (if (< f 1) (circle (+ 60 (* 210 f)) 140 3 'warm))
    (text 160 120 "about 150 billion m" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 184 "150,000,000,000 / 300,000,000 = 500 s" 'centre 'small)
    (text 160 206 "500 s: a little over 8 minutes" 'centre 'small 'bold)))
```

```sources
(source "IAU 2012 Resolution B2: the astronomical unit, 149,597,870,700 m")
(source "BIPM, SI Brochure, 9th edition (2019): c = 299,792,458 m/s")
```

---

## An example, slowly

You walk at 1.5 meters per second for 20 minutes. How far do you go?

First, the units must match. The speed is per second, so change the
time to seconds: 20 times 60 is 1,200 seconds.

Then distance is velocity times time: 1.5 times 1,200 is 1,800 meters.
That is 1.8 kilometers.

Forget to change the minutes, and you get 30 meters. At 1.5 meters per
second, that is only 20 seconds of walking. A quick sense check
catches it.

```figure
(text 24 36 "v = 1.5 m/s, t = 20 min" 'body)
(if (>= (said) 1) (text 24 66 "20 x 60 = 1,200 s" 'body))
(if (>= (said) 2) (text 24 96 "1.5 m/s x 1,200 s = 1,800 m" 'body 'bold))
(if (>= (said) 2) (text 24 120 "= 1.8 km" 'body))
(if (>= (said) 3)
  (begin
    (text 24 164 "not 1.5 x 20 = 30 m:" 'small)
    (text 24 182 "that is only 20 s of walking" 'small)))
```

---

## In short

Average speed is distance divided by time. It is never negative.

Average velocity is displacement divided by time. Its sign gives the
direction.

They match while the motion goes one way, and part when it turns back.
Now you practice.

```figure
(math 160 50 "s = d / t" 22)
(if (>= (said) 1) (math 160 110 "v = (Delta x)/(Delta t)" 22))
(if (>= (said) 2) (text 160 180 "turning back: speed > |velocity|" 'centre 'small 'bold))
```
