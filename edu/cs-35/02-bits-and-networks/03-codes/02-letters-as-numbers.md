# Letters as numbers

```lesson
(objective "Say that a computer keeps each letter as a number from a code that computers share, and find a letter's number.")
(minutes 20)
(keywords "ASCII")
```

A computer keeps every letter you type as a number.

Computers need one code that they all share. Then a letter typed on
one computer is the same letter on another.

One such code is **ASCII**, a code people agreed on in the 1960s.
In ASCII, capital A is 65, B is 66, C is 67, and so on, up to Z, which
is 90.

Move the slider through the capital letters.

```figure
(define c (slider 'c 65 90 65 "Code" 1))
(text 160 70 (string (integer->char c)) 'centre 44)
(text 160 112 (string-append "ASCII " (fmt c 0)) 'centre 'big 'bold)
(cs2-places 160 8 c 36)
(caption "one letter, one byte")
```

```sources
(source "RFC 20, ASCII format for Network Interchange (V. Cerf, 1969)")
(source "Timeless Computing (Zeitlos docs, tc.md), Information: Text")
```

```check
(number
  (ask "In ASCII, capital A is 65 and the letters go in order. What is capital D?")
  (answer 68) (from "65 + 3")
  (wrong-if 4 "4 is D's place in the alphabet. In ASCII the capitals start at 65, not at 1.")
  (wrong-if 69 "Count again: A is 65, B is 66, C is 67, D is ...")
  (hint "A is 65, B is 66, C is 67."))
```

---

## Small letters and spaces

Small letters have numbers of their own. Small a is 97, b is 98, and so
on. So A and a are different numbers.

A space between words has a number too: 32. The digits have numbers as
well: the digit 0 is 48.

Computers today often use a bigger code, with letters for every
language. It starts with the same numbers as ASCII, so A is still 65.

```sources
(source "Timeless Computing (Zeitlos docs, tc.md), Information: Text (ASCII, Unicode)")
```

```check
(choice
  (ask "Are capital A and small a the same number in ASCII?")
  (right "No: A is 65 and a is 97")
  (wrong "Yes: they are the same letter"
    "They are the same letter of the alphabet, but the computer keeps them apart. Capital A is 65 and small a is 97.")
  (hint "Look at the numbers for capital A and small a."))
```

---

## Inside the computer

The computer does not keep the letter's shape. It keeps its number, as
bits. Capital A, 65, is the byte 01000001: 64 + 1.

When the letter is shown, the computer draws the shape for that number.

```example
(example
  (problem "Which letter is the ASCII number 72?")
  (step "A is 65. 72 is 7 more than 65.")
  (step "Count 7 letters on from A: B, C, D, E, F, G, H.")
  (answer "72 is H."))
```

```example
(example
  (problem "Which letter is the ASCII number 73?")
  (step "72 is H.")
  (step (text (ask "73 is one more. Which letter is it?")
    (accept "I")
    (wrong-if "G" "G is 71, one less than H. 73 is one more than H.")))
  (answer "73 is I."))
```

---

## Practice

```check
(text
  (ask "A computer keeps the message 72 73. What does it say?")
  (accept "HI")
  (wrong-if "IH" "Read the numbers in order: 72 first, then 73.")
  (wrong-if "GH" "G is 71. 72 is H and 73 is I.")
  (hint "You worked out 72 and 73 in the examples."))
```

---

```check
(number
  (ask "How many bytes does the word CAT need, one byte for each letter?")
  (answer 3)
  (wrong-if 24 "That is the number of bits, 3 times 8. The question asks for bytes: one for each letter.")
  (wrong-if 1 "Each letter is its own number, and each number takes one byte.")
  (hint "Count the letters."))
```

```check
(number
  (ask "Capital C is 67. What is capital E?")
  (answer 69) (from "67 + 2")
  (wrong-if 5 "5 is E's place in the alphabet. In ASCII, C is 67, so E is 2 more.")
  (hint "D is 68."))
```

So: a computer keeps each letter as a number from a shared code such as
ASCII, where A is 65.

# Lecture

## One code for all

In the last lesson, you saw how a code can go wrong. If the reader uses a different code from the writer, the message comes out wrong.

Computers have the same problem. They send letters to each other all the time.

So computers need one code that they all share. Then a letter typed on one computer is the same letter on another.

```figure
(if (= (said) 0) (text 160 110 "8 9: HI or IJ?" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (frame 30 60 80 60 'ink 2)
    (text 70 100 "A" 'centre 'big 'bold)
    (frame 210 60 80 60 'ink 2)
    (arrow 114 90 206 90 'ink 1.5)
    (text (+ 125 (* 50 (/ (modulo (seconds) 2) 2))) 82 "65" 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 250 100 "A" 'centre 'big 'bold)
    (text 160 180 "one shared code" 'centre 'body 'bold)))
```

---

## ASCII

One such code is called ASCII. People agreed on it in the 1960s.

In ASCII, capital A is 65. B is 66. C is 67.

The letters go in order, one number each, all the way to Z. Z is 90.

```figure
(still (text 160 40 "ASCII" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 96 "A 65    B 66    C 67" 'centre 'body))
(define c (+ 65 (modulo (floor (* 2 (seconds))) 26)))
(if (>= (said) 2)
  (begin
    (text 160 130 "...    Z 90" 'centre 'body)
    (text 120 195 (string (integer->char c)) 'centre 'big 'bold)
    (text 200 195 (cs1-n c) 'centre 'big 'bold)))
```

---

## Finding a letter's number

To find a letter's number, start at A, which is 65. Then count on.

Say you want D. A is 65, B is 66, C is 67. So D is 68.

