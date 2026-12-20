# Radioactive decay

```lesson
(objective "Describe alpha, beta and gamma decay, and balance a nuclear equation.")
(standards "HS-PS1-8")
(minutes 30)
(keywords "radioactive decay" "alpha decay" "beta decay" "gamma decay")
```

You can describe the three common ways an unstable nucleus changes, and
check that a nuclear change balances.

Many nuclei are stable and never change. Others are unstable: sooner or
later, each one changes into a different nucleus, giving out radiation
as it does. This is **radioactive decay**. It happens by itself, and
heating, pressing or chemical reactions do not noticeably change how
fast it happens.

```sources
(source "OpenStax, Physics (2020), chapter 22, The Atom")
(source "US Environmental Protection Agency, Radioactive Decay")
```

```check
(choice
  (ask "A sample of a radioactive element is heated strongly. What happens to how fast its nuclei decay?")
  (right "Nothing noticeable: decay is not changed by heating or chemistry")
  (wrong "It speeds up, like a chemical reaction"
    "Chemical reactions involve electrons, which heat affects. Decay happens inside the nucleus, and ordinary heating does not reach it.")
  (wrong "It stops"
    "Nothing ordinary stops decay. Each unstable nucleus decays sooner or later, whatever its surroundings.")
  (hint "Decay happens in the nucleus, not among the electrons."))
```

---

## Alpha decay

In **alpha decay**, a nucleus throws out an alpha particle: 2 protons
and 2 neutrons together, a helium-4 nucleus. So the nucleus loses 4
from its mass number and 2 from its atomic number, and becomes a
different element. Uranium-238 decays this way:

| | mass number A | atomic number Z |
|---|---|---|
| uranium-238 | 238 | 92 |
| becomes thorium-234 | 234 | 90 |
| plus helium-4 | 4 | 2 |

The totals balance: $234 + 4 = 238$ and $90 + 2 = 92$.

```check
(number
  (ask "Radium-226 (Z = 88) goes through alpha decay. What is the atomic number of the new nucleus?")
  (answer 86) (from "88 - 2")
  (wrong-if 84 "That takes 4 from Z. An alpha particle has 4 particles in all but only 2 protons, so Z drops by 2.")
  (wrong-if 222 "That is the new mass number, 226 - 4. The atomic number drops by 2.")
  (hint "An alpha particle carries 2 protons."))
```

---

## Beta decay

In **beta decay**, the common kind this course treats, a neutron in the
nucleus turns into a proton and an electron. The electron, called a beta particle, is thrown out at high
speed, with a tiny neutral particle, an antineutrino. The mass number
stays the same, and the atomic number goes up by 1. Carbon-14 decays
this way into nitrogen-14.

```check
(choice
  (ask "Carbon-14 (Z = 6) goes through beta decay. What does it become?")
  (right "Nitrogen-14 (Z = 7)")
  (wrong "Carbon-13 (Z = 6)"
    "In beta decay no particle of the nucleus leaves: a neutron turns into a proton. So A stays 14, and Z rises to 7.")
  (wrong "Boron-14 (Z = 5)"
    "A neutron turns into a proton, so the number of protons goes up, not down: Z = 7.")
  (hint "One neutron becomes a proton."))
```

---

## Gamma decay

After a decay, a nucleus is often left with extra energy. It gives this
energy out as a gamma-ray photon: **gamma decay**. A photon has no
charge and no mass number, so $A$ and $Z$ do not change; the nucleus
only loses energy.

```check
(choice
  (ask "A nucleus gives out a gamma ray. What happens to its mass number and atomic number?")
  (right "Neither changes")
  (wrong "Both drop by 1"
    "A gamma ray is a photon, with no charge and no protons or neutrons. The nucleus keeps them all and only loses energy.")
  (wrong "The atomic number goes up by 1"
    "That is beta decay. A gamma ray changes neither number.")
  (hint "What is a gamma ray made of?"))
```

---

## Balancing a nuclear equation

In every nuclear change, the mass numbers add up to the same total on
both sides, and so do the atomic numbers (counting an electron as
$Z = -1$ and $A = 0$).

```example
(example
  (problem "Thorium-234 (Z = 90) goes through beta decay. What nucleus does it become?")
  (step "Beta decay: A stays the same, 234.")
  (step "Z goes up by 1: 90 + 1 = 91.")
  (step "Check: 234 = 234 + 0, and 90 = 91 + (-1). Element 91 is protactinium.")
  (answer "Protactinium-234."))
```

