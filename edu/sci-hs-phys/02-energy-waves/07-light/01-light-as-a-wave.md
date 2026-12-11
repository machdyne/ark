# Light as a wave

```lesson
(objective "Describe light as an electromagnetic wave that crosses empty space at the speed of light.")
(standards "HS-PS4-1" "HS-PS4-3")
(minutes 20)
(keywords "electromagnetic wave" "speed of light")
```

You learn what kind of wave light is, and how fast it travels.

Sound cannot cross empty space, but light does: it reaches us from the
Sun and from stars across nearly empty space. So light is not a
mechanical wave. It needs no medium at all.

Light is an **electromagnetic wave**: a wave of linked fields, one
electric and one magnetic, which change together and carry each other
along. As in a transverse wave, the fields change at right angles to
the direction the wave travels. Part 3 of this course shows how such
fields work.

```figure
(define ph (* 0.4 (seconds)))
(still
  (line 20 120 300 120 'grey 1)
  (text 300 112 "direction of travel" 'right 'tiny))
(wv-wave 20 300 120 50 140 ph 46 'ink 2)
(for-range 0 8
  (lambda (i)
    (let ((x (+ 34 (* 35 i))))
      (line x 120 x (wv-y x 20 120 50 140 ph) 'warm 1))))
(caption "Greatly slowed: one field's strength along the wave.")
```

```sources
(source "OpenStax, College Physics 2e (2022), section 24.1, Maxwell's Equations: Electromagnetic Waves Predicted and Observed, and section 24.2, Production of Electromagnetic Waves")
```

```check
(choice
  (ask "What does light need to travel through?")
  (right "Nothing: it can cross empty space")
  (wrong "Air, as sound does"
    "Light reaches us from the Sun across nearly empty space, where there is no air. It needs no medium.")
  (wrong "A clear solid, such as glass"
    "Light passes through glass, but it does not need it. It travels best of all through empty space.")
  (hint "How does sunlight reach Earth?"))
```

---

## The speed of light

All electromagnetic waves travel through empty space at the same
speed, the **speed of light**:

$$ c = 3.00 * 10^8 $$

in meters per second: about 300,000 km each second, or about 186,000
miles per second. Nothing travels faster. In air light is only a little
slower; in water and glass it is clearly slower, as a later lesson
shows.

```sources
(source "BIPM, The International System of Units (SI Brochure), 9th edition (2019), section 2.3.1: c = 299,792,458 m/s exactly")
```

```check
(number
  (ask "The Moon is about 3.84 * 10^8 m from Earth. How long does light take to travel from the Moon to Earth, to the nearest hundredth of a second?")
  (answer 1.28) (within 0.005) (unit "s") (from "3.84 * 10^8 / (3.00 * 10^8)")
  (wrong-if 0.78 "That is c divided by the distance, upside down. Time = distance / speed.")
  (hint "t = d / c."))
```

---

## Worked example

```example
(example
  (problem "The Sun is about 1.50 * 10^11 m from Earth. How long does its light take to reach us?")
  (step "t = d / c = 1.50 * 10^11 / 3.00 * 10^8.")
  (step "t = 500 s.")
  (step "500 s / 60 = about 8.3 minutes.")
  (answer "about 500 s, a little over 8 minutes"))
```

```example
(example
  (problem "A radio message to a spacecraft travels 6.0 * 10^11 m. How long does it take?")
  (step "Radio messages travel as electromagnetic waves, at c.")
  (step (number (ask "t, in seconds?") (answer 2000) (unit "s") (from "6.0 * 10^11 / (3.00 * 10^8)")
    (wrong-if 0.0005 "That is c / d. Time is distance divided by speed.")
    (hint "6.0 * 10^11 / 3.00 * 10^8.")))
  (answer "2,000 s, about 33 minutes"))
```

```sources
(source "NASA Solar System Exploration, Sun: Facts (mean distance 1 astronomical unit, about 150 million km)")
```

---

## Practice

```check
(choice
  (ask "A star blows up. Astronomers on Earth see the flash, but hear nothing. Why?")
  (right "Light can cross empty space, but sound needs a medium")
  (wrong "The sound is too faint to hear at that distance"
    "Distance is not the reason. Between the stars there is almost no matter for sound to travel through at all.")
  (wrong "Sound travels so slowly that it has not arrived yet"
    "Sound is slow, but here it cannot travel at all: space is nearly empty. Light needs no medium.")
  (hint "Which wave is mechanical?"))
```

```check
(number
  (ask "How far does light travel in empty space in 1 microsecond (10^-6 s), in meters?")
  (answer 300) (unit "m") (from "3.00 * 10^8 * 10^-6")
  (wrong-if 3 "Check the powers of 10: 10^8 * 10^-6 = 10^2.")
  (hint "d = c t."))
```

So: light is an electromagnetic wave that needs no medium, and it
crosses empty space at $c = 3.00 * 10^8$ m/s.

# Lecture

## Across empty space

Sunlight reaches us across about 150 million kilometers of nearly empty
space.