A common mistake is to say 4, because D is the fourth letter. But in ASCII, the capitals start at 65, not at 1.

```figure
(define m (if (>= (said) 1) 4 1))
(for-range 0 m
  (lambda (k)
    (text (+ 70 (* 60 k)) 80 (string (integer->char (+ 65 k))) 'centre 'big 'bold)
    (text (+ 70 (* 60 k)) 116 (cs1-n (+ 65 k)) 'centre 'body)))
(if (>= (said) 2) (text 160 180 "D is 68, not 4" 'centre 'big 'bold))
```

---

## From a number to a letter

You can go the other way too. Which letter is 72?

72 is 7 more than 65. So count 7 letters on from A: B, C, D, E, F, G, H.

So 72 is H. And 73, one more, is I.

```figure
(still
  (for-range 0 9
    (lambda (k)
      (text (+ 40 (* 30 k)) 90 (string (integer->char (+ 65 k))) 'centre 'body 'bold)
      (text (+ 40 (* 30 k)) 112 (cs1-n (+ 65 k)) 'centre 'small))))
(define s (if (>= (said) 2) 7 (if (= (said) 1) (min 7 (floor (* 1.2 (seconds)))) 0)))
(frame (+ 27 (* 30 s)) 72 26 48 'ink 2)
(if (>= (said) 1) (text 160 150 (string-append "steps on from A: " (cs1-n s)) 'centre 'body))
(if (>= (said) 2) (text 160 190 "72 is H    73 is I" 'centre 'big 'bold))
```

---

## Small letters

Small letters have numbers of their own. Small a is 97. Small b is 98, and so on.

So capital A and small a are different numbers: 65 and 97. To a computer, they are not the same.

```figure
(still
  (text 100 90 "A" 'centre 'big 'bold)
  (text 100 126 "65" 'centre 'body)
  (text 220 90 "a" 'centre 'big 'bold)
  (text 220 126 "97" 'centre 'body))
(if (>= (said) 1) (text 160 190 "different numbers" 'centre 'body 'bold))
```

---

## Spaces and digits

A space between words has a number too. It is 32.

Even the digits have numbers. The digit 0 is 48, and the digit 1 is 49.

So capital A, then a space, then capital B, is kept as 65, 32, 66.

```figure
(still (text 160 50 "space: 32" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 96 "digit 0: 48    digit 1: 49" 'centre 'body))
(if (>= (said) 2)
  (begin
    (frame 80 130 40 40 'ink 1.5)
    (text 100 158 "A" 'centre 'big 'bold)
    (frame 140 130 40 40 'ink 1.5)
    (frame 200 130 40 40 'ink 1.5)
    (text 220 158 "B" 'centre 'big 'bold)
    (text 100 200 "65" 'centre 'body)
    (text 160 200 "32" 'centre 'body)
    (text 220 200 "66" 'centre 'body)))
```

---

## Inside the computer

The computer does not keep the letter's shape. It keeps the number, as bits.

Capital A is 65. In bits, that is the byte 0 1 0 0 0 0 0 1. That is 64 plus 1.

When the letter is shown on the screen, the computer draws the shape for that number.

One letter takes one byte. So the word CAT takes 3 bytes.

```figure
(if (= (said) 0) (text 160 110 "A is kept as 65, in bits" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (cs2-places 60 8 65 34)
    (text 160 130 "64 + 1 = 65" 'centre 'big 'bold)))
(if (>= (said) 2) (text 160 170 "shown: the shape of A" 'centre 'body))
(if (>= (said) 3) (text 160 205 "CAT: 3 bytes" 'centre 'body 'bold))
```

---

## An example, slowly

Let's write the word BED in ASCII together.

B is one letter after A. So B is 65 plus 1, which is 66.

E is four letters after A. So E is 65 plus 4, which is 69.

D is three letters after A. So D is 68. The word BED is kept as 66, 69, 68.

```figure
(still
  (text 100 60 "B" 'centre 'big 'bold)
  (text 160 60 "E" 'centre 'big 'bold)
  (text 220 60 "D" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 100 110 "66" 'centre 'big 'bold)
    (text 100 136 "65 + 1" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 110 "69" 'centre 'big 'bold)
    (text 160 136 "65 + 4" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (text 220 110 "68" 'centre 'big 'bold)
    (text 220 136 "65 + 3" 'centre 'small)
    (text 160 196 "BED: 66 69 68" 'centre 'body 'bold)))
```

---

## A bigger code

ASCII has only the letters of the English alphabet. But people write in many languages.

So computers today often use a bigger code, with letters for every language. It starts with the same numbers as ASCII. So A is still 65.

```figure
(still
  (frame 60 90 100 60 'ink 2)
  (text 110 114 "ASCII" 'centre 'body 'bold)
  (text 110 136 "A is 65" 'centre 'small))
(if (>= (said) 1)
  (begin
    (frame 40 50 240 120 'ink 1.5)
    (text 160 40 "a bigger code" 'centre 'body 'bold)
    (text 220 124 "every language" 'centre 'small)
    (text 160 200 "A is still 65" 'centre 'body 'bold)))
```

---

## In short

A computer keeps every letter as a number, from a code that computers share.

In ASCII, capital A is 65, B is 66, and so on, up to Z at 90. Small a is 97.

Next, you will find some letters' numbers yourself.

```figure
(still (text 160 50 "letter = number" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 104 "A 65   B 66   ...   Z 90" 'centre 'body)
    (text 160 134 "a 97" 'centre 'body)))
(if (>= (said) 2) (text 160 190 "one code that computers share" 'centre 'body))
```
