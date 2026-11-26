# NAND, NOR, XOR and XNOR

```lesson
(objective "Say what NAND, NOR, XOR and XNOR gates output and recognize their symbols.")
(minutes 20)
(keywords "NAND gate" "NOR gate" "XOR gate" "XNOR gate" "bubble (on a gate)")
```

Four more gates complete the set. The first two are AND and OR with
their output turned over.

A **NAND gate** (not AND) is an AND gate followed by a NOT. Its output
is 0 only when both inputs are 1. Its symbol is the AND shape with a
small circle on the output. That circle is a **bubble**: on a gate
symbol, it always means "turned over".

```figure
(fp1-demo 'nand (if (toggle 'a "A") 1 0) (if (toggle 'b "B") 1 0))
(caption "A NAND gate: 0 only when A and B are both 1.")
```

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 1.5, logic gates")
```

```check
(choice
  (ask "A NAND gate has A = 1 and B = 0. What is its output?")
  (right "1")
  (wrong "0"
    "AND of 1 and 0 is 0, and the bubble turns it over to 1. NAND is 0 only for 1 and 1.")
  (hint "Work out AND first, then turn it over."))
```

---

## NOR

A **NOR gate** (not OR) is an OR gate followed by a NOT: the OR shape
with a bubble. Its output is 1 only when both inputs are 0.

```figure
(fp1-demo 'nor (if (toggle 'a "A") 1 0) (if (toggle 'b "B") 1 0))
(caption "A NOR gate: 1 only when A and B are both 0.")
```

```check
(choice
  (ask "A NOR gate has A = 0 and B = 1. What is its output?")
  (right "0")
  (wrong "1"
    "OR of 0 and 1 is 1, and the bubble turns it over to 0. NOR is 1 only when both inputs are 0.")
  (hint "OR first, then turn it over."))
```

---

## XOR

An **XOR gate** (exclusive OR) outputs 1 when its inputs are
different, and 0 when they are the same. It is the "one or the other,
but not both" kind of or. Its symbol is the OR shape with a second
curve behind its back.

```figure
(fp1-demo 'xor (if (toggle 'a "A") 1 0) (if (toggle 'b "B") 1 0))
(caption "An XOR gate: 1 when A and B are different.")
```

```check
(choice
  (ask "An XOR gate has A = 1 and B = 1. What is its output?")
  (right "0")
  (wrong "1"
    "That is what OR gives. XOR is exclusive: when both inputs are 1, they are the same, and its output is 0.")
  (hint "Are the two inputs different?"))
```

---

## XNOR

An **XNOR gate** is an XOR with a bubble: it outputs 1 when its inputs
are the same. So it tells you whether two bits are equal.

```figure
(define g (list-ref '(xnor xor nand nor) (choice 'g '("XNOR" "XOR" "NAND" "NOR") "Gate")))
(fp1-demo g (if (toggle 'a "A") 1 0) (if (toggle 'b "B") 1 0))
```

```check
(choice
  (ask "Which gate gives 1 exactly when its two inputs are equal?")
  (right "XNOR")
  (wrong "XOR"
    "XOR is the other way round: 1 when the inputs differ. XNOR adds a bubble, so it is 1 when they are the same.")
  (wrong "AND"
    "AND is 1 for 1 1, but 0 for 0 0, although 0 and 0 are equal too.")
  (wrong "NOR"
    "NOR is 1 for 0 0, but 0 for 1 1, although 1 and 1 are equal too.")
  (hint "Equal means 0 0 or 1 1. Use the figure: which gate lights the lamp for both?"))
```

---

## The six gates

| Inputs A B | AND | OR | NAND | NOR | XOR |
| 0 0 | 0 | 0 | 1 | 1 | 0 |
| 0 1 | 0 | 1 | 1 | 0 | 1 |
| 1 0 | 0 | 1 | 1 | 0 | 1 |
| 1 1 | 1 | 1 | 0 | 0 | 0 |

With NOT, these are the six gates you meet everywhere.

```example
(example
  (problem "A gate gives 1, 0, 0, 0 for the inputs 00, 01, 10, 11. Which gate is it?")
  (step "It is 1 only for 00, when both inputs are 0.")
  (step "OR would give 0, 1, 1, 1. This is exactly that, turned over.")
  (answer "A NOR gate."))
```

```check
(choice
  (ask "A gate gives 0, 1, 1, 0 for the inputs 00, 01, 10, 11. Which gate is it?")
  (right "XOR")
  (wrong "OR"
    "OR gives 1 for 11 too. This gate gives 0 there: it is 1 only when the inputs differ.")
  (wrong "NAND"
    "NAND gives 1 for 00. This gate gives 0 for 00.")
  (hint "For which rows are the two inputs different?"))
```

---

## Practice

```check
(number
  (ask "A NAND gate has A = 0 and B = 0. What is its output?")
  (answer 1)
  (wrong-if 0 "AND of 0 and 0 is 0, and the bubble turns it into 1.")
  (hint "NAND is 0 only when both inputs are 1."))
```

```check
(number
  (ask "An XOR gate has A = 0 and B = 1. What is its output?")
  (answer 1)
  (wrong-if 0 "The inputs are different, so XOR gives 1.")
  (hint "Are A and B different?"))
```

---

```check
(choice
  (ask "A gate symbol has the AND shape and a bubble on its output. Which gate is it?")
  (right "NAND")
  (wrong "NOR"
    "NOR has the OR shape, curved at the back. The flat back and round front are the AND shape.")
  (wrong "AND"
    "The bubble turns the output over, so this is not a plain AND.")
  (hint "Shape first, then what the bubble does."))
```

So: NAND and NOR are AND and OR turned over, XOR is 1 when the inputs
differ, and XNOR when they are the same.
