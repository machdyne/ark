# Hexadecimal

```lesson
(objective "Convert between binary and hexadecimal, and read 32-bit values in hex.")
(standards "3A-DA-09")
(minutes 25)
(keywords "hexadecimal")
```

Long rows of 0s and 1s are hard to read and easy to copy wrongly.
**Hexadecimal**, or hex, is base 16, and one hex digit stands for
exactly 4 bits: one nibble. Its digits are 0 to 9, then A to F for ten
to fifteen.

| Hex | Bits | Hex | Bits |
|---|---|---|---|
| 0 | 0000 | 8 | 1000 |
| 1 | 0001 | 9 | 1001 |
| 2 | 0010 | A | 1010 |
| 3 | 0011 | B | 1011 |
| 4 | 0100 | C | 1100 |
| 5 | 0101 | D | 1101 |
| 6 | 0110 | E | 1110 |
| 7 | 0111 | F | 1111 |

```sources
(source "Timeless Computing (docs/tc.md), Information: Hexadecimal")
```

```check
(text
  (ask "The nibble 1100 is twelve. Which hex digit is it?")
  (accept "C") (accept "0xC")
  (wrong-if "12" "12 is twelve in decimal, two digits. Hex has one digit for every value up to fifteen: twelve is C.")
  (hint "A is ten, B is eleven, then?"))
```

---

## A byte is two hex digits

Split the bits into groups of 4 from the right and write each group as
its hex digit. A byte is always exactly two hex digits. A `0x` in front
marks a number as hex, so `0x41` is not forty-one.

```figure
(define n (slider 'n 0 255 140 "Byte" 1))
(sy1-bits 28 60 8 n 32 #t)
(define hi (floor (/ n 16)))
(define lo (modulo n 16))
(text 92 124 (sy1-hex hi 1) 'centre 24)
(text 230 124 (sy1-hex lo 1) 'centre 24)
(text 160 170 (string-append "0x" (sy1-hex n 2) " = " (fmt n 0)) 'centre 'big 'bold)
(caption "Each group of 4 bits is one hex digit.")
```

```check
(text
  (ask "Write the byte 1010 0111 in hex.")
  (accept "A7") (accept "0xA7")
  (wrong-if "107" "That writes 1010 as ten in decimal. Ten is the single hex digit A.")
  (wrong-if "7A" "The nibbles are swapped. The left nibble, 1010, is the first hex digit.")
  (hint "1010 is ten and 0111 is seven. Which hex digit is ten?"))
```

---

## Hex to decimal

Each hex place is worth 16 times the place to its right. In a two-digit
hex number, the left digit counts sixteens.

```example
(example
  (problem "What is 0x8C in decimal?")
  (step "8 sixteens: 8 x 16 = 128.")
  (step "C is twelve ones: 12.")
  (step "128 + 12 = 140.")
  (answer "0x8C is 140."))
```

```check
(number
  (ask "What is 0x41 in decimal?")
  (answer 65) (from "4 * 16 + 1")
  (wrong-if 41 "The 0x says it is hex. The 4 counts sixteens, not tens.")
  (hint "4 x 16 + 1."))
```

---

## 32-bit values

A 32-bit word is 8 hex digits. People often put an underscore in the
middle, as in `0x4000_0000`, to make it easier to read; it is not part
of the number. Hex is used wherever the single bits matter, such as
the numbers that pick out places in a computer's memory.

```check
(text
  (ask "The first hex digit of 0x4000_0000 is 4. Write that digit as its 4 bits.")
  (accept "0100")
  (wrong-if "1000" "1000 is the hex digit 8. The first digit here is 4, which is 0100.")
  (wrong-if "4" "Write the digit as its 4 bits: 4 is 0100.")
  (hint "Each hex digit is 4 bits: 8, 4, 2, 1."))
```

```check
(number
  (ask "How many of the 32 bits of 0x4000_0000 are 1?")
  (answer 1)
  (wrong-if 4 "4 is the value of the first digit, but its bits are 0100: only one 1. Every other digit is 0, which is 0000.")
  (hint "4 is 0100, and each 0 is 0000."))
```

---

## Practice

```check
(text
  (ask "Write the byte 1111 0000 in hex.")
  (accept "F0") (accept "0xF0")
  (wrong-if "0F" "The nibbles are swapped. The left nibble, 1111, is the first digit.")
  (wrong-if "150" "That is fifteen and zero written in decimal. Fifteen is the hex digit F.")
  (hint "1111 is fifteen, and 0000 is zero."))
```

---

```check
(number
  (ask "What is 0xFF in decimal?")
  (answer 255) (from "15 * 16 + 15")
  (wrong-if 30 "That adds F and F. The left F counts sixteens: 15 x 16 + 15.")
  (hint "F is fifteen. The left digit counts sixteens."))
```

---

```check
(text
  (ask "Write 0x3B in binary, as 8 bits.")
  (accept "00111011") (accept "0011 1011") (accept "111011")
  (wrong-if "00111100" "That makes B twelve. B is eleven: 1011.")
  (wrong-if "10110011" "The nibbles are swapped. The first hex digit, 3, is the left nibble.")
  (hint "3 is 0011 and B, eleven, is 1011."))
```

So: one hex digit stands for 4 bits, a byte is 2 hex digits, and a
32-bit word is 8.
