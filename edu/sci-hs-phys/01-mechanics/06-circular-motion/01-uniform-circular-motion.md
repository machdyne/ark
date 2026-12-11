# Uniform circular motion

```lesson
(objective "Describe motion in a circle at a steady speed, and find its period, frequency and speed.")
(standards "HSA-CED.A.4")
(minutes 25)
(keywords "uniform circular motion" "period (of motion)" "frequency" "hertz")
```

You can describe anything that goes round and round at a steady speed by how long one turn takes and how fast it goes.

An object that moves around a circle at a steady speed is in **uniform circular motion**: a point on a turning wheel, a rider on a carousel, a stone whirled on a string.

The time for one full turn is the **period**, $T$, in seconds. Move the slider and watch the dot go around.

```figure
(define T (slider 'T 1 6 4 "Period T (s)" 0.5))
(still
  (ring 120 120 80 'ink 1.5)
  (circle 120 120 3 'ink)
  (line 120 120 200 120 'grey 1)
  (label 160 112 "r = 2 m")
  (caption "Real time: radius 2 m"))
(define ang (* 360 (/ (mc-mod (seconds) T) T)))
(mc-round 120 120 80 ang 0 0 'warm)
(text 214 60 (string-append "T = " (fmt T 1) " s") 'small 'bold)
(text 214 84 (string-append "f = " (fmt (/ 1 T) 2) " Hz") 'small)
(text 214 108 (string-append "v = " (fmt (/ (* 2 pi 2) T) 2) " m/s") 'small)
```

```check
(choice
  (ask "Set the period to 2 s. How long does the dot take to go once around?")
  (right "2 s")
  (wrong "0.5 s"
    "0.5 is the number of turns per second. The period is the time for one turn: 2 s.")
  (wrong "It depends on the radius"
    "The period is just the time for one turn. A bigger circle at the same period means a faster speed, not a different period.")
  (hint "The period is the time for one full turn."))
```

---

## Frequency

The **frequency**, $f$, is the number of turns each second. It is the period turned upside down:

$$ f = 1 / T $$

Its unit is turns per second, called the **hertz** (Hz): 1 Hz is one turn per second. A wheel with a period of 0.25 s turns at $f = 1 / 0.25 = 4$ Hz.

Frequencies are also given in revolutions per minute (rpm): divide rpm by 60 to get hertz.

```check
(number
  (ask "A fan blade turns once every 0.05 s. What is its frequency?")
  (answer 20) (unit "Hz") (from "1 / 0.05")
  (wrong-if 0.05 "0.05 s is the period, the time for one turn. The frequency is how many turns fit in one second: 1 / 0.05.")
  (hint "f = 1 / T."))
```

```check
(number
  (ask "A washing machine drum spins at 1,200 rpm. What is its frequency in hertz?")
  (answer 20) (unit "Hz") (from "1200 / 60")
  (wrong-if 72000 "That multiplies by 60. There are 60 seconds in a minute, so there are fewer turns per second than per minute.")
  (hint "Divide by 60 seconds per minute."))
```

---

## Speed around the circle

In one period, the object goes once around: a distance equal to the circle's circumference, $2 pi r$. So its speed is

$$ v = (2 pi r) / T $$

A rider 5 m from the center of a carousel that turns once every 10 s moves at $v = (2 pi * 5)/10$, about 3.1 m/s.

```check
(number
  (ask "A point on a wheel of radius 0.3 m goes around once every 0.5 s. What is its speed? Round to the nearest hundredth.")
  (answer 3.77) (within 0.006) (unit "m/s") (from "2 * pi * 0.3 / 0.5")
  (wrong-if 1.88 "That uses pi r, half the circumference. One turn is 2 pi r.")
  (wrong-if 0.6 "That is r / T. The distance in one turn is the circumference, 2 pi r.")
  (hint "v = 2 pi r / T."))
```

---

## A worked example

```example
(example
  (problem "A ferris wheel of radius 20 m turns once every 40 s. Find its frequency and a rider's speed.")
  (step "Frequency: f = 1 / T = 1 / 40 = 0.025 Hz.")
  (step "Distance per turn: 2 pi r = 2 x 3.14 x 20 = 125.7 m.")
  (step "Speed: v = 125.7 m / 40 s = 3.1 m/s.")
  (answer "f = 0.025 Hz; v = 3.1 m/s, about 7 mph"))
```

Now you finish one.

