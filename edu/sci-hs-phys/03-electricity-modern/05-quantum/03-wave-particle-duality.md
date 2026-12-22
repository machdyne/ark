# Waves and particles

```lesson
(objective "Decide which model of light, wave or particle, explains an experiment better, and say that electrons diffract too.")
(standards "HS-PS4-3")
(minutes 25)
(keywords "wave-particle duality")
```

You can decide which model of light explains an experiment, and see
that matter behaves the same double way.

Some experiments show light acting as a wave: the bright and dark bands
of the double-slit experiment come from interference, and light
diffracts around edges. Others show it acting as a stream of particles:
the photoelectric effect needs photons.

Neither model alone explains everything. Light shows both kinds of
behavior, and so, it turns out, does matter. This is
**wave-particle duality**.

```sources
(source "OpenStax, Physics (2020), chapter 21, The Quantum Nature of Light")
```

```check
(choice
  (ask "Which experiment is best explained by the wave model of light?")
  (right "Light through two narrow slits makes bright and dark bands")
  (wrong "Light below a threshold frequency frees no electrons from a metal"
    "That needs photons: each one must carry enough energy alone. The wave model cannot explain it.")
  (wrong "Light frees electrons at once, even when very dim"
    "In the wave model, dim light would take time to build up enough energy. Electrons leaving at once fits the photon model.")
  (hint "Which result comes from waves adding and canceling?"))
```

---

## One photon at a time

Make light so dim that photons go through two slits one at a time. Each
photon lands on the screen at a single spot, like a particle, at a
place you cannot predict. But as more arrive, the spots build up the
bright and dark bands of interference, like a wave.

```figure
(define n (slider 'n 10 400 20 "Photons arrived" 10))
(define (fr u) (- u (floor u)))
(frame 20 30 280 160 'ink 1)
(let loop ((k 1) (got 0))
  (if (and (< got n) (< k 3000))
      (let* ((u (fr (* 43758.5453 (sin (* 12.9898 k)))))
             (v (fr (* 24634.6345 (sin (* 78.233 k)))))
             (x (+ 22 (* 276 u)))
             (d (- x 160))
             (c (cos (/ d 13)))
             (ok (< v (* c c (exp (- (/ (* d d) 9000)))))))
        (if ok (dot x (+ 36 (* 148 (fr (* 7.31 k u)))) 'ink))
        (loop (+ k 1) (if ok (+ got 1) got)))))
(caption "Each dot is one photon's arrival on the screen.")
```

```sources
(source "G. I. Taylor, Interference Fringes with Feeble Light, Proceedings of the Cambridge Philosophical Society 15 (1909)")
```

```check
(choice
  (ask "With only 20 photons, the dots look scattered. With 400, bands appear. What does that show?")
  (right "Each photon arrives as a particle, but where photons land follows the wave's interference pattern")
  (wrong "The photons collide with each other to make the bands"
    "The photons went through one at a time, so they could not meet. The pattern builds up anyway.")
  (wrong "Light is a wave only, and the dots are a mistake"
    "Each photon really does land at one spot. That is particle behavior; the pattern is wave behavior.")
  (hint "Look at one dot, and then at all of them together."))
```

---

## Electrons diffract too

In 1924 Louis de Broglie proposed that matter has a wavelength too:
$lambda = h / p$, where $p$ is momentum. In 1927 Clinton Davisson and
Lester Germer, and separately George Paget Thomson, fired electrons at
crystals and saw the patterns of diffraction that waves make, with just
the wavelengths he predicted.

Electron microscopes use the short wavelength of fast electrons to see
details far smaller than visible light can show.

```sources
(source "C. Davisson and L. H. Germer, Diffraction of Electrons by a Crystal of Nickel, Physical Review 30 (1927)")
(source "The Nobel Prize in Physics 1937, nobelprize.org: Clinton Joseph Davisson and George Paget Thomson, for their experimental discovery of the diffraction of electrons by crystals")
```

```check
(choice
  (ask "Electrons fired at a crystal make a pattern of diffraction rings. What does that show?")
  (right "Electrons, which are particles of matter, also behave as waves")
  (wrong "Electrons are really photons"
    "Electrons have mass and charge; photons do not. Both show wave and particle behavior.")
  (wrong "The crystal gives off light"
    "The pattern is made by the electrons themselves, spreading and interfering like waves.")
  (hint "Diffraction is behavior of what kind of thing?"))
```

