# XOR, NAND and NOR

```lesson
(objective "Give the output of XOR, NAND and NOR, and build NOT and AND from NAND.")
(minutes 20)
(keywords "XOR" "NAND" "NOR")
```

Three more gates are used everywhere.

- **XOR**, "exclusive or", outputs 1 when its inputs differ.
- **NAND** is AND with its output turned over: "not AND".
- **NOR** is OR with its output turned over: "not OR".

| A | B | XOR | NAND | NOR |
|---|---|---|---|---|
| 0 | 0 | 0 | 1 | 1 |
| 0 | 1 | 1 | 1 | 0 |
| 1 | 0 | 1 | 1 | 0 |
| 1 | 1 | 0 | 0 | 0 |

```sources
(source "Timeless Computing (docs/tc.md), Digital Logic: Logic Gates")
```

```check
(choice
  (ask "What does XOR output when both inputs are 1?")
  (right "0")
  (wrong "1"
    "That is OR. XOR is 1 only when the inputs differ, and 1 and 1 are the same.")
  (hint "XOR asks: are the inputs different?"))
```

---

## Try each gate

Choose a gate and tick the inputs. A small circle on the output means
it is turned over.

```figure
(define g (choice 'g '("XOR" "NAND" "NOR") "Gate"))
(define a (if (toggle 'a "A = 1") 1 0))
(define b (if (toggle 'b "B = 1") 1 0))
(define kind (list-ref '(xor nand nor) g))
(sy1-gate kind 120 80 a b)
(text 150 66 (list-ref '("XOR" "NAND" "NOR") g) 'centre 'body 'bold)
(caption "NAND and NOR have the circle; XOR has the second curve.")
```

```check
(choice
  (ask "A NOR gate has inputs A = 0 and B = 1. What is its output?")
  (right "0")
  (wrong "1"
    "OR of 0 and 1 is 1, and NOR turns that over to 0. NOR gives 1 only when both inputs are 0.")
  (hint "Work out OR first, then turn it over."))
```

---

## Everything from NAND

NAND is **universal**: any logic circuit can be built from NAND gates
alone.

- NOT A is A NAND A: feed the same bit to both inputs.
- A AND B is NOT (A NAND B): a NAND, then a NAND used as NOT.

So a computer can be built from one kind of gate, repeated many times.

```sources
(source "Timeless Computing (docs/tc.md), Digital Logic: Everything From NAND")
```

```example
(example
  (problem "Show that A NAND A is NOT A.")
  (step "If A = 0, both inputs are 0. NAND of 0 and 0 is 1.")
  (step "If A = 1, both inputs are 1. NAND of 1 and 1 is 0.")
  (answer "0 gives 1 and 1 gives 0: that is NOT."))
```

```check
(choice
  (ask "How many NAND gates do you need to make one AND gate, as shown above?")
  (right "2")
  (wrong "1"
    "One NAND gives NOT AND, the opposite of what you want. A second NAND, used as NOT, turns it back.")
  (wrong "3"
    "Two are enough: one NAND, then one more NAND with both inputs joined, which acts as NOT.")
  (hint "NAND, then NOT. How do you make NOT from NAND?"))
```

---

## Practice

```check
(choice
  (ask "Which gate gives 1 for the inputs 0, 1 and 1, 0, but 0 for both 0, 0 and 1, 1?")
  (right "XOR")
  (wrong "OR"
    "OR gives 1 for 1, 1 as well. XOR gives 0 there, because the inputs are the same.")
  (wrong "NAND"
    "NAND gives 1 for 0, 0, but this gate gives 0 there. It gives 1 only when the inputs differ.")
  (hint "1 when the inputs differ, 0 when they are the same."))
```

---

```check
(choice
  (ask "A NAND gate has inputs 1 and 1. Its output goes into a NOT gate. What comes out?")
  (right "1")
  (wrong "0"
    "NAND of 1 and 1 is 0, and NOT turns that into 1. Together they act as AND.")
  (hint "First NAND, then turn it over."))
```

So: XOR is 1 when the inputs differ, NAND and NOR are AND and OR turned
over, and NAND alone can build any circuit.

# Lecture

## Tea or coffee, again

In the last lesson you met a slip. In everyday talk, "or" often means
one or the other, but not both: tea or coffee? A gate's OR is not like
that.

But that everyday "or" is useful too, and it has a gate of its own:
XOR, short for exclusive or. Exclusive means it shuts out the case
where both inputs are 1.

So XOR outputs 1 when its inputs differ, and 0 when they are the same.

```figure
(still
  (text 160 44 "tea or coffee?" 'centre 'body)
  (text 160 66 "one, not both" 'centre 'small))
(define r (modulo (floor (/ (seconds) 1.5)) 4))
(if (>= (said) 1)
  (begin
    (sy1-gate 'xor 130 100 (sy1-bit r 1) (sy1-bit r 0))
    (text 154 92 "XOR" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 190 "1 when the inputs differ" 'centre 'body 'bold))
```

---

## XOR, row by row

