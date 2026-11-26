# NAND does everything

```lesson
(objective "Build NOT, AND and OR from NAND gates alone, and say why NAND is called universal.")
(minutes 20)
(keywords "universal gate")
```

With enough NAND gates, and nothing else, you can build any logic
circuit at all. A gate with this power is a **universal gate**.

The proof is short. Every truth table has a sum of products, which
uses only NOT, AND and OR. So if NAND gates can make NOT, AND and OR,
they can make anything.

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), sections 1.7 and 2.2-2.3: NAND gates, sum-of-products form, De Morgan's theorem")
```

```check
(choice
  (ask "Why is it enough to show that NAND can make NOT, AND and OR?")
  (right "Every truth table can be written with NOT, AND and OR, as a sum of products")
  (wrong "Because NOT, AND and OR are the most common gates"
    "Being common is not the reason. The reason is that a sum of products, built from these three, exists for every truth table.")
  (wrong "Because NAND contains an AND and a NOT"
    "That gives AND and NOT, but not yet OR. The proof needs all three, because a sum of products uses all three.")
  (hint "What did the last lesson's method use to build any table?"))
```

---

## NOT from NAND

Tie both inputs of a NAND together. Then it computes `(AA)'`, and since
`AA = A`, that is `A'`: a NOT gate.

## AND from NAND

A NAND gives `(AB)'`. A second NAND, used as a NOT, turns it back into
AB. That is 2 NAND gates.

Choose a gate and try the inputs.

```figure
(define k (choice 'k '("NOT" "AND" "OR") "Build"))
(define a (if (toggle 'a "A") 1 0))
(define b (if (toggle 'b "B") 1 0))
(define (nd x y) (- 1 (* x y)))
(text 14 75 "A" 'small 'bold)
(if (> k 0) (text 14 155 "B" 'small 'bold))
(cond
  ((= k 0)
   (fp1-wire 26 70 50 70 a) (dot 50 70) (fp1-wire 50 60 50 80 a)
   (fp1-wire 50 60 80 60 a) (fp1-wire 50 80 80 80 a)
   (fp1-gate 'nand 80 50) (fp1-wire 138 70 270 70 (nd a a)) (fp1-lamp 284 70 (nd a a))
   (text 160 140 "NAND(A, A) = A'" 'centre 'body))
  ((= k 1)
   (fp1-wire 26 70 80 70 a) (fp1-wire 26 150 60 150 b) (fp1-wire 60 150 60 90 b) (fp1-wire 60 90 80 90 b)
   (fp1-gate 'nand 80 60)
   (fp1-wire 138 80 160 80 (nd a b)) (dot 160 80) (fp1-wire 160 70 160 90 (nd a b))
   (fp1-wire 160 70 180 70 (nd a b)) (fp1-wire 160 90 180 90 (nd a b))
   (fp1-gate 'nand 180 60) (fp1-wire 238 80 270 80 (* a b)) (fp1-lamp 284 80 (* a b))
   (text 160 205 "NAND, then NAND as NOT: AB" 'centre 'body))
  (else
   (fp1-wire 26 70 40 70 a) (dot 40 70) (fp1-wire 40 60 40 80 a)
   (fp1-wire 40 60 60 60 a) (fp1-wire 40 80 60 80 a) (fp1-gate 'nand 60 50)
   (fp1-wire 26 150 40 150 b) (dot 40 150) (fp1-wire 40 140 40 160 b)
   (fp1-wire 40 140 60 140 b) (fp1-wire 40 160 60 160 b) (fp1-gate 'nand 60 130)
   (fp1-wire 118 70 150 70 (- 1 a)) (fp1-wire 150 70 150 100 (- 1 a)) (fp1-wire 150 100 180 100 (- 1 a))
   (fp1-wire 118 150 150 150 (- 1 b)) (fp1-wire 150 150 150 120 (- 1 b)) (fp1-wire 150 120 180 120 (- 1 b))
   (fp1-gate 'nand 180 90) (fp1-wire 238 110 270 110 (max a b)) (fp1-lamp 284 110 (max a b))
   (text 160 205 "NAND(A', B') = A + B" 'centre 'body)))
```

```check
(number
  (ask "How many NAND gates make one AND gate this way?")
  (answer 2)
  (wrong-if 1 "One NAND gives `(AB)'`, the opposite of AND. A second NAND, as a NOT, turns it back.")
  (hint "NAND, then turn it over."))
