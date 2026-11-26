# Evaluating expressions

```lesson
(objective "Evaluate a Boolean expression for given inputs, NOT first, then AND, then OR, and make its truth table.")
(minutes 20)
(keywords "precedence (of operators)")
```

To find an expression's value, put in the bits and work it out in a
fixed order, as in ordinary algebra.

That order is called **precedence**: which operation is done first.
In Boolean algebra:

1. brackets first;
2. then NOT (the prime);
3. then AND (the dot);
4. then OR (the plus).

So `A + BC` means `A + (BC)`: the AND is done before the OR, as
multiplying comes before adding in ordinary algebra.

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 2.2, the order of operations")
```

```check
(number
  (ask "Find `AB + C` for A = 1, B = 0, C = 1.")
  (answer 1)
  (wrong-if 0 "AB is 0, but that is not the end. OR it with C, which is 1: 0 + 1 is 1. (If you ANDed all three, the + is OR, not AND.)")
  (hint "AND first: AB = 1 · 0. Then OR with C."))
```

---

## A prime on a bracket

A prime after a bracket turns over everything inside, after it is
worked out. In `(A + B)'`, first find `A + B`, then turn it over.

A prime on a single letter turns over only that letter. `A'B` is
`(A')B`, not `(AB)'`.

```check
(number
  (ask "Find `(A + B)'C` for A = 0, B = 0, C = 1.")
  (answer 1)
  (wrong-if 0 "A + B is 0 + 0 = 0, and the prime turns it into 1. Then 1 AND C is 1 AND 1, which is 1.")
  (hint "Brackets first: A + B. Then the prime. Then AND with C."))
```

---

## A truth table from an expression

To make the table of `Y = A + B'C`, add a column for each part: `B'`,
then `B'C`, then Y. Move the slider through the rows.

```figure
(define r (slider 'r 0 7 1 "Row" 1))
(define (row k)
  (let* ((a (fp1-bit k 2)) (b (fp1-bit k 1)) (c (fp1-bit k 0)) (nb (- 1 b)) (p (* nb c)))
    (list a b c nb p (max a p))))
(fp1-table 60 30 '("A" "B" "C" "B'" "B'C" "Y")
  (list (row 0) (row 1) (row 2) (row 3) (row 4) (row 5) (row 6) (row 7)) r)
(define rr (row r))
(text 160 200 (string-append "Y = " (fmt (list-ref rr 0) 0) " + " (fmt (list-ref rr 4) 0)
  " = " (fmt (list-ref rr 5) 0)) 'centre 'body)
(caption "Y = A + B'C")
```

```check
(text
  (ask "Write the 8 outputs of `Y = A + B'C` in counting order, as 8 bits.")
  (accept "01001111") (accept "0100 1111")
  (wrong-if "01000100" "That is just the B'C column. Y also ORs in A, so every row with A = 1 gives 1.")
  (wrong-if "00001111" "That is just A. Row 001 has B' = 1 and C = 1, so B'C is 1 there too.")
  (hint "Use the slider: read the Y column from top to bottom."))
```

---

## A worked example

```example
(example
  (problem "Find `Y = A'B + AB'` for A = 1, B = 1.")
  (step "Primes first: A' = 0 and B' = 0.")
  (step "ANDs next: A'B = 0 · 1 = 0, and AB' = 1 · 0 = 0.")
  (step "OR last: Y = 0 + 0 = 0.")
  (answer "Y = 0"))
```

```example
(example
  (problem "Find `Y = A'B + AB'` for A = 1, B = 0.")
  (step "Primes first: A' = 0 and B' = 1.")
  (step "ANDs next: A'B = 0 · 0 = 0, and AB' = 1 · 1 = 1.")
  (step (number (ask "OR last: Y = 0 + 1. What is Y?") (answer 1)
    (wrong-if 0 "OR is 1 when either input is 1. Here AB' is 1.")))
  (answer "Y = 1. In fact `A'B + AB'` is 1 exactly when A and B differ: it is XOR."))
```

---

## Practice

```check
(number
  (ask "Find `A + B'` for A = 0, B = 1.")
  (answer 0)
  (wrong-if 1 "B' is NOT 1, which is 0. Then A + B' is 0 + 0, which is 0.")
  (hint "B' first."))
```

```check
(number
  (ask "Find `(AB)'` for A = 1, B = 1.")
  (answer 0)
  (wrong-if 1 "AB is 1 · 1 = 1, and the prime turns the whole bracket over, giving 0.")
  (hint "Work out AB, then turn it over."))
```

---

```check
(number
  (ask "Find `A'B'` for A = 0, B = 1.")
  (answer 0)
  (wrong-if 1 "A' is 1 but B' is 0, and AND needs both to be 1. So A'B' is 0.")
  (hint "Each prime is on one letter. Then AND."))
```

```check
(number
  (ask "In how many of the 8 rows is `Y = AB + C` equal to 1?")
  (answer 5)
  (true "5 = 4 + 1")
  (wrong-if 4 "C = 1 makes Y = 1 in 4 rows. One more row, 110, has C = 0 but AB = 1.")
  (wrong-if 6 "Count the rows: C = 1 gives 001, 011, 101, 111; C = 0 needs AB = 1, which is only 110. That is 5.")
  (hint "Y is 1 when C is 1, or when A and B are both 1."))
```

So: work out brackets, then primes, then ANDs, then ORs, and a column
for each part makes a truth table easy.