```check
(number
  (ask "A child on a merry-go-round sits 2 m from the center. It turns at 0.25 Hz. What is the child's speed? Round to the nearest hundredth.")
  (answer 3.14) (within 0.006) (unit "m/s") (from "2 * pi * 2 * 0.25")
  (wrong-if 50.27 "That divides by 0.25, treating it as the period. 0.25 Hz is the frequency, so T = 1 / 0.25 = 4 s.")
  (hint "First T = 1 / f = 4 s.")
  (hint "v = 2 pi x 2 / 4."))
```

---

## Practice

```check
(number
  (ask "A wheel turns 30 times in 6 s. What is its period?")
  (answer 0.2) (within 0.001) (unit "s") (from "6 / 30")
  (wrong-if 5 "5 is the frequency in Hz, 30 / 6. The period is the time for one turn: 6 / 30.")
  (hint "Time divided by the number of turns."))
```

```check
(choice
  (ask "Two children ride a carousel, one near the edge and one near the center. Which is true?")
  (right "They have the same period, but the child near the edge moves faster")
  (wrong "They have the same speed"
    "Both go around once in the same time, but the outer child covers a larger circle, so goes faster.")
  (wrong "The child near the center has the shorter period"
    "The carousel turns as one piece, so every rider takes the same time for a turn.")
  (hint "Who covers more distance in one turn?"))
```

```check
(choice
  (ask "In uniform circular motion, which stays the same?")
  (right "The speed")
  (wrong "The velocity"
    "Velocity includes direction, and the direction keeps changing around the circle. Only the speed stays the same.")
  (wrong "Both the speed and the velocity"
    "The speed is steady, but the direction of motion turns all the time, so the velocity changes.")
  (hint "Does the direction of motion change?"))
```

---

So uniform circular motion is motion around a circle at a steady speed, described by its period T, its frequency f = 1/T in hertz, and its speed v = 2 pi r / T.

# Lecture

## Round and round

Many things go round and round: a point on a turning wheel, a rider on
a carousel, a stone whirled on a string.

When an object goes around a circle at a steady speed, we call it
uniform circular motion. Uniform means it does not change: the same
speed all the way around.

To describe it, you need only a few numbers: how long one turn takes,
how many turns fit in a second, and how fast it moves.

```figure
(still
  (ring 100 110 70 'ink 1.5)
  (circle 100 110 3 'ink))
(define ang (* 360 (/ (mc-mod (seconds) 4) 4)))
(mc-round 100 110 70 ang 0 0 'warm)
(text 196 60 "a wheel" 'small)
(text 196 80 "a carousel" 'small)
(text 196 100 "a stone" 'small)
(text 196 114 "on a string" 'small)
(if (>= (said) 1) (text 196 150 "steady speed" 'small 'bold))
(if (>= (said) 2) (text 160 216 "period, frequency, speed" 'centre 'body))
```

---

## The period

The time for one full turn is the period, written T. It is measured in
seconds.

This dot has a period of 4 seconds. Count with it: every 4 seconds, it
is back where it started.

If a wheel turns 30 times in 6 seconds, each turn takes 6 divided by
30: 0.2 seconds. Time divided by turns gives the period.

```figure
(still
  (ring 100 110 70 'ink 1.5)
  (circle 100 110 3 'ink)
  (line 100 110 170 110 'grey 1)
  (text 178 114 "start" 'tiny))
(define t (seconds))
(define ang (* 360 (/ (mc-mod t 4) 4)))
(mc-round 100 110 70 ang 0 0 'warm)
(text 210 50 "T = 4 s" 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 210 140 (string-append "t = " (fmt (mc-mod t 100) 1) " s") 'small)
    (text 210 160 (string-append "turns: " (fmt (floor (/ t 4)) 0)) 'small)))
(if (>= (said) 2) (text 160 220 "30 turns in 6 s: T = 6 / 30 = 0.2 s" 'centre 'small 'bold))
```

---

## Frequency

The frequency, f, counts the other way. It is the number of turns each
second.

It is the period turned upside down: $f = 1 / T$.

```say
(say "It is the period turned upside down: f equals one over T.")
```

Its unit is turns per second, called the hertz. A wheel with a period
of half a second turns twice each second: 2 hertz.

A long period means a low frequency. A short period means a high one.

