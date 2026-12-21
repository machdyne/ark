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

# Lecture

## A table in every block

Last time you saw that an FPGA is a grid of logic blocks, and that a
block can be set to act as a gate. Now: how?

Each block holds tiny memories. Each one stores one bit for every row
of a truth table.

Such a memory is called a look-up table, or LUT for short.

```figure
(still (fp2-box 30 80 80 60 "block"))
(if (>= (said) 1)
  (begin
    (arrow 110 110 140 110 'ink 1.5)
    (fp2-table 150 60 45 '("a" "b" "bit") '(("0" "0" "?") ("0" "1" "?") ("1" "0" "?") ("1" "1" "?")) -1)
    (text 218 160 "one bit per row" 'centre 'small)))
(if (>= (said) 2) (text 160 205 "look-up table: LUT" 'centre 'body 'bold))
```

---

## Inputs pick a row

A LUT's inputs pick a row, the way an address picks a place in memory.
Its output is the bit stored in that row.

Here the LUT stores 0, 0, 0, 1. Watch the inputs step through all four
patterns.

Only the inputs 1 1 pick a row that holds a 1. So this LUT acts as an
AND gate.

```figure
(define r (if (>= (said) 1) (modulo (floor (/ (seconds) 1.5)) 4) 3))
(define outs '("0" "0" "0" "1"))
(fp2-table 40 50 45 '("a" "b" "stored")
  '(("0" "0" "0") ("0" "1" "0") ("1" "0" "0") ("1" "1" "1")) r)
(text 240 80 (string-append "ab = " (fp2-bin r 2)) 'centre 'body)
(text 240 110 "output" 'centre 'small)
(text 240 140 (list-ref outs r) 'centre 'big 'bold)
(if (>= (said) 2) (text 160 200 "this LUT is an AND gate" 'centre 'body 'bold))
```

---

## Storing a gate, slowly

To make a LUT into a gate, write that gate's output for each row. Say
you want an output of 1 when a and b are equal.

List the rows in counting order: 0 0, 0 1, 1 0, 1 1.

Row 0 0: equal, so store 1. Rows 0 1 and 1 0: not equal, so store 0.
Row 1 1: equal, so store 1.

The stored bits are 1, 0, 0, 1. That is the XNOR gate's truth table,
so the LUT is now an XNOR gate.

```figure
(define s (said))
(define st (if (>= s 2) '("1" "0" "0" "1") '("?" "?" "?" "?")))
(still (text 160 35 "1 when a = b" 'centre 'body 'bold))
(if (>= s 1)
  (fp2-table 60 60 50 '("a" "b" "stored")
    (list (list "0" "0" (list-ref st 0)) (list "0" "1" (list-ref st 1))
          (list "1" "0" (list-ref st 2)) (list "1" "1" (list-ref st 3)))
    -1))
(if (>= s 3)
  (begin
    (text 260 110 "XNOR" 'centre 'big 'bold)
    (text 260 135 "1001" 'centre 'body)))
```

---

## It looks up

Here is the common mix-up. A LUT does not hold an AND gate, an OR gate
and an XOR gate, and pick one. There are no gates inside it to choose
from.

It does not work anything out from a formula, either. It just reads
the bit you stored for that row.

So it takes the same time whatever it holds. A LUT set as AND and one
set as XOR answer equally fast.

```figure
(define r (modulo (floor (/ (seconds) 1.5)) 4))
(define s (said))
(still
  (text 75 40 "AND" 'centre 'body 'bold)
  (text 235 40 "XOR" 'centre 'body 'bold))
(fp2-table 30 60 30 '("a" "b" "out") '(("0" "0" "0") ("0" "1" "0") ("1" "0" "0") ("1" "1" "1")) r)
(fp2-table 190 60 30 '("a" "b" "out") '(("0" "0" "0") ("0" "1" "1") ("1" "0" "1") ("1" "1" "0")) r)
(text 160 180
  (cond ((= s 0) "no gates inside")
        ((= s 1) "it reads one stored bit")
        (else "the same time for both"))
  'centre 'body 'bold)
```

---

## A multiplexer inside

How does a LUT read its row? Inside, the stored bits go into a
multiplexer.

The LUT's inputs are the multiplexer's select inputs. They pick which
stored bit passes through to the output.

So a 2-input LUT is just 4 memory bits and a 4-to-1 multiplexer.
Setting up the FPGA fills in those memory bits, along with the routing
switches.

