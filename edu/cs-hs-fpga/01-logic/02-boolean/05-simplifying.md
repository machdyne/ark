# Simplifying

```lesson
(objective "Simplify an expression with the laws and check the result with a truth table.")
(minutes 25)
(keywords "simplify (an expression)" "absorption (law)")
```

To **simplify** an expression is to rewrite it as an equivalent one
with fewer gates. A smaller circuit costs less, uses less power and is
often faster.

A useful law for this is **absorption**:

- `A + AB = A`
- `A(A + B) = A`

In `A + AB`, whenever AB is 1, A is already 1. So the AB part never
changes the answer, and A "absorbs" it.

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 2.3, theorems of Boolean algebra, simplifying equations")
```

```check
(choice
  (ask "Simplify `X + XY`.")
  (right "X")
  (wrong "`X + Y`"
    "Try X = 0, Y = 1: `X + XY` is 0 + 0 = 0, but `X + Y` is 1. The Y can only matter when X is 1, and then the answer is already 1.")
  (wrong "XY"
    "Try X = 1, Y = 0: `X + XY` is 1, but XY is 0.")
  (hint "This is the absorption law."))
```

---

## Combining

Another useful step: `AB + AB' = A`. Take out A with the distributive
law: `A(B + B')`. Then `B + B' = 1`, and `A · 1 = A`.

When two terms differ only in one letter, primed in one and plain in
the other, that letter drops out.

```check
(choice
  (ask "Simplify `A'C + A'C'`.")
  (right "`A'`")
  (wrong "C"
    "The two terms differ in C: plain in one, primed in the other. So C is the letter that drops out, and `A'` stays.")
  (wrong "1"
    "Only the differing letter drops out. A' is in both terms, so it stays.")
  (hint "Take out A': `A'(C + C')`."))
```

---

## A worked example

```example
(example
  (problem "Simplify `Y = AB + AB' + A'B`.")
  (step "Combine the first two terms: `AB + AB' = A`. So `Y = A + A'B`.")
  (step "By the second distributive law, `A + A'B = (A + A')(A + B)`.")
  (step "`A + A' = 1`, so `Y = 1 · (A + B) = A + B`.")
  (answer "`Y = A + B`: one OR gate instead of three ANDs, an OR and two NOTs."))
```

Always check a result with a truth table. Move the slider: the two
columns match in every row.

```figure
(define r (slider 'r 0 3 0 "Row" 1))
(define (row k)
  (let* ((a (fp1-bit k 1)) (b (fp1-bit k 0)) (na (- 1 a)) (nb (- 1 b)))
    (list a b (* a b) (* a nb) (* na b) (max (* a b) (* a nb) (* na b)) (max a b))))
(fp1-table 20 40 '("A" "B" "AB" "AB'" "A'B" "Y" "A+B") (list (row 0) (row 1) (row 2) (row 3)) r)
(caption "Y = AB + AB' + A'B matches A + B")
```

---

## Another

```example
(example
  (problem "Simplify `Y = (A + B)(A + B')`.")
  (step "By the second distributive law backward, `(A + B)(A + B') = A + BB'`.")
  (step "`BB' = 0` by the complement law.")
  (step (choice (ask "So Y = A + 0. What is that?")
    (right "A")
    (wrong "0" "OR with 0 passes A through. It is AND with 0 that gives 0.")))
  (answer "`Y = A`"))
```

```check
(number
  (ask "Check it: find `(A + B)(A + B')` for A = 0, B = 1.")
  (answer 0)
  (wrong-if 1 "A + B is 1, but A + B' is 0 + 0 = 0, and AND with 0 gives 0. That matches A = 0.")
  (hint "Work out each bracket, then AND them."))
```

---

## Practice

```check
(choice
  (ask "Simplify `P(P + Q)`.")
  (right "P")
  (wrong "PQ"
    "Try P = 1, Q = 0: `P(P + Q)` is 1 · 1 = 1, but PQ is 0.")
  (wrong "`P + Q`"
    "Try P = 0, Q = 1: `P(P + Q)` is 0 · 1 = 0, but `P + Q` is 1.")
  (hint "The second absorption law."))
```

```check
(choice
  (ask "Simplify `ABC + ABC'`.")
  (right "AB")
  (wrong "C"
    "C is the letter that is plain in one term and primed in the other, so C drops out. AB stays.")
  (wrong "ABC"
    "Try A = 1, B = 1, C = 0: `ABC + ABC'` is 1, but ABC is 0.")
  (hint "Take out AB."))
```

---

```check
(number
  (ask "`XY + XY'` simplifies to X. Check one row: what does `XY + XY'` give for X = 1, Y = 0?")
  (answer 1)
  (wrong-if 0 "XY is 0, but XY' is 1 · 1 = 1, so the OR gives 1. That matches X = 1.")
  (hint "Y' is 1 here."))
```

So: simplify with the laws, such as absorption and combining terms that
differ in one letter, then check with a truth table.
