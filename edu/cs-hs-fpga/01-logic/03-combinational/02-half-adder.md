# The half adder

```lesson
(objective "Build a half adder from an XOR and an AND gate and give its sum and carry.")
(minutes 20)
(keywords "combinational circuit" "half adder" "sum bit")
```

Every circuit so far has been a **combinational circuit**: its outputs
depend only on its inputs right now. It has no memory, so the same
inputs always give the same outputs.

The first useful one adds two bits. Adding A + B gives a 2-bit answer:
a **sum bit** S, for the 1s place, and a carry C, for the 2s place.

| A | B | C | S |
| 0 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 |
| 1 | 1 | 1 | 0 |

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 2.1 (combinational circuits) and section 5.2.1 (half adder)")
```

```check
(choice
  (ask "Look at the S column. Which gate gives exactly that output?")
  (right "XOR")
  (wrong "OR"
    "OR gives 1 for 1 1, but S is 0 there, because 1 + 1 is 10. S is 1 only when the bits differ.")
  (wrong "AND"
    "AND matches the carry column, not S.")
  (hint "S is 1 for 01 and 10, and 0 for 00 and 11."))
```

---

## Two gates

S is A XOR B, and C is A AND B. The circuit of these two gates is a
**half adder**. Try all four inputs: the two lamps read as a 2-bit
number, C then S.

```figure
(define a (if (toggle 'a "A") 1 0))
(define b (if (toggle 'b "B") 1 0))
(define s (fp1-out 'xor a b))
(define c (* a b))
(text 14 65 "A" 'body 'bold) (text 14 105 "B" 'body 'bold)
(fp1-wire 28 60 (fp1-ix 'xor 120) 60 a) (dot 60 60) (fp1-wire 60 60 60 140 a) (fp1-wire 60 140 120 140 a)
(fp1-wire 28 100 80 100 b) (dot 80 100) (fp1-wire 80 80 80 160 b)
(fp1-wire 80 80 (fp1-ix 'xor 120) 80 b) (fp1-wire 80 160 120 160 b)
(fp1-gate 'xor 120 50) (fp1-gate 'and 120 130)
(fp1-wire 170 70 230 70 s) (fp1-lamp 244 70 s) (text 270 75 "S" 'body 'bold)
(fp1-wire 170 150 230 150 c) (fp1-lamp 244 150 c) (text 270 155 "C" 'body 'bold)
(text 160 215 (string-append (fmt a 0) " + " (fmt b 0) " = " (fmt c 0) (fmt s 0)) 'centre 'big)
(caption "A half adder: S = A XOR B, C = A AND B")
```

```check
(text
  (ask "A half adder gets A = 1, B = 1. Write its outputs as C then S, two bits.")
  (accept "10") (accept "1 0")
  (wrong-if "01" "That puts the bits the wrong way round, or adds as OR. 1 + 1 is two, 10: the carry C is 1 and the sum S is 0.")
  (wrong-if "11" "S is A XOR B, and 1 XOR 1 is 0. Only the carry is 1.")
  (hint "1 + 1 = 10 in binary."))
```

---

## Why "half"

A half adder adds two bits. But in the middle of a longer sum, each
place must add three: two bits and the carry from the place to its
right. A half adder has no input for that carry. The next lesson adds
it.

```check
(choice
  (ask "Why is a half adder not enough for the 2s place of 0011 + 0001?")
  (right "That place must also add the carry from the 1s place")
  (wrong "It cannot add two 1s"
    "It can: 1 + 1 gives S = 0 and C = 1. The problem is a third bit, the carry coming in.")
  (wrong "Its sum is only one bit"
    "One sum bit per place is right. The trouble is that the 2s place has three bits to add, not two.")
  (hint "How many bits does each middle place add?"))
```

---

## Practice

```example
(example
  (problem "A half adder gets A = 0, B = 1. Find S and C.")
  (step "S = 0 XOR 1 = 1, since the bits differ.")
  (step "C = 0 AND 1 = 0.")
  (answer "S = 1, C = 0: the sum is 01, which is 1."))
```

```check
(number
  (ask "A half adder gets A = 1, B = 0. What is its carry C?")
  (answer 0)
  (wrong-if 1 "1 + 0 is just 1, with nothing to carry. C is A AND B, which is 0.")
  (hint "C = A AND B."))
```

---

```check
(choice
  (ask "Which of these is a combinational circuit?")
  (right "A half adder")
  (wrong "A circuit that remembers the last button pressed"
    "Remembering means its output depends on the past, not only on its inputs now. A combinational circuit has no memory.")
  (hint "Combinational means the outputs depend only on the inputs right now."))
```

```check
(number
  (ask "How many gates does a half adder have?")
  (answer 2)
  (wrong-if 1 "It has two outputs, S and C, and each comes from its own gate: an XOR and an AND.")
  (hint "One gate for S, one for C."))
```

So: a half adder adds two bits with an XOR for the sum and an AND for
the carry, and like every circuit so far, it is combinational.
