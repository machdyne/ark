# The nucleus

```lesson
(objective "Describe the nucleus by its atomic number and mass number, tell isotopes apart, and explain what holds it together.")
(standards "HS-PS1-8")
(minutes 25)
(keywords "nucleus (of an atom)" "atomic number" "mass number" "isotope" "strong nuclear force")
```

You can describe what is at the center of an atom, name its parts by
two numbers, and explain what holds them together.

An atom's protons and neutrons are packed into a tiny, dense center:
its **nucleus**. The electrons move around it, far away. A nucleus is
tens of thousands of times smaller across than its atom, yet it holds
almost all of the atom's mass.

Ernest Rutherford found the nucleus in 1911: when fast, positively
charged particles were fired at thin gold foil, a few bounced straight back, as if they had
hit something small, massive and positive.

```sources
(source "E. Rutherford, The Scattering of alpha and beta Particles by Matter and the Structure of the Atom, Philosophical Magazine 21 (1911)")
(source "OpenStax, Physics (2020), chapter 22, The Atom")
```

```check
(choice
  (ask "Where is almost all of an atom's mass?")
  (right "In its tiny nucleus")
  (wrong "Spread evenly through the atom"
    "Rutherford's experiment showed the opposite: the mass is packed into a tiny nucleus, and most of the atom is nearly empty space.")
  (wrong "In its electrons"
    "Electrons are very light: a proton has about 1,800 times an electron's mass. The protons and neutrons in the nucleus hold almost all the mass.")
  (hint "Protons and neutrons are much heavier than electrons."))
```

---

## Two numbers

A nucleus is described by two numbers:

- its **atomic number**, $Z$: the number of protons. It decides the
  element: every carbon nucleus has 6 protons;
- its **mass number**, $A$: the number of protons plus neutrons.

So the number of neutrons is $A - Z$. A nucleus is named by its element
and mass number: carbon-12 has 6 protons and 6 neutrons.

Choose a nucleus. Shaded discs are protons; open rings are neutrons.

```figure
(define k (choice 'n '("H-2" "He-4" "Li-7" "C-12" "C-14") "Nucleus"))
(define z (list-ref '(1 2 3 6 6) k))
(define a (list-ref '(2 4 7 12 14) k))
(for-range 0 a
  (lambda (i)
    (let* ((r (* 13 (sqrt i))) (t (* i 2.4))
           (x (+ 160 (* r (cos t)))) (y (- 100 (* r (sin t)))))
      (if (< (modulo (* i 5) a) z)
          (begin (circle x y 11 'warm) (ring x y 11 'ink 1))
          (begin (circle x y 11 'paper) (ring x y 11 'ink 1.5))))))
(text 160 180 (string-append "Z = " (fmt z 0) ", A = " (fmt a 0)) 'centre 'body 'bold)
(text 160 202 (string-append (fmt z 0) " proton" (if (= z 1) "" "s") ", "
                             (fmt (- a z) 0) " neutron" (if (= (- a z) 1) "" "s")) 'centre 'small)
(caption "Not to scale with the atom: the electrons are far outside.")
```

```check
(number
  (ask "How many neutrons are in a nucleus of carbon-14? (Carbon has Z = 6.)")
  (answer 8) (from "14 - 6")
  (wrong-if 14 "14 is the mass number: protons plus neutrons. Take away the 6 protons.")
  (wrong-if 20 "That adds. The mass number already counts the protons: neutrons = 14 - 6.")
  (hint "Neutrons = A - Z."))
```

---

## Isotopes

Nuclei of the same element always have the same number of protons, but
can have different numbers of neutrons. Nuclei with the same atomic
number but different mass numbers are **isotopes** of the element.
Carbon-12 and carbon-14 are isotopes of carbon; uranium-235 and
uranium-238 are isotopes of uranium.

Isotopes of an element behave the same in chemical reactions, since
chemistry depends on the electrons, and the number of electrons follows
the number of protons.

```check
(choice
  (ask "Which pair are isotopes of the same element?")
  (right "A nucleus with 8 protons and 8 neutrons, and one with 8 protons and 10 neutrons")
  (wrong "A nucleus with 6 protons and 8 neutrons, and one with 7 protons and 7 neutrons"
    "They have the same mass number, 14, but different numbers of protons, so they are different elements.")
  (wrong "A nucleus with 6 protons and 6 neutrons, and one with 7 protons and 6 neutrons"
    "Different numbers of protons make different elements. Isotopes have the same protons and different neutrons.")
  (hint "Isotopes share the atomic number."))
```

