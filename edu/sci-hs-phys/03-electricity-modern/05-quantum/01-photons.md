# Photons

```lesson
(objective "Compute a photon's energy with E = hf, in joules and electronvolts.")
(standards "HS-PS4-3" "HSA-CED.A.4")
(minutes 25)
(keywords "photon" "Planck's constant" "electronvolt")
```

You can work out the energy that light carries in each of its smallest
packets.

Light is an electromagnetic wave, yet it gives up its energy only in
whole packets. Each packet of light is a **photon**. The energy of one
photon depends only on the light's frequency:

$$ E = h f $$

Here $h$ is **Planck's constant**, $h = 6.63 * 10^-34$ J s. Max Planck
introduced it in 1900; in 1905 Albert Einstein proposed that light
itself comes in such packets.

```sources
(source "OpenStax, Physics (2020), chapter 21, The Quantum Nature of Light")
(source "NIST, CODATA Recommended Values of the Fundamental Physical Constants (2018): Planck constant, 6.62607015 x 10^-34 J s, exact")
```

```check
(number
  (ask "Green light has a frequency of" (math "5.0 * 10^14") "Hz. A photon's energy is some number times" (math "10^-19") "J. What is that number, to the nearest tenth?")
  (answer 3.3) (within 0.05) (from "6.63 * 10^-34 * 5.0 * 10^14 / 10^-19")
  (wrong-if 1.3 "That divides 6.63 by 5.0. E = h f: multiply.")
  (hint "E = 6.63 x 10^-34 x 5.0 x 10^14.")
  (hint "6.63 x 5.0 = 33.15, and 10^-34 x 10^14 = 10^-20. So E = 33.15 x 10^-20 J."))
```

---

## Shorter waves, bigger packets

Since $c = f lambda$, the frequency is $f = c / lambda$, and

$$ E = h c / lambda $$

The shorter the wavelength, the higher the frequency and the more
energy each photon carries. A photon of blue light carries more energy
than a photon of red light; an X-ray photon carries far more.

```check
(choice
  (ask "Which carries the most energy per photon?")
  (right "Ultraviolet light")
  (wrong "Red light"
    "Red light has the longest wavelength of the three, so the lowest frequency and the least energy per photon.")
  (wrong "Infrared light"
    "Infrared has an even longer wavelength than red light, so its photons carry even less energy.")
  (hint "E = h f: which has the highest frequency?"))
```

---

## The electronvolt

Joules are huge for single photons, so physicists often use a smaller
unit. One **electronvolt** (eV) is the energy an electron gains moving
across 1 V: 1 eV = $1.60 * 10^-19$ J.

Change the wavelength of the light.

```figure
(define lam (slider 'lam 250 1000 550 "Wavelength (nm)" 10))
(define ev (/ 1243 lam))
(number-line 30 290 120 0 5 0.5 1)
(rect (nl-x 1.65) 92 (- (nl-x 3.26) (nl-x 1.65)) 20 'grey)
(frame (nl-x 1.65) 92 (- (nl-x 3.26) (nl-x 1.65)) 20 'ink 1)
(text (nl-x 2.45) 84 "visible" 'centre 'small)
(text (nl-x 0.8) 84 "infrared" 'centre 'small)
(text (nl-x 4.2) 84 "ultraviolet" 'centre 'small)
(nl-mark ev 'warm)
(text 160 168 "photon energy (eV)" 'centre 'small)
(text 160 200 (string-append "E = " (fmt ev 2) " eV = " (fmt (* ev 1.6) 2) " x 10^-19 J") 'centre 'body 'bold)
(caption "E = hc / lambda, with hc = 1,243 eV nm.")
```

```check
(number
  (ask "A photon has an energy of" (math "3.2 * 10^-19") "J. What is that in electronvolts?")
  (answer 2) (from "3.2 * 10^-19 / (1.60 * 10^-19)") (unit "eV")
  (wrong-if 5.12 "That multiplies. Each eV is 1.60 x 10^-19 J, so divide the joules by that.")
  (hint "Divide by 1.60 x 10^-19 J per eV."))
```

---

## Visible light

Photons of visible light have energies from about 1.7 eV (red) to about
3.1 eV (violet). Your eyes respond only to photons in about that
range.