```example
(example
  (problem "Polonium-210 (Z = 84) goes through alpha decay. What nucleus does it become?")
  (step "Alpha decay: A drops by 4, to 206, and Z drops by 2.")
  (step (number (ask "What is the new atomic number?") (answer 82) (from "84 - 2")
          (wrong-if 80 "Z drops by 2, the protons in the alpha particle, not by 4.")))
  (answer "Element 82 is lead: lead-206."))
```

---

## Stopping the radiation

The three kinds of radiation get through matter very differently.
Alpha particles are stopped by a sheet of paper or the outer layer of
skin. Beta particles get through paper but are stopped by a few
millimeters of aluminum. Gamma rays get through much more, and need
thick lead or concrete to cut them down.

Alpha emitters are most harmful inside the body, if they are breathed
in or swallowed.

```warn
(warn "Radioactive sources" "Never open a smoke detector or handle any radioactive material. Some smoke detectors hold a small radioactive source that is safe inside its case but harmful if the case is broken. Learn about radiation in simulations like these.")
```

```sources
(source "US Nuclear Regulatory Commission, Backgrounder on Smoke Detectors")
(source "US Environmental Protection Agency, Radiation Basics")
```

```check
(choice
  (ask "Which radiation is stopped by a sheet of paper?")
  (right "Alpha particles")
  (wrong "Beta particles"
    "Beta particles get through paper; it takes a few millimeters of aluminum to stop them.")
  (wrong "Gamma rays"
    "Gamma rays pass through paper easily. Thick lead or concrete is needed to cut them down.")
  (hint "Which is the biggest and slowest of the three?"))
```

---

## Practice

```check
(number
  (ask "Uranium-238 (Z = 92) goes through alpha decay. What is the mass number of the new nucleus?")
  (answer 234) (from "238 - 4")
  (wrong-if 236 "That takes 2 from A. An alpha particle has 4 particles: 2 protons and 2 neutrons.")
  (hint "An alpha particle has a mass number of 4."))
```

```check
(choice
  (ask "In which decay does the atomic number go up by 1?")
  (right "Beta decay")
  (wrong "Alpha decay"
    "Alpha decay lowers the atomic number by 2.")
  (wrong "Gamma decay"
    "Gamma decay changes neither number.")
  (hint "Which decay turns a neutron into a proton?"))
```

```check
(number
  (ask "Bismuth-212 (Z = 83) goes through beta decay. What is the atomic number of the new nucleus?")
  (answer 84) (from "83 + 1")
  (wrong-if 82 "In beta decay a neutron becomes a proton, so Z goes up by 1.")
  (hint "One more proton."))
```

---

Unstable nuclei decay on their own: alpha decay lowers $A$ by 4 and $Z$
by 2, beta decay raises $Z$ by 1, gamma decay changes neither, and the
totals of $A$ and $Z$ always balance.

# Lecture

## A fogged plate

In 1896, Henri Becquerel found that uranium salts, kept in a dark
drawer, had fogged a wrapped photographic plate. Something was coming
out of the uranium all by itself.

We now know what. Some nuclei are unstable. Sooner or later, each one
changes into a different nucleus, and gives out radiation as it does.
This is radioactive decay.

Heating, pressing or chemical reactions do not noticeably change how
fast it happens. It goes on inside the nucleus, out of their reach.

```figure
(define t (seconds))
(still
  (frame 60 120 200 60 'ink 1.5)
  (text 160 200 "wrapped plate" 'centre 'small)
  (rect 130 80 60 30 'grey)
  (frame 130 80 60 30 'ink 1)
  (text 160 70 "uranium salt" 'centre 'small))
(define f (min 1 (/ t 8)))
(for-range 0 12
  (lambda (i)
    (let ((x (+ 70 (* 16 i))))
      (if (< (mc-mod (* 7 i) 12) (* 12 f))
        (circle x (+ 150 (* 6 (sin i))) 4 'grey)))))
(if (>= (said) 1)
  (for-range 0 4
    (lambda (k)
      (let ((d (mc-mod (+ (* 30 t) (* 11 k)) 40)))
        (dot (+ 140 (* 12 k)) (+ 112 d) 'ink)))))
(if (>= (said) 2) (text 160 34 "heat and chemistry: no effect" 'centre 'small 'bold))
```