```figure
(still
  (ring 80 100 50 'ink 1.5)
  (ring 240 100 50 'ink 1.5))
(define t (seconds))
(mc-round 80 100 50 (* 360 (/ (mc-mod t 2) 2)) 0 0 'warm)
(mc-round 240 100 50 (* 360 (/ (mc-mod t 0.5) 0.5)) 0 0 'warm)
(text 80 172 "T = 2 s" 'centre 'small)
(text 240 172 "T = 0.5 s" 'centre 'small)
(if (>= (said) 1) (math 160 30 "f = 1 / T" 20))
(if (>= (said) 2)
  (begin
    (text 80 190 "f = 0.5 Hz" 'centre 'small 'bold)
    (text 240 190 "f = 2 Hz" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 226 "long T: low f    short T: high f" 'centre 'small))
```

---

## Turns per minute

Machines often give their frequency in revolutions per minute, r p m.

To get hertz, divide by 60, since a minute is 60 seconds. A washing
machine drum at 1,200 r p m turns 1,200 divided by 60 times each
second: 20 times.

Do not multiply by 60. The number of turns in one second must be
smaller than the number in a whole minute.

```figure
(still
  (ring 70 110 50 'ink 2)
  (ring 70 110 40 'grey 1)
  (circle 70 110 6 'ink))
(define a (* 40 (seconds)))
(for-range 0 3
  (lambda (i)
    (arc 70 110 30 (+ a (* 120 i)) (+ a (* 120 i) 70) 'ink 1.5)))
(text 150 60 "rpm: turns each minute" 'small)
(if (>= (said) 1)
  (begin
    (text 150 100 "1,200 rpm" 'body)
    (text 150 124 "/ 60" 'body)
    (text 150 148 "= 20 Hz" 'body 'bold)))
(if (>= (said) 2) (text 160 210 "per second: a smaller number" 'centre 'small))
```

---

## Speed around the circle

Now, how fast does the object move? In one period it goes once around:
a distance equal to the circle's circumference.

The circumference is 2 pi r, a little over 6 times the radius.

Speed is distance over time, so $v = 2 pi r / T$.

```say
(say "Speed is distance over time, so v equals two pi r over T.")
```

A carousel rider 5 meters from the center, turning once every 10
seconds, goes about 31 meters in 10 seconds. That is about 3.1 meters
per second.

```figure
(still
  (ring 70 90 40 'ink 1.5)
  (circle 70 90 2.5 'ink))
(define fr (/ (mc-mod (seconds) 4) 4))
(mc-round 70 90 40 (* 360 fr) 0 0 'warm)
(if (>= (said) 1)
  (begin
    (line 70 90 110 90 'grey 1)
    (text 90 86 "r" 'centre 'small)
    (line 30 160 (+ 30 (* 2 pi 40)) 160 'ink 1.5)
    (for-range 0 7 (lambda (i) (line (+ 30 (* 40 i)) 155 (+ 30 (* 40 i)) 165 'ink 1)))
    (circle (+ 30 (* 2 pi 40 fr)) 160 5 'warm)
    (text 160 182 "one turn: 2 pi r, about 6.28 r" 'centre 'small)))
(if (>= (said) 2) (math 225 60 "v = 2 pi r / T" 20))
(if (>= (said) 3) (text 160 222 "r = 5 m, T = 10 s: v = 3.1 m/s" 'centre 'small 'bold))
```

---

## The same period, different speeds

Two children ride the same carousel. One sits near the edge, and one
near the center.

The carousel turns as one piece, so both take the same time for a turn.
They have the same period.

But the child at the edge goes round a bigger circle in that time. So
that child moves faster: twice the radius, twice the speed.

```figure
(still
  (ring 110 120 80 'ink 1.5)
  (ring 110 120 40 'grey 1)
  (circle 110 120 3 'ink))
(define ang (* 360 (/ (mc-mod (seconds) 6) 6)))
(define d (deg->rad ang))
(line 110 120 (+ 110 (* 80 (cos d))) (- 120 (* 80 (sin d))) 'grey 1)
(mc-round 110 120 80 ang (if (>= (said) 2) 44 0) 0 'warm)
(mc-round 110 120 40 ang (if (>= (said) 2) 22 0) 0 'warm)
(text 230 60 "edge" 'small)
(text 230 80 "center" 'small)
(if (>= (said) 1) (text 230 120 "same T" 'small 'bold))
(if (>= (said) 2)
  (begin
    (text 230 150 "edge: 2 r" 'small)
    (text 230 170 "so 2 v" 'small 'bold)))
```

---

## Steady speed, turning velocity

In uniform circular motion, the speed never changes. But the direction
does.

Watch the velocity arrow. It always points along the circle, at a right
angle to the radius. As the object goes round, the arrow keeps
turning.

Velocity is speed and direction together. So the velocity changes all
the time, even though the speed does not.

