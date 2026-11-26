# Negative numbers

```lesson
(objective "Read 8-bit signed numbers in two's complement.")
(standards "3A-DA-09")
(minutes 20)
(keywords "two's complement" "signed (number)" "unsigned (number)")
```

A row of bits has no minus sign of its own: it is only a pattern. To
hold negative numbers, nearly every computer uses one rule, called
**two's complement**: the most significant bit counts as negative.

In 8 bits, the leftmost place is worth -128 instead of +128. The other
places are worth what they always were.

```sources
(source "Timeless Computing (docs/tc.md), Information: Negative Numbers")
```

```check
(number
  (ask "In 8-bit two's complement, what is 1000 0000?")
  (answer -128)
  (wrong-if 128 "128 is what these bits mean with every place positive. In two's complement the leftmost place is worth -128.")
  (wrong-if 0 "The leftmost bit is 1, so its place counts: -128, and nothing else is added.")
  (hint "Only the leftmost bit is 1, and it is worth -128."))
```

---

## Signed and unsigned

Read with the leftmost place negative, a number is **signed**. Read
with every place positive, as before, it is **unsigned**. The bits are
the same; only the reading differs.

Move the slider: the same 8 bits, read both ways.

```figure
(define n (slider 'n 0 255 246 "Bits" 1))
(define s (if (>= n 128) (- n 256) n))
(sy1-bits 28 60 8 n 32 '("-128" "64" "32" "16" "8" "4" "2" "1"))
(text 160 130 (string-append "unsigned: " (fmt n 0)) 'centre 'body)
(text 160 165 (string-append "signed: " (fmt s 0)) 'centre 'big 'bold)
(caption "Signed: the leftmost bit is worth -128.")
```

```check
(number
  (ask "What is the largest signed 8-bit number?")
  (answer 127) (from "64 + 32 + 16 + 8 + 4 + 2 + 1")
  (wrong-if 255 "255 is the largest unsigned number. In a signed number a leftmost 1 makes it negative, so the largest is 0111 1111.")
  (wrong-if 128 "128 would need the leftmost bit, which is worth -128 when signed.")
  (hint "Keep the leftmost bit 0 and set all the others."))
```

---

## The range

So 8 bits hold 0 to 255 unsigned, or -128 to 127 signed. Both are 256
numbers. A signed number is negative exactly when its leftmost bit is
1.

```check
(choice
  (ask "Which of these signed 8-bit numbers is negative?")
  (right "1000 1111")
  (wrong "0111 1111"
    "Its leftmost bit is 0, so nothing negative is added: it is 127, the largest signed byte.")
  (wrong "0000 0001"
    "A 1 at the right end is worth +1. Only the leftmost bit carries the -128.")
  (hint "Look only at the leftmost bit."))
```

---

## Reading a negative number

Add the places as usual, with -128 for the leftmost one.

```example
(example
  (problem "Read 1111 0110 as a signed 8-bit number.")
  (step "The leftmost bit is worth -128.")
  (step "The other 1s are worth 64 + 32 + 16 + 4 + 2 = 118.")
  (step "-128 + 118 = -10.")
  (answer "1111 0110 is -10."))
```

```check
(number
  (ask "What is 1001 0000 as a signed 8-bit number?")
  (answer -112) (from "-128 + 16")
  (wrong-if 144 "That is the unsigned reading. Signed, the leftmost bit is worth -128.")
  (wrong-if -16 "That treats the leftmost bit as a minus sign in front of 16. In two's complement it is worth -128, and 16 is added to it.")
  (hint "-128 + 16."))
```

---

## Practice

```check
(number
  (ask "What is 1111 1111 as a signed 8-bit number?")
  (answer -1) (from "-128 + 127")
  (wrong-if 255 "That is the unsigned reading. Signed, the leftmost bit is worth -128, and the rest add up to 127.")
  (wrong-if -127 "That reads the leftmost bit as a minus sign. It is worth -128, and the other bits add 127 to it.")
  (hint "The seven other bits make 127."))
```

---

```check
(number
  (ask "A sensor sends one signed byte: 1110 1100. What number is that?")
  (answer -20) (from "-128 + 64 + 32 + 8 + 4")
  (wrong-if 236 "That is the unsigned reading. The sensor's number is signed.")
  (wrong-if -108 "That reads the leftmost bit as a minus sign. In two's complement it is worth -128.")
  (hint "-128 + 64 + 32 + 8 + 4."))
```

So: in two's complement the leftmost bit is worth minus its usual
value, and 8 bits hold -128 to 127.
