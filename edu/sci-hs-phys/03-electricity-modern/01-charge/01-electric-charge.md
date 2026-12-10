# Electric charge

```lesson
(objective "Describe positive and negative charge, that like charges repel and unlike attract, and that charge is conserved and comes in whole numbers of elementary charges.")
(standards "HS-PS3-5")
(minutes 20)
(keywords "electric charge" "coulomb (unit)" "elementary charge" "conservation of charge")
```

You can say what electric charge is, how charges push and pull, and why
charge never appears from nothing.

**Electric charge** is a property of matter that makes it push or pull
on other charged matter. It comes in two kinds, **positive** (+) and
**negative** (-). A proton carries positive charge and an electron
negative charge. A neutron carries none.

An atom normally has as many electrons as protons, so its charges
cancel: it is **neutral**. An object becomes charged when it has more electrons than
protons (negative) or fewer (positive).

```sources
(source "OpenStax, Physics (2020), chapter 18, Static Electricity")
```

```check
(choice
  (ask "A plastic comb has more electrons than protons. What is its charge?")
  (right "Negative")
  (wrong "Positive"
    "Electrons carry negative charge. Extra electrons give the comb more negative than positive charge, so it is negative.")
  (wrong "Neutral"
    "Neutral means the numbers of electrons and protons are equal. Here there are more electrons, so the charges do not cancel.")
  (hint "Which kind of charge does an electron carry?"))
```

---

## Like and unlike

Two charges of the same sign **repel**: each pushes the other away. Two
charges of opposite signs **attract**: each pulls the other closer.