---

## What holds it together?

Protons are all positive, and in a nucleus they are extremely close.
The electric force pushing two of them apart is huge. Something
stronger must hold the nucleus together: the **strong nuclear force**.
It pulls protons and neutrons to each other, far more strongly than
the electric force pushes, but only over very short distances, about
the width of a few protons.

Neutrons add to the strong force's pull without adding any electric
push, which helps hold larger nuclei together.

```sources
(source "OpenStax, Physics (2020), chapter 22, The Atom")
```

```check
(number
  (ask "Two protons in a nucleus are about" (math "1.0 * 10^-15") "m apart. Using Coulomb's law, how big is the electric force pushing them apart, in newtons? Give the nearest whole number.")
  (answer 230) (within 0.5) (from "8.99 * 10^9 * (1.60 * 10^-19)^2 / (1.0 * 10^-15)^2") (unit "N")
  (wrong-if 0.00000000000023 "That divides by r, not r^2. With r^2 = 10^-30, the force is about 230 N.")
  (hint "F = k e^2 / r^2.")
  (hint "8.99 x 10^9 x 2.56 x 10^-38 / 10^-30."))
```

That is about the weight of a 23 kg mass, acting on a particle of only
$1.67 * 10^-27$ kg: the strong nuclear force must be stronger still.

---

## Practice

```check
(number
  (ask "Uranium has Z = 92. How many neutrons are in a nucleus of uranium-238?")
  (answer 146) (from "238 - 92")
  (wrong-if 330 "That adds. The mass number counts protons and neutrons together: 238 - 92.")
  (hint "Neutrons = A - Z."))
```

```check
(choice
  (ask "Why would a nucleus of only protons, with no neutrons, fly apart (apart from hydrogen-1, which has just one)?")
  (right "The protons' electric repulsion would win: neutrons add strong-force pull with no push")
  (wrong "Protons attract each other electrically"
    "Protons are all positive, so they repel. The strong nuclear force is what pulls them together.")
  (wrong "The strong force acts only on neutrons"
    "The strong force pulls on protons and neutrons alike. Neutrons help because they add pull without any electric push.")
  (hint "Which force pushes, and which particles add pull without push?"))
```

```check
(choice
  (ask "What decides which element a nucleus belongs to?")
  (right "Its number of protons")
  (wrong "Its number of neutrons"
    "Changing the neutrons gives another isotope of the same element. The protons decide the element.")
  (wrong "Its mass number"
    "Nuclei of different elements can have the same mass number. The element is set by the number of protons, Z.")
  (hint "Isotopes of one element differ in neutrons only."))
```

---

A nucleus holds an atom's protons and neutrons: $Z$ protons set the
element, $A$ counts protons and neutrons, isotopes differ in neutrons,
and the strong nuclear force holds it together.

# Lecture

## A tiny center

At the center of every atom is a tiny, dense core: the nucleus. The
electrons move around it, far away.

The nucleus is tens of thousands of times smaller across than its atom.
Yet it holds almost all of the atom's mass.

Picture an atom as big as a sports stadium. Its nucleus would be about
the size of a small bead at the center. The rest is nearly empty space.

```figure
(define t (seconds))
(if (< (said) 2)
  (begin
    (ring 160 110 50 'grey 1)
    (ring 160 110 90 'grey 1)
    (dot (+ 160 (* 50 (cos (* 1.3 t)))) (- 110 (* 50 (sin (* 1.3 t)))) 'ink)
    (dot (+ 160 (* 90 (cos (+ 2 (* -0.8 t))))) (- 110 (* 90 (sin (+ 2 (* -0.8 t))))) 'ink)
    (circle 160 110 6 'warm)
    (ring 160 110 6 'ink 1)
    (text 160 226 "not to scale: the nucleus is far smaller" 'centre 'tiny)
    (if (>= (said) 1)
      (begin
        (arrow 240 40 168 104 'ink 1)
        (text 300 34 "almost all the mass" 'right 'small 'bold))))
  (begin
    (path (let loop ((i 24) (pts '()))
            (if (< i 0) pts
                (let ((a (* 2 pi (/ i 24))))
                  (loop (- i 1) (cons (+ 160 (* 130 (cos a))) (cons (+ 120 (* 80 (sin a))) pts))))))
          'ink 1.5)
    (path (let loop ((i 24) (pts '()))
            (if (< i 0) pts
                (let ((a (* 2 pi (/ i 24))))
                  (loop (- i 1) (cons (+ 160 (* 80 (cos a))) (cons (+ 120 (* 40 (sin a))) pts))))))
          'grey 1)
    (circle 160 120 1.5 'ink)
    (arrow 220 30 163 117 'ink 1)
    (text 300 24 "the nucleus: a bead" 'right 'small 'bold)
    (text 160 226 "an atom as big as a stadium" 'centre 'small)))
```