---

## Choosing a model

Physicists use the model that explains the experiment in front of them:

- **how light travels**, through slits, lenses and around edges: the
  wave model;
- **how light gives or takes energy**, as when it frees an electron or
  is absorbed by an atom: the photon model.

```check
(choice
  (ask "A camera's sensor counts the light falling on each pixel by the electrons the light frees. Which model explains that best?")
  (right "The photon model")
  (wrong "The wave model"
    "Freeing electrons is light giving up energy, one photon to one electron. That is the photon model's job.")
  (hint "Is this about how light travels, or how it gives up energy?"))
```

```check
(choice
  (ask "A thin layer of oil on water shows colored bands, because light reflected from its top and bottom surfaces adds and cancels. Which model explains that best?")
  (right "The wave model")
  (wrong "The photon model"
    "Adding and canceling is interference, which is wave behavior.")
  (hint "Adding and canceling: what is that called?"))
```

---

## Practice

```check
(choice
  (ask "Which statement is true?")
  (right "Light and electrons each show both wave and particle behavior")
  (wrong "Light is a wave and electrons are particles, with no overlap"
    "Photons show light's particle side; electron diffraction shows matter's wave side.")
  (wrong "Light is a wave only when it is bright"
    "Even one photon at a time builds up an interference pattern. Brightness does not decide the model.")
  (hint "Think of the photoelectric effect and electron diffraction."))
```

---

Light and matter both show wave-particle duality: waves explain how
they travel and interfere, and particles explain how energy is given
and taken.

# Lecture

## Two kinds of evidence

Is light a wave, or a stream of particles? The experiments seem to
disagree.

Light passing through two narrow slits makes bright and dark bands.
Light spreads, or diffracts, around edges. Those are things waves do.

But in the photoelectric effect, light gives up its energy in whole
photons, one to each electron. That is what particles do.

```figure
(define t (seconds))
(define py (+ 60 (* 60 (mc-mod t 2))))
(if (= (said) 0) (text 160 120 "a wave, or particles?" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (line 160 50 160 190 'grey 1)
    (text 80 50 "like a wave" 'centre 'small 'bold)
    (for-range 0 8 (lambda (i) (if (even? i) (rect (+ 36 (* 12 i)) 70 9 80 'ink))))
    (text 80 176 "bright and dark bands" 'centre 'tiny)))
(if (>= (said) 2)
  (begin
    (text 240 50 "like particles" 'centre 'small 'bold)
    (rect 190 140 100 12 'grey)
    (frame 190 140 100 12 'ink 1)
    (if (< py 136)
        (wv-wave 214 226 py 4 4 (* 3 t) 6 'ink 1.5)
        (dot 250 (- 136 (* 1.5 (- py 136)))))
    (text 240 176 "one photon, one electron" 'centre 'tiny)))
```

---

## Bands come from waves

Here is why the bands are wave behavior. Light passes through two
slits, and spreads out from each one.

Where a crest from one slit meets a crest from the other, they add: a
bright band. Where a crest meets a trough, they cancel: a dark band.

Particles thrown at two slits would just make two bright strips. Bands
come only from waves.

```figure
(define t (seconds))
(define (I y) (let ((c (cos (/ (* pi (- y 120)) 60)))) (* c c)))
(still
  (line 80 40 80 96 'ink 3)
  (line 80 104 80 136 'ink 3)
  (line 80 144 80 200 'ink 3)
  (line 280 40 280 200 'ink 2))
(for-range 0 4
  (lambda (k)
    (let ((x (+ 20 (mc-mod (+ (* 20 t) (* 15 k)) 60))))
      (line x 70 x 170 'cool 1))))
(for-range 0 8
  (lambda (k)
    (let ((r (+ 4 (mc-mod (+ (* 20 t) (* 12 k)) 96))))
      (arc 80 100 r -35 35 'ink 1)
      (arc 80 140 r -35 35 'ink 1))))
(if (>= (said) 1)
  (begin
    (path (let loop ((y 200) (acc '()))
            (if (< y 40) acc (loop (- y 4) (cons (+ 284 (* 14 (I y))) (cons y acc)))))
          'ink 2)
    (text 160 214 "bright: they add; dark: they cancel" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 34 "bands: only waves make them" 'centre 'small 'bold))
```