Choose a pair and look at the forces. Each charge feels a force of the
same size, in opposite directions (Newton's third law).

```figure
(define k (choice 'pair '("+ and +" "+ and -" "- and -") "Charges"))
(define q1 (if (= k 2) -1 1))
(define q2 (if (= k 0) 1 -1))
(define like (> (* q1 q2) 0))
(el-charge 120 110 q1 16)
(el-charge 200 110 q2 16)
(if like
    (begin (arrow 100 110 50 110 'ink 2.5) (arrow 220 110 270 110 'ink 2.5))
    (begin (arrow 140 80 175 80 'ink 2.5) (arrow 180 140 145 140 'ink 2.5)
           (text 158 70 "force on left" 'tiny 'centre)
           (text 162 158 "force on right" 'tiny 'centre)))
(label 160 196 (if like "like charges: they repel" "unlike charges: they attract") 'body 'bold)
(caption "Arrows: the force on each charge.")
```

```check
(choice
  (ask "A negatively charged balloon is held near a negatively charged rod. What happens?")
  (right "They push each other apart")
  (wrong "They pull toward each other"
    "Opposite charges attract, but these are both negative. Like charges repel.")
  (wrong "Only the balloon feels a force"
    "Forces come in pairs. The rod pushes the balloon, and the balloon pushes the rod just as hard the other way.")
  (hint "Are the two charges the same sign or opposite signs?"))
```

---

## How much charge

Charge is measured in **coulombs** (C), the SI unit. A coulomb is a lot
of charge: a balloon rubbed on your hair carries only a tiny fraction
of one.

The charge of one proton is the **elementary charge**, $e$:

$$ e = 1.60 * 10^-19 C $$

An electron carries $-e$. An object gains or loses whole electrons, so
its charge is always a whole number of elementary charges: $3e$ or
$-200e$, never $2.5e$.

```sources
(source "NIST, CODATA Recommended Values of the Fundamental Physical Constants (2018): elementary charge, 1.602176634 x 10^-19 C, exact")
(source "OpenStax, Physics (2020), chapter 18, Static Electricity")
```

```check
(number
  (ask "A dust grain has lost electrons. Its charge is" (math "+8.0 * 10^-19") "C. How many electrons did it lose?")
  (answer 5) (from "(8.0 * 10^-19) / (1.60 * 10^-19)")
  (wrong-if 0.2 "That divides e by the charge. Divide the charge by e: how many elementary charges fit in it?")
  (hint "Each lost electron leaves a charge of +e behind.")
  (hint "Divide 8.0 by 1.60: the powers of 10 are the same and cancel."))
```

---

## Charge is moved, not made

When you rub a balloon on your hair, electrons move from your hair to
the balloon. The balloon becomes negative. Your hair is left with too
few electrons, so it becomes positive, by exactly the same amount.

This is the **conservation of charge**: in an isolated system, the total
charge never changes. Charge can move from one object to another, but it
is never made or destroyed.

```sources
(source "OpenStax, Physics (2020), chapter 18, Static Electricity")
```

```check
(number
  (ask "A cloth rubs a rod. The cloth starts neutral and ends with a charge of -0.05 microcoulombs. The rod started neutral too. What is the rod's charge now, in microcoulombs?")
  (answer 0.05) (from "0 - (-0.05)")
  (wrong-if -0.05 "The electrons the cloth gained came from the rod. The rod lost them, so its charge has the opposite sign.")
  (wrong-if 0 "Charge moved from the rod to the cloth. The total stays 0, so the rod must hold the opposite of the cloth's charge.")
  (hint "The total charge started at 0 and stays 0.")
  (hint "Cloth + rod = 0. The cloth has -0.05."))
```

---

## Counting electrons

```example
(example
  (problem "A metal sphere has a charge of -3.2 x 10^-18 C. How many extra electrons does it carry?")
  (step "Each extra electron adds a charge of -e, or -1.60 x 10^-19 C.")
  (step "Number of electrons = charge / (-e) = (-3.2 x 10^-18) / (-1.60 x 10^-19).")
  (step "3.2 / 1.60 = 2, and 10^-18 / 10^-19 = 10.")
  (answer "2 x 10 = 20 extra electrons."))
```

```example
(example
  (problem "A sphere has a charge of -4.8 x 10^-18 C. How many extra electrons does it carry?")
  (step "Number of electrons = (-4.8 x 10^-18) / (-1.60 x 10^-19).")
  (step "4.8 / 1.60 = 3, and 10^-18 / 10^-19 = 10.")
  (step (number (ask "How many extra electrons?") (answer 30)
          (from "(4.8 * 10^-18) / (1.60 * 10^-19)")
          (wrong-if 3 "That is 4.8 / 1.60 alone. The powers of 10 do not cancel: 10^-18 is 10 times 10^-19.")))
  (answer "30 extra electrons."))
```

---

## Practice

```check
(choice
  (ask "Which of these could be the charge on a speck of dust?")
  (right "+4.8 x 10^-19 C, which is +3e")
  (wrong "+2.4 x 10^-19 C, which is +1.5e"
    "That is 1 and a half elementary charges. Objects gain or lose whole electrons, so a charge is always a whole number of e.")
  (wrong "+8.0 x 10^-20 C, which is +0.5e"
    "Half an electron cannot be removed. Every charge on an object is a whole number of elementary charges.")
  (hint "Divide each charge by e. Which gives a whole number?"))
```

```check
(choice
  (ask "A glass rod rubbed with silk becomes positive. What happened?")
  (right "Electrons moved from the glass to the silk")
  (wrong "Protons moved from the silk to the glass"
    "In a solid, the protons stay bound inside their atoms. It is electrons that move when things rub.")
  (wrong "The rubbing made new positive charge"
    "Charge is never made. The glass lost electrons, and the silk gained exactly as many.")
  (hint "Which particles are free to move from one object to another?"))
```

```check
(number
  (ask "An object has 1,000 more electrons than protons. What is its charge, in units of e? (Give the sign.)")
  (answer -1000) (from "-1 * 1000")
  (wrong-if 1000 "Electrons are negative. Extra electrons make the charge negative: -1000e.")
  (hint "Each extra electron adds -e."))
```

---

Charge is positive or negative, like charges repel and unlike attract,
it comes in whole elementary charges, and it is only ever moved, never
made.

# Lecture

## A balloon and your hair

Rub a balloon on your hair, then lift it away slowly. Your hair rises
to follow it.

Something new is at work here. It is not gravity: it is far stronger,
and it pulls your hair upward. The balloon and your hair are
electrically charged.

Electric charge is a property of matter that makes it push or pull on
other charged matter.

```figure
(still (arc 160 220 60 0 180 'ink 2))
(define by (- 70 (* 10 (sin (/ (* 2 pi (seconds)) 4)))))
(circle 160 by 28 'grey)
(ring 160 by 28 'ink 1.5)
(for-range 0 9
  (lambda (i)
    (let* ((a (deg->rad (+ 40 (* 12.5 i))))
           (x (+ 160 (* 60 (cos a))))
           (y (- 220 (* 60 (sin a))))
           (dx (- 160 x)) (dy (- by y))
           (l (sqrt (+ (* dx dx) (* dy dy)))))
      (line x y (+ x (* 24 (/ dx l))) (+ y (* 24 (/ dy l))) 'ink 1.5))))
(if (>= (said) 1) (text 300 40 "not gravity" 'right 'small 'bold))
(if (>= (said) 2)
  (begin
    (text 160 (+ by 5) "- - -" 'centre 'small 'bold)
    (text 160 205 "+ + +" 'centre 'small 'bold)
    (text 20 40 "electric charge" 'body 'bold)))
```

---

## Two kinds

Charge comes in two kinds: positive and negative.

A proton carries positive charge. An electron carries negative charge.
A neutron carries none.

An atom normally has as many electrons as protons. Their charges
cancel, and the atom is neutral.

An object becomes charged when it has more electrons than protons,
which makes it negative, or fewer, which makes it positive.

```figure
(still
  (ring 100 120 48 'grey 1)
  (el-charge 94 114 1 6)
  (el-charge 106 126 1 6)
  (el-charge 108 110 1 6)
  (ring 94 127 6 'ink 1.5)
  (ring 112 120 6 'ink 1.5))
(define a (* 0.8 (seconds)))
(for-range 0 3
  (lambda (i)
    (let ((b (+ a (* 2.094 i))))
      (el-charge (+ 100 (* 48 (cos b))) (- 120 (* 48 (sin b))) -1 6))))
(text 160 30 "two kinds: + and -" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 190 90 "proton: +" 'small)
    (text 190 120 "electron: -" 'small)
    (text 190 150 "neutron: none" 'small)))
(if (>= (said) 2) (text 160 196 "3 protons, 3 electrons: neutral" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 224 "more electrons: -    fewer electrons: +" 'centre 'small))
```

---

## Like and unlike

Two charges of the same sign repel. Each pushes the other away.

Two charges of opposite signs attract. Each pulls the other closer.

Either way, the two forces are equal in size and opposite in
direction. That is Newton's third law again.

```figure
(define p (mc-mod (seconds) 3))
(define h (if (= (said) 0) (+ 20 (* 6 p p)) (- 74 (* 6 p p))))
(define L (* 36 (/ 1600 (* 4 h h))))
(if (= (said) 0)
  (begin
    (el-charge (- 160 h) 110 1 14)
    (el-charge (+ 160 h) 110 1 14)
    (if (> L 3) (arrow (- 160 h 16) 110 (- 160 h 16 L) 110 'ink 2.5))
    (if (> L 3) (arrow (+ 160 h 16) 110 (+ 160 h 16 L) 110 'ink 2.5))
    (text 160 196 "like charges repel" 'centre 'body 'bold)))
(if (= (said) 1)
  (begin
    (el-charge (- 160 h) 110 1 14)
    (el-charge (+ 160 h) 110 -1 14)
    (if (> L 3) (arrow (- 160 h) 86 (+ (- 160 h) L) 86 'ink 2.5))
    (if (> L 3) (arrow (+ 160 h) 136 (- (+ 160 h) L) 136 'ink 2.5))
    (text 160 196 "unlike charges attract" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (el-charge 130 70 1 14)
    (el-charge 190 70 1 14)
    (arrow 114 70 80 70 'ink 2.5)
    (arrow 206 70 240 70 'ink 2.5)
    (el-charge 130 150 1 14)
    (el-charge 190 150 -1 14)
    (arrow 130 126 164 126 'ink 2.5)
    (arrow 190 174 156 174 'ink 2.5)
    (text 160 220 "equal in size, opposite in direction" 'centre 'small 'bold)))
(caption "arrows: the force on each charge")
```

---

## How much charge

Charge is measured in coulombs. A coulomb is a lot of charge. A
balloon rubbed on your hair carries only a tiny fraction of one.

The charge of one proton is called the elementary charge, e. It is
$e = 1.60 * 10^-19$ coulombs.

```say
(say "The charge of one proton is called the elementary charge, e. It is one point six oh times ten to the minus nineteen coulombs.")
```

An electron carries exactly the opposite: minus e.

```figure
(text 160 36 "charge: in coulombs, C" 'centre 'body 'bold)
(circle 60 160 30 'grey)
(ring 60 160 30 'ink 1.5)
(text 60 212 "a tiny part of 1 C" 'centre 'tiny)
(if (>= (said) 1)
  (begin
    (math 200 90 "e = 1.60 * 10^-19 C" 18)
    (el-charge 160 140 1 10)
    (text 178 145 "proton: +e" 'small)))
(if (>= (said) 2)
  (begin
    (el-charge 160 184 -1 10)
    (text 178 189 "electron: -e" 'small)))
```

---

## Whole numbers only

An object can only gain or lose whole electrons. Never half of one.

So the charge on any object is a whole number of elementary charges. Three e, or
minus two hundred e. Never two and a half e.

Charge comes in steps, like coins. But the steps are so small that, in
everyday life, charge seems smooth.

```figure
(still (frame 30 60 130 120 'ink 1.5))
(define n (floor (mc-mod (* 2 (seconds)) 13)))
(for-range 0 n
  (lambda (i)
    (el-charge (+ 46 (* 20 (modulo i 6))) (+ 80 (* 20 (floor (/ i 6)))) -1 7)))
(text 240 110 (if (= n 0) "q = 0" (string-append "q = -" (fmt n 0) " e")) 'centre 'big 'bold)
(text 95 196 "extra electrons" 'centre 'small)
(if (>= (said) 1) (text 240 140 "never 2.5 e" 'centre 'body))
(if (>= (said) 2) (text 160 228 "tiny steps: charge seems smooth" 'centre 'small 'bold))
```

---

## Counting electrons, slowly

Here is one slowly. A metal sphere has a charge of minus three point
two times ten to the minus eighteen coulombs. How many extra electrons
does it carry?

Each extra electron adds minus one point six oh times ten to the minus
nineteen coulombs. So divide the charge by that.

Three point two over one point six is two. And ten to the minus
eighteen, over ten to the minus nineteen, is ten.

Two times ten: twenty extra electrons. A common slip is to stop at two.
The powers of ten do not cancel here: one is ten times the other.

```figure
(text 16 34 "q = -3.2 x 10^-18 C" 'body)
(if (>= (said) 1) (text 16 62 "each electron: -1.60 x 10^-19 C" 'small))
(if (>= (said) 2)
  (begin
    (text 16 90 "3.2 / 1.60 = 2" 'small)
    (text 16 108 "10^-18 / 10^-19 = 10" 'small)))
(if (>= (said) 3)
  (begin
    (text 16 140 "2 x 10 = 20 electrons" 'body 'bold)
    (text 16 164 "not 2: the powers of 10 matter" 'small)))
(circle 260 190 30 'grey)
(ring 260 190 30 'ink 1.5)
(text 260 195 "-" 'centre 'big 'bold)
```

---

## Moved, not made

When you rub the balloon on your hair, electrons move from your hair to
the balloon.

The balloon gains electrons, so it becomes negative. Your hair is left
with too few, so it becomes positive, by exactly the same amount.

This is the conservation of charge. In an isolated system, the total
charge never changes. Charge can be moved, but never made or destroyed.

```figure
(still
  (frame 30 80 90 80 'ink 1.5)
  (text 75 70 "hair" 'centre 'small)
  (circle 240 120 40 'grey)
  (ring 240 120 40 'ink 1.5)
  (text 240 70 "balloon" 'centre 'small))
(define k (mc-mod (* 1.5 (seconds)) 9))
(define n (floor k))
(define f (- k n))
(if (< n 8) (el-charge (+ 120 (* 80 f)) 120 -1 6))
(if (>= (said) 1)
  (begin
    (text 75 186 (if (= n 0) "0" (string-append "+" (fmt n 0) " e")) 'centre 'body 'bold)
    (text 240 186 (if (= n 0) "0" (string-append "-" (fmt n 0) " e")) 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 224 "total: always 0" 'centre 'body 'bold))
```

---

## What really moves

A common mistake is to think positive charge flows in. Rub a glass rod
with silk, and the glass becomes positive.

But no protons moved. In a solid, the protons stay bound in the nuclei
of their atoms. Electrons moved, from the glass to the silk.

The glass is positive because it lost electrons. The silk is negative,
by exactly as much.

```figure
(still
  (rect 30 110 120 20 'grey)
  (frame 30 110 120 20 'ink 1.5)
  (text 90 100 "glass" 'centre 'small)
  (poly '(210 100 290 96 296 140 214 146) 'paper)
  (path '(210 100 290 96 296 140 214 146 210 100) 'ink 1.5)
  (text 252 88 "silk" 'centre 'small))
(define k (mc-mod (* 1.5 (seconds)) 7))
(define f (- k (floor k)))
(if (< k 6) (el-charge (+ 150 (* 100 f)) 120 -1 6))
(if (>= (said) 1) (text 160 176 "electrons move; protons stay put" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (text 90 210 "glass: lost e-, so +" 'centre 'small)
    (text 252 210 "silk: gained, so -" 'centre 'small)))
```

---

## In short

Charge is positive or negative. Like charges repel, and unlike charges
attract.

It comes in whole elementary charges, each one point six oh times ten
to the minus nineteen coulombs.

And it is only ever moved, never made. Now practice.

```figure
(el-charge 80 80 1 14)
(el-charge 130 80 1 14)
(el-charge 190 80 1 14)
(el-charge 240 80 -1 14)
(text 105 120 "repel" 'centre 'small)
(text 215 120 "attract" 'centre 'small)
(if (>= (said) 1) (text 160 160 "q = whole number x e" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 196 "moved, never made" 'centre 'body 'bold))
```

```sources
(source "NIST, CODATA Recommended Values of the Fundamental Physical Constants (2018): elementary charge, 1.602176634 x 10^-19 C, exact")
```
