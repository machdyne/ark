# The laws

```lesson
(objective "Use the basic laws (with 0 and 1, idempotent, complement, double complement, commutative, distributive) to rewrite expressions.")
(minutes 25)
(keywords "law (of Boolean algebra)" "equivalent (expressions)")
```

Two expressions are **equivalent** when they give the same output for
every row of the truth table. Equivalent expressions make circuits
that do the same job, so you can swap a big one for a small one.

A **law** of Boolean algebra is a pair of expressions that are always
equivalent. Since a letter is only 0 or 1, you can prove a law with one
letter by trying both values.

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 2.3, Boolean algebra: axioms and theorems")
```

```check
(choice
  (ask "How can you prove that `A + A` equals A for every A?")
  (right "Try A = 0 and A = 1: both sides match each time")
  (wrong "Try A = 1: 1 + 1 = 1"
    "One row is not enough. A law must hold for every value, so you must also try A = 0.")
  (wrong "It cannot be proved; it is a guess"
    "With bits, a proof is easy: there are only 2 values of A, and you can try both.")
  (hint "How many values can A take?"))
```

---

## With 0 and 1

- `A · 1 = A`: AND with 1 passes A through.
- `A · 0 = 0`: AND with 0 is always 0.
- `A + 0 = A`: OR with 0 passes A through.
- `A + 1 = 1`: OR with 1 is always 1.

Choose a law and tick A to test it.

```figure
(define k (choice 'k '("A·1" "A·0" "A+0" "A+1" "A·A'" "A+A'") "Law"))
(define (lhs a) (list-ref (list (* a 1) (* a 0) (max a 0) (max a 1) (* a (- 1 a)) (max a (- 1 a))) k))
(define rhs (list-ref '("A" "0" "A" "1" "0" "1") k))
(define a (if (toggle 'a "A") 1 0))
(define (rv a) (list-ref (list a 0 a 1 0 1) k))
(fp1-table 60 40 (list "A" "left" "right")
  (list (list 0 (lhs 0) (rv 0)) (list 1 (lhs 1) (rv 1))) a)
(text 230 60 (string-append (list-ref '("A · 1" "A · 0" "A + 0" "A + 1" "A · A'" "A + A'") k) " = " rhs) 'centre 'body 'bold)
(text 230 100 (string-append "A = " (fmt a 0) ":") 'centre 'small)
(text 230 120 (string-append "left " (fmt (lhs a) 0) ", right " (fmt (rv a) 0)) 'centre 'small)
(caption "Both columns match in every row: the law holds.")
```

```check
(choice
  (ask "What is `B · 0 + C · 1`, written as simply as you can?")
  (right "C")
  (wrong "B + C"
    "B · 0 is always 0, whatever B is, so B drops out. C · 1 is C. Then 0 + C is C.")
  (wrong "1"
    "C · 1 is C, not 1: AND with 1 passes C through. And 0 + C is C.")
  (hint "Use A · 0 = 0 and A · 1 = A, then A + 0 = A."))
```

---

## A letter with itself

- Idempotent laws: `A · A = A` and `A + A = A`.
- Complement laws: `A · A' = 0` and `A + A' = 1`. A bit and its
  opposite are never both 1, and one of them is always 1.
- Double complement: `(A')' = A`. Turning over twice gives A back.

```check
(choice
  (ask "What is `X + X'`?")
  (right "1")
  (wrong "X"
    "That is `X + X`. With the prime, one of X and X' is always 1, so the OR is always 1.")
  (wrong "0"
    "That is `X · X'`, the AND. The OR of a bit and its opposite is always 1.")
  (hint "Try X = 0 and X = 1."))
```

---

## Order and brackets

- Commutative: `AB = BA` and `A + B = B + A`. The order of inputs to a
  gate does not matter.
- Distributive: `A(B + C) = AB + AC`, as in ordinary algebra.

Boolean algebra has a second distributive law that ordinary algebra
does not: `A + BC = (A + B)(A + C)`. You can check it with the 8 rows
of a truth table.

```check
(choice
  (ask "Which expression is equivalent to `A(B + C)`?")
  (right "`AB + AC`")
  (wrong "`AB + C`"
    "A must AND with both B and C. In `AB + C`, the C is not ANDed with A, so A = 0, C = 1 gives 1 instead of 0.")
  (wrong "`A + BC`"
    "That swaps the AND and the OR. Try A = 1, B = 0, C = 0: `A(B + C)` is 0, but `A + BC` is 1.")
  (hint "Multiply out the bracket, as in ordinary algebra."))
```

---

## Using the laws

```example
(example
  (problem "Write `A · 1 + A'A` as simply as you can.")
  (step "`A · 1 = A`, since AND with 1 passes A through.")
  (step "`A'A = 0`, by the complement law (and the commutative law).")
  (step "So it is `A + 0`, which is A.")
  (answer "A"))
```

```example
(example
  (problem "Write `(B')' + 0` as simply as you can.")
  (step "`(B')' = B`, by the double complement law.")
  (step (choice (ask "So it is B + 0. What is that?")
    (right "B")
    (wrong "0" "OR with 0 passes B through; it does not make it 0. That is AND with 0.")))
  (answer "B"))
```

---

## Practice

```check
(choice
  (ask "What is `Y · Y`?")
  (right "Y")
  (wrong "`Y^2`"
    "There are no powers of bits: 0 AND 0 is 0 and 1 AND 1 is 1. So Y · Y is just Y.")
  (wrong "1"
    "Try Y = 0: 0 · 0 is 0, not 1.")
  (hint "Try Y = 0 and Y = 1."))
```

```check
(choice
  (ask "What is `(A + B) + 1`?")
  (right "1")
  (wrong "`A + B`"
    "OR with 1 is always 1, whatever is on the other side. So the A + B does not matter.")
  (wrong "`A + B + 1` cannot be made shorter"
    "It can: X + 1 = 1 holds for any X, including X = A + B.")
  (hint "Call A + B one letter, X. What is X + 1?"))
```

---

```check
(choice
  (ask "Are `AB'` and `B'A` equivalent?")
  (right "Yes: AND does not care about order")
  (wrong "No: the prime has moved"
    "The prime is still on B in both. Only the order of the two inputs changed, and AND is commutative.")
  (hint "Which law is about order?"))
```

So: equivalent expressions give the same output in every row, and the
laws let you rewrite one into another.
