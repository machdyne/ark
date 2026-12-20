# Transverse and longitudinal waves

```lesson
(objective "Tell transverse from longitudinal waves by how the medium moves.")
(standards "HS-PS4-1")
(minutes 20)
(keywords "transverse wave" "longitudinal wave")
```

You learn to sort waves into two kinds by the way their medium moves.

Waves differ in the direction the medium moves, compared with the
direction the wave travels:

- In a **transverse wave**, the medium moves at right angles to the direction the wave travels. Shake a rope up and down: the wave runs along it, and the rope moves up and down.
- In a **longitudinal wave**, the medium moves back and forth along the direction the wave travels. Push and pull the end of a long, loose spring: bunched-up and spread-out places run along it.

Choose a kind and watch the marked particle.

```figure
(define k (choice 'kind '("transverse" "longitudinal") "Wave"))
(define ph (* 0.5 (seconds)))
(define (d x) (* 18 (sin (* 2 pi (- (/ (- x 20) 140) ph)))))
(arrow 110 30 210 30 'ink 1.5)
(text 160 22 "the wave travels this way" 'centre 'small)
(for-range 0 24
  (lambda (i)
    (let ((x (+ 24 (* 12 i))))
      (if (= k 0)
          (circle x (- 120 (d x)) (if (= i 11) 6 3.5) (if (= i 11) 'warm 'ink))
          (line (+ x (d x)) 95 (+ x (d x)) 145 (if (= i 11) 'warm 'ink) (if (= i 11) 3 1.2))))))
(if (= k 0) (arrow 156 190 156 160 'ink 1) (arrow 140 175 180 175 'ink 1))
(text 160 205 (if (= k 0) "each particle moves up and down" "each part moves back and forth") 'centre 'small)
(caption "Real time. The wave moves; each part stays near its place.")
```

```sources
(source "OpenStax, College Physics 2e (2022), section 16.9, Waves")
```

```check
(choice
  (ask "You push and pull one end of a long, loose spring along its length. What kind of wave runs along it?")
  (right "Longitudinal: the coils move back and forth along the spring")
  (wrong "Transverse: the wave moves along the spring"
    "Every wave moves along its medium. What decides the kind is how the coils move: here, back and forth along the spring.")
  (wrong "Neither: a spring cannot carry a wave"
    "A loose spring carries waves very well. The bunched-up places you see running along it are a wave.")
  (hint "Compare how the coils move with where the wave goes."))
```

---

## Examples

- A wave on a guitar string or a rope is transverse.
- Sound in air is longitudinal: the air is squeezed together and spread apart, along the direction the sound travels.
- An earthquake sends out both kinds through the ground. The longitudinal ones travel faster and arrive first.

Waves on the surface of water are neither kind exactly: the water near
the surface moves round in circles.

```sources
(source "USGS Earthquake Hazards Program, Seismic waves (P waves and S waves)")
(source "OpenStax, College Physics 2e (2022), section 16.9, Waves, and section 17.2, Speed of Sound, Frequency, and Wavelength")
```

```check
(choice
  (ask "A long line of people stands shoulder to shoulder. The person at one end bumps into the next person, and each person in turn bumps the next one down the line. What kind of wave is this?")
  (right "Longitudinal: each person moves along the line, the way the bump travels")
  (wrong "Transverse: the bump travels sideways"
    "The bump travels along the line, and so does each person's motion. Motion along the direction of travel makes it longitudinal.")
  (wrong "Not a wave, because people are not a medium"
    "Anything that passes a disturbance from part to part can be a medium, even a line of people.")
  (hint "Does each person move along the line or across it?"))
```

---

## Practice

```check
(choice
  (ask "Which statement is true of both kinds of wave?")
  (right "The medium moves about its place while energy travels on")
  (wrong "The medium moves at right angles to the wave"
    "That is true only of transverse waves. In a longitudinal wave the medium moves along the direction of travel.")
  (wrong "The medium travels along with the wave"
    "In neither kind does the medium travel with the wave. Each part only moves about its place.")
  (hint "Think about the marked particle in both kinds."))
```

```check
(choice
  (ask "A rope is shaken up and down to send a wave east. Which way does a point on the rope move?")
  (right "Up and down")
  (wrong "East, with the wave"
    "The wave travels east, but the rope does not. On a transverse wave, each point moves at right angles to the travel.")
  (wrong "Back and forth, east and west"
    "That would be a longitudinal wave. A rope shaken up and down carries a transverse wave.")
  (hint "Which way did the hand shake the rope?"))
```

So: in a transverse wave the medium moves across the wave's path, and
in a longitudinal wave it moves back and forth along it.

# Lecture

## One spring, two waves

