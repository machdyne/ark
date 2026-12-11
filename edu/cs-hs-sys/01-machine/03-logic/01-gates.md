# Logic gates

```lesson
(objective "Give the output of AND, OR and NOT gates from their truth tables.")
(minutes 20)
(keywords "logic gate" "gate (of logic)" "truth table" "AND (gate)" "OR (gate)" "NOT (gate)")
```

A computer decides and adds with tiny circuits called gates. A
**logic gate**, or **gate** for short, has one or more inputs and one
output, and each of them is a bit: 0 or 1.

A gate's behaviour is fully described by its **truth table**: a list
of the output for every combination of inputs.

This unit is a short tour. The course Digital Logic and FPGAs goes
much deeper.

```sources
(source "Timeless Computing (docs/tc.md), Digital Logic: Logic Gates")
```

```check
(number
  (ask "A gate has 2 inputs. How many rows does its truth table have, one for each combination of inputs?")
  (answer 4) (from "2^2")
  (wrong-if 2 "Each input can be 0 or 1 on its own, so there are 2 x 2 combinations: 00, 01, 10, 11.")
  (hint "2 bits make how many patterns?"))
```

---

## AND and OR

An **AND** gate outputs 1 only when both inputs are 1. An **OR** gate
outputs 1 when either input is 1, or both.

| A | B | AND | OR |
|---|---|---|---|
| 0 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 |
| 1 | 1 | 1 | 1 |

Tick the inputs and watch both gates.

```figure
(define a (if (toggle 'a "A = 1") 1 0))
(define b (if (toggle 'b "B = 1" #t) 1 0))
(sy1-gate 'and 120 30 a b)
(text 140 20 "AND" 'centre 'small 'bold)
(sy1-gate 'or 120 130 a b)
(text 140 120 "OR" 'centre 'small 'bold)
(caption "The same inputs go to both gates.")
```

```check
(choice
  (ask "An AND gate has inputs A = 1 and B = 0. What is its output?")
  (right "0")
  (wrong "1"
    "That is what OR gives. AND gives 1 only when both inputs are 1, and B is 0.")
  (hint "Are both inputs 1?"))
```

---

## NOT

A **NOT** gate has one input and outputs its opposite: 0 becomes 1 and
1 becomes 0. It is also called an inverter. In drawings, the small
circle at its tip means "inverted".

```figure
(define a (if (toggle 'a "A = 1") 1 0))
(sy1-gate 'not 130 80 a 0)
(text 150 70 "NOT" 'centre 'small 'bold)
(caption "NOT turns its input over.")
```

```check
(choice
  (ask "The output of a NOT gate goes into a second NOT gate. The first input is 1. What comes out of the second gate?")
  (right "1")
  (wrong "0"
    "The first gate turns 1 into 0, and the second turns that 0 back into 1.")
  (hint "Turn the bit over twice."))
```

---

## Gates in a row

The output of one gate can be the input of another.

```example
(example
  (problem "A and B go into an AND gate, and its output goes into a NOT gate. What comes out when A = 1 and B = 1?")
  (step "The AND gate sees 1 and 1, so it outputs 1.")
  (step "The NOT gate turns 1 into 0.")
  (answer "0."))
```

```check
(choice
  (ask "A and B go into an OR gate, and its output goes into a NOT gate. Which inputs make the final output 1?")
  (right "Only A = 0 and B = 0")
  (wrong "Only A = 1 and B = 1"
    "Then OR gives 1, and NOT turns it into 0. The final output is 1 only when OR gives 0.")
  (wrong "Any inputs where A and B differ"
    "If they differ, one of them is 1, so OR gives 1 and NOT gives 0.")
  (hint "OR gives 0 only when both inputs are 0."))
```

---

## Practice

```check
(choice
  (ask "A door opens only when a card is shown and the right code is typed. Which gate fits?")
  (right "AND")
  (wrong "OR"
    "With OR, a card alone or a code alone would open the door. Both must be true, which is AND.")
  (wrong "NOT"
    "NOT has only one input. This rule joins two conditions.")
  (hint "Both conditions must be true."))
```

---

```check
(number
  (ask "Out of the 4 rows of an OR gate's truth table, how many have the output 1?")
  (answer 3)
  (wrong-if 1 "That is AND. OR gives 1 whenever at least one input is 1: in 3 of the 4 rows.")
  (wrong-if 2 "Count again: 01, 10 and 11 all have at least one 1.")
  (hint "Only the row 0, 0 gives 0."))
```

So: AND needs both inputs 1, OR needs at least one, NOT turns its input
over, and a truth table lists every case.

# Lecture

## Deciding with wires

