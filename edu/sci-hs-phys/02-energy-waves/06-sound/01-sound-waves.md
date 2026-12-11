# Sound waves

```lesson
(objective "Explain sound as a longitudinal wave of compressions and rarefactions that needs a medium.")
(standards "HS-PS4-1")
(minutes 20)
(keywords "sound wave" "compression (of a wave)" "rarefaction")
```

You learn what sound is: a longitudinal wave in air, water or solids.

Every sound starts with something that vibrates: a guitar string, a
loudspeaker's cone, the vocal folds in your throat. As a speaker's cone
moves forward, it pushes the air in front of it closer together; as it
moves back, it leaves the air more spread out. These pushes and pulls
pass on from layer to layer of air. A longitudinal wave of this kind,
carrying sound, is a **sound wave**.

```sources
(source "OpenStax, College Physics 2e (2022), section 17.1, Sound")
```

```check
(choice
  (ask "A loudspeaker plays a steady note. How does the air between it and your ear move?")
  (right "Each layer of air moves back and forth, toward you and away, about its place")
  (wrong "The air flows steadily from the speaker to your ear"
    "Sound is a wave: it carries energy, not air. Each layer of air only moves back and forth a tiny distance.")
  (wrong "The air moves up and down, across the path of the sound"
    "That would be a transverse wave. In sound, the air moves along the direction the sound travels.")
  (hint "Sound is longitudinal."))
```

---

## Compressions and rarefactions

Where the air is squeezed together, its pressure is a little higher
than usual: that region is a **compression**. Where it is spread out,
its pressure is a little lower: that is a **rarefaction**. A sound wave
is a train of compressions and rarefactions moving away from the
source.

```figure
(define t (* 0.5 (seconds)))
(define (d x) (* 9 (sin (* 2 pi (- (/ (- x 40) 80) t)))))
(still
  (graph 40 150 270 60 0 270 -12 12)
  (line (gx 0) (gy 0) (gx 270) (gy 0) 'grey 1)
  (text 44 146 "pressure" 'tiny)
  (wv-wall 20 40 130))
(rect 22 40 (+ 10 (* 9 (sin (* -2 pi t)))) 90 'grey)
(for-range 0 22
  (lambda (i)
    (let ((x (+ 50 (* 12 i))))
      (line (+ x (d x)) 45 (+ x (d x)) 125 'ink 1.2))))
(graph 40 150 270 60 0 270 -12 12)
(path (let loop ((i 27) (pts '()))
        (if (< i 0) pts
            (let ((u (* 10 i)))
              (loop (- i 1) (cons (gx u) (cons (gy (* -9 (cos (* 2 pi (- (/ u 80) t))))) pts))))))
      'ink 1.5)
(caption "Greatly slowed: real sound moves about 343 m/s.")
```

The lines are layers of air, pushed by the speaker cone on the left.
Where they crowd together the pressure graph is high; where they are
spread out it is low.

```check
(choice
  (ask "In a sound wave, what is a rarefaction?")
  (right "A region where the air is spread out and its pressure is lower")
  (wrong "A region where the air is squeezed together"
    "That is a compression. A rarefaction is the opposite: the particles are farther apart than usual.")
  (wrong "A place with no air at all"
    "The air is only a little thinner than usual there. Sound changes the pressure by a tiny amount.")
  (hint "Rare means thin, spread out."))
```

---

## Sound needs a medium

Sound is a mechanical wave, so it travels only through matter: air,
water, wood, steel. In empty space there is nothing to squeeze and
stretch. A ringing bell in a glass jar grows quieter and quieter as the
air is pumped out of the jar, though you can still see the bell's
hammer striking.

```sources
(source "OpenStax, College Physics 2e (2022), section 17.1, Sound, and section 17.2, Speed of Sound, Frequency, and Wavelength")
```