Stretch a long, loose spring across a floor. You can send two quite
different waves along it.

Shake the end from side to side, and a wiggle runs along the spring.
Push and pull the end along its length, and bunched-up places run
along it instead.

Both waves travel along the spring. What differs is how each bit of
the spring moves.

```figure
(define ph (* 0.5 (seconds)))
(define (d x) (* 14 (sin (* 2 pi (- (/ (- x 20) 140) ph)))))
(if (>= (said) 1)
  (begin
    (for-range 0 24
      (lambda (i) (let ((x (+ 24 (* 12 i)))) (circle x (- 80 (d x)) 3.5 'ink))))
    (for-range 0 24
      (lambda (i) (let ((x (+ 24 (* 12 i)))) (line (+ x (d x)) 150 (+ x (d x)) 190 'ink 1.2))))
    (text 24 50 "side to side" 'small)
    (text 24 134 "push and pull" 'small)))
(if (= (said) 0)
  (begin
    (for-range 0 24 (lambda (i) (line (+ 24 (* 12 i)) 150 (+ 24 (* 12 i)) 190 'ink 1.2)))
    (text 160 80 "a long, loose spring" 'centre 'body)))
(if (>= (said) 2) (text 300 214 "how does each bit move?" 'right 'small 'bold))
```

---

## Transverse

In a transverse wave, each bit of the medium moves at right angles to
the way the wave travels.

Watch the marked bit of rope. The wave runs to the right, but that bit
only goes up and down.

Waves on ropes and guitar strings are transverse.

```figure
(define ph (* 0.5 (seconds)))
(still
  (arrow 110 48 210 48 'ink 1.5)
  (text 160 38 "the wave travels" 'centre 'small))
(wv-wave 20 300 120 30 140 ph 46 'ink 2)
(if (>= (said) 1)
  (begin
    (line 160 80 160 160 'grey 1)
    (circle 160 (wv-y 160 20 120 30 140 ph) 6 'warm)
    (arrow 140 190 140 160 'ink 1.5)
    (arrow 140 160 140 190 'ink 1.5)
    (text 300 182 "this bit: up and down" 'right 'small)))
(if (>= (said) 2) (text 160 214 "ropes, strings: transverse" 'centre 'small 'bold))
```

---

## Longitudinal

In a longitudinal wave, each bit moves back and forth along the way
the wave travels.

Watch the marked coil. It moves a little forward and a little back,
never far. The bunched-up places, called compressions, and the
spread-out places, called rarefactions, are what travel on.

Longitudinal means along the length.

```figure
(define ph (* 0.5 (seconds)))
(define (d x) (* 14 (sin (* 2 pi (- (/ (- x 20) 140) ph)))))
(still
  (arrow 110 48 210 48 'ink 1.5)
  (text 160 38 "the wave travels" 'centre 'small))
(for-range 0 24
  (lambda (i)
    (let ((x (+ 24 (* 12 i))))
      (line (+ x (d x)) 100 (+ x (d x)) 150 (if (and (>= (said) 1) (= i 11)) 'warm 'ink) (if (and (>= (said) 1) (= i 11)) 3 1.2)))))
(if (>= (said) 1)
  (let ((xc (+ 90 (* 140 (mc-mod ph 1))))
        (xs (+ 90 (* 140 (mc-mod (- ph 0.5) 1)))))
    (arrow 140 176 180 176 'ink 1.5)
    (arrow 180 176 140 176 'ink 1.5)
    (text 160 196 "this coil: back and forth" 'centre 'small)
    (text xc 88 "bunched" 'centre 'tiny)
    (text xs 88 "spread" 'centre 'tiny)))
(if (>= (said) 2) (text 160 214 "along the length" 'centre 'small 'bold))
```

---

## Sound

Sound in air is longitudinal. A speaker's cone pushes the air, then
pulls back, over and over.

That makes bunched-up places, where the air pressure is a little
higher, and spread-out places, where it is a little lower. They travel
out to your ear.

Why can't sound in air be transverse? Air does not spring back when
one layer of it slides sideways past another. So there is nothing to
pass a sideways shake along.

```figure
(define t (seconds))
(define (d x) (* 6 (sin (* 2 pi (- (/ x 60) t)))))
(still
  (frame 20 90 20 60 'ink 1.5)
  (text 30 170 "speaker" 'centre 'small))
(rect (+ 40 (* 3 (sin (* -2 pi t)))) 100 4 40 'ink)
(for-range 0 20
  (lambda (i)
    (let ((x (+ 60 (* 12 i))))
      (line (+ x (d x)) 96 (+ x (d x)) 144 'ink 1))))
(if (>= (said) 1)
  (begin
    (text 160 60 "higher and lower pressure" 'centre 'small)
    (arrow 200 190 280 190 'ink 1.5)
    (text 240 210 "to your ear" 'centre 'small)))
(if (>= (said) 2) (text 300 40 "air: no sideways spring" 'right 'small 'bold))
```

