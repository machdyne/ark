# Half-life

```lesson
(objective "Use half-life to find how much of a sample is left after a time.")
(standards "HS-PS1-8" "HSF-LE.A.1c")
(minutes 25)
(keywords "half-life")
```

You can work out how much of a radioactive sample is left after any
number of half-lives.

Which nucleus in a sample decays next is random: nobody can predict it.
But a large sample decays in a steady pattern. The time it takes for
half of the nuclei to decay is the **half-life**. After one half-life,
half are left; after another, half of that, a quarter; and so on.

Move the time slider. The figure shows 100 nuclei; filled ones have not
yet decayed.

```figure
(define t (slider 't 0 4 0 "Half-lives" 0.5))
(define left (round (* 100 (expt 0.5 t))))
(el-nuclei 24 36 10 10 13 left)
(graph 190 30 115 130 0 4 0 100)
(graph-axes 1 25)
(plot (lambda (x) (* 100 (expt 0.5 x))) 'ink 1.5)
(plot-point t (* 100 (expt 0.5 t)) 'warm)
(text 248 186 "half-lives" 'centre 'tiny)
(text 160 212 (string-append (fmt left 0) " of 100 not yet decayed") 'centre 'body 'bold)
(caption "Filled: not yet decayed. Small rings: decayed.")
```

```sources
(source "OpenStax, Physics (2020), chapter 22, The Atom")
```

```check
(number
  (ask "A sample starts with 100 unstable nuclei. How many are left after 2 half-lives?")
  (answer 25) (from "100 * (1/2)^2")
  (wrong-if 0 "After one half-life, half are left: 50. In the next, half of those 50 decay, not all of them.")
  (wrong-if 50 "That is after 1 half-life. After the second, half of the 50 are left.")
  (hint "Halve 100, then halve again."))
```

---

## The formula

After a time $t$, with half-life $T_(1/2)$, the number left from a
start of $N_0$ is

$$ N = N_0 (1/2)^(t / T_(1/2)) $$

Each half-life multiplies what is left by the same factor, 1/2: the
sample shrinks by the same percent in each equal time.

```check
(number
  (ask "A sample has 800 unstable nuclei. How many are left after 3 half-lives?")
  (answer 100) (from "800 * (1/2)^3")
  (wrong-if 266.67 "That divides by 3. Each half-life halves the number: 800, 400, 200, 100.")
  (wrong-if 400 "That is after 1 half-life. Halve 3 times in all.")
  (hint "800 x (1/2)^3."))
```

---

## Random, yet predictable

For one nucleus, the half-life is the time in which it has an even
chance of decaying. You cannot say when any one nucleus will decay. In
a large sample, though, very close to half will decay in each
half-life, just as many coin tosses come out very close to half heads.

```check
(choice
  (ask "A single nucleus has a half-life of 1 hour. What can you say about when it will decay?")
  (right "It has an even chance of decaying within the next hour, but nobody can say exactly when")
  (wrong "It will decay exactly 1 hour from now"
    "Decay is random. The half-life only tells you the chance: 1 in 2 that it decays within an hour.")
  (wrong "It will decay halfway, in 30 minutes"
    "A nucleus does not decay in halves. It decays all at once, at a random time.")
  (hint "The half-life describes chances for one nucleus."))
```

---

## Real half-lives

Half-lives range from tiny fractions of a second to billions of years:

| Isotope | Half-life |
|---|---|
| radon-222 | about 3.8 days |
| iodine-131 | about 8.0 days |
| carbon-14 | about 5,700 years |
| uranium-238 | about 4.5 billion years |

```sources
(source "US National Nuclear Data Center, Brookhaven National Laboratory, NuDat: half-lives of Rn-222, I-131, C-14, U-238")
```

```check
(number
  (ask "A hospital has 10 g of iodine-131, with a half-life of 8 days. How much is left after 24 days, in grams?")
  (answer 1.25) (within 0.005) (from "10 * (1/2)^(24 / 8)") (unit "g")
  (wrong-if 3.33 "That divides 10 by 3. 24 days is 3 half-lives, and each one halves the amount: 10, 5, 2.5, 1.25.")
  (wrong-if 5 "That is after one half-life, 8 days. 24 days is 3 half-lives.")
  (hint "How many half-lives are 24 days?"))
```

---

## Carbon dating

