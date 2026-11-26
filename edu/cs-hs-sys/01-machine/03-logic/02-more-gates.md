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