Sound could never make that trip. With no air to squeeze, a sound wave
cannot travel at all. The Sun is roaring, and we hear nothing.

So light must be a different kind of wave. It is not mechanical. It
needs no medium at all.

```figure
(still
  (circle 40 120 30 'accent)
  (ring 40 120 30 'ink 1.5)
  (circle 285 120 10 'sky)
  (ring 285 120 10 'ink 1.5)
  (text 40 170 "Sun" 'centre 'small)
  (text 285 150 "Earth" 'centre 'small)
  (text 160 40 "nearly empty space" 'centre 'small))
(define t (seconds))
(for-range 0 5
  (lambda (i)
    (let ((x (+ 76 (mc-mod (+ (* 60 t) (* 40 i)) 196))))
      (line (- x 8) 120 x 120 'warm 2.5))))
(if (>= (said) 1) (text 160 196 "sound: nothing to carry it" 'centre 'small))
(if (>= (said) 2) (text 160 220 "light: no medium needed" 'centre 'small 'bold))
```

---

## An electromagnetic wave

So what is waving? Light is an electromagnetic wave.

It is made of two linked fields, one electric and one magnetic. A
changing electric field makes a magnetic field, and a changing magnetic
field makes an electric field. Each keeps the other going, and together
they travel.

In 1865, James Clerk Maxwell worked out from the laws of electricity and
magnetism that such waves should exist. The speed he found for them
matched the measured speed of light. Light, he concluded, is one of
these waves.

Part 3 of this course shows how such fields work.

```figure
(define ph (* 0.4 (seconds)))
(still
  (line 20 120 300 120 'grey 1)
  (text 300 112 "travel" 'right 'tiny))
(wv-wave 20 300 120 46 140 ph 46 'ink 2)
(if (>= (said) 1)
  (begin
    (wv-wave 20 300 120 16 140 ph 46 'cool 1.5)
    (text 20 50 "electric" 'small 'bold)
    (text 20 200 "magnetic, at right angles" 'small)))
(if (>= (said) 2) (text 300 40 "Maxwell, 1865" 'right 'small))
```

---

## Transverse

Like a wave on a rope, light is transverse. Its fields change at right
angles to the direction it travels.

The arrows show the strength of one field at points along the wave.
They point up and down, across the path. The wave moves along it.

Sound is different. In sound, the air moves back and forth along the
direction of travel. That is longitudinal.

```figure
(define ph (* 0.4 (seconds)))
(still
  (line 20 90 300 90 'grey 1)
  (text 300 82 "direction of travel" 'right 'tiny))
(wv-wave 20 300 90 40 140 ph 46 'ink 2)
(if (>= (said) 1)
  (for-range 0 8
    (lambda (i)
      (let* ((x (+ 34 (* 35 i))) (y (wv-y x 20 90 40 140 ph)))
        (if (> (abs (- y 90)) 3) (arrow x 90 x y 'warm 1.2))))))
(if (>= (said) 2)
  (let ((t (* 0.4 (seconds))))
    (text 20 170 "sound:" 'small)
    (for-range 0 18
      (lambda (i)
        (let* ((x (+ 80 (* 12 i))) (d (* 6 (sin (* 2 pi (- (/ (- x 80) 70) t))))))
          (line (+ x d) 180 (+ x d) 220 'ink 1))))))
```

---

## The speed of light

All electromagnetic waves travel through empty space at the same speed:
the speed of light, c.

$c = 3.00 * 10^8$ meters per second.

```say
(say "c equals 3 times 10 to the 8 meters per second.")
```

That is about 300,000 kilometers each second. In one second, light
could go around the Earth about seven and a half times.

Its exact value is fixed: 299,792,458 meters per second. SI now defines
the meter from it.

Nothing travels faster. In air, light is only a little slower. In water
and glass it is clearly slower, as a later lesson shows.

```figure
(still
  (circle 80 130 40 'sky)
  (ring 80 130 40 'ink 1.5)
  (ring 80 130 46 'grey 1)
  (text 80 196 "slowed 10 times" 'centre 'tiny))
(define t (seconds))
(define a (* 2 pi (/ t 1.333)))
(circle (+ 80 (* 46 (cos a))) (- 130 (* 46 (sin a))) 4 'warm)
(text 160 30 "c = 300,000 km/s" 'centre 'body 'bold)
(if (>= (said) 2)
  (begin
    (text 150 110 (string-append "time: " (fmt (mc-mod (/ t 10) 100) 2) " s") 'small)
    (text 150 132 (string-append "laps: " (fmt (floor (/ t 1.333)) 0)) 'small)
    (text 150 154 "7.5 laps a second" 'small)))
(if (>= (said) 3) (text 160 60 "exactly 299,792,458 m/s" 'centre 'small))
(if (>= (said) 4) (text 160 226 "nothing is faster" 'centre 'small 'bold))
```

---

## Light takes time

For a long time, people could not tell whether light took any time at
all to arrive.