```sources
(source "The Nobel Prize in Physics 1903: Henri Becquerel, nobelprize.org")
```

---

## Alpha decay

In alpha decay, a nucleus throws out an alpha particle: 2 protons and 2
neutrons together. That is a helium-4 nucleus.

So the nucleus loses 4 from its mass number, and 2 from its atomic
number. With 2 fewer protons, it is a different element.

Uranium-238, with 92 protons, becomes thorium-234, with 90.

```figure
(define t (mc-mod (seconds) 4))
(define (blob cx cy n z r)
  (for-range 0 n
    (lambda (i)
      (let* ((rr (* r (sqrt i))) (a (* i 2.4)) (x (+ cx (* rr (cos a)))) (y (- cy (* rr (sin a)))))
        (if (< (modulo (* i 5) n) z)
          (begin (circle x y 6 'warm) (ring x y 6 'ink 1))
          (begin (circle x y 6 'paper) (ring x y 6 'ink 1)))))))
(still (blob 100 110 24 12 6))
(define ax (+ 140 (* 40 t)))
(blob ax 110 4 2 6)
(if (>= (said) 1)
  (begin
    (text 100 180 "A - 4, Z - 2" 'centre 'small 'bold)
    (text 240 160 "alpha: 2 p + 2 n" 'centre 'small)))
(if (>= (said) 2) (text 160 40 "U-238 (92)  ->  Th-234 (90) + He-4 (2)" 'centre 'small 'bold))
```

---

## Beta decay

In beta decay, a neutron inside the nucleus turns into a proton and an
electron. The electron, called a beta particle, is thrown out at high
speed, along with a tiny neutral particle, an antineutrino.

No particle of the nucleus leaves. So the mass number stays the same,
and the atomic number goes up by 1.

Carbon-14, with 6 protons, becomes nitrogen-14, with 7.

```figure
(define t (mc-mod (seconds) 4))
(define changed (> t 1.5))
(still (text 160 40 "a neutron becomes a proton" 'centre 'small 'bold))
(circle 120 120 16 (if changed 'warm 'paper))
(ring 120 120 16 'ink 1.5)
(text 120 125 (if changed "p" "n") 'centre 'small 'bold)
(if changed
  (let ((d (* 60 (- t 1.5))))
    (el-charge (+ 140 d) (- 120 (* 0.3 d)) -1 6)
    (text (+ 140 d) (- 104 (* 0.3 d)) "beta" 'centre 'tiny)))
(if (>= (said) 1) (text 160 190 "A: same     Z: + 1" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 214 "C-14 (6)  ->  N-14 (7) + e" 'centre 'small))
```

---

## Gamma decay

After a decay, a nucleus is often left with extra energy. It gives that
energy out as a gamma-ray photon.

A photon has no charge, and no protons or neutrons. So in gamma decay,
neither A nor Z changes. The nucleus only loses energy.

```figure
(define t (mc-mod (seconds) 3))
(define (blob cx cy n z r)
  (for-range 0 n
    (lambda (i)
      (let* ((rr (* r (sqrt i))) (a (* i 2.4)) (x (+ cx (* rr (cos a)))) (y (- cy (* rr (sin a)))))
        (if (< (modulo (* i 5) n) z)
          (begin (circle x y 6 'warm) (ring x y 6 'ink 1))
          (begin (circle x y 6 'paper) (ring x y 6 'ink 1)))))))
(still (blob 100 110 20 10 6))
(wv-wave (+ 130 (* 50 t)) (+ 160 (* 50 t)) 110 6 8 (* 4 t) 12 'ink 1.5)
(text 100 170 "same A, same Z" 'centre 'small 'bold)
(if (>= (said) 1) (text 240 70 "a gamma photon" 'centre 'small))
```

---

## Balancing

Every nuclear equation balances. The mass numbers add to the same
total on both sides, and so do the atomic numbers.

For uranium's alpha decay: 234 plus 4 is 238, and 90 plus 2 is 92.

For beta decay, count the electron as Z equal to minus 1, and A equal
to 0. Carbon-14: 14 equals 14 plus 0, and 6 equals 7 plus minus 1.

```figure
(text 160 40 "A and Z balance on both sides" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 160 86 "238 = 234 + 4" 'centre 'body)
    (text 160 108 "92 = 90 + 2" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (text 160 154 "14 = 14 + 0" 'centre 'body)
    (text 160 176 "6 = 7 + (-1)" 'centre 'body)
    (text 160 206 "the electron: A = 0, Z = -1" 'centre 'small)))
```