---

## One photon at a time

Now make the light so dim that photons pass through the slits one at a
time.

Each photon lands at a single spot, like a particle. Where the next
one will land, no one can predict.

But let many arrive, and the spots build up the bright and dark bands.
So the wave tells you where photons are likely to land.

In 1909, G. I. Taylor made interference fringes with extremely feeble
light. The fringes were just the same.

```figure
(define n (cond ((>= (said) 2) 160) ((>= (said) 1) 12) (else 0)))
(define (fr u) (- u (floor u)))
(still (frame 20 30 280 160 'ink 1))
(let loop ((k 1) (got 0))
  (if (and (< got n) (< k 1200))
      (let* ((u (fr (+ 0.5 (* k 0.7548776662))))
             (v (fr (+ 0.5 (* k 0.5698402910))))
             (x (+ 24 (* 272 u)))
             (d (- x 160))
             (c (cos (/ d 13)))
             (e (max 0 (- 1 (* (/ d 150) (/ d 150)))))
             (ok (< v (* c c e))))
        (if ok (dot x (+ 36 (* 148 (fr (* k 0.3183098862)))) 'ink))
        (loop (+ k 1) (if ok (+ got 1) got)))))
(text 160 214 (cond ((>= (said) 3) "Taylor, 1909: the fringes remain")
                    ((>= (said) 2) "many photons: the bands appear")
                    ((>= (said) 1) "one photon: one spot")
                    (else "one photon at a time")) 'centre 'small 'bold)
```

---

## Matter waves

In 1924, Louis de Broglie made a bold guess. If light, a wave, can act
like particles, perhaps particles of matter can act like waves.

He proposed that matter has a wavelength: $lambda = h / p$, where p is
the momentum, mass times velocity.

```say
(say "He proposed that matter has a wavelength: lambda equals h over p, where p is the momentum, mass times velocity.")
```

In 1927, Clinton Davisson and Lester Germer, and separately George
Paget Thomson, fired electrons at crystals. They saw diffraction
patterns, the mark of waves, with just the wavelengths de Broglie
predicted.

```figure
(define t (seconds))
(still
  (for-range 0 4
    (lambda (i) (for-range 0 4 (lambda (j) (circle (+ 128 (* 8 i)) (+ 128 (* 8 j)) 2.5 'ink)))))
  (text 140 176 "crystal" 'centre 'small)
  (text 70 128 "electrons" 'centre 'small))
(for-range 0 4 (lambda (k) (dot (+ 30 (mc-mod (+ (* 50 t) (* 22 k)) 88)) 140 'ink)))
(if (= (said) 0) (text 160 56 "de Broglie, 1924" 'centre 'body 'bold))
(if (>= (said) 1) (math 160 56 "lambda = h / p" 22))
(if (>= (said) 2)
  (begin
    (dot 250 140 'ink)
    (for-each (lambda (r) (ring 250 140 r 'ink 1.5)) '(14 30 46))
    (text 160 214 "Davisson, Germer, Thomson, 1927" 'centre 'small 'bold)))
```

---

## An electron's wavelength, slowly

How long is an electron's wavelength? Take an electron moving at 4.0
times 10 to the 6 meters per second. Its mass is 9.11 times 10 to the
minus 31 kilograms.

Its momentum is mass times velocity: about 3.64 times 10 to the minus
24 kilogram meters per second.

Then lambda is h over p: 6.63 times 10 to the minus 34, divided by
3.64 times 10 to the minus 24. That is about 1.8 times 10 to the minus
10 meters.

That is about the size of the spacing between atoms in a crystal. So
a crystal can diffract electrons, as two slits diffract light.