Living things take in carbon-14 from the air and food, and keep a
steady share of it. After death no new carbon-14 comes in, and what is
there decays with a half-life of about 5,700 years.

```example
(example
  (problem "A piece of wood from an ancient fire has 1/4 of the carbon-14 share of living wood. About how old is it?")
  (step "1/4 = (1/2)^2: 2 half-lives have passed.")
  (step "2 x 5,700 years = 11,400 years.")
  (answer "About 11,400 years old."))
```

```example
(example
  (problem "A bone has 1/8 of the carbon-14 share of a living animal. About how old is it?")
  (step "1/8 = (1/2)^3: 3 half-lives.")
  (step (number (ask "How many years?") (answer 17100) (from "3 * 5700")
          (wrong-if 45600 "That multiplies by 8. 1/8 is 3 halvings, so 3 half-lives.")))
  (answer "About 17,100 years old."))
```

```sources
(source "OpenStax, Physics (2020), chapter 22, The Atom")
```

---

## Practice

```check
(fraction
  (ask "What fraction of a sample is left after 4 half-lives?")
  (answer 1 16)
  (wrong-if (1 8) "That is after 3 half-lives. After 4: (1/2)^4.")
  (wrong-if (1 4) "That divides by 4. Each half-life halves what is left: (1/2)^4 = 1/16.")
  (hint "(1/2) x (1/2) x (1/2) x (1/2)."))
```

```check
(number
  (ask "A sample's count falls from 1,200 to 300 in 10 hours. What is its half-life, in hours?")
  (answer 5) (from "10 / 2") (unit "hours")
  (wrong-if 2.5 "1,200 to 300 is 1/4, which is 2 halvings, not 4. 10 hours / 2 half-lives.")
  (wrong-if 10 "In 10 hours it fell to a quarter, not a half. That is 2 half-lives.")
  (hint "How many halvings take 1,200 to 300?"))
```

---

In each half-life half of a large sample decays, so after $t$ the
amount left is $N_0 (1/2)^(t / T_(1/2))$, though which nucleus decays
next is random.

# Lecture

## Random, one by one

A radioactive sample holds a huge number of unstable nuclei. Which one
decays next is random: nobody can predict it.

Yet a large sample decays in a steady pattern. Count how many are
left, and the count falls smoothly.

```figure
(define t (seconds))
(define left (round (* 144 (expt 0.5 (/ (mc-mod t 16) 4)))))
(el-nuclei 30 50 12 12 12 left)
(text 240 100 (if (>= (said) 1) (string-append (fmt left 0) " left") "which one next?") 'centre (if (>= (said) 1) 'body 'small) 'bold)
(if (>= (said) 1) (text 240 124 "of 144" 'centre 'small))
(text 160 214 "filled: not yet decayed" 'centre 'small)
```

---

## The half-life

The time it takes for half of the nuclei to decay is called the
half-life.

After one half-life, half are left. After another, half of that: a
quarter. Then an eighth, a sixteenth, and so on.

The curve never drops straight to zero. Each half-life takes away half
of whatever is still there.

```figure
(define th (mc-mod (* 0.5 (seconds)) 4))
(define left (round (* 100 (expt 0.5 th))))
(still
  (graph 180 46 110 120 0 4 0 100)
  (graph-axes 1 25)
  (plot (lambda (x) (* 100 (expt 0.5 x))) 'ink 1.5)
  (text 235 194 "half-lives" 'centre 'tiny))
(graph 180 46 110 120 0 4 0 100)
(el-nuclei 24 46 10 10 12 left)
(plot-point th (* 100 (expt 0.5 th)) 'warm)
(text 160 214 (string-append (fmt left 0) " of 100 not yet decayed") 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (plot-point 1 50 'ink)
    (plot-point 2 25 'ink)
    (plot-point 3 12.5 'ink)
    (text 235 34 "1/2, 1/4, 1/8, 1/16" 'centre 'tiny)))
```

---

## Not all gone

Here is a common slip. Two half-lives, two halves: surely everything
is gone?

No. The second half-life halves what is left, not what you started
with. After two half-lives, a quarter is still there.

