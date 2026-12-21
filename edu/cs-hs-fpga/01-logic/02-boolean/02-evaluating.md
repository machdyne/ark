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

# Lecture

## Which comes first?

Last time you wrote circuits as expressions. Now you put bits into an
expression and find its value.

But in which order? Take Y equals A plus B C, with A equal to 1, B
equal to 1 and C equal to 0. Left to right, A plus B is 1, and 1 and 0
is 0.

Do the AND first instead. B C is 0, and 1 or 0 is 1. Two orders give
two answers, and only one of them can be right.

```figure
(still (text 160 45 "Y = A + BC" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 72 "A = 1, B = 1, C = 0" 'centre 'small)
    (line 160 95 160 195 'grey 1)
    (text 85 115 "left to right:" 'centre 'small)
    (text 85 140 "A + B = 1" 'centre 'small)
    (text 85 160 "1 AND C = 0" 'centre 'small)
    (text 85 190 "Y = 0" 'centre 'big 'bold)))
(if (>= (said) 2)
  (begin
    (text 235 115 "AND first:" 'centre 'small)
    (text 235 140 "BC = 0" 'centre 'small)
    (text 235 160 "A + 0 = 1" 'centre 'small)
    (text 235 190 "Y = 1" 'centre 'big 'bold)))
```

---

## Precedence

The fixed order is called precedence. It says which operation is done
first.

Brackets come first. Then NOT, the prime. Then AND. OR comes last.

It is the same idea as in ordinary sums. In 2 plus 3 times 4, you
multiply first, so the answer is 14, not 20. AND acts like times, and
OR like plus.

So A plus B C means A plus, in brackets, B C. The AND goes first, and
the right answer before was 1.

```figure
(still (text 160 35 "precedence" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 70 65 "first" 'right 'small)
    (text 85 65 "brackets  ( )" 'body)
    (text 85 88 "NOT  A'" 'body)
    (text 85 111 "AND  AB" 'body)
    (text 70 134 "last" 'right 'small)
    (text 85 134 "OR  A + B" 'body)))
(if (>= (said) 2) (text 160 170 "2 + 3 x 4 = 14, not 20" 'centre 'small))
(if (>= (said) 3) (text 160 200 "A + BC = A + (BC)" 'centre 'body 'bold))
```

---

## The order of the wires

Why this order? Look at the circuit for Y equals A plus B prime C. The
prime sits on one input, so its NOT gate comes right after that input.

The AND gate takes B prime and C. It has to wait for the NOT.

The OR gate is last. It joins A with the output of the AND.

So precedence follows the signal: inputs, then NOT, then AND, then OR.
Read an expression in that order and you follow the wires.

```figure
(still
  (text 160 35 "Y = A + B'C" 'centre 'body 'bold)
  (text 30 84 "A" 'small 'bold)
  (text 30 114 "B" 'small 'bold)
  (text 30 134 "C" 'small 'bold)
  (line 42 80 217 80 'ink 1.5)
  (line 42 110 60 110 'ink 1.5)
  (fp1-gate 'not 60 90)
  (line 118 110 140 110 'ink 1.5)
  (line 42 130 140 130 'ink 1.5)
  (fp1-gate 'and 140 100)
  (path '(190 120 200 120 200 100 217 100) 'ink 1.5)
  (fp1-gate 'or 210 70)
  (line 260 90 272 90 'ink 1.5)
  (text 278 95 "Y" 'small 'bold))
(define s (said))
(if (= s 0) (frame 54 84 70 52 'ink 1))
(if (= s 1) (frame 134 94 62 52 'ink 1))
(if (= s 2) (frame 204 64 62 52 'ink 1))
(if (<= s 2)
  (text 160 180 (cond ((= s 0) "first: B'") ((= s 1) "then: B'C") (else "last: A + B'C")) 'centre 'body))
(if (>= s 3) (text 160 190 "inputs, NOT, AND, OR" 'centre 'body 'bold))
```

---

## What is the prime on?

A prime can sit on a bracket. For A plus B, in brackets, prime, you
first work out A plus B. Then you turn the whole result over.

A prime on one letter turns over only that letter. A prime B means A
prime, and B. It does not mean A B, all turned over.

Here is the mistake, with A equal to 1 and B equal to 0. A prime B is
0 and 0, which is 0. But A B in brackets, prime, is 1 and 0, which is
0, turned over to 1.

Same letters, same prime, different answers. Always ask what the prime
is on.

```figure
(still
  (text 160 42 "(A + B)'" 'centre 'big 'bold)
  (text 160 62 "work out A + B, then flip" 'centre 'small))
(if (>= (said) 1)
  (begin
    (line 160 90 160 190 'grey 1)
    (text 90 105 "A'B" 'centre 'big 'bold)
    (text 230 105 "(AB)'" 'centre 'big 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 128 "A = 1, B = 0" 'centre 'small)
    (text 90 155 "A' = 0" 'centre 'small)
    (text 90 175 "0 AND 0 = 0" 'centre 'small 'bold)
    (text 230 155 "1 AND 0 = 0" 'centre 'small)
    (text 230 175 "flipped: 1" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 210 "what is the prime on?" 'centre 'body 'bold))
```

---

## A whole truth table

Precedence also builds a whole truth table. Take Y equals A plus B
prime C. Three inputs give 8 rows, 2 times 2 times 2, written in
counting order from 0 0 0 to 1 1 1.

