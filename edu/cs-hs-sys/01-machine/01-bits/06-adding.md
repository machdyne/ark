# Adding in binary

```lesson
(objective "Add binary numbers with carries, and explain overflow in a fixed number of bits.")
(standards "3A-DA-09")
(minutes 25)
(keywords "carry (in adding)" "overflow")
```

You add binary numbers column by column from the right, just as you
add decimal numbers. A column adds two bits, and sometimes a carry
too, so the only sums are:

| Sum | Result |
|---|---|
| 0 + 0 | 0 |
| 0 + 1 | 1 |
| 1 + 1 | 10: write 0, carry 1 |
| 1 + 1 + 1 | 11: write 1, carry 1 |

A **carry** is the 1 you move into the next column to the left, when a
column's sum is too big for one digit.

```sources
(source "Timeless Computing (docs/tc.md), Digital Logic: Combinational Circuits")
```

```check
(text
  (ask "What is 1 + 1 in binary?")
  (accept "10") (accept "010")
  (wrong-if "2" "2 is right as a number, but binary has no digit 2. Two is written 10: one two and no ones.")
  (wrong-if "11" "11 is three. 1 + 1 is two, which is 10 in binary.")
  (hint "Two in binary is one 2 and no 1s."))
```

---

## A worked sum

```example
(example
  (problem "Add 0110 and 0111 (6 and 7).")
  (step "Right column: 0 + 1 = 1. Write 1.")
  (step "Next: 1 + 1 = 10. Write 0, carry 1.")
  (step "Next: 1 + 1 + the carry 1 = 11. Write 1, carry 1.")
  (step "Left column: 0 + 0 + the carry 1 = 1. Write 1.")
  (answer "0110 + 0111 = 1101, which is 13."))
```

```check
(text
  (ask "Add 0101 and 0011, in 4 bits.")
  (accept "1000")
  (wrong-if "0110" "That adds each column without carrying. 1 + 1 in the right column is 10: write 0 and carry 1 to the next column.")
  (wrong-if "8" "8 is right as a decimal number. Write it in 4 bits.")
  (hint "This is 5 + 3. Each column of 1 + 1 makes a carry."))
```

---

## Overflow

In a computer, a number has a fixed number of bits. If a sum needs one
more bit than there is room for, that top carry is lost. This is
**overflow**: the result wraps round to a small number, as a car's
distance meter goes back to 0 after its highest reading.

Move the sliders. The 4-bit result wraps round past 15.

```figure
(define a (slider 'a 0 15 12 "A" 1))
(define b (slider 'b 0 15 5 "B" 1))
(define s (+ a b))
(define r (modulo s 16))
(text 60 40 "A" 'right 'body 'bold)
(sy1-bits 80 20 4 a 30 #f)
(text 60 90 "B" 'right 'body 'bold)
(sy1-bits 80 70 4 b 30 #f)
(line 70 112 210 112 'ink 2)
(sy1-bits 80 120 4 r 30 #f)
(if (> s 15) (text 60 140 "1" 'right 'body 'bold))
(text 250 40 (fmt a 0) 'left 'body)
(text 250 90 (fmt b 0) 'left 'body)
(text 250 140 (fmt r 0) 'left 'body 'bold)
(text 160 190 (if (> s 15) (string-append "overflow: " (fmt s 0) " does not fit in 4 bits") "no overflow") 'centre 'small 'bold)
(caption "The carry out of the left column is lost.")
```

```sources
(source "Timeless Computing (docs/tc.md), Information: Overflow")
```

```check
(number
  (ask "In 4 bits, what is 1100 + 0101 (12 + 5)? Give the 4-bit result in decimal.")
  (answer 1) (from "12 + 5 - 16")
  (wrong-if 17 "17 needs 5 bits: 1 0001. Only 4 bits are kept, so the top 1 is lost.")
  (hint "12 + 5 = 17. A 4-bit number cannot go above 15, so 16 is lost."))
```

---

## Overflow in a byte

In 8 bits, 255 + 1 gives 0: every bit carries, and the last carry is
lost. In general, when an 8-bit sum is 256 or more, it keeps only what
is left after taking away 256.

```check
(number
  (ask "Two 8-bit numbers, 200 and 100, are added and the result is kept in 8 bits. What is kept?")
  (answer 44) (from "200 + 100 - 256")
  (wrong-if 300 "300 needs 9 bits. In 8 bits the 256 place is lost: 300 - 256.")
  (wrong-if 255 "The result does not stop at the largest value. It wraps round to the bottom and keeps counting.")
  (hint "Take 256 away from 300."))
```

---

## Practice

```check
(text
  (ask "Add 1011 and 0001, in 4 bits.")
  (accept "1100")
  (wrong-if "1010" "1 + 1 in the right column is 10: write 0 and carry the 1 left.")
  (hint "11 + 1 = 12."))
```

---

```check
(choice
  (ask "A 16-bit counter is at 65,535 and counts up by 1. What does it hold now?")
  (right "0")
  (wrong "65,536"
    "65,536 needs a 17th bit. In 16 bits every bit carries and the last carry is lost.")
  (wrong "65,535"
    "The counter does not stop at its largest value. Adding 1 wraps it round.")
  (hint "65,535 is all 16 bits set to 1."))
```

So: binary adds column by column with carries, and when a sum does not
fit in its bits, the top carry is lost and the result wraps round.