Walk through the table. Zero and zero are the same, so XOR gives 0.
Zero and one differ, so it gives 1. One and zero differ: 1 again.

One and one are the same, so XOR gives 0. That last row is the only
one where XOR and OR disagree.

In drawings, XOR looks like OR with a second curved line across its
inputs.

```figure
(still
  (text 245 50 "A B  XOR" 'centre 'small 'bold)
  (for-range 0 4
    (lambda (k)
      (text 245 (+ 74 (* 20 k))
        (string-append (fmt (sy1-bit k 1) 0) " " (fmt (sy1-bit k 0) 0) "   " (if (or (= k 1) (= k 2)) "1" "0"))
        'centre 'body))))
(define r (if (= (said) 1) 3 (modulo (floor (/ (seconds) 1.5)) 4)))
(sy1-gate 'xor 70 70 (sy1-bit r 1) (sy1-bit r 0))
(frame 200 (+ 59 (* 20 r)) 90 20 'ink 1.5)
(if (>= (said) 1) (text 160 180 "1, 1: OR says 1, XOR says 0" 'centre 'small))
(if (>= (said) 2)
  (begin
    (arrow 54 138 64 108 'warm 1.5)
    (text 30 154 "second curve" 'left 'small)))
```

---

## A bit that flips another

Here is another way to see XOR. Think of input B as a switch that
decides what happens to input A.

If B is 0, A goes straight through: 0 gives 0, and 1 gives 1. If B is
1, A comes out turned over, just like NOT.

That is how an adder can subtract, as you saw with negative numbers. A
row of XOR gates turns over every bit of the second number when a
subtract signal is 1, and lets the bits through when it is 0.

```figure
(define a (modulo (floor (/ (seconds) 1.2)) 2))
(if (= (said) 0)
  (begin
    (sy1-gate 'xor 130 80 a (modulo (floor (/ (seconds) 2.4)) 2))
    (text 74 95 "A" 'right 'small 'bold)
    (text 74 115 "B" 'right 'small 'bold)
    (text 160 160 "B decides" 'centre 'body 'bold)))
(if (>= (said) 1)
  (begin
    (sy1-gate 'xor 130 50 a 0)
    (text 74 65 "A" 'right 'small 'bold)
    (text 74 85 "B" 'right 'small 'bold)
    (text 232 75 "= A" 'left 'small)
    (sy1-gate 'xor 130 120 a 1)
    (text 74 135 "A" 'right 'small 'bold)
    (text 74 155 "B" 'right 'small 'bold)
    (text 232 145 "= NOT A" 'left 'small)))
(if (>= (said) 2) (text 160 205 "subtract: B = 1 on every bit" 'centre 'small 'bold))
```

---

## NAND

Now a gate you met at the end of the last lesson. NAND is AND with its
output turned over. The name means not AND.

In drawings it is the AND shape with the small circle at its tip. Its
table is AND's, upside down: 1, 1, 1, 0.

So NAND gives 0 only when both inputs are 1.

```figure
(still
  (text 245 50 "A B  NAND" 'centre 'small 'bold)
  (for-range 0 4
    (lambda (k)
      (text 245 (+ 74 (* 20 k))
        (string-append (fmt (sy1-bit k 1) 0) " " (fmt (sy1-bit k 0) 0) "   " (if (= k 3) "0" "1"))
        'centre 'body))))
(define r (modulo (floor (/ (seconds) 1.5)) 4))
(sy1-gate 'nand 70 70 (sy1-bit r 1) (sy1-bit r 0))
(text 94 60 "NAND" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (frame 200 (+ 59 (* 20 r)) 90 20 'ink 1.5)
    (ring 116 90 9 'warm 1.5)))
(if (>= (said) 2) (text 160 190 "0 only when both are 1" 'centre 'small 'bold))
```

---

## NOR

NOR is OR with its output turned over: not OR. It is drawn as the OR
shape with the circle.

OR gives 1 in three rows, so NOR gives 1 in only one: when both inputs
are 0.

A way to remember it: NOR is 1 when neither input is 1. Neither, nor.

```figure
(still
  (text 245 50 "A B  NOR" 'centre 'small 'bold)
  (for-range 0 4
    (lambda (k)
      (text 245 (+ 74 (* 20 k))
        (string-append (fmt (sy1-bit k 1) 0) " " (fmt (sy1-bit k 0) 0) "   " (if (= k 0) "1" "0"))
        'centre 'body))))
(define r (modulo (floor (/ (seconds) 1.5)) 4))
(sy1-gate 'nor 70 70 (sy1-bit r 1) (sy1-bit r 0))
(text 94 60 "NOR" 'centre 'small 'bold)
(if (>= (said) 1) (frame 200 (+ 59 (* 20 r)) 90 20 'ink 1.5))
(if (>= (said) 2) (text 160 190 "1 when neither is 1" 'centre 'small 'bold))
```

---

## The usual slip

Here is the slip people make with NAND. They read "not AND" as "not A,
and not B".

Try the row where A is 0 and B is 1. NAND first works out AND, which
is 0, and then turns it over: 1.