---

## Rutherford's surprise

How do we know? In 1911, Ernest Rutherford explained an experiment from
his lab. Fast, positively charged particles were fired at a very thin
sheet of gold foil.

Almost all of them went straight through, or were bent only a little.
So the atoms of the foil were mostly empty space.

But a few bounced almost straight back. They must have hit something
small, massive and positive: the nucleus.

```figure
(define t (seconds))
(still
  (frame 10 50 26 130 'ink 1.5)
  (text 23 200 "source" 'centre 'tiny)
  (rect 158 40 4 150 'grey)
  (text 160 210 "gold foil" 'centre 'small))
(for-range 0 8
  (lambda (i)
    (let* ((tau (mc-mod (+ t (* i 0.37)) 3))
           (x (+ 40 (* 85 tau)))
           (y (+ 60 (* 15 i)))
           (back (and (>= (said) 2) (= i 3)))
           (bend (and (>= (said) 1) (= i 6))))
      (if (and back (> x 160))
          (circle (- 160 (- x 160)) (- y (* 0.15 (- x 160))) 4.5 'warm)
          (circle x (if (and bend (> x 160)) (+ y (* 0.2 (- x 160))) y) 3 'ink)))))
(if (>= (said) 1) (text 240 30 "most pass through" 'centre 'small))
(if (>= (said) 2) (text 80 30 "a few bounce back" 'centre 'small 'bold))
```

---

## Protons and neutrons

The nucleus is made of two kinds of particles. Protons have a positive
charge. Neutrons have no charge at all.

They have about the same mass, and each is about 1,800 times as heavy as
an electron. That is why the nucleus holds nearly all the mass.

Electrons are negative. In a whole atom there are as many electrons as
protons, so the charges balance.

```figure
(still
  (circle 90 80 18 'warm) (ring 90 80 18 'ink 1.5)
  (circle 90 80 8 'paper)
  (text 90 85 "+" 'centre 'small 'bold)
  (circle 220 80 18 'paper) (ring 220 80 18 'ink 1.5)
  (text 90 120 "proton: +" 'centre 'small)
  (text 220 120 "neutron: no charge" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 40 148 "a proton or a neutron" 'tiny)
    (rect 40 152 240 10 'grey)
    (text 40 182 "an electron: about 1/1,800 of that" 'tiny)
    (rect 40 186 1 10 'ink)))
(if (>= (said) 2) (text 160 226 "as many electrons as protons" 'centre 'small 'bold))
```

---

## Two numbers

A nucleus is described by two numbers. The atomic number, Z, is the
number of protons. It decides the element. Every carbon nucleus has 6
protons, and any nucleus with 6 protons is carbon.

The mass number, A, is the number of protons plus neutrons.

So the number of neutrons is A minus Z. Carbon-12 has a mass number of
12: 6 protons and 6 neutrons.

```figure
(define k (min 12 (+ 1 (floor (* 3 (seconds))))))
(for-range 0 k
  (lambda (i)
    (let* ((r (* 13 (sqrt i))) (t (* i 2.4))
           (x (+ 100 (* r (cos t)))) (y (- 110 (* r (sin t)))))
      (if (< (modulo (* i 5) 12) 6)
          (begin (circle x y 11 'warm) (ring x y 11 'ink 1))
          (begin (circle x y 11 'paper) (ring x y 11 'ink 1.5))))))
(text 100 30 "carbon-12" 'centre 'body 'bold)
(text 180 80 "Z = 6: carbon" 'small 'bold)
(if (>= (said) 1) (text 180 110 "A = 12" 'small 'bold))
(if (>= (said) 2) (text 180 140 "n = A - Z = 6" 'small))
(text 160 220 "shaded: protons    open: neutrons" 'centre 'tiny)
```

---

## An example, slowly

Carbon-14 has a mass number of 14. How many neutrons does it have?

Carbon always has 6 protons: Z is 6.

Neutrons are A minus Z. 14 minus 6 is 8.