---

## Earthquakes

An earthquake sends out both kinds through the ground. The
longitudinal ones, called P waves, are faster and arrive first.

The transverse ones, called S waves, are slower and arrive later. The
gap between the two tells how far away the earthquake was.

S waves cannot pass through a liquid, which, like air, does not spring
back from a sideways slide. They do not get through the Earth's outer
core, and that is one way we know the outer core is liquid.

```figure
(define t (mc-mod (seconds) 8))
(define x (+ 24 (* 34 t)))
(define (trace s)
  (cond ((< s 2) 0)
        ((< s 3.5) (* 6 (sin (* 18 s))))
        (else (* 22 (exp (* -0.5 (- s 3.5))) (sin (* 9 s))))))
(still
  (line 24 110 296 110 'grey 1)
  (text 24 60 "a seismometer" 'small))
(let loop ((i 0) (acc '()))
  (if (> i (* 4 t))
      (if (> (length acc) 3) (path acc 'ink 1.5))
      (let ((s (/ i 4)))
        (loop (+ i 1) (append acc (list (+ 24 (* 34 s)) (- 110 (trace s))))))))
(if (and (>= (said) 0) (> t 2)) (text (+ 24 (* 34 2.4)) 140 "P" 'centre 'body 'bold))
(if (and (>= (said) 1) (> t 3.5)) (text (+ 24 (* 34 4.2)) 150 "S" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (circle 230 190 22 'grey)
    (ring 230 190 22 'ink 1)
    (ring 230 190 11 'ink 1)
    (text 160 196 "liquid outer core" 'right 'small)))
```

```sources
(source "USGS Earthquake Hazards Program, Seismic waves (P waves and S waves)")
```

---

## Water: a little of both

Waves on the surface of water are neither kind exactly.

As a wave passes, the water near the surface goes round in a circle.
It moves forward on top of a crest, back in a trough, and up and down
in between. So it is a little of both kinds.

```figure
(define ph (* 0.4 (seconds)))
(define phi (* 2 pi (- (/ (- 160 20) 140) ph)))
(still (text 160 40 "the water goes round" 'centre 'small 'bold))
(wv-wave 20 300 130 24 140 ph 46 'ink 2)
(if (>= (said) 1)
  (begin
    (ring 160 130 24 'grey 1)
    (circle (+ 160 (* 24 (cos phi))) (- 130 (* 24 (sin phi))) 6 'warm)
    (text 160 196 "forward on top, back below" 'centre 'small)))
```

---

## How to decide

To sort a wave, do not ask where the wave goes. Every wave travels
along its medium.

Ask how one bit of the medium moves. Across the travel: transverse.
Along it: longitudinal.

Try the stadium wave. It runs round the stadium, but each fan stands
up and sits down, at right angles to it. So it is transverse.

```figure
(still
  (arrow 110 52 210 52 'ink 2)
  (text 160 40 "the wave travels" 'centre 'small))
(if (>= (said) 1)
  (begin
    (arrow 80 110 80 80 'warm 2) (arrow 80 80 80 110 'warm 2)
    (text 100 100 "across: transverse" 'small)
    (arrow 60 150 100 150 'warm 2) (arrow 100 150 60 150 'warm 2)
    (text 110 155 "along: longitudinal" 'small)))
(if (>= (said) 2)
  (let ((h (* 10 (max 0 (sin (* 3 (seconds)))))))
    (circle 160 (- 190 h) 6 'ink)
    (line 160 (- 196 h) 160 210 'ink 2)
    (text 300 205 "a fan: up and down" 'right 'small)))
```

---

## In short

Every wave travels along its medium. The kind depends on how the
medium moves.

Transverse: at right angles to the travel, like a rope. Longitudinal:
back and forth along it, like sound.

Water at the surface goes round, a little of both. Now you practice.

```figure
(define ph (* 0.5 (seconds)))
(define (d x) (* 10 (sin (* 2 pi (- (/ (- x 20) 140) ph)))))
(text 160 40 "how does the medium move?" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (wv-wave 20 300 90 18 140 ph 46 'ink 2)
    (text 24 126 "transverse" 'small)
    (for-range 0 24
      (lambda (i) (let ((x (+ 24 (* 12 i)))) (line (+ x (d x)) 150 (+ x (d x)) 190 'ink 1.2))))
    (text 24 210 "longitudinal" 'small)))
```
