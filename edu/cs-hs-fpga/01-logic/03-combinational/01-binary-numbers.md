# Binary numbers

```lesson
(objective "Read and write 4-bit binary numbers and add them by hand with carries.")
(minutes 25)
(keywords "binary number" "most significant bit" "MSB" "least significant bit" "LSB" "carry (in adding)")
```

To add numbers with gates, you first write numbers as bits.

A **binary number** uses only the digits 0 and 1. As in base ten, each
place is worth more than the one to its right, but each place is worth
twice as much, not ten times. In 4 bits the places are worth 8, 4, 2
and 1.

So 1011 is 8 + 0 + 2 + 1 = 11. Tick the bits to make other numbers.

```figure
(define b3 (if (toggle 'b3 "8") 1 0))
(define b2 (if (toggle 'b2 "4") 1 0))
(define b1 (if (toggle 'b1 "2") 1 0))
(define b0 (if (toggle 'b0 "1") 1 0))
(define v (+ (* 8 b3) (* 4 b2) (* 2 b1) b0))
(define (box k b)
  (let ((x (+ 60 (* k 50))))
    (if (= b 1) (rect (+ x 1) 61 38 38 'ink))
    (frame x 60 40 40 'ink 1.5)
    (text (+ x 20) 87 (fmt b 0) 'centre 'big (if (= b 1) 'paper 'ink))
    (text (+ x 20) 50 (fmt (list-ref '(8 4 2 1) k) 0) 'centre 'small)))
(box 0 b3) (box 1 b2) (box 2 b1) (box 3 b0)
(text 80 125 "MSB" 'centre 'tiny) (text 230 125 "LSB" 'centre 'tiny)
(text 160 170 (string-append (fp1-bin v 4) " = " (fmt v 0)) 'centre 'big)
(caption "A 4-bit binary number and its value")
```

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 1.4, number systems")
```

```check
(number
  (ask "What is the binary number 0110 in base ten?")
  (answer 6) (from "4 + 2")
  (wrong-if 110 "That reads the digits as base ten. In binary, the places are worth 8, 4, 2 and 1.")
  (wrong-if 3 "That reads the places from the left as 1, 2, 4, 8. The rightmost place is worth 1.")
  (hint "Add the place values where there is a 1: 4 and 2."))
```

---

## The ends of a number

The leftmost bit, worth the most, is the **most significant bit**, or
**MSB**. The rightmost bit, worth 1, is the **least significant bit**,
or **LSB**.

4 bits make 16 patterns, so they hold the numbers 0 to 15. The largest
is 1111, which is 8 + 4 + 2 + 1 = 15.

```check
(number
  (ask "What is the largest number 4 bits can hold?")
  (answer 15) (from "8 + 4 + 2 + 1")
  (wrong-if 16 "4 bits make 16 patterns, but one of them is 0000. So they reach 0 to 15.")
  (hint "1111 in base ten."))
```

```check
(text
  (ask "Write 9 as a 4-bit binary number.")
  (accept "1001")
  (wrong-if "0110" "That is 6: 4 + 2. 9 is 8 + 1.")
  (wrong-if "1100" "That is 12: 8 + 4. 9 is 8 + 1.")
  (hint "Which place values add up to 9?"))
```

---

## Adding bits

Bits add like digits, with these four facts:

- 0 + 0 = 0
- 0 + 1 = 1
- 1 + 1 = 10, which is 2: write 0 and carry 1
- 1 + 1 + 1 = 11, which is 3: write 1 and carry 1

A **carry** is the 1 that moves to the next place on the left, as when
9 + 1 carries in base ten.

```check
(choice
  (ask "In binary, what is 1 + 1?")
  (right "0, with a carry of 1: 10")
  (wrong "2"
    "There is no digit 2 in binary. Two is written 10: a 0 in the 1s place and a carry into the 2s place.")
  (wrong "1"
    "That is OR. Adding 1 and 1 gives two, written 10.")
  (hint "Two in binary is 10."))
```

---

## A worked sum

```example
(example
  (problem "Add 0101 + 0011 (5 + 3).")
  (step "1s place: 1 + 1 = 10. Write 0, carry 1.")
  (step "2s place: 0 + 1 + carry 1 = 10. Write 0, carry 1.")
  (step "4s place: 1 + 0 + carry 1 = 10. Write 0, carry 1.")
  (step "8s place: 0 + 0 + carry 1 = 1. Write 1.")
  (answer "1000, which is 8."))
```

```example
(example
  (problem "Add 0110 + 0111 (6 + 7).")
  (step "1s place: 0 + 1 = 1. Write 1, no carry.")
  (step "2s place: 1 + 1 = 10. Write 0, carry 1.")
  (step "4s place: 1 + 1 + carry 1 = 11. Write 1, carry 1.")
  (step (text (ask "8s place: 0 + 0 + carry 1. What is the whole sum, in 4 bits?") (accept "1101")
    (wrong-if "0101" "The carry into the 8s place makes it 1, not 0.")))
  (answer "1101, which is 13."))
```

---

## Practice

```check
(text
  (ask "Add 0011 + 0001. Write the 4-bit sum.")
  (accept "0100") (accept "100")
  (wrong-if "0012" "There is no 2 in binary. 1 + 1 is 10: write 0 and carry 1.")
  (wrong-if "0010" "The 2s place gets 1 + the carry 1, which is 10 again: write 0 and carry once more.")
  (hint "3 + 1 = 4. What is 4 in binary?"))
```

```check
(number
  (ask "What is 1100 in base ten?")
  (answer 12) (from "8 + 4")
  (wrong-if 3 "That reads the bits from the right as the big end. The left bit is the MSB, worth 8.")
  (hint "8 + 4."))
```

---

```check
(choice
  (ask "Which bit of 1000 is the 1?")
  (right "The MSB")
  (wrong "The LSB"
    "The LSB is the rightmost bit, worth 1. In 1000 it is 0; the 1 is at the left end.")
  (hint "Most significant means worth the most."))
```

So: in binary each place is worth twice the one to its right, and adding
works as in base ten, with a carry whenever a place reaches 2.