Two slips are common. 14 is not the number of neutrons: it counts
protons and neutrons together. And do not add 14 and 6. The mass number
already includes the protons.

Uranium-238 works the same way. Uranium has 92 protons, so it has 238
minus 92: 146 neutrons.

```figure
(for-range 0 14
  (lambda (i)
    (let* ((r (* 9 (sqrt i))) (t (* i 2.4))
           (x (+ 60 (* r (cos t)))) (y (- 90 (* r (sin t)))))
      (if (< (modulo (* i 5) 14) 6)
          (begin (circle x y 7.6 'warm) (ring x y 7.6 'ink 1))
          (begin (circle x y 7.6 'paper) (ring x y 7.6 'ink 1.5))))))
(text 120 40 "carbon-14: A = 14" 'body)
(if (>= (said) 1) (text 120 70 "Z = 6" 'body))
(if (>= (said) 2) (text 120 100 "n = 14 - 6 = 8" 'body 'bold))
(if (>= (said) 3) (text 120 150 "not 14, not 14 + 6" 'small))
(if (>= (said) 4) (text 20 200 "uranium-238: 238 - 92 = 146" 'small 'bold))
```

---

## Isotopes

Carbon-12 and carbon-14 have the same number of protons, but different
numbers of neutrons. Nuclei like these are isotopes of the same element.

Uranium-235 and uranium-238 are isotopes of uranium. Both have 92
protons; they differ by 3 neutrons.

Isotopes behave the same in chemical reactions. Chemistry depends on the
electrons, and the number of electrons follows the number of protons.

But the nuclei differ. Carbon-14 slowly changes into nitrogen, at a
known rate. Scientists use that to find the age of ancient wood and
bone.

```figure
(define (nuc cx cy z a s)
  (for-range 0 a
    (lambda (i)
      (let* ((r (* s (sqrt i))) (t (* i 2.4))
             (x (+ cx (* r (cos t)))) (y (- cy (* r (sin t)))))
        (if (< (modulo (* i 5) a) z)
            (begin (circle x y (* 0.85 s) 'warm) (ring x y (* 0.85 s) 'ink 1))
            (begin (circle x y (* 0.85 s) 'paper) (ring x y (* 0.85 s) 'ink 1.5)))))))
(still
  (nuc 80 80 6 12 9)
  (nuc 230 80 6 14 9)
  (text 80 140 "carbon-12" 'centre 'small 'bold)
  (text 230 140 "carbon-14" 'centre 'small 'bold)
  (text 80 158 "6 p, 6 n" 'centre 'small)
  (text 230 158 "6 p, 8 n" 'centre 'small))
(if (>= (said) 1) (text 160 190 "U-235, U-238: 92 p each" 'centre 'small))
(if (>= (said) 2) (text 160 210 "the same chemistry" 'centre 'small))
(if (>= (said) 3) (text 160 230 "carbon-14: dating old wood and bone" 'centre 'small 'bold))
```

---

## A puzzle

Here is a puzzle. Protons are all positive, and like charges repel. In a
nucleus, the protons are extremely close together.

By Coulomb's law, the push grows fast as the distance shrinks. Two
protons about 10 to the minus 15 meters apart push on each other with
about 230 newtons.

That is about the weight of a 23 kilogram mass, pushing on one tiny
particle.

So why does the nucleus not fly apart?

```figure
(define (pr x y)
  (circle x y 18 'warm) (ring x y 18 'ink 1.5)
  (circle x y 8 'paper)
  (text x (+ y 5) "+" 'centre 'small 'bold))
(still (pr 130 100) (pr 190 100))
(define g (if (>= (said) 1) 1 (min 1 (/ (seconds) 2))))
(arrow 110 100 (- 110 (* 50 g)) 100 'ink 2.5)
(arrow 210 100 (+ 210 (* 50 g)) 100 'ink 2.5)
(text 160 50 "like charges repel" 'centre 'small)
(if (>= (said) 1)
  (begin
    (line 130 134 190 134 'ink 1)
    (line 130 128 130 140 'ink 1) (line 190 128 190 140 'ink 1)
    (math 160 156 "1.0 * 10^-15 m" 16)
    (text 40 90 "230 N" 'centre 'small 'bold)
    (text 280 90 "230 N" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 196 "the weight of 23 kg" 'centre 'small))
(if (>= (said) 3) (text 160 228 "why does it not fly apart?" 'centre 'body 'bold))
```

---

## The strong nuclear force