A car beeps when someone sits in the front seat and the seat belt is
not buckled. Something inside has to decide that, many times a second.

In a computer, decisions like this are made by tiny circuits called
logic gates. Each one is built from a handful of the tiny switches you
met with bits.

Every calculation a computer does, even adding two numbers, comes down
to gates like these, passing bits along. A whole processor holds a
great many of them.

```figure
(define t (seconds))
(define sit (modulo (floor (/ t 2)) 2))
(define belt (modulo (floor (/ t 4)) 2))
(define beep (* sit (- 1 belt)))
(still
  (frame 40 60 60 80 'ink 1.5)
  (frame 40 140 90 24 'ink 1.5))
(text 70 190 (if (= sit 1) "someone sits" "seat empty") 'centre 'tiny)
(text 70 205 (if (= belt 1) "belt buckled" "belt open") 'centre 'tiny)
(if (= sit 1) (circle 75 110 12 'grey))
(if (= belt 1) (line 50 80 95 150 'ink 3))
(if (>= (said) 1)
  (begin
    (frame 180 80 70 50 'ink 1.5)
    (text 215 110 "gates" 'centre 'small 'bold)
    (arrow 130 105 178 105 'ink 1.5)))
(if (and (>= (said) 1) (= beep 1)) (text 215 160 "BEEP" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 232 "bits in, bits out" 'centre 'small))
```

---

## A gate and its table

A gate has one or more inputs and one output. Each of them is a bit: 0
or 1.

What a gate does is fully described by its truth table. That is a list
of the output for every combination of inputs.

With two inputs, there are four combinations: 0 0, 0 1, 1 0 and 1 1.
Just as two bits make four patterns, the table has four rows. A gate
with three inputs would need eight.

```figure
(still
  (frame 60 70 60 60 'ink 1.5)
  (text 90 105 "gate" 'centre 'small 'bold)
  (line 20 85 60 85 'ink 1.5)
  (line 20 115 60 115 'ink 1.5)
  (line 120 100 160 100 'ink 1.5)
  (text 20 78 "in" 'left 'tiny)
  (text 160 93 "out" 'right 'tiny))
(if (>= (said) 1)
  (begin
    (text 220 50 "A  B   out" 'centre 'small 'bold)
    (for-range 0 4
      (lambda (k)
        (text 220 (+ 74 (* 22 k)) (string-append (sy1-bin k 2) "   ?") 'centre 'body)))))
(if (>= (said) 2) (text 160 220 "2 inputs: 4 rows   3 inputs: 8 rows" 'centre 'small))
```

---

## AND

An AND gate outputs 1 only when both inputs are 1.

Watch it go through the four rows. 0 and 0 give 0. 0 and 1 give 0. 1
and 0 give 0.

Only 1 and 1 give 1. Think of two switches in a line, one after the
other: the lamp lights only if both are closed.

```figure
(define r (if (>= (said) 1) (modulo (floor (/ (seconds) 1.5)) 4) 3))
(define a (sy1-bit r 1))
(define b (sy1-bit r 0))
(sy1-gate 'and 70 70 a b)
(text 90 60 "AND" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 245 50 "A B  AND" 'centre 'small 'bold)
    (for-range 0 4
      (lambda (k)
        (text 245 (+ 74 (* 20 k))
          (string-append (fmt (sy1-bit k 1) 0) " " (fmt (sy1-bit k 0) 0) "   " (if (= k 3) "1" "0"))
          'centre 'body)))
    (frame 200 (+ 59 (* 20 r)) 90 20 'ink 1.5)))
(if (>= (said) 2) (text 160 200 "1 only when both are 1" 'centre 'small 'bold))
```

---

## OR

An OR gate outputs 1 when either input is 1, or both.

So three of its four rows give 1. Only 0 and 0 give 0.

Think of two switches side by side. Closing either one lights the lamp,
and closing both lights it too.

```figure
(define r (modulo (floor (/ (seconds) 1.5)) 4))
(define a (sy1-bit r 1))
(define b (sy1-bit r 0))
(sy1-gate 'or 70 70 a b)
(text 94 60 "OR" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 245 50 "A B  OR" 'centre 'small 'bold)
    (for-range 0 4
      (lambda (k)
        (text 245 (+ 74 (* 20 k))
          (string-append (fmt (sy1-bit k 1) 0) " " (fmt (sy1-bit k 0) 0) "   " (if (= k 0) "0" "1"))
          'centre 'body)))
    (frame 200 (+ 59 (* 20 r)) 90 20 'ink 1.5)))
(if (>= (said) 2) (text 160 200 "1 when at least one is 1" 'centre 'small 'bold))
```

---

## NOT