```figure
(define k (modulo (floor (/ (seconds) 1.5)) 4))
(define st '(0 0 0 1))
(still
  (for-range 0 4
    (lambda (i)
      (frame 60 (+ 50 (* 30 i)) 24 24 'ink 1.2)
      (text 72 (+ 67 (* 30 i)) (number->string (list-ref st i)) 'centre 'body 'bold)
      (text 52 (+ 67 (* 30 i)) (fp2-bin i 2) 'right 'small)))
  (path '(150 40 190 60 190 140 150 160 150 40) 'ink 1.5)
  (text 170 104 "mux" 'centre 'small)
  (line 190 100 235 100 'ink 1.5)
  (line 165 195 165 153 'ink 1.5))
(for-range 0 4
  (lambda (i) (line 84 (+ 62 (* 30 i)) 150 (+ 62 (* 30 i)) 'ink (if (= i k) 3 1))))
(text 255 106 (number->string (list-ref st k)) 'centre 'big 'bold)
(if (>= (said) 1) (text 165 210 (string-append "select ab = " (fp2-bin k 2)) 'centre 'small))
(if (>= (said) 2) (text 255 60 "4 bits + mux" 'centre 'small 'bold))
```

---

## Rows double

Each extra input doubles the rows. 2 inputs give 4 rows, 3 inputs give
8, and 4 inputs give 16.

A LUT stores one bit per row, so a 4-input LUT stores 16 bits. Many
FPGAs use 4-input LUTs. The ECP5 family is one of them.

A common slip is to count the inputs, not the rows. A 3-input LUT
stores 8 bits, not 3.

```figure
(define (row y n lab)
  (text 80 (- y 6) lab 'small)
  (for-range 0 n (lambda (i) (frame (+ 80 (* 13 i)) y 11 11 'ink 1))))
(still
  (row 60 4 "2 inputs: 4 rows")
  (row 105 8 "3 inputs: 8 rows")
  (row 150 16 "4 inputs: 16 rows"))
(if (>= (said) 1) (text 160 185 "a 4-input LUT: 16 bits" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 207 "3 inputs: 8 bits, not 3" 'centre 'small))
```

---

## Any function of 4 inputs

Here is why that matters. Every function of 4 inputs, however tangled,
is just some truth table with 16 rows.

Store those 16 bits, and one 4-input LUT is that function. It does not
matter whether it would take one gate or ten.

There are 65,536 different ways to fill 16 bits. So a single 4-input
LUT can be any of 65,536 functions.

```figure
(define (y n)
  (let ((a (fp2-bit n 3)) (b (fp2-bit n 2)) (c (fp2-bit n 1)) (d (fp2-bit n 0)))
    (max (* (max a (- 1 b)) c) (* (- 1 a) b d))))
(still (text 160 45 "Y = (A + B')C + A'BD" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (for-range 0 16
      (lambda (n)
        (let ((x (+ 120 (* 20 (modulo n 4)))) (yy (+ 65 (* 20 (floor (/ n 4))))))
          (if (= (y n) 1) (rect x yy 20 20 'cool))
          (frame x yy 20 20 'ink 1)
          (text (+ x 10) (+ yy 15) (number->string (y n)) 'centre 'small))))
    (text 160 168 "one LUT, 16 stored bits" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "65,536 functions" 'centre 'body 'bold))
```

---

## One output each

A 4-input LUT has one output. So a circuit with 2 outputs needs 2
LUTs.

A full adder has 3 inputs and 2 outputs, sum and carry out. Its 3
inputs fit in one LUT, but its 2 outputs need 2 LUTs, one for each.

A function of more than 4 inputs is too big for one 4-input LUT. It is
split across several.

```figure
(still
  (text 60 128 "a, b, cin" 'centre 'small 'bold)
  (arrow 95 118 150 85 'ink 1.5)
  (arrow 95 134 150 160 'ink 1.5))
(if (>= (said) 1)
  (begin
    (fp2-box-on 150 60 60 50 "LUT")
    (fp2-box-on 150 135 60 50 "LUT")
    (arrow 210 85 240 85 'ink 1.5)
    (arrow 210 160 240 160 'ink 1.5)
    (text 246 89 "sum" 'small)
    (text 246 164 "cout" 'small))
  (begin
    (fp2-box 150 60 60 50 "LUT")
    (fp2-box 150 135 60 50 "LUT")))
(if (>= (said) 2) (text 160 210 "more than 4 inputs: several LUTs" 'centre 'small))
```

---

## In short

A LUT is a tiny memory, one stored bit for each row of a truth table.
Its inputs pick the row, and its output is that bit.

Store a gate's truth table, and the LUT acts as that gate. A 4-input
LUT stores 16 bits, so it can be any function of 4 inputs.

Next, the practice.

```figure
(define r (modulo (floor (/ (seconds) 1.5)) 4))
(fp2-table 40 50 40 '("a" "b" "bit") '(("0" "0" "1") ("0" "1" "0") ("1" "0" "0") ("1" "1" "1")) r)
(text 230 80 "inputs pick a row" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 230 110 "store any table" 'centre 'small)
    (text 230 140 "4 inputs: 16 bits" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 200 "next: practice" 'centre 'body 'bold))
```