```check
(choice
  (ask "Why can astronauts on the Moon not talk to each other through the open air, without radios?")
  (right "There is almost no air, so there is no medium to carry sound waves")
  (wrong "It is too cold for sound to travel"
    "Cold air carries sound well, only a little more slowly. The problem on the Moon is that there is almost no air at all.")
  (wrong "Sound is too slow to cross the distance"
    "Sound in air would cross a few meters in a hundredth of a second. With no air, it cannot travel at all.")
  (hint "What does a sound wave travel through?"))
```

---

## Wavelength of sound

The distance from one compression to the next is the wavelength. The
speed of sound in air at 20 °C is 343 m/s (about 1,125 ft/s), so
$lambda = v / f$.

```example
(example
  (problem "A tuning fork vibrates at 440 Hz. How far apart are the compressions in the air at 20 °C?")
  (step "Compression to compression is one wavelength.")
  (step "lambda = v / f = 343 / 440 = 0.78 m.")
  (answer "about 0.78 m"))
```

```example
(example
  (problem "A low note of 110 Hz. How far apart are its compressions?")
  (step "lambda = v / f = 343 / 110.")
  (step (number (ask "lambda, in meters, to the nearest tenth?") (answer 3.1) (within 0.05) (unit "m") (from "343 / 110")
    (wrong-if 37730 "That is v times f. lambda = v / f.")
    (hint "343 / 110.")))
  (answer "about 3.1 m"))
```

---

## Practice

```check
(number
  (ask "A compression and the next rarefaction of a sound in air are 0.50 m apart. What is the wavelength, in meters?")
  (answer 1) (unit "m") (from "2 * 0.50")
  (wrong-if 0.5 "A compression and the next rarefaction are half a wavelength apart, like a crest and a trough.")
  (wrong-if 0.25 "The wavelength is longer than the gap between a compression and a rarefaction, not shorter.")
  (hint "Compression to rarefaction is half a cycle."))
```

```check
(choice
  (ask "What vibrates to make the sound of a drum?")
  (right "The drum's skin, which pushes and pulls on the air")
  (wrong "The air inside the drum, all by itself"
    "The air carries the sound, but it starts with the struck skin moving back and forth.")
  (wrong "Nothing: the stick makes the sound when it hits"
    "Hitting the skin starts it vibrating. The vibrating skin squeezes and stretches the air.")
  (hint "Every sound starts with something that vibrates."))
```

So: sound is a longitudinal wave of compressions and rarefactions, and
it needs a medium to travel through.

# Lecture

## Something vibrates

Every sound starts with something that vibrates: something that moves
quickly back and forth.

A guitar string. A loudspeaker's cone. The vocal folds in your throat.
The skin of a drum after it is struck.

The vibrating thing pushes and pulls on the air next to it. And the
air passes that push along.

```figure
(define t (seconds))
(define c (cos (* 2 pi 3 t)))
(still
  (circle 40 60 4 'ink)
  (circle 280 60 4 'ink))
(path (let loop ((i 16) (pts '()))
        (if (< i 0) pts
            (let ((x (+ 40 (* 15 i))))
              (loop (- i 1) (cons x (cons (+ 60 (* 10 c (sin (* pi (/ i 16))))) pts))))))
      'ink 1.5)
(text 160 92 "a guitar string" 'centre 'small)
(if (>= (said) 1)
  (begin
    (rect 40 130 24 70 'grey)
    (frame 40 130 24 70 'ink 1.5)
    (line (+ 80 (* 4 c)) 120 (+ 80 (* 4 c)) 210 'ink 2.5)
    (line 64 140 (+ 80 (* 4 c)) 120 'ink 1)
    (line 64 190 (+ 80 (* 4 c)) 210 'ink 1)
    (text 70 228 "a speaker" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (for-range 0 3
      (lambda (i)
        (arc 80 165 (+ 30 (* 22 i) (* 4 c)) -35 35 'ink 1)))
    (text 230 170 "pushes the air" 'centre 'small 'bold)))
```

---

## Passed along

Watch a loudspeaker's cone. As it moves forward, it pushes the air in
front of it closer together. As it moves back, it leaves the air more
spread out.

Each layer of air pushes on the next, and that one on the next. The
push travels outward, layer by layer.

