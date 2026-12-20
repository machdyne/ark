# The photoelectric effect

```lesson
(objective "Explain the photoelectric effect, and why it needs the photon model and not the wave model.")
(standards "HS-PS4-3")
(minutes 25)
(keywords "photoelectric effect" "threshold frequency")
```

You can explain how light knocks electrons out of a metal, and why
that shows light comes in photons.

Light falling on a clean metal can free electrons from its surface.
This is the **photoelectric effect**. In the simulated metal below, an
electron needs at least 2.3 eV of energy to escape.

Change the light's frequency and its brightness.

```figure
(define f (slider 'f 3 15 4 "f, 10^14 Hz" 0.5))
(define b (slider 'b 1 5 3 "Brightness" 1))
(define ev (/ (* 6.63 f) 16))
(define ke (- ev 2.3))
(define n (if (> ke 0) (* 2 b) 0))
(rect 30 150 260 20 'grey) (frame 30 150 260 20 'ink 1)
(text 160 190 "metal" 'centre 'small)
(for-range 0 b (lambda (k) (arrow (+ 40 (* 22 k)) 30 (+ 80 (* 22 k)) 140 'cool 1.5)))
(text 40 24 "light" 'small)
(for-range 0 n
  (lambda (k)
    (let ((x (+ 170 (* 12 k))) (len (* 30 (sqrt (max ke 0)))))
      (dot x 144)
      (arrow x 140 (+ x 6) (- 140 len) 'ink 1))))
(text 160 210 (string-append "photon: " (fmt ev 2) " eV") 'centre 'small)
(text 160 226 (if (> ke 0) (string-append "electrons freed, up to " (fmt ke 2) " eV each") "no electrons freed") 'centre 'small 'bold)
```

```sources
(source "OpenStax, Physics (2020), chapter 21, The Quantum Nature of Light")
(source "A. Einstein, Über einen die Erzeugung und Verwandlung des Lichtes betreffenden heuristischen Gesichtspunkt, Annalen der Physik 17 (1905)")
```

```check
(choice
  (ask "In the figure, set the frequency to 4 x 10^14 Hz. What happens as you make the light brighter?")
  (right "Still no electrons are freed")
  (wrong "Electrons start to come out once it is bright enough"
    "Each photon of this light carries only about 1.7 eV, less than the 2.3 eV an electron needs. More such photons do not help.")
  (wrong "Electrons come out faster"
    "No electrons come out at all at this frequency, however bright the light.")
  (hint "Compare the photon's energy with the 2.3 eV needed."))
```

---

## The threshold frequency

For each metal there is a lowest frequency of light that frees any
electrons at all: its **threshold frequency**. Below it, no electrons
leave, however bright the light. Above it, electrons leave at once,
even in very dim light.

The wave model cannot explain this. In it, brighter light carries more
energy, so it should free electrons at any frequency, given time. The
photon model can: one photon gives all its energy to one electron, so
what matters is whether each photon, $h f$, carries enough.

```check
(number
  (ask "Electrons need 2.3 eV to escape this metal. A photon's energy is hf. What is the threshold frequency, in units of 10^14 Hz? Give it to the nearest tenth. (Use" (math "1 eV = 1.60 * 10^-19") "J.)")
  (answer 5.6) (within 0.05) (from "2.3 * 1.60 * 10^-19 / (6.63 * 10^-34) / 10^14")
  (wrong-if 3.5 "That uses 2.3 x 10^-19 J, not 2.3 eV. First change 2.3 eV to joules: 2.3 x 1.60 x 10^-19 J.")
  (hint "Set h f = 2.3 eV, with 2.3 eV changed to joules.")
  (hint "f = 2.3 x 1.60 x 10^-19 / 6.63 x 10^-34."))
```

---

## How fast do they leave?

A photon with more than enough energy gives the extra to the electron
as kinetic energy. The fastest electrons have a kinetic energy

$$ KE = h f - W $$

where $W$ is the least energy needed to free an electron from that
metal. Raise the frequency in the figure, and the arrows grow longer.

```check
(number
  (ask "Photons of 4.1 eV fall on the metal, where W = 2.3 eV. What is the greatest kinetic energy of the freed electrons, in eV?")
  (answer 1.8) (within 0.05) (from "4.1 - 2.3") (unit "eV")
  (wrong-if 6.4 "That adds. The electron uses 2.3 eV to escape and keeps what is left: 4.1 - 2.3.")
  (hint "KE = hf - W."))
```