```sources
(source "OpenStax, Physics (2020), chapter 21, The Quantum Nature of Light")
```

```check
(number
  (ask "Use the figure: what is the energy of a photon of 700 nm red light, in eV? Give it to the nearest tenth.")
  (answer 1.8) (within 0.05) (from "1243 / 700") (unit "eV")
  (wrong-if 0.6 "That divides 700 by 1,243. The shorter the wavelength the bigger the energy: E = 1,243 / 700.")
  (hint "Move the slider to 700, or work out 1,243 / 700."))
```

---

## Counting photons

```example
(example
  (problem "A lamp gives out 1 W of green light, with photons of 3.3 x 10^-19 J. How many photons does it give out each second?")
  (step "1 W is 1 J each second.")
  (step "Number = 1 / (3.3 x 10^-19).")
  (answer "About 3 x 10^18 photons each second."))
```

That is why light looks smooth: the packets are tiny and there are
enormous numbers of them.

```check
(choice
  (ask "A red lamp and a blue lamp each give out 1 W of light. Which gives out more photons each second?")
  (right "The red lamp")
  (wrong "The blue lamp"
    "Each blue photon carries more energy. For the same 1 J each second, the blue lamp needs fewer of them.")
  (wrong "Both the same"
    "The same energy each second, but red photons are smaller packets. So there must be more of them.")
  (hint "Which photons carry less energy each?"))
```

---

## Practice

```check
(number
  (ask "A photon has a frequency of" (math "1.0 * 10^15") "Hz. What is its energy in eV, to the nearest tenth?")
  (answer 4.1) (within 0.05) (from "6.63 * 10^-34 * 1.0 * 10^15 / (1.60 * 10^-19)") (unit "eV")
  (wrong-if 6.6 "That is E in units of 10^-19 J. Divide by 1.60 to get eV.")
  (hint "E = h f = 6.63 x 10^-19 J. Then divide by 1.60 x 10^-19 J per eV."))
```

```check
(choice
  (ask "The frequency of some light is doubled. What happens to the energy of each photon?")
  (right "It doubles")
  (wrong "It is 4 times as big"
    "E = h f: energy is proportional to frequency, not to its square.")
  (wrong "It halves"
    "Higher frequency means more energy per photon, not less.")
  (hint "E = h f."))
```

---

Light comes in photons of energy $E = h f$, more for higher
frequencies; $h = 6.63 * 10^-34$ J s, and 1 eV is $1.60 * 10^-19$ J.

# Lecture

## Packets of light

Light is a wave: an electromagnetic wave. Yet when it gives up its
energy, it does so only in whole packets.

Each packet of light is called a photon.

Max Planck brought in the idea of energy in packets in 1900. In 1905,
Albert Einstein proposed that light itself comes in packets.

```figure
(still
  (line 290 40 290 200 'ink 3)
  (text 290 220 "screen" 'centre 'small))
(define t (seconds))
(if (= (said) 0) (wv-wave 20 280 120 20 40 t 40 'ink 1.5))
(if (>= (said) 1)
  (for-range 0 6
    (lambda (i)
      (let ((x (+ 30 (mc-mod (+ (* 90 t) (* 53 i)) 250)))
            (y (+ 60 (mc-mod (* 37 i) 120))))
        (wv-wave (- x 10) (+ x 10) y 5 7 (* 3 t) 8 'ink 1.5)))))
(text 150 30 (if (>= (said) 1) "photons: packets of light" "light: a wave") 'centre 'body 'bold)
(if (>= (said) 2) (text 150 226 "Planck 1900, Einstein 1905" 'centre 'small))
```

---

## E = h f

The energy of one photon depends only on the light's frequency:
$E = h f$.

```say
(say "The energy of one photon depends only on the light's frequency: E equals h f.")
```

h is Planck's constant: $h = 6.63 * 10^-34$ joule seconds. A very small
number.

```say
(say "h is Planck's constant: six point six three times ten to the minus thirty-four joule seconds. A very small number.")
```

Double the frequency, and each photon carries double the energy. Not
four times: nothing here is squared.

