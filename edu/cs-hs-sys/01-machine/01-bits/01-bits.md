# Bits

```lesson
(objective "Say what a bit is and how many patterns n bits make.")
(standards "3A-DA-09")
(minutes 15)
(keywords "bit")
```

Everything inside a computer is stored as patterns of two states. A
wire in a computer is either high or low: it carries a high voltage or
a low one, and nothing in between counts.

A single high-or-low value is a **bit**. You write it as 1 or 0. One bit can answer one yes-or-no question: is the
key pressed, is this dot on the screen lit?

Computers use two states rather than ten because two are the easiest
to tell apart reliably, even when the voltage wobbles a little.

```sources
(source "Timeless Computing (docs/tc.md), Information: Bits")
```

```check
(choice
  (ask "How many different values can one bit hold?")
  (right "2: a 0 or a 1")
  (wrong "10: the digits 0 to 9"
    "A bit is not an ordinary digit. It has only two states, high and low, written 1 and 0.")
  (wrong "1"
    "A bit always holds one value at a time, but there are two values it can hold: 0 and 1.")
  (hint "Think of a wire: it is either high or low."))
```

---

## Two bits, three bits

With 2 bits you can make 4 patterns: 00, 01, 10 and 11. Add a third
bit and each of those 4 patterns can end in 0 or in 1, so you get 8.

Each extra bit doubles the count. So n bits make $2^n$ patterns.

Move the slider to change the number of bits.

```figure
(define n (slider 'n 1 4 2 "Bits" 1))
(define c (expt 2 n))
(for-range 0 c
  (lambda (k)
    (let ((col (modulo k 4)) (row (floor (/ k 4))))
      (text (+ 40 (* 76 col)) (+ 40 (* 28 row)) (sy1-bin k n) 'left 'body))))
(text 160 190 (string-append (fmt n 0) (if (= n 1) " bit makes " " bits make ") (fmt c 0) " patterns") 'centre 'body 'bold)
(caption "Each extra bit doubles the number of patterns.")
```

```check
(number
  (ask "How many different patterns can 3 bits make?")
  (answer 8) (from "2^3")
  (wrong-if 6 "That is 3 + 3 or 3 x 2. Each bit doubles the count: 2 x 2 x 2.")
  (wrong-if 3 "3 is the number of bits. Each one doubles the number of patterns, starting from 1.")
  (hint "Start with 1 and double it once for each bit."))
```

---

## Doubling

Each new bit doubles the patterns, so the counts grow fast:

| Bits | Patterns |
|---|---|
| 1 | 2 |
| 4 | 16 |
| 8 | 256 |
| 16 | 65,536 |

```check
(number
  (ask "How many different patterns can 5 bits make?")
  (answer 32) (from "2^5")
  (wrong-if 25 "That is 5 x 5. The rule is doubling once per bit: 2 x 2 x 2 x 2 x 2.")
  (wrong-if 10 "That is 5 x 2, which adds 2 for each bit. Each bit doubles the count instead.")
  (hint "4 bits make 16. One more bit doubles that."))
```

---

## How many bits do you need?

To give every one of a set of things its own pattern, you need enough
bits for at least that many patterns.

```example
(example
  (problem "How many bits do you need to give each of 26 letters its own pattern?")
  (step "4 bits make 16 patterns. That is too few for 26.")
  (step "5 bits make 32 patterns. That is enough.")
  (answer "5 bits."))
```

```check
(number
  (ask "A traffic light shows one of 3 states: red, yellow or green. What is the smallest number of bits that can store which state it is in?")
  (answer 2)
  (wrong-if 3 "3 bits make 8 patterns, more than you need. 2 bits make 4 patterns, which is enough for 3 states.")
  (wrong-if 1 "1 bit makes only 2 patterns, so it cannot tell 3 states apart.")
  (hint "How many patterns do 1 bit and 2 bits make?"))
```

---

```check
(choice
  (ask "A program needs a different pattern for each of 100 students. Which is the fewest bits that works?")
  (right "7 bits" (true "2^7 >= 100"))
  (wrong "6 bits" (false "2^6 >= 100")
    "6 bits make only 64 patterns, so some students would have to share one.")
  (wrong "100 bits"
    "One bit per student would work, but it wastes bits. 7 bits already make 128 patterns.")
  (wrong "10 bits"
    "10 bits make 1,024 patterns, far more than needed. Fewer bits are enough.")
  (hint "Double from 2 until you pass 100: 2, 4, 8, 16, 32, 64, 128."))
```

So: a bit is a 0 or a 1, and n bits make $2^n$ different patterns.