---

## Brighter light

Above the threshold, brighter light means more photons each second.
Each photon frees at most one electron, so more electrons leave, but
each photon has the same energy, so they are no faster.

```check
(choice
  (ask "Light above the threshold frequency is made twice as bright. What happens?")
  (right "About twice as many electrons are freed, with the same greatest speed")
  (wrong "The same number of electrons, moving faster"
    "Brighter light has more photons, not bigger ones. Each photon still gives the same energy, so the speed does not change.")
  (wrong "Twice as many electrons, moving faster too"
    "The number goes up, but the photon energy, hf, is the same. So the greatest speed stays the same.")
  (hint "Does brighter light change the photon's energy, or the number of photons?"))
```

---

## Evidence for photons

Einstein explained the photoelectric effect with photons in 1905, and
he was awarded the 1921 Nobel Prize in Physics for it. Robert Millikan's
careful measurements in 1916 matched his equation.

```sources
(source "The Nobel Prize in Physics 1921, nobelprize.org: Albert Einstein, for his discovery of the law of the photoelectric effect")
(source "R. A. Millikan, A Direct Photoelectric Determination of Planck's h, Physical Review 7 (1916)")
```

```check
(choice
  (ask "Which observation shows most clearly that light comes in photons?")
  (right "Below a certain frequency, even very bright light frees no electrons")
  (wrong "Light can pass through two slits and make bands"
    "That pattern is evidence for the wave model. The threshold frequency is the evidence for photons.")
  (wrong "Bright light warms a metal"
    "Both models explain warming. The photon model is needed for the threshold frequency.")
  (hint "Which result did the wave model fail to explain?"))
```

---

## Practice

```check
(choice
  (ask "Red light frees no electrons from a metal, but blue light does. Why?")
  (right "Each blue photon carries enough energy to free an electron; each red photon does not")
  (wrong "The blue light is brighter"
    "Brightness does not decide whether electrons leave. Even bright red light frees none; it is the energy of each photon that matters.")
  (wrong "Blue light is a wave and red light is not"
    "Both are electromagnetic waves, and both come in photons. Blue photons carry more energy.")
  (hint "Compare hf for red and for blue."))
```

```check
(number
  (ask "Photons of 3.0 eV free electrons with up to 0.8 eV of kinetic energy. How much energy, W, does it take to free an electron from this metal, in eV?")
  (answer 2.2) (within 0.05) (from "3.0 - 0.8") (unit "eV")
  (wrong-if 3.8 "The electron leaves with what is left after escaping. W = hf - KE = 3.0 - 0.8.")
  (hint "KE = hf - W, so W = hf - KE."))
```

---

In the photoelectric effect, each photon frees at most one electron
and only if $h f$ is enough: below the threshold frequency nothing
happens, which only the photon model explains.

# Lecture

## Light that frees electrons

Shine light on a clean metal, and it can knock electrons out of the
surface. This is the photoelectric effect.

Whether it works depends on the light. Ultraviolet light frees
electrons from many metals that red light, however bright, does not.

That puzzled physicists. The wave model of light could not explain it.

```figure
(define t (seconds))
(still
  (rect 30 150 260 20 'grey)
  (frame 30 150 260 20 'ink 1)
  (text 160 190 "metal" 'centre 'small))
(define (rays x0 n)
  (for-range 0 n (lambda (k) (arrow (+ x0 (* 20 k)) 50 (+ x0 30 (* 20 k)) 140 'cool 1.5))))
(if (= (said) 0)
  (begin
    (rays 50 4)
    (for-range 0 4
      (lambda (k)
        (let ((h (* 60 (mc-mod (+ t (* 0.4 k)) 1.5))))
          (dot (+ 180 (* 20 k)) (- 146 h)))))))
(if (>= (said) 1)
  (begin
    (rays 40 5)
    (text 80 40 "bright red" 'centre 'small)
    (text 80 210 "no electrons" 'centre 'small 'bold)
    (rays 200 2)
    (text 230 40 "dim UV" 'centre 'small)
    (for-range 0 2
      (lambda (k)
        (let ((h (* 60 (mc-mod (+ t (* 0.7 k)) 1.5))))
          (dot (+ 250 (* 16 k)) (- 146 h)))))
    (text 240 210 "electrons" 'centre 'small 'bold)))
```

