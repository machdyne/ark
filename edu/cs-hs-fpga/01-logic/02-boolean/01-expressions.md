# Boolean expressions

```lesson
(objective "Write a circuit as a Boolean expression and draw the circuit of an expression.")
(minutes 20)
(keywords "Boolean algebra" "Boolean expression" "complement (of a variable)")
```

A circuit drawing is clear but slow to write. A formula is faster, and
you can work with it on paper.

**Boolean algebra** is algebra with bits: every letter stands for 0 or
1, and the operations are AND, OR and NOT. It is named after George
Boole, whose book of 1854 set out an algebra of logic. A formula in it is a
**Boolean expression**.

In this course:

- AND is a dot: `A · B`, or just `AB`;
- OR is a plus: `A + B`;
- NOT is a prime: `A'`, said "A prime" or "not A".

`A'` is the **complement** of A: 1 when A is 0, and 0 when A is 1.

```sources
(source "George Boole, An Investigation of the Laws of Thought (1854)")
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 2.2, Boolean equations")
```

```check
(choice
  (ask "In Boolean algebra, what does `A + B` mean?")
  (right "A OR B")
  (wrong "A AND B"
    "AND is written with a dot, or with the letters side by side: `AB`. The plus sign means OR.")
  (wrong "The number A plus the number B"
    "In ordinary algebra it would. In Boolean algebra each letter is a bit and + is OR, so 1 + 1 is 1, not 2.")
  (hint "Which operation does the plus sign stand for here?"))
```

---

## From circuit to expression

Write each gate's output as an expression of its inputs, working
forward. In this circuit, the AND gate gives `AB`, the NOT gate gives
`C'`, and the OR gate joins them:

`Y = AB + C'`

```figure
(define a (if (toggle 'a "A") 1 0))
(define b (if (toggle 'b "B") 1 0))
(define c (if (toggle 'c "C") 1 0))
(define p (* a b))
(define n (- 1 c))
(define y (max p n))
(text 14 55 "A" 'body 'bold) (text 14 75 "B" 'body 'bold) (text 14 155 "C" 'body 'bold)
(fp1-wire 28 50 90 50 a) (fp1-wire 28 70 90 70 b)
(fp1-gate 'and 90 40)
(fp1-wire 28 150 90 150 c)
(fp1-gate 'not 90 130)
(fp1-wire 140 60 175 60 p) (fp1-wire 175 60 175 90 p) (fp1-wire 175 90 (fp1-ix 'or 190) 90 p)
(fp1-wire 148 150 175 150 n) (fp1-wire 175 150 175 110 n) (fp1-wire 175 110 (fp1-ix 'or 190) 110 n)
(fp1-gate 'or 190 80)
(fp1-wire 240 100 270 100 y)
(fp1-lamp 284 100 y)
(text 152 50 "AB" 'small) (text 152 172 "C'" 'small)
(text 284 135 (string-append "Y = " (fmt y 0)) 'centre 'body)
(caption "Y = AB + C'")
```

```check
(choice
  (ask "A circuit has A and B going into an OR gate, and that output going into a NOT gate. Which expression is it?")
  (right "`(A + B)'`")
  (wrong "`A' + B'`"
    "That turns over A and B first and then ORs them. In the circuit the NOT comes after the OR, so it turns over the whole `A + B`.")
  (wrong "`(AB)'`"
    "AB is AND. The first gate here is an OR, which is written with +.")
  (hint "The OR gate gives A + B. The NOT turns over all of it, so it needs brackets."))
```

---

## From expression to circuit

To draw `Y = (A + B) · C`, start inside the brackets. An OR gate makes
`A + B`. An AND gate then takes that output and C.

Brackets matter. `A + BC` and `(A + B)C` are different circuits: in the
first, the AND gate comes first; in the second, the OR gate does.

```check
(choice
  (ask "To draw `Y = A'B`, which gates do you need?")
  (right "A NOT gate for A, then an AND gate with B")
  (wrong "An AND gate for A and B, then a NOT gate"
    "That would be `(AB)'`. The prime is only on A, so only A is turned over, before the AND.")
  (wrong "A NOT gate for A, then an OR gate with B"
    "Letters side by side mean AND, not OR.")
  (hint "The prime is on A alone. The letters side by side mean AND."))
```

---

## A worked example

```example
(example
  (problem "Find Y = AB + C' for A = 1, B = 0, C = 0.")
  (step "AB is 1 AND 0, which is 0.")
  (step "C' is NOT 0, which is 1.")
  (step "Y is 0 OR 1, which is 1.")
  (answer "Y = 1"))
```

```example
(example
  (problem "Find Y = AB + C' for A = 0, B = 1, C = 1.")
  (step "AB is 0 AND 1, which is 0.")
  (step "C' is NOT 1, which is 0.")
  (step (number (ask "So Y is 0 OR 0. What is Y?") (answer 0)
    (wrong-if 1 "OR gives 1 only when an input is 1. Both are 0 here.")))
  (answer "Y = 0"))