Something stronger must hold the nucleus together. It is called the
strong nuclear force.

It pulls protons and neutrons toward each other, protons and neutrons
alike. Up close, it is far stronger than the electric push.

But it reaches only over very short distances, about the width of a few
protons. Farther than that, it fades to almost nothing.

The electric push reaches much farther. That is why you never feel the
strong force directly in everyday life, though it holds every nucleus
together.

```figure
(graph 50 30 240 150 0 5 -10 10)
(still
  (line (gx 0) (gy 0) (gx 5) (gy 0) 'ink 1)
  (line (gx 0) (gy -10) (gx 0) (gy 10) 'ink 1)
  (text 290 (+ (gy 0) 14) "distance" 'right 'small)
  (text 56 42 "push" 'small)
  (text 56 176 "pull" 'small))
(plot (lambda (x) (if (< x 0.8) 99 (* -12 (exp (* -2.5 (- x 0.8)))))) 'ink 2)
(text (gx 1.4) (gy -7) "strong: pull" 'small 'bold)
(if (>= (said) 1)
  (begin
    (plot (lambda (x) (if (< x 0.5) 99 (/ 3 (* x x)))) 'cool 1.5)
    (text (gx 1.4) (gy 4) "electric: push" 'small)))
(if (>= (said) 2)
  (begin
    (line (gx 0.5) 200 (gx 2.5) 200 'ink 1)
    (line (gx 0.5) 195 (gx 0.5) 205 'ink 1)
    (line (gx 2.5) 195 (gx 2.5) 205 'ink 1)
    (text (gx 1.5) 218 "a few proton widths" 'centre 'small)))
(if (>= (said) 3) (text (gx 4) (gy 2) "reaches far" 'centre 'tiny))
```

---

## What neutrons are for

Now you can see what neutrons are for. A neutron feels the strong pull,
but it has no charge, so it adds no electric push.

Each neutron adds glue without adding repulsion. Bigger nuclei need more
of them. Carbon-12 has as many neutrons as protons, but uranium-238 has
146 neutrons for 92 protons.

Apart from hydrogen-1, which is a single proton, no nucleus is made of
protons alone.

```figure
(define (pr x y) (circle x y 10 'warm) (ring x y 10 'ink 1))
(define f (/ (mc-mod (seconds) 3) 3))
(define r (+ 12 (* 50 f)))
(for-range 0 4
  (lambda (k)
    (let ((a (deg->rad (+ 45 (* 90 k)))))
      (pr (+ 80 (* r (cos a))) (- 100 (* r (sin a)))))))
(pr 224 94) (pr 236 106)
(circle 236 94 10 'paper) (ring 236 94 10 'ink 1.5)
(circle 224 106 10 'paper) (ring 224 106 10 'ink 1.5)
(text 80 176 "protons only: flies apart" 'centre 'tiny)
(text 230 176 "with neutrons: held" 'centre 'tiny)
(if (>= (said) 1) (text 160 208 "U-238: 146 n for 92 p" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 230 "only hydrogen-1 has no neutron" 'centre 'small))
```

---

## In short

The nucleus is the atom's tiny, dense center, made of protons and
neutrons.

Z, the number of protons, decides the element. A counts protons and
neutrons together. Isotopes differ only in their neutrons.

The strong nuclear force, very strong but very short in reach, holds it
together. Next, the practice.

```figure
(for-range 0 12
  (lambda (i)
    (let* ((r (* 10 (sqrt i))) (t (* i 2.4))
           (x (+ 160 (* r (cos t)))) (y (- 70 (* r (sin t)))))
      (if (< (modulo (* i 5) 12) 6)
          (begin (circle x y 8.5 'warm) (ring x y 8.5 'ink 1))
          (begin (circle x y 8.5 'paper) (ring x y 8.5 'ink 1.5))))))
(if (>= (said) 1)
  (begin
    (text 160 140 "Z: protons, the element" 'centre 'small)
    (text 160 160 "A: protons + neutrons" 'centre 'small)
    (text 160 180 "isotopes: other neutrons" 'centre 'small)))
(if (>= (said) 2) (text 160 216 "the strong force holds it" 'centre 'body 'bold))
```

```sources
(source "E. Rutherford, The Scattering of alpha and beta Particles by Matter and the Structure of the Atom, Philosophical Magazine 21 (1911)")
(source "The Nobel Prize in Chemistry 1960: Willard F. Libby, for his method to use carbon-14 for age determination")
```
