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

# Lecture

## Letters are numbers

A computer can only store bits. So how does it keep a letter, such as
a capital A?

It cannot store the shape. Instead, people agree on a number for each
character: each letter, digit, space or punctuation mark. Capital A
gets the number 65.

Then text is just a row of numbers. And you already know how to store
numbers in bits.

```figure
(still (text 70 100 "A" 'centre 60))
(if (>= (said) 1)
  (begin
    (arrow 110 80 150 80 'ink 1.5)
    (text 220 86 "65" 'centre 'big 'bold)
    (text 220 120 "a character's number" 'centre 'tiny)))
(if (>= (said) 2)
  (begin
    (sy1-bits 28 150 8 65 32 #f)
    (text 160 210 "text: a row of numbers" 'centre 'small 'bold)))
```

---

## An agreement called ASCII

The agreement most used for English is called ASCII. It comes from the
1960s, and its codes are still in use today.

ASCII gives out the numbers 0 to 127. That is 128 codes, which is two
to the seven: seven bits.

A computer keeps each code in a byte of eight bits. The leftmost bit
is simply 0.

```figure
(still (text 160 44 "ASCII" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 80 "codes 0 to 127" 'centre 'body)
    (text 160 104 "128 = 2 to the 7: seven bits" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (sy1-bits 28 130 8 65 32 #t)
    (frame 24 126 40 40 'warm 3)
    (text 160 200 "one byte each, leftmost bit 0" 'centre 'small 'bold)))
```

---

## How the codes are laid out

Here is how the 128 codes are laid out. The first 32, from 0 to 31,
are not printed at all. They are signals, such as "start a new line".

Code 32 is the space. After it come punctuation marks and the digits,
0 to 9, at 48 to 57.

The capitals run from 65 to 90, and the small letters from 97 to 122.

```figure
(define (cx c) (+ 30 (* c 2.03)))
(define (zone a b role name range y)
  (rect (cx a) 90 (- (cx b) (cx a)) 20 role)
  (frame (cx a) 90 (- (cx b) (cx a)) 20 'ink 1)
  (text (/ (+ (cx a) (cx b)) 2) y name 'centre 'tiny)
  (text (/ (+ (cx a) (cx b)) 2) (+ y 14) range 'centre 'tiny))
(still
  (frame 30 90 260 20 'ink 1)
  (text 30 80 "0" 'centre 'tiny)
  (text 290 80 "127" 'centre 'tiny))
(zone 0 32 'grey "signals" "0-31" 134)
(if (>= (said) 1)
  (begin
    (line (cx 32.5) 84 (cx 32.5) 116 'ink 2)
    (text (cx 32.5) 72 "space" 'centre 'tiny)
    (zone 48 58 'accent "digits" "48-57" 170)))
(if (>= (said) 2)
  (begin
    (zone 65 91 'warm "A-Z" "65-90" 134)
    (zone 97 123 'cool "a-z" "97-122" 170)))
```

---

## In order

Inside each group, the codes come in order. A is 65, B is 66, C is
67, and so on.

So to find H, count from A. H is seven letters after A, so it is 65
plus 7: 72. Not 73: A itself is not one of the seven steps.

This order is useful. To sort words, a program can simply compare
their numbers.

But watch out. Capital Z is 90, and small a is 97. So a plain sort by
code puts Zebra before apple.

```figure
(still
  (for-range 0 8
    (lambda (k)
      (text (+ 40 (* 34 k)) 60 (substring "ABCDEFGH" k (+ k 1)) 'centre 'body 'bold)
      (text (+ 40 (* 34 k)) 82 (fmt (+ 65 k) 0) 'centre 'small))))
(if (>= (said) 1)
  (begin
    (frame 262 42 34 48 'warm 2)
    (text 160 120 "65 + 7 = 72" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 150 "sorting: compare the numbers" 'centre 'small))
(if (>= (said) 3)
  (begin
    (text 160 180 "Zebra (Z = 90)" 'centre 'small)
    (text 160 200 "apple (a = 97)" 'centre 'small)))
```

---

## Capitals and small letters

Each small letter is its capital plus 32. A is 65, and small a is 97.

In binary, 32 is a single place. So capital A and small a differ in
just one bit: the one worth 32, third from the left.

To change a letter between capital and small, a program only has to
turn that one bit on or off.

```figure
(define k (if (>= (said) 2) (modulo (floor (/ (seconds) 1.5)) 26) 0))
(text 30 64 (substring "ABCDEFGHIJKLMNOPQRSTUVWXYZ" k (+ k 1)) 'left 'big 'bold)
(sy1-bits 60 44 8 (+ 65 k) 28 #t)
(text 30 134 (substring "abcdefghijklmnopqrstuvwxyz" k (+ k 1)) 'left 'big 'bold)
(sy1-bits 60 114 8 (+ 97 k) 28 #f)
(text 160 175 (string-append (fmt (+ 65 k) 0) " + 32 = " (fmt (+ 97 k) 0)) 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (frame 113 41 34 104 'warm 3)
    (text 160 205 "only the 32 bit differs" 'centre 'small)))
```