---

## What waves predict

In the wave model, light's energy is spread smoothly through the wave.
Brighter light means bigger waves, carrying more energy.

So any color, if bright enough, should shake electrons free. And dim
light should take a while to build up enough energy.

Neither happens.

```figure
(define t (seconds))
(define A (if (>= (said) 1) (+ 6 (* 4 (mc-mod t 6))) 8))
(still
  (rect 30 150 260 20 'grey)
  (frame 30 150 260 20 'ink 1))
(wv-wave 30 290 90 A 50 t 52 'cool 1.5)
(text 160 40 "the wave model" 'centre 'small 'bold)
(if (>= (said) 1) (text 160 196 "prediction: bright enough, any color" 'centre 'small))
(if (>= (said) 2) (text 160 214 "not what is seen" 'centre 'small 'bold))
```

---

## The threshold

For each metal, there is a lowest frequency that frees any electrons at
all. It is called the threshold frequency.

Below it, nothing leaves, however bright the light. Above it, electrons
leave at once, even in very dim light.

```figure
(define t (seconds))
(define f (+ 3 (* 3 (- 1 (cos (/ (* 2 pi t) 10))))))
(define above (> f 5.6))
(still
  (line 40 100 280 100 'ink 1.5)
  (line 144 92 144 108 'ink 2)
  (text 144 84 "threshold" 'centre 'small)
  (text 40 120 "low f" 'centre 'small)
  (text 280 120 "high f" 'centre 'small)
  (rect 30 170 260 16 'grey))
(arrow (+ 40 (* 40 (- f 3))) 70 (+ 40 (* 40 (- f 3))) 96 'warm 2)
(if above
  (for-range 0 3
    (lambda (k) (dot (+ 120 (* 40 k)) (- 166 (* 30 (mc-mod (+ t (* 0.3 k)) 1)))))))
(text 160 210 (if above "electrons leave" "none leave") 'centre 'small 'bold)
(if (>= (said) 1) (text 160 40 "brightness cannot help below it" 'centre 'small))
```

---

## One photon, one electron

Photons explain it. Light's energy arrives in packets, each of energy
h f. One photon gives all of its energy to one electron, at once.

Photons do not team up. If each one carries less than an electron needs
to escape, no electron escapes.

Think of a machine that takes one coin at a time, and needs a coin
worth 2.3. A pile of smaller coins buys nothing. One big enough coin
works at once.

Brighter light is only more photons. It never makes each photon
bigger.

```figure
(define t (mc-mod (seconds) 3))
(still
  (rect 30 170 260 16 'grey)
  (text 90 40 "red: 1.8 eV each" 'centre 'small)
  (text 230 40 "violet: 3.0 eV each" 'centre 'small))
(for-range 0 3
  (lambda (k)
    (let ((y (+ 50 (* 40 (mc-mod (+ t k) 3)))))
      (wv-wave (+ 50 (* 25 k)) (+ 66 (* 25 k)) (min y 166) 4 6 (* 3 t) 6 'ink 1.5))))
(wv-wave 222 238 (min 166 (+ 50 (* 80 t))) 5 4 (* 3 t) 6 'ink 1.5)
(if (> t 1.5) (dot 230 (- 166 (* 60 (- t 1.5)))))
(if (>= (said) 1) (text 90 210 "none freed" 'centre 'small 'bold))
(if (>= (said) 1) (text 230 210 "one freed" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 120 "W = 2.3 eV" 'centre 'small))
```

---

## Leftover energy

A photon with more than enough energy gives the extra to the electron,
as kinetic energy.

The fastest electrons have $KE = h f - W$. W is the least energy needed
to free an electron from that metal.

```say
(say "The fastest electrons have K E equals h f minus W. W is the least energy needed to free an electron from that metal.")
```

W is like an exit fee. Electrons from a little deeper inside lose some
more on the way out, so most are slower than the fastest.

