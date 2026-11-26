# Look-up tables

```lesson
(objective "Fill in a LUT's table so that it acts as a given gate, and say why one 4-input LUT can be any function of 4 inputs.")
(minutes 20)
(keywords "look-up table" "LUT")
```

An FPGA's logic blocks hold no fixed gates. Each holds small memories
that can stand in for any gate.

A **look-up table**, or **LUT**, is a tiny memory with one stored bit
for each row of a truth table. Its inputs pick a row, like an address,
and its output is the bit stored in that row. Store a gate's truth
table in it, and it acts as that gate.

```figure
(define g (choice 'gate '("AND" "OR" "XOR" "NAND") "Stored"))
(define a (if (toggle 'a "a") 1 0))
(define b (if (toggle 'b "b") 1 0))
(define outs (list-ref '(("0" "0" "0" "1") ("0" "1" "1" "1") ("0" "1" "1" "0") ("1" "1" "1" "0")) g))
(define row (+ (* 2 a) b))
(fp2-table 40 40 50 '("a" "b" "stored")
  (list (list "0" "0" (list-ref outs 0)) (list "0" "1" (list-ref outs 1))
        (list "1" "0" (list-ref outs 2)) (list "1" "1" (list-ref outs 3))) row)
(text 250 90 "output" 'centre 'small)
(text 250 115 (list-ref outs row) 'centre 'big 'bold)
(caption (string-append "A 2-input LUT holding " (list-ref '("AND" "OR" "XOR" "NAND") g)))
```

```sources
(source "Timeless Computing (docs/tc.md), Inside an FPGA: Look-Up Tables")
```

```check
(choice
  (ask "A 2-input LUT stores 0, 1, 1, 1 in its rows for ab = 00, 01, 10, 11. Which gate is it?")
  (right "OR")
  (wrong "AND" "AND gives 1 only when both inputs are 1: the stored bits would be 0, 0, 0, 1.")
  (wrong "XOR" "XOR gives 0 when both inputs are 1. Here row 11 stores 1.")
  (hint "Read the output for each row and find the gate with that truth table."))
```

---

## Storing a gate

To make a LUT into a gate, you write that gate's output for each row.
The LUT does not compute anything. It looks up the answer you stored.

```check
(text
  (ask "You want a 2-input LUT to act as NOR. Write its 4 stored bits for ab = 00, 01, 10, 11, in that order, with no spaces.")
  (accept "1000")
  (wrong-if "0111" "0111 is OR. NOR is NOT OR, so every bit flips.")
  (wrong-if "0001" "0001 is AND. NOR gives 1 only when both inputs are 0.")
  (hint "NOR is 1 only when no input is 1.")
  (hint "Only row 00 stores a 1."))
```

---

## Any function of 4 inputs

FPGAs often use 4-input LUTs. 4 inputs make $2^4 = 16$ rows, so the
LUT stores 16 bits. Every function of 4 inputs is just some truth
table of 16 rows. So one 4-input LUT can be any of them, and it takes
the same time whichever it is.

```sources
(source "Timeless Computing (docs/tc.md), Inside an FPGA: Look-Up Tables")
```

```check
(number
  (ask "How many bits does a 3-input LUT store?")
  (answer 8) (from "2^3")
  (wrong-if 3 "3 is the number of inputs. The LUT stores one bit for each row of the truth table.")
  (wrong-if 6 "Each extra input doubles the rows, so 3 inputs give 2 * 2 * 2 rows.")
  (hint "One bit for each row. How many rows does a 3-input truth table have?"))
```

---

## More than one output

A 4-input LUT, like the ECP5's, has one output. A circuit with 2
outputs needs 2 such LUTs. A full
adder has 3 inputs and 2 outputs, sum and carry out, so it takes 2
LUTs: one for each output.

```sources
(source "Timeless Computing (docs/tc.md), Inside an FPGA: Look-Up Tables")
```

```check
(number
  (ask "A 2-to-4 decoder has 2 inputs and 4 outputs. How many 4-input LUTs does it need, at least?")
  (answer 4)
  (wrong-if 1 "One LUT has only one output. Each of the 4 outputs needs a LUT of its own.")
  (wrong-if 2 "The 2 inputs fit easily in one LUT, but outputs count here: one LUT per output.")
  (hint "Count the outputs, not the inputs."))
```

---

## Worked example

```example
(example
  (problem "Fill a 2-input LUT so that its output is 1 when a is 1 and b is 0, and 0 otherwise.")
  (step "List the rows in counting order: ab = 00, 01, 10, 11.")
  (step "Only row 10 has a = 1 and b = 0, so it stores 1.")
  (step "Every other row stores 0.")
  (answer "The stored bits are 0, 0, 1, 0."))
```

```example
(example
  (problem "Fill a 2-input LUT so that its output equals a, whatever b is.")
  (step "List the rows: ab = 00, 01, 10, 11.")
  (step "The output copies a, so rows with a = 0 store 0 and rows with a = 1 store 1.")
  (step (text (ask "Write the 4 stored bits, in row order, with no spaces.") (accept "0011")
    (wrong-if "0101" "0101 copies b. Here the output copies a, the first input.")))
  (answer "The stored bits are 0, 0, 1, 1."))
```

---

## Practice

```check
(choice
  (ask "Why can a LUT stand in for a gate it has never seen before?")
  (right "Any gate is a truth table, and the LUT just stores that table")
  (wrong "The LUT holds one of each kind of gate inside"
    "There are no gates to choose from inside it. It stores one bit for each row and outputs the bit its inputs pick.")
  (wrong "It works the answer out each time from a formula"
    "A LUT does not calculate. It looks up the bit stored for the row its inputs pick.")
  (hint "What does a LUT store?"))
```

```check
(number
  (ask "A function has 6 inputs. How many rows does its truth table have?")
  (answer 64) (from "2^6")
  (wrong-if 16 "16 is the rows for 4 inputs. Each extra input doubles them: 32, then 64.")
  (wrong-if 12 "Rows double with each input; they do not grow by 2 each time.")
  (hint "2 to the power 6."))
```

```check
(choice
  (ask "A 4-input LUT is set as AND of all 4 inputs, and another as XOR of 2 inputs. Which gives its output faster?")
  (right "Both take the same time")
  (wrong "The XOR, because it uses fewer inputs"
    "A LUT looks up one stored bit whatever function it holds, so the time is the same.")
  (wrong "The AND, because AND is a simpler gate"
    "Inside a LUT there is no AND or XOR gate, only a stored table, read the same way for both.")
  (hint "What does a LUT do to find its output?"))
```

---

So: a LUT stores a truth table, one bit a row, and its inputs choose
the row; that is why it can be any function of its inputs.