---

## A digit is not a number

Now a trap. The digit 7, as a character, is not the number 7. Its code
is 55, which is 0x37 in hex.

The digits start at 48, which is 0x30. So in hex, a digit's code is
just a 3 followed by the digit. To get the number back, take away 48.

That means the text 42 is two bytes, 0x34 and 0x32. The number 42,
stored as a number, is one byte: 0x2A.

A program that reads numbers you type must turn one into the other.

```figure
(still (text 160 40 "the character 7" 'centre 'small 'bold))
(text 160 70 "55 = 0x37" 'centre 'big 'bold)
(if (>= (said) 1)
  (begin
    (text 160 100 "0 = 0x30, 1 = 0x31 ... 9 = 0x39" 'centre 'small)
    (text 160 120 "55 - 48 = 7" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 90 156 "text 42" 'centre 'small)
    (text 90 178 "0x34 0x32" 'centre 'body 'bold)
    (text 230 156 "number 42" 'centre 'small)
    (text 230 178 "0x2A" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 208 "typed text must be turned into a number" 'centre 'tiny))
```

---

## A word, slowly

Here is a word, slowly: Hi, with an exclamation mark.

Capital H is 72. In hex, that is 0x48: four sixteens are 64, plus 8.

Small i is 105, which is 0x69: six sixteens are 96, plus 9.

The exclamation mark is 33, which is 0x21. So the text is three
bytes: 48, 69, 21.

```figure
(define chars '("H" "i" "!"))
(define decs '("72" "105" "33"))
(define hexs '("0x48" "0x69" "0x21"))
(still
  (for-range 0 3
    (lambda (k)
      (frame (+ 50 (* 80 k)) 50 60 40 'ink 1.5)
      (text (+ 80 (* 80 k)) 78 (list-ref chars k) 'centre 'big 'bold))))
(for-range 0 3
  (lambda (k)
    (if (>= (said) (+ k 1))
      (begin
        (text (+ 80 (* 80 k)) 116 (list-ref decs k) 'centre 'body)
        (text (+ 80 (* 80 k)) 140 (list-ref hexs k) 'centre 'body 'bold)))))
(if (>= (said) 1) (text 160 175 (if (>= (said) 2) "6 x 16 + 9 = 105" "4 x 16 + 8 = 72") 'centre 'small))
(if (>= (said) 3) (text 160 205 "3 bytes: 48 69 21" 'centre 'body 'bold))
```

---

## Characters you cannot see

Every character counts, even ones you cannot see. Hello world is
eleven bytes: ten letters, and the space between them, code 32.

The end of a line is a character too. On many systems it is code 10,
called line feed.

And 128 codes are not enough for every language. Greek, Arabic or
Chinese need far more; a later lesson shows how they fit.

```figure
(define s "Hello world")
(define codes '(72 101 108 108 111 32 119 111 114 108 100))
(still
  (for-range 0 11
    (lambda (k)
      (let ((x (+ 28 (* 24 k))))
        (frame x 60 24 30 'ink 1)
        (text (+ x 12) 81 (substring s k (+ k 1)) 'centre 'body)
        (text (+ x 12) 106 (fmt (list-ref codes k) 0) 'centre 'tiny)))))
(define blink (= 0 (modulo (floor (* 2 (seconds))) 2)))
(if blink (frame 146 57 28 36 'warm 3))
(text 160 140 "11 bytes" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 175 "end of line: 10, line feed" 'centre 'small))
(if (>= (said) 2) (text 160 205 "other alphabets: more than 128" 'centre 'small))
```

---

## In short

Text is stored as numbers: one code for each character.

ASCII gives the codes 0 to 127. The letters and digits come in order,
and a small letter is its capital plus 32, one bit apart.

A digit's code is not its value: the digit 7 is 55.

Next, the practice: reading and writing ASCII codes yourself.

```figure
(define k (modulo (floor (/ (seconds) 1.5)) 26))
(define c (+ 65 k))
(text 60 80 (substring "ABCDEFGHIJKLMNOPQRSTUVWXYZ" k (+ k 1)) 'centre 'big 'bold)
(text 160 80 (fmt c 0) 'centre 'big)
(text 250 80 (string-append "0x" (sy1-hex c 2)) 'centre 'big)
(if (>= (said) 1) (text 160 130 "small letter: capital + 32" 'centre 'small))
(if (>= (said) 2) (text 160 165 "the digit 7 is 55 = 0x37" 'centre 'small 'bold))
```