---

## Radon, slowly

Here is one slowly. Radon-222, with an atomic number of 86, goes
through alpha decay. What does it become?

The mass number drops by 4: 222 minus 4 is 218.

The atomic number drops by 2: 86 minus 2 is 84. Element 84 is
polonium. So radon-222 becomes polonium-218.

Check the balance: 218 plus 4 is 222, and 84 plus 2 is 86. A common
slip is to take 4 from the atomic number too. An alpha particle has 4
particles, but only 2 of them are protons.

```figure
(text 24 36 "Rn-222, Z = 86: alpha decay" 'body)
(if (>= (said) 1) (text 24 66 "A: 222 - 4 = 218" 'body))
(if (>= (said) 2)
  (begin
    (text 24 92 "Z: 86 - 2 = 84" 'body)
    (text 24 120 "polonium-218" 'body 'bold)))
(if (>= (said) 3)
  (begin
    (text 24 158 "check: 218 + 4 = 222, 84 + 2 = 86" 'small)
    (text 24 180 "not 86 - 4: only 2 protons leave" 'small)))
```

---

## A chain

The new nucleus is often unstable too, and decays in its turn.

Uranium-238 goes through a long chain of alpha and beta decays: to
thorium, then protactinium, then uranium-234, and on through radon and
polonium. The chain ends at lead-206, which is stable.

```figure
(define items '(("U-238" 92) ("Th-234" 90) ("Pa-234" 91) ("U-234" 92) ("..." 0) ("Pb-206" 82)))
(define k (if (>= (said) 1) 6 (min 3 (+ 1 (floor (seconds))))))
(for-range 0 k
  (lambda (i)
    (let ((it (list-ref items i)) (x (+ 44 (* 46 i))))
      (text x 110 (car it) 'centre 'small 'bold)
      (if (> (cadr it) 0) (text x 130 (string-append "Z " (fmt (cadr it) 0)) 'centre 'tiny))
      (if (< i 5) (arrow (+ x 18) 150 (+ x 30) 150 'ink 1)))))
(text 68 172 "alpha" 'centre 'tiny)
(if (>= (said) 1) (text 114 172 "beta" 'centre 'tiny))
(if (>= (said) 1) (text 274 76 "stable" 'centre 'small 'bold))
```

---

## Stopping the radiation

The three kinds get through matter very differently. Alpha particles
are stopped by a sheet of paper, or the outer layer of your skin.

Beta particles get through paper, but a few millimeters of aluminum
stops them. Gamma rays get through much more, and need thick lead or
concrete to cut them down.

Alpha emitters are most harmful inside the body, if breathed in or
swallowed. Some smoke detectors hold a small source that is safe in its
case. Never open one, and never handle radioactive material.

```figure
(define t (mc-mod (seconds) 3))
(define x (+ 40 (* 90 t)))
(still
  (rect 110 50 3 150 'grey) (text 111 214 "paper" 'centre 'small)
  (rect 170 50 10 150 'grey) (text 175 214 "aluminum" 'centre 'small)
  (rect 240 50 24 150 'ink) (text 252 214 "lead" 'centre 'small))
(text 24 74 "alpha" 'small)
(circle (min x 104) 90 5 'warm)
(if (>= (said) 1)
  (begin
    (text 24 124 "beta" 'small)
    (dot (min x 166) 140)
    (text 24 174 "gamma" 'small)
    (wv-wave (min x 232) (+ (min x 232) 20) 190 4 6 (* 4 t) 10 'ink 1.5)))
(if (>= (said) 2) (text 160 34 "never open a smoke detector" 'centre 'small 'bold))
```

```sources
(source "US Nuclear Regulatory Commission, Backgrounder on Smoke Detectors")
(source "US EPA, Radiation Basics")
```

---

## In short

Unstable nuclei decay by themselves, giving out radiation.

Alpha decay lowers A by 4 and Z by 2. Beta decay raises Z by 1. Gamma
decay changes neither.

In every case, the totals of A and Z balance. Now you practice.

```figure
(text 160 50 "alpha: A - 4, Z - 2" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 160 90 "beta: Z + 1" 'centre 'body)
    (text 160 130 "gamma: no change" 'centre 'body)))
(if (>= (said) 2) (text 160 190 "A and Z always balance" 'centre 'body 'bold))
```