A change in velocity is an acceleration. Something must pull the
object toward the center. That is where the next lessons go.

```figure
(still
  (ring 120 120 70 'ink 1.5)
  (circle 120 120 3 'ink))
(define ang (* 360 (/ (mc-mod (seconds) 6) 6)))
(mc-round 120 120 70 ang (if (>= (said) 1) 46 0) (if (>= (said) 3) 34 0) 'warm)
(if (>= (said) 0) (text 300 40 "speed: the same" 'right 'small))
(if (>= (said) 1) (text 300 58 "direction: turning" 'right 'small))
(if (>= (said) 2) (text 160 230 "velocity changes" 'centre 'body 'bold))
```

---

## An example, slowly

A Ferris wheel of radius 20 meters turns once every 40 seconds. Find
its frequency, and a rider's speed.

Frequency first. f is 1 over T: 1 over 40, which is 0.025 hertz. That
is a fortieth of a turn each second.

Next, the distance in one turn. 2 pi times 20 is about 126 meters.

Speed is that distance over the period: 126 divided by 40, about 3.1
meters per second.

A common slip: when you are given a frequency, do not divide by it as
if it were a period. First turn it into a period: T is 1 over f.

```figure
(still (ring 265 60 35 'ink 1.5))
(define a (* 360 (/ (mc-mod (seconds) 40) 40)))
(for-range 0 8
  (lambda (i)
    (let ((d (deg->rad (+ a (* 45 i)))))
      (line 265 60 (+ 265 (* 35 (cos d))) (- 60 (* 35 (sin d))) 'grey 1)
      (circle (+ 265 (* 35 (cos d))) (- 60 (* 35 (sin d))) 3.5 'ink))))
(text 20 30 "r = 20 m, T = 40 s" 'body)
(if (>= (said) 1) (text 20 64 "f = 1/40 = 0.025 Hz" 'body))
(if (>= (said) 2) (text 20 98 "2 pi x 20 = 126 m" 'body))
(if (>= (said) 3) (text 20 132 "v = 126 / 40 = 3.1 m/s" 'body 'bold))
(if (>= (said) 4) (text 20 190 "given f? first T = 1 / f" 'small))
```

---

## You are going round now

You are in uniform circular motion right now. The Earth turns once
about every 24 hours, and carries you around with it.

At the equator, the Earth's radius is about 6,378 kilometers. One turn
is 2 pi times that: about 40,000 kilometers.

So a point on the equator goes 40,000 kilometers in 24 hours: about
1,670 kilometers an hour, or about 460 meters per second. That is
faster than a jet airliner. Away from the equator, your circle is
smaller, so you go slower.

You do not feel it. The motion is smooth and steady, and everything
around you goes along too.

```figure
(still
  (circle 80 110 55 'sky)
  (ring 80 110 55 'ink 1.5)
  (circle 80 110 3 'ink)
  (text 80 186 "sped up" 'centre 'tiny))
(define ang (* 360 (/ (mc-mod (seconds) 8) 8)))
(mc-round 80 110 55 ang 0 0 'warm)
(text 160 50 "T = about 24 h" 'small)
(if (>= (said) 1)
  (begin
    (text 160 80 "r = 6,378 km" 'small)
    (text 160 100 "2 pi r = 40,000 km" 'small)))
(if (>= (said) 2)
  (begin
    (text 160 130 "v = about 460 m/s" 'small 'bold)
    (text 160 148 "faster than a jet" 'tiny)))
(if (>= (said) 3) (text 160 224 "steady, so you do not feel it" 'centre 'small))
```

---

## In short

Uniform circular motion is motion around a circle at a steady speed.

The period T is the time for one turn. The frequency f is the number
of turns each second, 1 over T, in hertz.

The speed is one circumference per period: $v = 2 pi r / T$. Next, the
practice.

```say
(say "The speed is one circumference per period: v equals two pi r over T. Next, the practice.")
```

```figure
(still (ring 80 140 45 'ink 1.5))
(define ang (* 360 (/ (mc-mod (seconds) 4) 4)))
(mc-round 80 140 45 ang 28 0 'warm)
(text 160 40 "steady speed, round a circle" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 150 110 "T: time for one turn" 'small)
    (text 150 132 "f = 1 / T, in Hz" 'small)))
(if (>= (said) 2) (math 220 180 "v = 2 pi r / T" 20))
```

```sources
(source "NASA, Earth Fact Sheet (equatorial radius 6,378 km; rotation period about 24 h)")
```