The air moves back and forth along the same line the sound travels. A
wave like that is called longitudinal.

So a sound wave is a longitudinal wave in air, or in any material.

```figure
(define t (* 0.5 (seconds)))
(define (d x) (* 9 (sin (* 2 pi (- (/ (- x 40) 80) t)))))
(still (wv-wall 20 40 130))
(rect 22 40 (+ 10 (* 9 (sin (* -2 pi t)))) 90 'grey)
(for-range 0 (if (>= (said) 1) 22 4)
  (lambda (i)
    (let ((x (+ 50 (* 12 i))))
      (line (+ x (d x)) 45 (+ x (d x)) 125 'ink 1.2))))
(if (>= (said) 1) (arrow 60 160 290 160 'ink 1.5))
(if (>= (said) 1) (text 175 154 "the push travels" 'centre 'small))
(if (>= (said) 2)
  (begin
    (arrow 160 190 130 190 'ink 1.5)
    (arrow 160 190 190 190 'ink 1.5)
    (text 160 210 "the air: back and forth, along it" 'centre 'small)))
(if (>= (said) 3) (text 160 232 "longitudinal" 'centre 'body 'bold))
```

---

## The air stays put

Here is a mistake people make. They picture the air flowing from the
speaker to your ear, like a wind.

It does not. Follow one layer of air. It moves a little forward, a
little back, and stays about where it was.

What travels is the pattern, and the energy it carries. It is like a
wave in a stadium crowd: the wave goes around, but each person stays in
their seat.

```figure
(define t (* 0.5 (seconds)))
(define (d x) (* 9 (sin (* 2 pi (- (/ (- x 40) 80) t)))))
(still (wv-wall 20 40 130))
(rect 22 40 (+ 10 (* 9 (sin (* -2 pi t)))) 90 'grey)
(for-range 0 22
  (lambda (i)
    (let ((x (+ 50 (* 12 i))))
      (line (+ x (d x)) 45 (+ x (d x)) 125 'ink 1.2))))
(if (= (said) 0)
  (begin
    (arrow 60 170 280 170 'grey 4)
    (text 170 196 "a wind? no" 'centre 'small 'bold)))
(if (>= (said) 1)
  (begin
    (line (+ 170 (d 170)) 40 (+ 170 (d 170)) 130 'warm 3)
    (line 170 136 170 146 'ink 1)
    (text 170 158 "its place" 'centre 'tiny)))
(if (>= (said) 2) (text 160 210 "the pattern travels, not the air" 'centre 'small 'bold))
```

---

## Compressions and rarefactions

Where the layers crowd together, the air is squeezed. Its pressure is a
little higher than usual. That region is a compression.

Where they are spread out, the pressure is a little lower. That is a
rarefaction. Rare means thin.

The graph shows the pressure. Its peaks are the compressions, and its
dips are the rarefactions. A sound wave is a train of them, moving away
from the source.

The changes are tiny. Even in a very loud sound, the pressure changes
by far less than one percent. A rarefaction is not empty: it is only
slightly thinner air.

```figure
(define t (* 0.5 (seconds)))
(define (d x) (* 9 (sin (* 2 pi (- (/ (- x 40) 80) t)))))
(still (wv-wall 20 40 130))
(rect 22 40 (+ 10 (* 9 (sin (* -2 pi t)))) 90 'grey)
(for-range 0 22
  (lambda (i)
    (let ((x (+ 50 (* 12 i))))
      (line (+ x (d x)) 45 (+ x (d x)) 125 'ink 1.2))))
(define uc (mc-mod (+ 40 (* 80 t)) 80))
(define ur (mc-mod (* 80 t) 80))
(for-range 0 4
  (lambda (n)
    (let ((a (+ uc (* 80 n))) (b (+ ur (* 80 n))))
      (if (<= a 262) (text (+ 40 a) 36 "C" 'centre 'small 'bold))
      (if (and (>= (said) 1) (<= b 262)) (text (+ 40 b) 36 "R" 'centre 'small)))))
(if (>= (said) 2)
  (begin
    (graph 40 150 270 60 0 270 -12 12)
    (line (gx 0) (gy 0) (gx 270) (gy 0) 'grey 1)
    (text 44 146 "pressure" 'tiny)
    (path (let loop ((i 27) (pts '()))
            (if (< i 0) pts
                (let ((u (* 10 i)))
                  (loop (- i 1) (cons (gx u) (cons (gy (* -9 (cos (* 2 pi (- (/ u 80) t))))) pts))))))
          'ink 1.5)))
(if (>= (said) 3) (text 160 232 "C: a bit more pressure. R: a bit less." 'centre 'small))
```

