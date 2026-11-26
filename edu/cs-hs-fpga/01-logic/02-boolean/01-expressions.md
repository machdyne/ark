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