But not A, and not B, is 1 and 0, and that gives 0. A different
answer, so these are different circuits.

The rule: do the AND or the OR first, then turn over the result.

```figure
(still (text 160 40 "A = 0, B = 1" 'centre 'body 'bold))
(text 160 72 "NAND: not (A and B)" 'centre 'small)
(text 160 130 "not A, and not B?" 'centre 'small)
(if (>= (said) 1) (text 160 96 "A and B = 0, turned over: 1" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (text 160 154 "1 and 0 = 0" 'centre 'small)
    (text 160 178 "a different circuit" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 210 "first AND or OR, then turn over" 'centre 'small 'bold))
```

---

## NOT from NAND

NAND has a surprising power. Join its two inputs, so that the same bit
goes into both.

If A is 0, the gate sees 0 and 0, and NAND gives 1. If A is 1, it sees
1 and 1, and NAND gives 0.

So 0 gives 1, and 1 gives 0. That is NOT, made from a NAND.

```figure
(define a (modulo (floor (/ (seconds) 1.5)) 2))
(sy1-gate 'nand 150 80 a a)
(line 120 90 120 110 'ink 1.5)
(line 70 100 120 100 'ink 1.5)
(dot 120 100 'ink)
(text 64 105 "A" 'right 'body 'bold)
(if (= (said) 0) (text 160 50 "join the inputs" 'centre 'small 'bold))
(if (>= (said) 1)
  (text 160 165 (string-append "A = " (fmt a 0) "  gives  " (fmt (- 1 a) 0)) 'centre 'body 'bold))
(if (>= (said) 2) (text 160 205 "a NAND with joined inputs is NOT" 'centre 'small 'bold))
```

---

## AND from NAND

Now make AND. One NAND gives the opposite of AND.

So follow it with a second NAND, with its inputs joined. That one acts
as NOT and turns the answer back.

Two NAND gates make one AND. In the same way, NAND gates can make OR,
and from those, any logic circuit at all.

```figure
(define r (modulo (floor (/ (seconds) 1.5)) 4))
(define a (sy1-bit r 1))
(define b (sy1-bit r 0))
(define m (- 1 (* a b)))
(sy1-gate 'nand 70 70 a b)
(text 94 62 "NAND" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (sy1-gate 'nand 196 70 m m)
    (rect 146 68 18 42 'paper)
    (line 120 90 166 90 'ink 1.5)
    (line 166 80 166 100 'ink 1.5)
    (dot 166 90 'ink)
    (text 220 62 "NAND" 'centre 'small 'bold)
    (text 220 135 "as NOT" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 170 (string-append "A AND B = " (fmt (* a b) 0)) 'centre 'body 'bold)
    (text 160 205 "two NANDs make an AND" 'centre 'small)))
```

---

## One kind of gate

So NAND is called universal: any logic circuit can be built from NAND
gates alone. NOR is universal too.

That matters to people who make chips. One small circuit, made well
and repeated a great many times, can build a whole computer.

The computer that guided the Apollo spacecraft to the Moon was built
this way. Its logic was made of thousands of identical chips, each
holding NOR gates.

```figure
(still
  (for-range 0 24
    (lambda (k)
      (frame (+ 40 (* 42 (modulo k 6))) (+ 40 (* 30 (floor (/ k 6)))) 34 22 'ink 1))))
(define nm (if (>= (said) 2) "NOR" "NAND"))
(define h (modulo (floor (* 3 (seconds))) 24))
(for-range 0 24
  (lambda (k)
    (text (+ 57 (* 42 (modulo k 6))) (+ 56 (* 30 (floor (/ k 6)))) nm 'centre 'small)))
(frame (+ 38 (* 42 (modulo h 6))) (+ 38 (* 30 (floor (/ h 6)))) 38 26 'warm 2)
(text 160 185 "one gate, repeated" 'centre 'body 'bold)
(if (>= (said) 2) (text 160 210 "Apollo's logic: NOR gates" 'centre 'small))
```

```sources
(source "NASA, Computers in Spaceflight: The NASA Experience (1988), chapter 2")
```

---

## In short

XOR gives 1 when its inputs differ. It can also flip a bit on command.

NAND and NOR are AND and OR with the output turned over. Work out the
AND or OR first, then turn it over.

And NAND alone can build NOT, AND, and every other circuit.

Next, the practice: these three gates and their tables.

```figure
(define r (modulo (floor (/ (seconds) 1.5)) 4))
(define a (sy1-bit r 1))
(define b (sy1-bit r 0))
(sy1-gate 'xor 80 30 a b)
(text 200 55 "XOR: differ" 'left 'small)
(if (>= (said) 1)
  (begin
    (sy1-gate 'nand 80 95 a b)
    (text 200 120 "NAND: not AND" 'left 'small)
    (sy1-gate 'nor 80 160 a b)
    (text 200 185 "NOR: not OR" 'left 'small)))
(if (>= (said) 2) (frame 30 90 260 50 'warm 2))
```