```figure
(still (text 160 40 "where a photon's energy goes" 'centre 'small 'bold))
(rect 60 80 200 24 'grey)
(frame 60 80 200 24 'ink 1)
(text 160 96 "h f" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (rect 60 130 140 24 'cool)
    (frame 60 130 140 24 'ink 1)
    (text 130 170 "W: to escape" 'centre 'small)
    (rect 200 130 60 24 'warm)
    (frame 200 130 60 24 'ink 1)
    (text 230 170 "KE" 'centre 'small 'bold)
    (math 160 206 "KE = h f - W" 20)))
```

---

## An example, slowly

Light of 8.0 times ten to the 14 hertz falls on a metal where W is 2.3
electronvolts. What is the greatest kinetic energy of the freed
electrons?

Photon energy first. h f is 6.63 times ten to the minus 34, times 8.0
times ten to the 14. That is 5.30 times ten to the minus 19 joules.

Into electronvolts: divide by 1.60 times ten to the minus 19. That is
about 3.3 electronvolts.

Subtract W: 3.3 minus 2.3 leaves 1.0 electronvolt of kinetic energy, at
most.

A slip to avoid is mixing joules and electronvolts. Put both in the
same unit before you subtract.

```figure
(text 24 36 "f = 8.0 x 10^14 Hz, W = 2.3 eV" 'small)
(if (>= (said) 1) (math 160 70 "h f = 6.63 * 10^-34 * 8.0 * 10^14" 16))
(if (>= (said) 1) (math 160 104 "= 5.30 * 10^-19 J" 16))
(if (>= (said) 2) (text 24 144 "5.30 / 1.60 = 3.3 eV" 'body))
(if (>= (said) 3) (text 24 172 "KE = 3.3 - 2.3 = 1.0 eV" 'body 'bold))
(if (>= (said) 4) (text 24 204 "same units before you subtract" 'small))
```

---

## Brighter, not faster

Now make the light twice as bright, at the same frequency. Twice as
many photons arrive each second.

So about twice as many electrons leave. But each photon is the same
size, so the fastest electrons are no faster.

```figure
(define t (seconds))
(define (panel x0 n)
  (rect x0 160 120 16 'grey)
  (for-range 0 n
    (lambda (k)
      (let ((h (* 70 (mc-mod (+ t (* (/ 1.5 n) k)) 1.5))))
        (dot (+ x0 10 (* (/ 100 n) k)) (- 156 h))))))
(panel 30 3)
(text 90 196 "bright" 'centre 'small)
(if (>= (said) 0) (text 160 40 "same f, same photon size" 'centre 'small))
(if (>= (said) 0)
  (begin
    (panel 170 6)
    (text 230 196 "twice as bright" 'centre 'small)))
(if (>= (said) 1) (text 160 214 "more electrons, no faster" 'centre 'small 'bold))
```

---

## Millikan's check

Plot the greatest kinetic energy against the frequency. The photon
model predicts a straight line.

It crosses zero at the threshold frequency, and its slope is Planck's
constant, h.

In 1916, Robert Millikan measured this carefully, and his results fit
the line. Einstein, who had proposed the photon explanation in 1905,
was awarded the 1921 Nobel Prize in Physics for it.

```figure
(still
  (graph 70 40 210 140 0 12 0 3)
  (graph-axes 2 1 "f (10^14 Hz)" "KE (eV)"))
(plot (lambda (f) (if (> f 5.55) (- (* 0.4144 f) 2.3) 99)) 'ink 2)
(if (>= (said) 1)
  (begin
    (plot-point 5.55 0 'warm)
    (text (gx 5.55) (- (gy 0) 10) "threshold" 'centre 'small)
    (text 84 60 "slope: h" 'small 'bold)))
(if (>= (said) 2) (text 84 80 "Millikan, 1916" 'small))
```

```sources
(source "R. A. Millikan, Physical Review 7 (1916): Planck's h, photoelectrically")
(source "The Nobel Prize in Physics 1921, nobelprize.org")
```

---

## In short

Light frees electrons from a metal only above a threshold frequency,
however bright or dim it is.

Each photon gives its energy, h f, to one electron. The fastest leave
with h f minus W.

Brighter light frees more electrons, but no faster ones. Now you
practice.

```figure
(math 160 60 "KE = h f - W" 26)
(if (>= (said) 1) (text 160 120 "one photon, one electron" 'centre 'body))
(if (>= (said) 2) (text 160 170 "brighter: more, not faster" 'centre 'body 'bold))
```
