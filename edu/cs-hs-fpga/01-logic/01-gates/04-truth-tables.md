# Truth tables

```lesson
(objective "Write the full truth table of a gate or circuit with 2 or 3 inputs, rows in counting order.")
(minutes 20)
```

A truth table must have one row for every pattern of the inputs, with
none missed and none twice. A fixed order makes sure of that.

With 1 input there are 2 rows: 0 and 1. Each input you add doubles the
number of rows, because every old row now comes once with the new
input at 0 and once at 1. So 2 inputs give 4 rows, and 3 inputs give 8.

```check
(number
  (ask "How many rows has the truth table of a circuit with 3 inputs?")
  (answer 8) (from "2^3")
  (wrong-if 3 "That is one row for each input. A row is a whole pattern of all the inputs, and each input doubles the count.")
  (wrong-if 6 "Each input doubles the number of rows; it does not add 2. 2, then 4, then 8.")
  (hint "2 inputs give 4 rows. Double it once more."))
```

---

## Counting order

Write the rows in this order. The last column goes 0, 1, 0, 1. The
column before it goes in pairs: 0, 0, 1, 1. The first column goes in
fours: 0, 0, 0, 0, 1, 1, 1, 1.

Here is a 3-input AND gate: its output is 1 only when all three
inputs are 1. Set the toggles to see each row.

```figure
(define a (if (toggle 'a "A") 1 0))
(define b (if (toggle 'b "B") 1 0))
(define c (if (toggle 'c "C") 1 0))
(define (row k) (list (fp1-bit k 2) (fp1-bit k 1) (fp1-bit k 0)
  (* (fp1-bit k 2) (fp1-bit k 1) (fp1-bit k 0))))
(fp1-table 20 30 '("A" "B" "C" "out")
  (list (row 0) (row 1) (row 2) (row 3) (row 4) (row 5) (row 6) (row 7))
  (+ (* 4 a) (* 2 b) c))
(path '(220 60 190 60 190 140 220 140) 'ink 1.5)
(arc 220 100 40 -90 90 'ink 1.5)
(fp1-wire 156 80 190 80 a) (fp1-wire 156 100 190 100 b) (fp1-wire 156 120 190 120 c)
(text 150 85 "A" 'small 'right) (text 150 105 "B" 'small 'right) (text 150 125 "C" 'small 'right)
(fp1-wire 260 100 284 100 (* a b c))
(fp1-lamp 298 100 (* a b c))
(caption "A 3-input AND gate and its truth table")
```

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 1.5, multiple-input gates")
```

```check
(text
  (ask "In counting order, the 4th row of a 3-input table (A B C) is which pattern? Type the 3 bits.")
  (accept "011") (accept "0 1 1")
  (wrong-if "100" "That is the 5th row. Rows 1 to 4 all have A = 0: 000, 001, 010, 011.")
  (wrong-if "001" "That is the 2nd row. Count on: 000, 001, 010, 011.")
  (hint "C goes 0 1 0 1, B goes 0 0 1 1, and A stays 0 for the first four rows."))
```

---

## Gates with more inputs

AND, OR, NAND and NOR work the same with more inputs. A 3-input OR
gives 1 when any input is 1. A 3-input NAND gives 0 only when all
three inputs are 1.

```check
(number
  (ask "A 3-input OR gate. In how many of the 8 rows of its truth table is the output 1?")
  (answer 7) (from "2^3 - 1")
  (wrong-if 1 "That is the count for a 3-input AND. OR is 0 only in the row 000, so it is 1 in the other 7.")
  (wrong-if 3 "OR is 1 whenever at least one input is 1, not only when exactly one is.")
  (hint "In which rows is OR 0?"))
```

---

## A rule as a table

```example
(example
  (problem "A vote circuit has 3 inputs. Its output is 1 when at least 2 of them are 1. Write its outputs for the rows 000 to 111.")
  (step "Count the 1s in each row: 000 has 0; 001, 010 and 100 have 1; 011, 101 and 110 have 2; 111 has 3.")
  (step "Rows with 2 or 3 ones give 1: 011, 101, 110, 111.")
  (answer "In counting order the outputs are 0 0 0 1 0 1 1 1."))
```

```check
(number
  (ask "In that vote circuit, what is the output for the row 1 0 0?")
  (answer 0)
  (wrong-if 1 "1 0 0 has only one input at 1. The vote needs at least 2.")
  (hint "Count the 1s in 1 0 0."))
```

---

## Practice

```check
(number
  (ask "How many rows has the truth table of a gate with 4 inputs?")
  (answer 16) (from "2^4")
  (wrong-if 8 "8 is for 3 inputs. A 4th input doubles it.")
  (wrong-if 4 "That is one row per input. Each input doubles the number of rows.")
  (hint "Double 8."))
```

```check
(text
  (ask "Write the 4 outputs of a 2-input NOR gate, rows 00, 01, 10, 11 in order, as 4 bits.")
  (accept "1000") (accept "1 0 0 0")
  (wrong-if "0111" "That is OR. NOR turns each of its outputs over.")
  (wrong-if "0001" "That is AND. NOR is 1 only when both inputs are 0.")
  (hint "NOR is 1 only for 00."))
```

---

```check
(text
  (ask "Write the 8 outputs of a 3-input NAND gate in counting order, as 8 bits.")
  (accept "11111110") (accept "1111 1110")
  (wrong-if "00000001" "That is a 3-input AND. NAND turns every output over.")
  (wrong-if "01111111" "The rows go from 000 at the top to 111 at the bottom. Only the last row, 111, gives 0.")
  (hint "NAND is 0 only when all three inputs are 1: the last row."))
```

So: a truth table has $2^n$ rows for n inputs, written in counting order
so that no pattern is missed.
