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
