# The 7-segment decoder

```lesson
(objective "Say which segments a 7-segment decoder lights for a digit, and write a segment's truth table.")
(minutes 25)
(keywords "seven-segment display" "segment (of a display)")
```

Many clocks and meters show digits with a **seven-segment display**:
7 bars, each one a light that is either on or off. Each bar is a
**segment**, named by a letter from a to g:

- a is the top, g the middle and d the bottom;
- b and c are on the right, top and bottom;
- f and e are on the left, top and bottom.

Move the slider to see each digit.

```figure
(define n (slider 'n 0 9 3 "Digit" 1))
(define segs (fp1-digit-segs n))
(fp1-seg7 40 30 60 segs)
(text 30 78 "f" 'small) (text 132 78 "b" 'small) (text 82 24 "a" 'small 'centre)
(text 30 150 "e" 'small) (text 132 150 "c" 'small) (text 82 98 "g" 'small 'centre) (text 82 202 "d" 'small 'centre)
(text 240 70 (string-append "input " (fp1-bin n 4)) 'centre 'body)
(text 240 110 (string-append "lit: " segs) 'centre 'body 'bold)
(text 240 150 (string-append (fmt (string-length segs) 0) " segments") 'centre 'small)
(caption "A 7-segment digit: the lit segments are filled")
```

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), chapter 2, the seven-segment display decoder example")
```

```check
(text
  (ask "Which segments light for the digit 1? Type their letters.")
  (accept "bc") (accept "cb") (accept "b c") (accept "b and c")
  (wrong-if "ef" "Those are on the left. The digit 1 is drawn on the right side, with b and c.")
  (hint "Set the slider to 1."))
```

---

## The decoder

A seven-segment decoder is a combinational circuit with a 4-bit
input, the digit in binary, and 7 outputs, one per segment. Each
output is 1 when its segment should light.

So it is really 7 separate truth tables, one for each segment, all with
the same 4 inputs.

Some digits have more than one usual form: 6 and 9 with or without a
tail, 7 with or without segment f. This lesson uses the forms in the
first figure.

```check
(number
  (ask "How many rows does each segment's truth table need for all 4-bit inputs?")
  (answer 16) (from "2^4")
  (wrong-if 10 "There are 10 digits, but 4 input bits make 16 patterns, and a table lists them all. A designer chooses what the 6 extra patterns show.")
  (wrong-if 7 "7 is the number of outputs. The rows count input patterns.")
  (hint "4 inputs."))
```

---

## One segment's table

Here is segment a, the top bar, for the digits 0 to 9:

| digit | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
| a | 1 | 0 | 1 | 1 | 0 | 1 | 1 | 1 | 1 | 1 |

Only 1 and 4 have no top bar.

```figure
(define n (slider 'n 0 9 0 "Digit" 1))
(define segs (fp1-digit-segs n))
(fp1-seg7 40 30 60 segs)
(text 30 78 "f" 'small) (text 132 78 "b" 'small) (text 82 24 "a" 'small 'centre)
(text 30 150 "e" 'small) (text 132 150 "c" 'small) (text 82 98 "g" 'small 'centre) (text 82 202 "d" 'small 'centre)
(text 240 70 (string-append "input " (fp1-bin n 4)) 'centre 'body)
(text 240 110 (string-append "lit: " segs) 'centre 'body 'bold)
```

```check
(text
  (ask "Write segment e's outputs for the digits 0 to 9 as 10 bits. Use the slider.")
  (accept "1010001010")
  (wrong-if "1011011111" "That is a different segment. Segment e is the bottom left: it lights only for 0, 2, 6 and 8.")
  (hint "Segment e is the lower left bar. It lights for 0, 2, 6 and 8."))
```

---

## A worked example

```example
(example
  (problem "Which digits from 0 to 9 leave segment b dark?")
  (step "Segment b is the upper right bar.")
  (step "Go through the digits: 5 and 6 have no upper right bar; every other digit has one.")
  (answer "5 and 6."))
```

```check
(choice
  (ask "Which digit lights all 7 segments?")
  (right "8")
  (wrong "0"
    "0 leaves the middle bar, g, dark. Only 8 uses all seven.")
  (wrong "9"
    "9 leaves the lower left bar, e, dark. Only 8 lights all seven.")
  (hint "Which digit is all loops?"))
```

---

## Practice

```check
(number
  (ask "How many segments light for the digit 4?")
  (answer 4)
  (wrong-if 3 "4 uses f, g, b and c: the upper left, middle and both right bars.")
  (wrong-if 5 "4 has no top or bottom bar. It uses f, g, b and c.")
  (hint "Picture the digit 4 and count its bars."))
```

```check
(text
  (ask "Segment g, the middle bar, is dark for which digits from 0 to 9? Type them with no spaces, smallest first.")
  (accept "017") (accept "0 1 7") (accept "0, 1, 7")
  (wrong-if "01" "Look at 7 too: drawn as a, b and c, it has no middle bar.")
  (hint "Three digits have no middle bar."))
```

So: a 7-segment decoder turns a 4-bit digit into 7 outputs, one truth
table for each segment.