A NOT gate has only one input. It outputs the opposite: 0 becomes 1,
and 1 becomes 0.

It is also called an inverter. In drawings, the small circle at its tip
means "inverted".

Put two NOT gates in a row, and the bit is turned over twice. What
comes out is what went in.

```figure
(define a (modulo (floor (/ (seconds) 1.5)) 2))
(sy1-gate 'not 70 50 a 0)
(text 92 40 "NOT" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (ring 118 70 9 'warm 1.5)
    (text 118 100 "inverted" 'centre 'tiny)))
(if (>= (said) 2)
  (begin
    (sy1-gate 'not 60 140 a 0)
    (line 142 160 170 160 'ink 1.5)
    (sy1-gate 'not 200 140 (- 1 a) 0)
    (text 160 222 "twice over: back where it began" 'centre 'small)))
```

---

## Or, in everyday words

Here is where people slip. In everyday talk, "or" often means one or
the other, but not both. Tea or coffee?

A gate's OR is not like that. When both inputs are 1, OR gives 1.

So read a truth table, never your guess. Which row is in question? Find
it, and read the output.

```figure
(text 160 50 "tea or coffee?" 'centre 'body)
(text 160 72 "one, not both" 'centre 'small)
(if (>= (said) 1)
  (begin
    (sy1-gate 'or 120 100 1 1)
    (text 144 92 "OR" 'centre 'small 'bold)
    (text 160 170 "both 1: output 1" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 215 "trust the table" 'centre 'small))
```

---

## Gates in a row

The output of one gate can be the input of another. Then you work
along the wires, one gate at a time.

Take an AND gate, followed by a NOT gate. Set both inputs to 1.

The AND gate sees 1 and 1, so it outputs 1.

The NOT gate turns that 1 into 0. So the final answer is 0.

Try every row and you get 1, 1, 1, 0: the AND table turned over. This
pair is so useful that it has its own name: NAND.

```figure
(define r (if (>= (said) 4) (modulo (floor (/ (seconds) 1.5)) 4) 3))
(define a (sy1-bit r 1))
(define b (sy1-bit r 0))
(define m (* a b))
(sy1-gate 'and 60 70 a b)
(line 132 90 170 90 'ink 1.5)
(if (>= (said) 1) (sy1-gate 'not 200 70 m 0))
(if (>= (said) 3) (text 160 170 (string-append "final: " (fmt (- 1 m) 0)) 'centre 'big 'bold))
(if (>= (said) 4) (text 160 215 "out: 1 1 1 0  (NAND)" 'centre 'small))
```

---

## The seat belt, solved

Now back to the car. The beep should sound when someone sits there,
and the belt is not buckled.

"Not buckled" is a NOT gate on the belt's bit. "And" joins it to the
seat's bit with an AND gate.

Someone sits, belt open: 1 and NOT 0. That is 1 and 1, so it beeps. Buckle
the belt, and NOT 1 is 0, so the beep stops.

Two gates, and a safety rule is built into wires.

```figure
(define t (seconds))
(define sit 1)
(define belt (if (>= (said) 2) (modulo (floor (/ t 2)) 2) 0))
(text 20 60 "seat" 'left 'tiny)
(text 20 128 "belt" 'left 'tiny)
(if (>= (said) 1)
  (begin
    (line 20 70 150 70 'ink 1)
    (sy1-gate 'not 80 120 belt 0)
    (sy1-gate 'and 200 60 sit (- 1 belt))
    (line 162 140 170 140 'ink 1.5)
    (line 170 140 170 90 'ink 1.5)))
(if (>= (said) 2)
  (text 160 210 (if (= belt 0) "belt open: beep" "buckled: quiet") 'centre 'body 'bold))
(if (>= (said) 3) (text 160 232 "a rule built from gates" 'centre 'small))
```

---

## In short

A logic gate takes bits in and gives one bit out. Its truth table lists
the output for every case.

AND needs both inputs to be 1. OR needs at least one. NOT turns its one
input over.

Joined together, gates make decisions, and, as you will see, they do
arithmetic too.

Next, the practice: reading gates and their tables.

```figure
(define r (modulo (floor (/ (seconds) 1.5)) 4))
(define a (sy1-bit r 1))
(define b (sy1-bit r 0))
(if (>= (said) 1)
  (begin
    (sy1-gate 'and 60 20 a b)
    (sy1-gate 'or 60 90 a b)
    (sy1-gate 'not 60 160 a 0)
    (text 230 45 "AND: both" 'left 'small)
    (text 230 115 "OR: one" 'left 'small)
    (text 230 185 "NOT: over" 'left 'small)))
(if (= (said) 0) (text 160 120 "bits in, one bit out" 'centre 'body 'bold))
```
