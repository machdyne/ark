# Text as numbers

```lesson
(objective "Read and write text as ASCII codes.")
(standards "3A-DA-09")
(minutes 20)
(keywords "character (of text)" "ASCII")
```

A computer stores text by giving each **character** -- each letter,
digit, space or punctuation mark -- a number. The text is then just a
row of numbers, one byte each.

The most widely used early scheme is **ASCII**, from the 1960s. It
gives the numbers 0 to 127 to the English letters, the digits,
punctuation, and to some codes that are not printed at all.

```sources
(source "Timeless Computing (docs/tc.md), Information: Text")
```

```check
(choice
  (ask "How does a computer store the letter A?")
  (right "As a number, here 65")
  (wrong "As a tiny picture of the letter"
    "The shape of a letter is drawn only when the text is shown. Stored, the letter is just its number.")
  (wrong "As the 1-bit pattern A"
    "Bits are only 0 or 1, so there is no bit pattern A. The letter gets a number, and the number is stored in bits.")
  (hint "Text is a row of numbers."))
```

---

## Some codes

| Character | Decimal | Hex |
|---|---|---|
| space | 32 | 0x20 |
| 0 | 48 | 0x30 |
| A | 65 | 0x41 |
| Z | 90 | 0x5A |
| a | 97 | 0x61 |
| z | 122 | 0x7A |

The letters come in order, so B is 66 and C is 67. Each small letter
is its capital plus 32, so only one bit differs between A and a.

```check
(number
  (ask "In ASCII, A is 65. What is H?")
  (answer 72) (from "65 + 7")
  (wrong-if 73 "Count from A: A is 65, B is 66, and H is 7 letters after A, not 8.")
  (wrong-if 104 "104 is the small h. Capital H is 7 places after capital A.")
  (hint "H is the 8th letter, 7 after A."))
```

---

## Capitals and small letters

Move the slider to step through the letters and see their codes in
binary. The bit worth 32, third from the left, is the only difference.

```figure
(define k (slider 'k 0 25 7 "Letter" 1))
(define cap (+ 65 k))
(define sml (+ 97 k))
(text 30 60 (substring "ABCDEFGHIJKLMNOPQRSTUVWXYZ" k (+ k 1)) 'left 'big 'bold)
(sy1-bits 60 40 8 cap 28 #t)
(text 30 130 (substring "abcdefghijklmnopqrstuvwxyz" k (+ k 1)) 'left 'big 'bold)
(sy1-bits 60 110 8 sml 28 #f)
(text 160 180 (string-append (fmt cap 0) " = 0x" (sy1-hex cap 2) "     " (fmt sml 0) " = 0x" (sy1-hex sml 2)) 'centre 'body)
(caption "A small letter is its capital plus 32.")
```

```check
(text
  (ask "In ASCII, the small letter e is 101. Which character is 69?")
  (accept "E")
  (case)
  (wrong-if "e" "e is 101. 69 is 32 less: the capital.")
  (hint "101 - 32 = 69."))
```

---

## A word as bytes

```example
(example
  (problem "Write the text Hi! as ASCII codes in hex.")
  (step "H is 72, which is 0x48.")
  (step "i is 105, which is 0x69.")
  (step "! is 33, which is 0x21.")
  (answer "48 69 21: three bytes."))
```

```check
(number
  (ask "How many bytes does the ASCII text Hello world take? (Count the space.)")
  (answer 11)
  (wrong-if 10 "The space between the words is a character too, with its own code, 32.")
  (hint "Count every letter and the space."))
```

---

## Practice

```check
(text
  (ask "Which character has the ASCII code 0x61?")
  (accept "a")
  (case)
  (wrong-if "A" "A is 0x41. 0x61 is 0x20, which is 32, more: the small letter.")
  (wrong-if "61" "0x61 is a code, not text. Find the character with that code: 6 x 16 + 1 = 97.")
  (hint "0x61 is 97."))
```

So: text is stored as one number per character, and ASCII gives the
numbers 0 to 127 to English letters, digits and punctuation.
