# De Morgan's laws

```lesson
(objective "Use De Morgan's laws to rewrite a NOT of an AND or of an OR.")
(minutes 20)
(keywords "De Morgan's laws")
```

A prime over a whole bracket can be moved onto each letter inside, if
you also swap AND and OR. These two rules are **De Morgan's laws**,
named after the mathematician Augustus De Morgan:

- `(AB)' = A' + B'`
- `(A + B)' = A'B'`

In words: "not both" is the same as "at least one is not", and
"neither" is the same as "both are not".

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 2.3, De Morgan's theorem")
```

```check
(choice
  (ask "Which is equivalent to `(AB)'`?")
  (right "`A' + B'`")
  (wrong "`A'B'`"
    "That keeps the AND. When the prime moves inside, AND must become OR. Try A = 1, B = 0: `(AB)'` is 1, but `A'B'` is 0.")
  (wrong "`AB`"
    "The prime cannot just vanish. It moves onto each letter, and the AND turns into OR.")
  (hint "Move the prime onto each letter and swap the operation."))
```

---

## Check it with a table

Choose a law and set A and B. The two sides agree in every row.

```figure
(define k (choice 'k '("(AB)' = A'+B'" "(A+B)' = A'B'") "Law"))
(define a (if (toggle 'a "A") 1 0))
(define b (if (toggle 'b "B") 1 0))
(define (lhs a b) (if (= k 0) (- 1 (* a b)) (- 1 (max a b))))
(define (rhs a b) (if (= k 0) (max (- 1 a) (- 1 b)) (* (- 1 a) (- 1 b))))
(define (row a b) (list a b (- 1 a) (- 1 b) (lhs a b) (rhs a b)))
(fp1-table 30 40 (if (= k 0) '("A" "B" "A'" "B'" "(AB)'" "A'+B'") '("A" "B" "A'" "B'" "(A+B)'" "A'B'"))
  (list (row 0 0) (row 0 1) (row 1 0) (row 1 1)) (+ (* 2 a) b))
(text 160 160 (string-append "left " (fmt (lhs a b) 0) ", right " (fmt (rhs a b) 0)) 'centre 'body)
(caption "De Morgan's laws hold in every row.")
```

```check
(number
  (ask "Find `A'B'` for A = 0, B = 1. By De Morgan's law, `(A + B)'` must give the same.")
  (answer 0)
  (wrong-if 1 "A' is 1, but B' is 0, so the AND is 0. And `(A + B)'` is `(0 + 1)'`, also 0.")
  (hint "A' = 1 and B' = 0. AND them."))
```

---

## In gates

De Morgan's laws say a NAND gate is the same as an OR gate with a NOT
on each input. Drawings show that as the OR shape with a bubble on each
input. Likewise, a NOR gate is an AND gate with a bubble on each input.

```figure
(define a (if (toggle 'a "A") 1 0))
(define b (if (toggle 'b "B") 1 0))
(define o (- 1 (* a b)))
(text 14 55 "A" 'small 'bold) (text 14 75 "B" 'small 'bold)
(fp1-wire 26 50 60 50 a) (fp1-wire 26 70 60 70 b)
(fp1-gate 'nand 60 40)
(fp1-wire 118 60 140 60 o) (fp1-lamp 150 60 o)
(text 90 105 "NAND" 'centre 'small)
(text 14 155 "A" 'small 'bold) (text 14 175 "B" 'small 'bold)
(fp1-wire 26 150 58 150 a) (fp1-wire 26 170 58 170 b)
(ring 62 150 4 'ink 1.5) (ring 62 170 4 'ink 1.5)
(fp1-gate 'or 60 140)
(fp1-wire 110 160 140 160 o) (fp1-lamp 150 160 o)
(text 90 205 "OR with NOT inputs" 'centre 'small)
(text 250 100 "same" 'centre 'body 'bold)
(text 250 120 "output" 'centre 'body 'bold)
(text 250 150 (string-append "both give " (fmt o 0)) 'centre 'small)
```

```check
(choice
  (ask "An AND gate with a bubble on each input. Which gate does the same job?")
  (right "NOR")
  (wrong "NAND"
    "The bubbles turn the inputs over, giving `A'B'`. By De Morgan's law that is `(A + B)'`: a NOR.")
  (wrong "OR"
    "Try A = 0, B = 0: the bubbles make both inputs 1, so the AND gives 1. An OR gate would give 0.")
  (hint "The gate computes `A'B'`. Use the second law."))
```

---

## A worked example

```example
(example
  (problem "Rewrite `(A + B')'` without a prime over a bracket.")
  (step "By the second law, `(X + Y)' = X'Y'`, with X = A and Y = B'.")
  (step "That gives `A'(B')'`.")
  (step "By the double complement law, `(B')' = B`.")
  (answer "`A'B`"))
```

```example
(example
  (problem "Rewrite `(A'B)'` without a prime over a bracket.")
  (step "By the first law, `(XY)' = X' + Y'`, with X = A' and Y = B.")
  (step "That gives `(A')' + B'`.")
  (step (choice (ask "What is `(A')' + B'`?")
    (right "`A + B'`")
    (wrong "`A' + B'`" "Two primes on A cancel: `(A')' = A`.")))
  (answer "`A + B'`"))
```

---

## Practice

```check
(choice
  (ask "Which is equivalent to `(A + B)'`?")
  (right "`A'B'`")
  (wrong "`A' + B'`"
    "That keeps the OR. Moving the prime inside swaps OR for AND. Try A = 1, B = 0: `(A + B)'` is 0, but `A' + B'` is 1.")
  (wrong "`A + B`"
    "The prime turns the result over, so it cannot simply vanish.")
  (hint "Prime on each letter, and swap + for ·."))
```

```check
(choice
  (ask "D is 1 when a door is shut, W when a window is shut. A lamp is lit when it is not true that both are shut: `(DW)'`. Which says the same?")
  (right "`D' + W'`: the door is open or the window is open")
  (wrong "`D'W'`: the door and the window are both open"
    "One open is enough to make \"both shut\" false. `D'W'` needs both open, which misses the case of only one open.")
  (hint "Use the first law on `(DW)'`."))
```

So: to move a prime into a bracket, put it on each part and swap AND
with OR.