```

---

## Practice

```check
(number
  (ask "Y = A'. What is Y when A = 1?")
  (answer 0)
  (wrong-if 1 "The prime means NOT. NOT 1 is 0.")
  (hint "A' is the complement of A."))
```

```check
(number
  (ask "In Boolean algebra, what is 1 + 1?")
  (answer 1)
  (wrong-if 2 "There is no 2 in Boolean algebra: every value is a bit. + is OR, and 1 OR 1 is 1.")
  (wrong-if 0 "That is XOR, not OR. OR of 1 and 1 is 1.")
  (hint "+ means OR."))
```

---

```check
(choice
  (ask "A NAND gate has inputs A and B. Which expression is its output?")
  (right "`(AB)'`")
  (wrong "`A'B'`"
    "That turns over each input and then ANDs them, which is 1 only for 0 0. NAND turns over the result of the AND.")
  (wrong "`(A + B)'`"
    "That is NOR: an OR gate followed by a NOT. NAND starts with AND, written AB.")
  (hint "NAND is an AND gate followed by a NOT."))
```

So: a Boolean expression writes a circuit with letters, · for AND, +
for OR and a prime for NOT, and brackets show which gate comes first.

# Lecture

## A shorter way to write

A circuit drawing is clear. You can follow every wire with your
finger. But it is slow to draw, and hard to change on paper.

So engineers write circuits as formulas instead. This one, Y equals A B
plus C prime, says exactly what the drawing says, in one short line.

The formulas are Boolean expressions. They are named after George
Boole, whose book of 1854 set out an algebra of logic.

```figure
(define (circ a b c)
  (let* ((p (* a b)) (n (- 1 c)) (y (max p n)))
    (text 14 55 "A" 'body 'bold) (text 14 75 "B" 'body 'bold) (text 14 155 "C" 'body 'bold)
    (fp1-wire 28 50 90 50 a) (fp1-wire 28 70 90 70 b)
    (fp1-gate 'and 90 40)
    (fp1-wire 28 150 90 150 c)
    (fp1-gate 'not 90 130)
    (fp1-wire 140 60 175 60 p) (fp1-wire 175 60 175 90 p) (fp1-wire 175 90 (fp1-ix 'or 190) 90 p)
    (fp1-wire 148 150 175 150 n) (fp1-wire 175 150 175 110 n) (fp1-wire 175 110 (fp1-ix 'or 190) 110 n)
    (fp1-gate 'or 190 80)
    (fp1-wire 240 100 270 100 y)
    (fp1-lamp 284 100 y)))
(circ 0 0 1)
(if (>= (said) 1) (text 160 210 "Y = AB + C'" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 232 "George Boole, 1854" 'centre 'small))
```

---

## Three signs

In this course, AND is written as a dot between two letters, or with
no sign at all. A B, side by side, means A and B.

OR is written as a plus. A plus B means A or B.

NOT is written as a small mark after a letter, called a prime. A prime
means not A. It is the complement of A: 1 when A is 0, and 0 when A
is 1.

```figure
(fp1-gate 'and 40 20)
(text 140 46 "AND:  AB" 'big 'bold)
(text 140 62 "or a dot between" 'tiny)
(if (>= (said) 1)
  (begin
    (fp1-gate 'or 40 90)
    (text 140 116 "OR:  A + B" 'big 'bold)))
(if (>= (said) 2)
  (begin
    (fp1-gate 'not 40 160)
    (text 140 186 "NOT:  A'" 'big 'bold)
    (text 140 202 "said: A prime" 'tiny)))
```

---

## One plus one is one

Here is the first trap. The plus sign looks like adding, but it is not.

In ordinary sums, 1 plus 1 is 2. In Boolean algebra there is no 2:
every value is a bit. Plus means OR, and 1 OR 1 is 1.

So read the plus sign as the word or, every time. Then one plus one is
one just says: one or one is one.

```figure
(text 160 40 (if (>= (said) 1) "1 + 1 = 1" "1 + 1 = ?") 'centre 'big 'bold)
(if (>= (said) 1)
  (begin
    (fp1-table 116 80 '("A" "B" "A + B")
      '((0 0 0) (0 1 1) (1 0 1) (1 1 1)) 3)
    (text 160 175 "no 2: every value is a bit" 'centre 'small)))
(if (>= (said) 2) (text 160 215 "read + as OR" 'centre 'body 'bold))
```

---

## From circuit to expression

To turn a circuit into an expression, work forward, from the inputs to
the output, one gate at a time.

The AND gate takes A and B. Its output is A B.

The NOT gate takes C. Its output is C prime.

The OR gate joins those two. So the whole circuit is: Y equals A B plus
C prime.

```figure
(text 14 55 "A" 'body 'bold) (text 14 75 "B" 'body 'bold) (text 14 155 "C" 'body 'bold)
(fp1-wire 28 50 90 50 0) (fp1-wire 28 70 90 70 0)
(fp1-gate 'and 90 40)
(fp1-wire 28 150 90 150 0)
(fp1-gate 'not 90 130)
(fp1-wire 140 60 175 60 0) (fp1-wire 175 60 175 90 0) (fp1-wire 175 90 (fp1-ix 'or 190) 90 0)
(fp1-wire 148 150 175 150 0) (fp1-wire 175 150 175 110 0) (fp1-wire 175 110 (fp1-ix 'or 190) 110 0)
(fp1-gate 'or 190 80)
(fp1-wire 240 100 270 100 0)
(text 280 104 "Y" 'body 'bold)
(if (= (said) 1) (frame 84 34 62 52 'ink 1))
(if (= (said) 2) (frame 84 124 70 52 'ink 1))
(if (= (said) 3) (frame 184 74 64 52 'ink 1))
(if (>= (said) 1) (text 148 50 "AB" 'small 'bold))
(if (>= (said) 2) (text 152 172 "C'" 'small 'bold))
(if (>= (said) 3) (text 160 215 "Y = AB + C'" 'centre 'big 'bold))
```

---

## Where the brackets go

Now a different circuit. A and B go into an OR gate, and its output
goes into a NOT gate.

The OR gives A plus B. The NOT turns over all of it, so the whole A
plus B goes in brackets, with the prime outside.

A common mistake is to write A prime plus B prime. That turns over each
input first, then ORs them. It is a different circuit.

Try A equals 1 and B equals 0. The first circuit: 1 or 0 is 1, and not
1 is 0. The second: 0 or 1 is 1. The answers differ.

```figure
(define on (>= (said) 3))
(define (v x) (if on x 0))
(text 10 44 "A" 'small 'bold) (text 10 64 "B" 'small 'bold)
(fp1-wire 22 40 (fp1-ix 'or 80) 40 (v 1)) (fp1-wire 22 60 (fp1-ix 'or 80) 60 (v 0))
(fp1-gate 'or 80 30)
(fp1-wire 130 50 150 50 (v 1))
(fp1-gate 'not 150 30)
(fp1-wire 208 50 230 50 (v 0))
(if (>= (said) 1) (text 236 54 "(A + B)'" 'small 'bold))
(if on (text 300 54 "0" 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 10 129 "A" 'small 'bold) (text 10 174 "B" 'small 'bold)
    (fp1-wire 22 125 40 125 (v 1)) (fp1-wire 22 170 40 170 (v 0))
    (fp1-gate 'not 40 105) (fp1-gate 'not 40 150)
    (fp1-wire 98 125 130 125 (v 0)) (fp1-wire 130 125 130 138 (v 0))
    (fp1-wire 130 138 (fp1-ix 'or 160) 138 (v 0))
    (fp1-wire 98 170 140 170 (v 1)) (fp1-wire 140 170 140 158 (v 1))
    (fp1-wire 140 158 (fp1-ix 'or 160) 158 (v 1))
    (fp1-gate 'or 160 128)
    (fp1-wire 210 148 230 148 (v 1))
    (text 236 152 "A' + B'" 'small 'bold)
    (if on (text 300 152 "1" 'body 'bold))))
(if on (text 160 222 "A = 1, B = 0: different answers" 'centre 'small))
```

---

## From expression to circuit

Going the other way, start inside the brackets. Whatever is inside is
worked out first, so its gate comes first.

Take Y equals A plus B, in brackets, then C. An OR gate makes A plus B.

Then an AND gate takes that output, and C. Its output is Y.

```figure
(text 160 34 "Y = (A + B)C" 'centre 'big 'bold)
(if (>= (said) 1)
  (begin
    (text 14 84 "A" 'small 'bold) (text 14 104 "B" 'small 'bold)
    (fp1-wire 26 80 (fp1-ix 'or 70) 80 0) (fp1-wire 26 100 (fp1-ix 'or 70) 100 0)
    (fp1-gate 'or 70 70)
    (text 112 80 "A + B" 'tiny)))
(if (>= (said) 2)
  (begin
    (fp1-wire 120 90 150 90 0) (fp1-wire 150 90 150 100 0) (fp1-wire 150 100 170 100 0)
    (text 14 154 "C" 'small 'bold)
    (fp1-wire 26 150 160 150 0) (fp1-wire 160 150 160 120 0) (fp1-wire 160 120 170 120 0)
    (fp1-gate 'and 170 90)
    (fp1-wire 220 110 260 110 0)
    (text 270 114 "Y" 'body 'bold)
    (text 160 210 "inside the brackets first" 'centre 'small)))
```

---

## Order matters

Brackets change the circuit. A plus B C, with no brackets, means A, or
B and C. The AND comes first, just as times comes before plus in
ordinary sums.

With brackets, A plus B, then C, the OR comes first.

Put in A equals 1, B equals 0 and C equals 0. The first: B C is 0, and
1 or 0 is 1. The second: A plus B is 1, and 1 and 0 is 0. Two different
outputs, so two different circuits.

```figure
(text 80 40 "Y = A + BC" 'centre 'body 'bold)
(text 80 60 "AND first" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 240 40 "Y = (A + B)C" 'centre 'body 'bold)
    (text 240 60 "OR first" 'centre 'small)))
(line 160 25 160 180 'grey 1)
(if (>= (said) 2)
  (begin
    (text 160 205 "A = 1, B = 0, C = 0" 'centre 'small)
    (text 80 100 "BC = 0" 'centre 'small)
    (text 80 120 "1 + 0 = 1" 'centre 'small)
    (text 80 155 "Y = 1" 'centre 'big 'bold)
    (text 240 100 "A + B = 1" 'centre 'small)
    (text 240 120 "1 AND 0 = 0" 'centre 'small)
    (text 240 155 "Y = 0" 'centre 'big 'bold)))
```

---

## An example, slowly

Take Y equals A B plus C prime, with A, B and C all equal to 1.

First, A B: 1 and 1 is 1.

Next, C prime: not 1 is 0.

Last, the OR: 1 or 0 is 1. So Y is 1, and in the circuit, the lamp
lights.

```figure
(define s (said))
(define p (if (>= s 1) 1 0))
(define y (if (>= s 3) 1 0))
(text 14 55 "A" 'body 'bold) (text 14 75 "B" 'body 'bold) (text 14 155 "C" 'body 'bold)
(fp1-wire 28 50 90 50 1) (fp1-wire 28 70 90 70 1)
(fp1-gate 'and 90 40)
(fp1-wire 28 150 90 150 1)
(fp1-gate 'not 90 130)
(fp1-wire 140 60 175 60 p) (fp1-wire 175 60 175 90 p) (fp1-wire 175 90 (fp1-ix 'or 190) 90 p)
(fp1-wire 148 150 175 150 0) (fp1-wire 175 150 175 110 0) (fp1-wire 175 110 (fp1-ix 'or 190) 110 0)
(fp1-gate 'or 190 80)
(fp1-wire 240 100 270 100 y)
(fp1-lamp 284 100 y)
(if (>= s 1) (text 148 50 "1" 'small 'bold))
(if (>= s 2) (text 154 172 "0" 'small 'bold))
(text 160 212
  (cond ((= s 0) "A = 1, B = 1, C = 1")
        ((= s 1) "AB = 1 AND 1 = 1")
        ((= s 2) "C' = NOT 1 = 0")
        (else "Y = 1 OR 0 = 1"))
  'centre 'body 'bold)
```

---

## Where it shows up

Boolean algebra is older than computers. In 1938, Claude Shannon showed
that circuits of switches could be described and worked out with
Boole's algebra. Engineers have written circuits this way ever since.

Programmers use it too. When a game asks whether the player has the key
and the door is unlocked, that question is an AND.

And because an expression can be worked on with pencil and paper,
engineers use it to find a smaller circuit, with fewer gates, that does
the same job.

```figure
(text 40 50 "1854" 'body 'bold)
(text 100 50 "Boole: an algebra of logic" 'small)
(text 40 80 "1938" 'body 'bold)
(text 100 80 "Shannon: algebra for switches" 'small)
(if (>= (said) 1)
  (begin
    (text 160 130 "has key AND door unlocked" 'centre 'small 'bold)
    (text 160 148 "an AND in a program" 'centre 'tiny)))
(if (>= (said) 2)
  (begin
    (text 160 195 "same job, fewer gates" 'centre 'body 'bold)))
```

---

## In short

A Boolean expression writes a circuit in letters. Side by side, or a
dot, is AND. Plus is OR. A prime is NOT.

To read a circuit, work forward, gate by gate. To draw an expression,
start inside the brackets.

And brackets matter: they decide which gate comes first. Next, the
practice.

```figure
(text 160 40 "AB:  AND" 'centre 'body)
(text 160 62 "A + B:  OR" 'centre 'body)
(text 160 84 "A':  NOT" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 160 130 "circuit to expression: forward" 'centre 'small)
    (text 160 148 "expression to circuit: brackets first" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "A + BC is not (A + B)C" 'centre 'body 'bold))
```

```sources
(source "George Boole, An Investigation of the Laws of Thought (1854)")
(source "Claude E. Shannon, A Symbolic Analysis of Relay and Switching Circuits, Transactions of the AIEE 57 (1938)")
```