```figure
(define t (seconds))
(define hi (>= (mc-mod t 6) 3))
(math 160 40 "E = h f" 28)
(if (>= (said) 1) (math 160 80 "h = 6.63 * 10^-34 J s" 18))
(wv-wave 20 220 160 20 (if hi 30 60) (* (if hi 2 1) t) 40 'ink 1.5)
(text 120 210 (if hi "frequency 2 f" "frequency f") 'centre 'small)
(if (>= (said) 2)
  (begin
    (line 240 200 300 200 'ink 1.5)
    (rect 255 (- 200 (if hi 80 40)) 30 (if hi 80 40) 'warm)
    (frame 255 (- 200 (if hi 80 40)) 30 (if hi 80 40) 'ink 1)
    (text 270 216 (if hi "2 E" "E") 'centre 'small 'bold)))
```

---

## Green light, slowly

Green light has a frequency of about five times ten to the fourteen
hertz. What is the energy of one of its photons?

Multiply. Six point six three times five is about thirty-three point
two.

And ten to the minus thirty-four, times ten to the fourteen, is ten to
the minus twenty.

So the energy is thirty-three point two times ten to the minus twenty
joules. That is about three point three times ten to the minus
nineteen.

A common slip is to divide instead. E is h times f.

```figure
(text 16 34 "f = 5.0 x 10^14 Hz" 'body)
(if (>= (said) 1) (text 16 64 "6.63 x 5.0 = 33.2" 'small))
(if (>= (said) 2) (text 16 88 "10^-34 x 10^14 = 10^-20" 'small))
(if (>= (said) 3)
  (begin
    (text 16 118 "E = 33.2 x 10^-20 J" 'small)
    (text 16 142 "  = 3.3 x 10^-19 J" 'body 'bold)))
(if (>= (said) 4) (text 16 176 "not 6.63 / 5.0: multiply" 'small))
(wv-wave 200 310 210 10 24 (* 2 (seconds)) 30 'ink 1.5)
(text 255 236 "green" 'centre 'tiny)
```

---

## Shorter waves, bigger packets

Light's speed, c, is its frequency times its wavelength. So the
frequency is c over the wavelength, and $E = h c / lambda$.

```say
(say "Light's speed, c, is its frequency times its wavelength. So the frequency is c over the wavelength, and E equals h c over lambda.")
```

The shorter the wavelength, the higher the frequency, and the more
energy in each photon.

A photon of blue light carries more than a photon of red. An
ultraviolet photon carries more still, and an X-ray photon far more.

```figure
(define lam (if (>= (said) 1) (- 625 (* 375 (cos (/ (* 2 pi (seconds)) 12)))) 550))
(define ev (/ 1243 lam))
(math 160 36 "E = h c / lambda" 22)
(wv-wave 20 300 110 22 (/ lam 10) 0 56 'ink 1.5)
(text 160 160 (string-append (fmt lam 0) " nm: "
  (if (> lam 700) "infrared" (if (< lam 400) "ultraviolet" "visible"))) 'centre 'body)
(rect 60 176 (* 40 ev) 14 'warm)
(frame 60 176 (* 40 ev) 14 'ink 1)
(text 56 187 "E" 'right 'small)
(text (+ 66 (* 40 ev)) 187 (string-append (fmt ev 1) " eV") 'small)
(if (>= (said) 2) (text 160 226 "X-rays: far shorter, far more energy" 'centre 'small 'bold))
```

---

## The electronvolt

Joules are far too big for one photon. So physicists use a smaller
unit, the electronvolt.

One electronvolt is the energy an electron gains crossing one volt. It
is $1.60 * 10^-19$ joules.

```say
(say "One electronvolt is the energy an electron gains crossing one volt. It is one point six oh times ten to the minus nineteen joules.")
```

To change joules into electronvolts, divide by one point six oh times
ten to the minus nineteen. So three point two times ten to the minus
nineteen joules is two electronvolts.

```figure
(text 160 40 "the electronvolt, eV" 'centre 'big 'bold)
(if (>= (said) 1) (math 160 90 "1 eV = 1.60 * 10^-19 J" 20))
(if (>= (said) 2)
  (begin
    (math 160 140 "3.2 * 10^-19 J / (1.60 * 10^-19)" 16)
    (text 160 184 "= 2.0 eV" 'centre 'big 'bold)))
```