---

## Sound needs a medium

Sound needs something to travel through: air, water, wood, steel. We
call it the medium.

In empty space there is nothing to squeeze and spread out, so sound
cannot travel at all.

In 1660, Robert Boyle hung a ticking watch inside a glass vessel and
pumped out the air. As the air went, the ticking grew fainter.

On the Moon there is almost no air. Astronauts there talk by radio.
Radio waves, like light, need no medium.

```figure
(define t (seconds))
(define n (if (>= (said) 2) (floor (* 30 (- 1 (/ (mc-mod t 8) 8)))) 30))
(still
  (text 160 26 "air, water, wood, steel" 'centre 'small))
(if (>= (said) 1)
  (begin
    (frame 100 70 100 130 'ink 2)
    (line 80 200 220 200 'ink 3)
    (ring 150 140 14 'ink 1.5)
    (line 150 140 (+ 150 (* 10 (cos (* -2 pi t)))) (+ 140 (* 10 (sin (* -2 pi t)))) 'ink 1)
    (for-range 0 n
      (lambda (i)
        (dot (+ 106 (mc-mod (* i 37) 88)) (+ 78 (mc-mod (* i 53) 114)) 'grey)))
    (for-range 0 (floor (/ (+ n 9) 10))
      (lambda (i) (arc 150 140 (+ 66 (* 14 i)) -25 25 'ink 1)))))
(if (>= (said) 2)
  (begin
    (line 100 180 50 180 'ink 2)
    (text 50 172 "pump" 'centre 'small)
    (text 160 222 "Boyle, 1660: fainter and fainter" 'centre 'small)))
(if (>= (said) 3) (text 160 52 "the Moon: no air, so radio" 'centre 'small 'bold))
```

---

## Speed and wavelength

In air at 20 degrees Celsius, sound travels at about 343 meters per
second: about a kilometer in 3 seconds. In water it is faster, and in
steel faster still.

The distance from one compression to the next is the wavelength,
lambda.

As for any wave, the speed is the frequency times the wavelength. So
$lambda = v / f$.

```say
(say "As for any wave, the speed is the frequency times the wavelength. So lambda equals v over f.")
```

A high note has a short wavelength. A low note has a long one.

```figure
(define t (* 0.5 (seconds)))
(define (d x) (* 9 (sin (* 2 pi (- (/ (- x 40) 80) t)))))
(still (wv-wall 20 40 110))
(rect 22 40 (+ 10 (* 9 (sin (* -2 pi t)))) 70 'grey)
(for-range 0 22
  (lambda (i)
    (let ((x (+ 50 (* 12 i))))
      (line (+ x (d x)) 45 (+ x (d x)) 105 'ink 1.2))))
(text 160 26 "343 m/s in air at 20 °C" 'centre 'small)
(if (>= (said) 1)
  (let ((a (+ 40 (mc-mod (+ 40 (* 80 t)) 80))))
    (line a 118 (+ a 80) 118 'ink 1)
    (line a 113 a 123 'ink 1)
    (line (+ a 80) 113 (+ a 80) 123 'ink 1)
    (text (+ a 40) 136 "lambda" 'centre 'small 'bold)))
(if (>= (said) 2) (math 160 160 "lambda = v / f" 20))
(if (>= (said) 3)
  (begin
    (text 20 196 "high" 'small)
    (wv-wave 80 300 192 8 22 (* 2 t) 60 'ink 1)
    (text 20 226 "low" 'small)
    (wv-wave 80 300 222 8 80 t 40 'ink 1)))
```