Add a column for each part, in precedence order. First B prime: the B
column, turned over.

Next, B prime C. It is 1 only where B prime and C are both 1: in rows
0 0 1 and 1 0 1.

Last, Y: OR the A column with the B prime C column. Every row with A
equal to 1 gives 1, and so does row 0 0 1.

Read down the Y column: 0 1 0 0 1 1 1 1. Each step was small and easy
to check.

```figure
(define s (said))
(define (row k)
  (let* ((a (fp1-bit k 2)) (b (fp1-bit k 1)) (c (fp1-bit k 0)) (nb (- 1 b)) (p (* nb c)))
    (list a b c (if (>= s 1) nb "") (if (>= s 2) p "") (if (>= s 3) (max a p) ""))))
(fp1-table 90 40 '("A" "B" "C" "B'" "B'C" "Y")
  (list (row 0) (row 1) (row 2) (row 3) (row 4) (row 5) (row 6) (row 7))
  (if (>= s 4) (modulo (floor (seconds)) 8) -1))
(if (>= s 4) (text 160 210 "Y: 01001111" 'centre 'body 'bold))
```

---

## An example, slowly

Now an example. Y equals A B plus B C plus A C. Find Y for A equal to
1, B equal to 0 and C equal to 1.

Brackets first: there are none. Primes next: there are none either. So
go straight to the ANDs.

A B is 1 and 0, which is 0. B C is 0 and 1, which is 0. A C is 1 and
1, which is 1.

Last, the ORs: 0 or 0 or 1. One of them is 1, so Y is 1.

A common slip is to stop at the first AND, see a 0, and answer 0. The
ORs still come after.

```figure
(still
  (text 160 42 "Y = AB + BC + AC" 'centre 'big 'bold)
  (text 160 64 "A = 1, B = 0, C = 1" 'centre 'small))
(if (>= (said) 1) (text 160 92 "no brackets, no primes" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 118 "AB = 1 AND 0 = 0" 'centre 'body)
    (text 160 138 "BC = 0 AND 1 = 0" 'centre 'body)
    (text 160 158 "AC = 1 AND 1 = 1" 'centre 'body)))
(if (>= (said) 3) (text 160 186 "Y = 0 + 0 + 1 = 1" 'centre 'big 'bold))
(if (>= (said) 4) (text 160 210 "do not stop at the first 0" 'centre 'small))
```

---

## A vote

Work out all 8 rows the same way, and a pattern appears. Y is 1 in
four rows: 0 1 1, 1 0 1, 1 1 0 and 1 1 1.

Those are the rows where at least two of the three inputs are 1. This
circuit takes a vote, and the majority wins.

Some systems that must not fail run three copies of one circuit. A
vote like this picks the answer at least two copies agree on, so one
faulty copy is outvoted.

```figure
(define (row k)
  (let ((a (fp1-bit k 2)) (b (fp1-bit k 1)) (c (fp1-bit k 0)))
    (list a b c (max (* a b) (* b c) (* a c)))))
(fp1-table 40 40 '("A" "B" "C" "Y")
  (list (row 0) (row 1) (row 2) (row 3) (row 4) (row 5) (row 6) (row 7))
  (modulo (floor (seconds)) 8))
(if (>= (said) 1) (text 225 40 "2 or more 1s: Y = 1" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (fp1-box 150 60 60 24 "copy 1")
    (fp1-box 150 100 60 24 "copy 2")
    (fp1-box 150 140 60 24 "copy 3")
    (path '(210 72 225 72 225 95 235 95) 'ink 1.5)
    (line 210 112 235 112 'ink 1.5)
    (path '(210 152 225 152 225 129 235 129) 'ink 1.5)
    (fp1-box 235 85 50 54 "vote")
    (text 216 68 "1" 'small)
    (text 216 108 "0" 'small)
    (text 216 148 "1" 'small)
    (text 260 160 "Y = 1" 'centre 'small 'bold)
    (text 215 200 "one bad copy is outvoted" 'centre 'small)))
```

---

## In programs

Programming languages have the same rule. In C, and in many languages
like it, NOT is an exclamation mark, AND is two ampersands, and OR is
two bars.

NOT goes first, then AND, then OR, just as here. So key, or open and
not locked, means: key, or the whole of open and not locked.

If you mean something else, add brackets. Good engineers often add
them anyway, so the next reader cannot get it wrong.

```figure
(still
  (text 110 50 "!" 'body 'bold)
  (text 150 50 "NOT" 'body)
  (text 110 72 "&&" 'body 'bold)
  (text 150 72 "AND" 'body)
  (text 110 94 "||" 'body 'bold)
  (text 150 94 "OR" 'body))
(if (>= (said) 1)
  (begin
    (text 160 135 "key || open && !locked" 'centre 'body)
    (text 160 158 "key || (open && (!locked))" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "brackets make it plain" 'centre 'body 'bold))
```

---

## In short

To evaluate an expression, follow precedence: brackets, then NOT, then
AND, then OR.

A prime on a bracket turns over the whole bracket, after it is worked
out. A prime on a letter turns over only that letter.

For a truth table, write the rows in counting order and add a column
for each part. Next, the practice.

```figure
(still (text 160 50 "brackets, NOT, AND, OR" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 95 "(AB)': flip the whole bracket" 'centre 'small)
    (text 160 115 "A'B: flip A only" 'centre 'small)))
(if (>= (said) 2) (text 160 170 "a column for each part" 'centre 'body))
```