---

## The visible range

Photons of visible light carry from about one point seven
electronvolts, for red, to about three point one, for violet.

Your eyes respond only to photons in about that range.

Below it is infrared, with smaller packets. Above it is ultraviolet,
with bigger ones.

```figure
(define ev (- 2.6 (* 2.1 (cos (/ (* 2 pi (seconds)) 12)))))
(number-line 30 290 120 0 5 0.5 1)
(rect (nl-x 1.7) 92 (- (nl-x 3.1) (nl-x 1.7)) 20 'grey)
(frame (nl-x 1.7) 92 (- (nl-x 3.1) (nl-x 1.7)) 20 'ink 1)
(text (nl-x 2.4) 84 "visible" 'centre 'small)
(text (nl-x 1.7) 62 "red" 'centre 'tiny)
(text (nl-x 3.1) 62 "violet" 'centre 'tiny)
(if (>= (said) 1) (text 160 30 "what your eyes respond to" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (text (nl-x 0.8) 84 "infrared" 'centre 'small)
    (text (nl-x 4.2) 84 "ultraviolet" 'centre 'small)
    (nl-mark ev 'warm)
    (text 160 200 (string-append "E = " (fmt ev 1) " eV") 'centre 'body 'bold)))
(text 160 168 "photon energy (eV)" 'centre 'small)
```

---

## How many photons?

How many photons does a lamp give out? Say it gives out one watt of
green light. One watt is one joule each second.

Each green photon carries three point three times ten to the minus
nineteen joules. One joule divided by that is about three times ten to
the eighteen photons, every second.

That is why light looks smooth. The packets are tiny, and there are
enormous numbers of them.

```figure
(still (el-lamp 50 120 1))
(define t (seconds))
(for-range 0 30
  (lambda (i)
    (let* ((d (mc-mod (+ (* 80 t) (* 23 i)) 220))
           (y (+ 120 (* (- (mc-mod (* 17 i) 60) 30) (/ d 220)))))
      (dot (+ 80 d) y 'ink))))
(text 160 30 "1 W = 1 J each second" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 200 "1 / (3.3 x 10^-19) = 3 x 10^18 a second" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 226 "tiny packets, enormous numbers" 'centre 'small))
```

---

## Red or blue?

Here is one people often get wrong. A red lamp and a blue lamp each
give out one watt. Which sends out more photons?

Many say blue, since blue photons are bigger packets. But that is just
why the blue lamp needs fewer of them to carry the same joule each
second.

The red lamp sends out more photons, each a smaller packet.

```figure
(define t (seconds))
(text 20 50 "red, 1 W" 'small)
(text 20 150 "blue, 1 W" 'small)
(for-range 0 (if (>= (said) 1) 18 0)
  (lambda (i) (circle (+ 90 (mc-mod (+ (* 60 t) (* 12 i)) 216)) 80 2.5 'ink)))
(for-range 0 (if (>= (said) 1) 12 0)
  (lambda (i) (circle (+ 90 (mc-mod (+ (* 60 t) (* 18 i)) 216)) 180 4.5 'ink)))
(if (>= (said) 1)
  (begin
    (text 300 110 "smaller packets, more of them" 'right 'tiny)
    (text 300 210 "bigger packets, fewer" 'right 'tiny)))
(if (>= (said) 2) (text 160 236 "red: more photons each second" 'centre 'small 'bold))
```

---

## In short

Light comes in photons, each with energy E equals h f.

Higher frequency, or shorter wavelength, means bigger packets.

Planck's constant is six point six three times ten to the minus
thirty-four joule seconds. And one electronvolt is one point six oh
times ten to the minus nineteen joules. Now practice.

```figure
(math 160 50 "E = h f = h c / lambda" 24)
(if (>= (said) 1) (text 160 110 "shorter wave: bigger packet" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 160 "h = 6.63 x 10^-34 J s" 'centre 'small 'bold)
    (text 160 184 "1 eV = 1.60 x 10^-19 J" 'centre 'small 'bold)))
```

```sources
(source "NIST, CODATA Recommended Values of the Fundamental Physical Constants (2018): Planck constant, 6.62607015 x 10^-34 J s, exact")
```
