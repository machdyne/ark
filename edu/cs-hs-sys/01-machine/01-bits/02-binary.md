# Reading binary

```lesson
(objective "Read a binary number using place values.")
(standards "3A-DA-09")
(minutes 20)
(keywords "binary" "decimal" "base (of numbers)")
```

You read a row of bits as a number the same way you read ordinary
numbers: each place has a value.

Ordinary numbers are written in **decimal**, or **base** 10: there are
ten digits, and each place is worth ten times the place to its right.
In 352, the 3 means 3 hundreds, the 5 means 5 tens and the 2 means 2
ones.

```sources
(source "Timeless Computing (docs/tc.md), Information: Counting in Binary")
```

```check
(number
  (ask "In the decimal number 4,705, what is the 7 worth?")
  (answer 700) (from "7 * 100")
  (wrong-if 7 "The 7 is in the hundreds place, so it is worth 7 hundreds.")
  (wrong-if 70 "Count the places from the right: ones, tens, hundreds. The 7 is third.")
  (hint "Ones, tens, hundreds, thousands: which place is the 7 in?"))
```

---

## Base 2

**Binary** is base 2. It has two digits, 0 and 1, so each place is
worth twice the place to its right: 1, 2, 4, 8, 16, 32, 64, 128.

To read a binary number, add the values of the places that hold a 1.

Move the slider and watch the sum.

```figure
(define n (slider 'n 0 255 140 "Number" 1))
(sy1-bits 28 70 8 n 32 #t)
(define s (let loop ((i 7) (acc ""))
  (if (< i 0) acc
      (loop (- i 1) (if (= 1 (sy1-bit n i))
        (string-append acc (if (string=? acc "") "" " + ") (fmt (expt 2 i) 0)) acc)))))
(text 160 140 (if (string=? s "") "0" s) 'centre 'small)
(text 160 170 (string-append "= " (fmt n 0)) 'centre 'big 'bold)
(caption "Add the place values of the 1 bits.")
```

```check
(number
  (ask "What is the binary number 1010 in decimal?")
  (answer 10) (from "8 + 2")
  (wrong-if 1010 "That reads the digits as decimal. In binary the places are worth 8, 4, 2 and 1.")
  (wrong-if 2 "Two digits are 1, but each is worth its place: 8 and 2.")
  (hint "The places from the left are worth 8, 4, 2, 1. Add the ones with a 1."))
```

---

## A worked example

```example
(example
  (problem "Read 1000 1100 as a decimal number.")
  (step "The places from the left are worth 128, 64, 32, 16, 8, 4, 2, 1.")
  (step "The 1s are in the 128, 8 and 4 places.")
  (step "128 + 8 + 4 = 140.")
  (answer "1000 1100 is 140."))
```

A space after every 4 bits only makes the number easier to read. It
does not change it.

```check
(number
  (ask "What is 0011 0110 in decimal?")
  (answer 54) (from "32 + 16 + 4 + 2")
  (wrong-if 108 "That reads the places one step too far left. The rightmost place is worth 1, so the first 1 from the left here is worth 32.")
  (wrong-if 4 "That counts the 1s. Each 1 is worth the value of its place.")
  (hint "The 1s are in the 32, 16, 4 and 2 places."))
```

---

## Odd or even?

Every place except the rightmost is worth an even amount. So a binary
number is odd exactly when its rightmost bit is 1.

```check
(choice
  (ask "Which of these binary numbers is odd?")
  (right "1101 0011")
  (wrong "1111 1110"
    "It has many 1s, but its rightmost bit is 0. All the other places are even, so the number is even.")
  (wrong "1000 0000"
    "Only the 128 place is 1, and 128 is even.")
  (hint "Look only at the rightmost bit."))
```

---

## Practice

```check
(number
  (ask "What is 1111 in decimal?")
  (answer 15) (from "8 + 4 + 2 + 1")
  (wrong-if 1111 "That reads it as decimal. In binary the four places are worth 8, 4, 2, 1.")
  (wrong-if 16 "16 would be 1 0000, five bits. 1111 is one less: 8 + 4 + 2 + 1.")
  (hint "Add 8, 4, 2 and 1."))
```

---

```check
(number
  (ask "What is 1000 0001 in decimal?")
  (answer 129) (from "128 + 1")
  (wrong-if 2 "Two bits are 1, but they are in the 128 place and the 1 place.")
  (wrong-if 81 "That reads each group of 4 as a decimal digit. Use the place values 128 down to 1.")
  (hint "The leftmost of 8 bits is worth 128."))
```

So: in binary each place is worth twice the one to its right, and you
read a number by adding the places that hold a 1.