---

## An example, slowly

A tuning fork vibrates at 440 hertz: the standard tuning note,
the A above middle C. How far apart are the compressions in the air?

Compression to compression is one wavelength. So we want lambda.

Lambda is v over f: 343 divided by 440. That is about 0.78 meters.

So the compressions are a bit less than a meter apart.

Watch one slip. A compression and the next rarefaction are only half a
wavelength apart, like a crest and a trough.

```figure
(text 20 30 "f = 440 Hz, v = 343 m/s" 'body)
(if (>= (said) 1) (text 20 62 "compression to compression: lambda" 'small))
(if (>= (said) 2) (text 20 94 "lambda = 343 / 440 = 0.78 m" 'body 'bold))
(if (>= (said) 3)
  (begin
    (line 40 130 (+ 40 (* 200 0.78)) 130 'ink 2)
    (line 40 124 40 136 'ink 1)
    (line (+ 40 (* 200 0.78)) 124 (+ 40 (* 200 0.78)) 136 'ink 1)
    (line 240 124 240 136 'grey 1)
    (text 240 150 "1 m" 'centre 'tiny)
    (text 98 150 "0.78 m" 'centre 'small)))
(if (>= (said) 4) (text 20 196 "C to the next R: half of lambda" 'small 'bold))
```

---

## Counting the thunder

You see lightning almost at once, because light is so fast. The thunder
comes later, at the speed of sound.

Sound covers about a kilometer every 3 seconds. So count the seconds
from the flash to the thunder, and divide by 3, for kilometers.

Count 9 seconds, and the storm is about 3 kilometers away. For miles,
divide by 5 instead.

```figure
(define tc (mc-mod (seconds) 12))
(define r (* (/ 240 9) tc))
(still
  (line 30 200 300 200 'ink 1.5)
  (circle 282 150 5 'ink)
  (line 282 155 282 180 'ink 2)
  (line 282 180 274 198 'ink 2)
  (line 282 180 290 198 'ink 2)
  (line 282 164 272 174 'ink 2)
  (text 160 224 "3 km" 'centre 'small))
(path '(48 40 36 90 50 90 38 150) (if (< tc 0.4) 'ink 'grey) (if (< tc 0.4) 4 1.5))
(if (< r 240) (arc 40 150 (max r 1) -14 14 'ink 1.5))
(text 160 30 (string-append (fmt (floor (min 9 tc)) 0) " s") 'centre 'big 'bold)
(if (>= (said) 1) (text 160 54 "a kilometer every 3 seconds" 'centre 'small))
(if (>= (said) 2) (text 160 74 "9 s / 3 = 3 km" 'centre 'small 'bold))
```

---

## In short

Sound is a longitudinal wave. Something vibrates, and layers of the
medium pass on a push and a pull.

It is a train of compressions and rarefactions, and it needs a medium
to travel through.

Its wavelength is v over f, with v about 343 meters per second in air.
Next, the practice.

```figure
(define t (* 0.5 (seconds)))
(define (d x) (* 9 (sin (* 2 pi (- (/ (- x 40) 80) t)))))
(still (wv-wall 20 120 200))
(rect 22 120 (+ 10 (* 9 (sin (* -2 pi t)))) 80 'grey)
(for-range 0 22
  (lambda (i)
    (let ((x (+ 50 (* 12 i))))
      (line (+ x (d x)) 125 (+ x (d x)) 195 'ink 1.2))))
(text 160 34 "a longitudinal wave" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 60 "compressions, rarefactions, a medium" 'centre 'small))
(if (>= (said) 2) (math 160 94 "lambda = v / f" 20))
```

```sources
(source "Robert Boyle, New Experiments Physico-Mechanicall, Touching the Spring of the Air (1660)")
(source "NOAA National Weather Service, Lightning Safety: count the seconds from flash to thunder")
(source "OpenStax, College Physics 2e (2022), section 17.2, Speed of Sound, Frequency, and Wavelength (fact only: sound is faster in water and steel)")
```