```figure
(still
  (line 40 180 280 180 'ink 1.5)
  (rect 55 60 40 120 'warm) (frame 55 60 40 120 'ink 1)
  (text 75 52 "100" 'centre 'small 'bold)
  (text 75 196 "start" 'centre 'tiny)
  (rect 125 120 40 60 'warm) (frame 125 120 40 60 'ink 1)
  (text 145 112 "50" 'centre 'small 'bold)
  (text 145 196 "1 half-life" 'centre 'tiny))
(if (= (said) 0) (text 215 166 "0?" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (rect 195 150 40 30 'warm) (frame 195 150 40 30 'ink 1)
    (text 215 142 "25" 'centre 'small 'bold)
    (text 215 196 "2 half-lives" 'centre 'tiny)
    (text 160 214 "half of what is left" 'centre 'small 'bold)))
```

---

## The formula

As a formula: $N = N_0 (1/2)^(t / T_(1/2))$.

```say
(say "As a formula: N equals N nought, times one half to the power t over T half.")
```

$N_0$ is the number you start with, and $T_(1/2)$ is the half-life. The
power, t over the half-life, counts how many half-lives have passed.

```say
(say "N nought is the number you start with, and T half is the half-life. The power, t over the half-life, counts how many half-lives have passed.")
```

Say 640 nuclei, after 4 half-lives. One half to the 4th is one
sixteenth, and 640 over 16 is 40.

Each half-life multiplies what is left by the same factor, one half.
So the sample shrinks by the same percent in each equal time.

```figure
(still (math 160 56 "N = N_0 (1/2)^(t / T_(1/2))" 20))
(if (>= (said) 1)
  (begin
    (math 60 104 "N_0" 18)
    (text 76 104 "the start" 'small)
    (math 180 104 "T_(1/2)" 18)
    (text 200 104 "the half-life" 'small)))
(if (>= (said) 2) (text 160 144 "640 x (1/2)^4 = 640 / 16 = 40" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 184 "each half-life: times 1/2" 'centre 'small))
```

---

## Like tossing coins

For one nucleus, the half-life is the time in which it has an even
chance of decaying. It might decay in a second, or long after.

It is like tossing coins. You cannot say how one coin will land. But
toss a hundred, and close to half come up heads.

A sample holds vastly more nuclei than that, so its halving is very
steady.

```figure
(define k (floor (seconds)))
(define (fr u) (- u (floor u)))
(define (head i) (< (fr (* (+ i 1 (* 37 k)) 0.6180339887)) 0.5))
(if (= (said) 0)
  (begin
    (circle 93 113 14 'warm)
    (ring 93 113 14 'ink 1.5)
    (text 93 160 "one nucleus" 'centre 'small)
    (text 236 104 "an even chance" 'centre 'small 'bold)
    (text 236 124 "in one half-life" 'centre 'small))
  (let loop ((i 0) (n 0))
    (if (< i 100)
        (let ((x (+ 30 (* 14 (modulo i 10)))) (y (+ 50 (* 14 (quotient i 10)))))
          (if (head i) (circle x y 5 'warm))
          (ring x y 5 'ink 1)
          (loop (+ i 1) (if (head i) (+ n 1) n)))
        (begin
          (text 236 104 (string-append (fmt n 0) " heads") 'centre 'body 'bold)
          (text 236 124 "of 100" 'centre 'small)))))
(if (>= (said) 2) (text 160 214 "far more nuclei: very steady" 'centre 'small 'bold))
```

---

## Real half-lives

Real half-lives range from tiny fractions of a second to billions of
years.

Radon-222: about 3.8 days. Iodine-131: about 8.0 days. Carbon-14:
about 5,700 years.

Uranium-238: about 4.5 billion years. That is about the age of the
Earth, so roughly half of the uranium-238 the Earth began with is still
here.

```figure
(still (text 160 40 "half-lives" 'centre 'body 'bold))
(if (= (said) 0)
  (begin
    (text 160 110 "from tiny fractions of a second" 'centre 'small)
    (text 160 130 "to billions of years" 'centre 'small)))
(if (>= (said) 1)
  (begin
    (text 60 80 "radon-222" 'small)
    (text 260 80 "3.8 days" 'right 'small 'bold)
    (text 60 104 "iodine-131" 'small)
    (text 260 104 "8.0 days" 'right 'small 'bold)
    (text 60 128 "carbon-14" 'small)
    (text 260 128 "5,700 years" 'right 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 60 152 "uranium-238" 'small)
    (text 260 152 "4.5 billion years" 'right 'small 'bold)
    (text 160 196 "about the age of the Earth" 'centre 'small)))
```

---