```figure
(still
  (text 24 40 "v = 4.0 x 10^6 m/s" 'small)
  (text 24 58 "m = 9.11 x 10^-31 kg" 'small))
(if (>= (said) 1) (text 24 88 "p = m v = 3.64 x 10^-24 kg m/s" 'small 'bold))
(if (>= (said) 2)
  (begin
    (math 160 124 "lambda = (6.63 * 10^-34) / (3.64 * 10^-24)" 16)
    (text 24 162 "lambda = 1.8 x 10^-10 m" 'body 'bold)))
(if (>= (said) 3) (text 24 194 "about the spacing of atoms" 'small))
```

---

## Why not a baseball?

Then why doesn't a thrown ball diffract? Take a ball of 0.15 kilograms
moving at 40 meters per second.

Its momentum is 6.0 kilogram meters per second. So its wavelength is
6.63 times 10 to the minus 34, over 6.0: about 1.1 times 10 to the
minus 34 meters.

That is about a million million million million times smaller than an
atom. Nothing could ever show it. Everyday objects simply behave as particles.

```figure
(define t (seconds))
(still (text 24 40 "m = 0.15 kg, v = 40 m/s" 'body))
(if (>= (said) 1)
  (begin
    (text 24 72 "p = 0.15 x 40 = 6.0 kg m/s" 'small)
    (text 24 96 "lambda = 6.63 x 10^-34 / 6.0" 'small)
    (text 24 124 "= 1.1 x 10^-34 m" 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 24 160 "an atom: about 10^-10 m" 'small)
    (text 24 180 "far too small to notice" 'small 'bold)))
(circle (+ 40 (mc-mod (* 80 t) 240)) 205 6 'grey)
(ring (+ 40 (mc-mod (* 80 t) 240)) 205 6 'ink 1)
```

---

## Electron microscopes

The short wavelength of electrons is put to work. A microscope cannot
show details much smaller than the wavelength it uses.

Visible light has wavelengths from 400 to 700 nanometers. Fast
electrons can have far shorter ones, so an electron microscope shows
details far smaller than light can.

```figure
(still
  (text 90 50 "light" 'centre 'small 'bold)
  (text 230 50 "electrons" 'centre 'small 'bold)
  (frame 40 70 100 100 'ink 1)
  (frame 180 70 100 100 'ink 1)
  (circle 90 120 16 'grey)
  (circle 222 120 5 'ink)
  (circle 238 120 5 'ink))
(if (>= (said) 1)
  (begin
    (text 90 186 "400 to 700 nm" 'centre 'tiny)
    (text 230 186 "far shorter" 'centre 'tiny)))
(text 160 210 (if (>= (said) 1) "shorter wavelength: finer detail" "no detail finer than the wavelength") 'centre 'small 'bold)
```

---

## Choosing a model

So which is light, a wave or a particle? Neither model alone explains
everything. Light, and matter too, shows both kinds of behavior. This
is wave-particle duality.

Physicists use the model that fits the question. For how light
travels, through slits and lenses and around edges, they use the wave
model.

For how light gives or takes energy, as when it frees an electron or
is absorbed by an atom, they use photons. A solar cell, where each
photon frees an electron, needs the photon model.

```figure
(still (text 160 40 "wave-particle duality" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (line 160 66 160 170 'grey 1)
    (text 90 80 "how it travels" 'centre 'small 'bold)
    (text 90 100 "slits, lenses" 'centre 'small)
    (text 90 130 "the wave model" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 230 80 "how it gives energy" 'centre 'small 'bold)
    (text 230 100 "freed electrons" 'centre 'small)
    (text 230 130 "the photon model" 'centre 'small)
    (text 230 160 "a solar cell" 'centre 'small)))
```

---

## In short

Light acts as a wave when it travels and interferes, and as photons
when it gives or takes energy.

Matter does the same: electrons diffract, with a wavelength of h over
p.

This double nature is wave-particle duality. Now practice.

```figure
(still
  (text 160 50 "travels, interferes: a wave" 'centre 'small 'bold)
  (text 160 74 "gives, takes energy: photons" 'centre 'small 'bold))
(if (>= (said) 1) (math 160 124 "lambda = h / p" 22))
(if (>= (said) 2) (text 160 180 "wave-particle duality" 'centre 'body 'bold))
```

```sources
(source "NIST, CODATA 2018: electron mass, 9.1093837015 x 10^-31 kg")
(source "G. I. Taylor, Interference Fringes with Feeble Light (1909)")
```