In 1676, the Danish astronomer Ole Rømer watched Jupiter's moon Io pass
into Jupiter's shadow. These eclipses came later than expected when
Earth was far from Jupiter, and earlier when it was near.

Light needed extra time to cross the extra distance. So light has a
speed: very great, but not infinite.

```figure
(define t (seconds))
(define a (* 2 pi (/ t 8)))
(define ex (+ 100 (* 50 (cos a))))
(define ey (- 120 (* 50 (sin a))))
(still
  (circle 100 120 10 'accent)
  (ring 100 120 50 'grey 1)
  (circle 270 120 12 'grey)
  (ring 270 120 12 'ink 1.5)
  (text 270 150 "Jupiter" 'centre 'small))
(circle (+ 270 (* 22 (cos (* 3 a)))) (- 120 (* 22 (sin (* 3 a)))) 2.5 'ink)
(circle ex ey 5 'sky)
(ring ex ey 5 'ink 1)
(if (>= (said) 1)
  (begin
    (line ex ey 258 120 'warm 1)
    (text 160 210 (if (< (cos a) 0) "far: the eclipse is seen late" "near: the eclipse is seen early")
          'centre 'small 'bold)))
(text 160 30 "Ole Romer, 1676" 'centre 'body)
(if (>= (said) 2) (text 160 230 "light has a speed" 'centre 'small))
```

---

## How long it takes

To find how long light takes, use time equals distance over speed:
$t = d / c$.

```say
(say "To find how long light takes, use time equals distance over speed: t equals d over c.")
```

The Sun is about 1.5 times 10 to the 11 meters away. Divide that by 3
times 10 to the 8.

Now 1.5 over 3 is 0.5. And 10 to the 11 over 10 to the 8 is 10 to the
3: a thousand. So t is 500 seconds.

Divide by 60: about 8.3 minutes.

A common slip is to divide c by the distance. That gives a tiny
fraction of a second, which makes no sense for such a long trip.

```figure
(math 160 30 "t = d / c" 20)
(if (>= (said) 1) (math 160 70 "t = 1.5 * 10^11 / (3.00 * 10^8)" 18))
(if (>= (said) 2) (text 160 116 "0.5 x 1,000 = 500 s" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 146 "500 / 60 = about 8.3 minutes" 'centre 'body))
(if (>= (said) 4) (text 160 196 "not c / d: far too small" 'centre 'small))
```

---

## Looking back in time

So the sunlight you see left the Sun about 8 minutes ago. You see the
Sun as it was, not as it is.

The Moon is nearer: its light takes about 1.3 seconds. In 1969, Apollo 11
astronauts left a panel of special reflectors on the Moon. Scientists still bounce
laser light off them and time the trip there and back, about two and a
half seconds, to measure the Moon's distance.

The farther you look, the further back in time you see.

```figure
(define tc (mc-mod (seconds) 4))
(define x (if (< tc 1.28) (+ 60 (* (/ 220 1.28) tc))
              (if (< tc 2.56) (- 280 (* (/ 220 1.28) (- tc 1.28))) 60)))
(still
  (circle 40 130 20 'sky)
  (ring 40 130 20 'ink 1.5)
  (circle 290 130 8 'grey)
  (ring 290 130 8 'ink 1)
  (text 40 170 "Earth" 'centre 'small)
  (text 290 160 "Moon" 'centre 'small))
(text 160 40 "the Sun: as it was 8 minutes ago" 'centre 'small)
(if (>= (said) 1)
  (begin
    (if (< tc 2.56) (circle x 130 3.5 'warm))
    (text 160 196 (string-append "laser: " (fmt (min tc 2.56) 2) " s") 'centre 'small 'bold)
    (text 160 214 "there and back: about 2.5 s" 'centre 'small)))
(if (>= (said) 2) (text 160 80 "farther away: further back" 'centre 'small 'bold))
```

---

## In short

Light is an electromagnetic wave: linked electric and magnetic fields,
changing at right angles to its travel.

It needs no medium. It crosses empty space at c, 3 times 10 to the 8
meters per second.

The time it takes is the distance over c. Next, the practice.

```figure
(define ph (* 0.4 (seconds)))
(still (line 20 170 300 170 'grey 1))
(wv-wave 20 300 170 30 120 ph 40 'ink 2)
(text 160 40 "an electromagnetic wave" 'centre 'body 'bold)
(if (>= (said) 1) (math 160 80 "c = 3.00 * 10^8 m/s" 20))
(if (>= (said) 2) (math 160 116 "t = d / c" 20))
```

```sources
(source "James Clerk Maxwell, A Dynamical Theory of the Electromagnetic Field (1865)")
(source "Ole Rømer, Démonstration touchant le mouvement de la lumière, Journal des sçavans (1676)")
(source "BIPM, The International System of Units (SI Brochure), 9th edition (2019), section 2.3.1: c = 299,792,458 m/s exactly")
(source "NASA, Apollo 11 Preliminary Science Report, NASA SP-214 (1969): the Laser Ranging Retro-Reflector experiment")
```