```

---

## OR from NAND

By De Morgan's law, `A + B = (A'B')'`. That is a NAND of A' and B'. So
turn A and B over with two NANDs used as NOTs, then NAND the results:
3 NAND gates in all. Tick A and B to try it.

```figure
(define a (if (toggle 'a "A") 1 0))
(define b (if (toggle 'b "B") 1 0))
(text 14 75 "A" 'small 'bold) (text 14 155 "B" 'small 'bold)
(fp1-wire 26 70 40 70 a) (dot 40 70) (fp1-wire 40 60 40 80 a)
(fp1-wire 40 60 60 60 a) (fp1-wire 40 80 60 80 a) (fp1-gate 'nand 60 50)
(fp1-wire 26 150 40 150 b) (dot 40 150) (fp1-wire 40 140 40 160 b)
(fp1-wire 40 140 60 140 b) (fp1-wire 40 160 60 160 b) (fp1-gate 'nand 60 130)
(fp1-wire 118 70 150 70 (- 1 a)) (fp1-wire 150 70 150 100 (- 1 a)) (fp1-wire 150 100 180 100 (- 1 a))
(fp1-wire 118 150 150 150 (- 1 b)) (fp1-wire 150 150 150 120 (- 1 b)) (fp1-wire 150 120 180 120 (- 1 b))
(fp1-gate 'nand 180 90) (fp1-wire 238 110 270 110 (max a b)) (fp1-lamp 284 110 (max a b))
(text 160 205 "NAND(A', B') = A + B" 'centre 'body)
```

```check
(number
  (ask "In the OR built from NANDs, A = 0 and B = 0. What does the last NAND get as its inputs? Type the first one.")
  (answer 1)
  (wrong-if 0 "The first two NANDs act as NOTs, so 0 becomes 1. The last NAND gets 1 and 1.")
  (hint "A NAND with its inputs tied is a NOT."))
```

```check
(number
  (ask "And what does that last NAND output, for A = 0, B = 0?")
  (answer 0)
  (wrong-if 1 "It gets 1 and 1, and NAND of 1 and 1 is 0. That matches 0 OR 0 = 0.")
  (hint "NAND is 0 only when both inputs are 1."))
```

---

## Why it matters

Chips are built from tiny electronic switches called transistors. In
CMOS, the way most digital chips are made today, a NAND gate takes 4
transistors, while an AND gate
takes 6: it is a NAND and a NOT. So NAND is cheap, and designers often
build from it. NOR is universal too, by the same kind of proof.

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 1.7, CMOS NAND and other gates")
```

```check
(choice
  (ask "Which other two-input gate is universal, as NAND is?")
  (right "NOR")
  (wrong "AND"
    "AND alone cannot make a NOT: AND gates fed only with A give 0 when A is 0, never 1. Without NOT, some tables are out of reach.")
  (wrong "OR"
    "OR alone cannot make a NOT either: OR gates fed only with A give 1 when A is 1, never 0. A universal gate must be able to turn a bit over.")
  (hint "It must be able to make NOT. Which gates have a bubble?"))
```

---

## Practice

```example
(example
  (problem "Build `Y = A'B` from NAND gates, as in this lesson. How many NAND gates does it take?")
  (step "A' takes 1 NAND, with its inputs tied.")
  (step "The AND of A' and B takes 2 NANDs.")
  (answer "3 NAND gates."))
```

```check
(choice
  (ask "A NAND gate has its two inputs tied together and fed with 1. What is its output?")
  (right "0")
  (wrong "1"
    "Tied inputs make it a NOT. NAND of 1 and 1 is 0.")
  (hint "NAND of 1 and 1."))
```

---

```check
(number
  (ask "Built from NANDs as in this lesson, how many NAND gates does an OR gate followed by a NOT (a NOR) take?")
  (answer 4)
  (true "4 = 3 + 1")
  (wrong-if 3 "3 NANDs make the OR. Turning it over needs one more NAND, as a NOT.")
  (wrong-if 1 "One NAND makes a NOT or a NAND, not a NOR. The OR alone takes 3.")
  (hint "OR is 3 NANDs. Add a NOT."))
```

So: NAND gates alone can make NOT, AND and OR, and so any circuit at
all; that is why NAND is a universal gate.