## Iodine, slowly

Iodine-131 is used in hospitals to treat some thyroid problems. Its
half-life is 8.0 days. A sample holds 16 milligrams. How much is left
after 32 days?

First, count the half-lives: 32 days over 8 days is 4.

Then halve 4 times: 16, 8, 4, 2, 1. One milligram is left.

The slip is to divide 16 by 4, and get 4 milligrams. Each half-life
halves what is left; it does not take away a fixed amount.

```figure
(still (text 24 40 "16 mg of iodine-131, 32 days" 'body))
(if (>= (said) 1) (text 24 72 "32 / 8.0 = 4 half-lives" 'small 'bold))
(if (>= (said) 2)
  (begin
    (line 30 180 290 180 'ink 1.5)
    (for-each
      (lambda (v i)
        (let ((x (+ 40 (* 50 i))))
          (rect x (- 180 (* 5 v)) 24 (* 5 v) 'warm)
          (frame x (- 180 (* 5 v)) 24 (* 5 v) 'ink 1)
          (text (+ x 12) (- 174 (* 5 v)) (fmt v 0) 'centre 'small 'bold)
          (text (+ x 12) 194 (fmt (* 8 i) 0) 'centre 'tiny)))
      '(16 8 4 2 1) '(0 1 2 3 4))
    (text 290 194 "days" 'right 'tiny)))
(if (>= (said) 3) (text 160 214 "not 16 / 4 = 4 mg" 'centre 'small 'bold))
```

---

## Carbon dating

Living things take in carbon-14 from the air and their food, and keep
a steady share of it.

After death, no new carbon-14 comes in. What is there decays, with a
half-life of about 5,700 years.

A bone with one sixteenth of the living share has been through 4
half-lives: 4 times 5,700, about 22,800 years.

```figure
(still
  (graph 70 40 210 130 0 25 0 1)
  (graph-axes 5 0.25)
  (plot (lambda (x) (expt 0.5 (/ x 5.7))) 'ink 1.5)
  (text 175 200 "thousands of years" 'centre 'small))
(graph 70 40 210 130 0 25 0 1)
(if (>= (said) 1) (plot-point 5.7 0.5 'warm "1/2"))
(if (>= (said) 2)
  (begin
    (plot-point 22.8 0.0625 'warm "1/16")
    (text 160 214 "4 half-lives: 22,800 years" 'centre 'small 'bold)))
```

---

## Radon at home

Half-lives matter for safety too. Radon-222 is a radioactive gas. It
forms in the ground, from uranium in rocks and soil, and can seep into
homes.

Breathed in, radon and the nuclei it decays into give out alpha
particles inside the lungs, where they do harm. In the US, radon is
the leading cause of lung cancer among non-smokers, and the second
leading cause overall, after smoking.

So many homes are tested for radon, and fixed if it builds up. And
never handle radioactive material yourself.

```figure
(define t (seconds))
(still
  (path '(80 140 80 90 160 40 240 90 240 140) 'ink 2)
  (line 40 140 280 140 'ink 2)
  (rect 40 141 240 50 'grey)
  (text 160 204 "rocks and soil: uranium" 'centre 'small))
(for-range 0 8
  (lambda (k)
    (dot (+ 100 (* 18 k)) (- 186 (mc-mod (+ (* 20 t) (* 13 k)) 80)) 'ink)))
(if (>= (said) 1) (text 300 36 "alpha, in the lungs" 'right 'small))
(if (>= (said) 2) (text 160 120 "test homes for radon" 'centre 'small 'bold))
```

---

## In short

Which nucleus decays next is random. But in each half-life, half of a
large sample decays.

After a time t, what is left is $N = N_0 (1/2)^(t / T_(1/2))$.

```say
(say "After a time t, what is left is N equals N nought, times one half to the power t over T half.")
```

Count the half-lives, then halve that many times. Now practice.

```figure
(still
  (text 160 50 "random, one by one" 'centre 'small 'bold)
  (text 160 74 "half of a large sample each half-life" 'centre 'small))
(if (>= (said) 1) (math 160 124 "N = N_0 (1/2)^(t / T_(1/2))" 20))
(if (>= (said) 2) (text 160 180 "count half-lives, then halve" 'centre 'body 'bold))
```

```sources
(source "USGS, Age of the Earth (about 4.5 billion years)")
(source "US EPA, Health Risk of Radon")
```
