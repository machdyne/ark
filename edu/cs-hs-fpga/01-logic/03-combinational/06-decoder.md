# The decoder

```lesson
(objective "Say which output of a 2-to-4 decoder is 1 for each input, and build it from gates.")
(minutes 20)
(keywords "decoder" "one-hot")
```

A **decoder** turns a binary number into one wire per value. A 2-to-4
decoder has 2 inputs, A1 A0, and 4 outputs, Y0 to Y3. The output whose
number is on the inputs is 1, and the others are 0.

A group of bits with exactly one 1 is **one-hot**. A decoder's outputs
are always one-hot.

```figure
(define a1 (if (toggle 'a1 "A1") 1 0))
(define a0 (if (toggle 'a0 "A0") 1 0))
(define n (+ (* 2 a1) a0))
(fp1-box 120 40 70 150 "2-to-4")
(text 60 85 "A1" 'small 'bold) (text 60 145 "A0" 'small 'bold)
(fp1-wire 84 80 120 80 a1) (fp1-wire 84 140 120 140 a0)
(for-range 0 4 (lambda (k)
  (let ((y (+ 55 (* k 38))) (v (if (= k n) 1 0)))
    (fp1-wire 190 y 240 y v) (fp1-lamp 254 y v)
    (text 282 (+ y 5) (string-append "Y" (fmt k 0)) 'small))))
(caption (string-append "A1 A0 = " (fp1-bin n 2) ", which is " (fmt n 0) ": Y" (fmt n 0) " is 1"))
```

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 2.8.2, decoders")
```

```check
(choice
  (ask "A 2-to-4 decoder has A1 A0 = 10. Which output is 1?")
  (right "Y2")
  (wrong "Y1"
    "Read A1 A0 as a binary number: 10 is 2, not 1. So Y2 is the output that is 1.")
  (wrong "Y1 and Y0"
    "Exactly one output of a decoder is 1. 10 is 2, so it is Y2 alone.")
  (hint "What number is binary 10?"))
```

---

## Its gates

Each output is one product term, the one for its row:

- `Y0 = A1'A0'`
- `Y1 = A1'A0`
- `Y2 = A1A0'`
- `Y3 = A1A0`

So a 2-to-4 decoder is 4 AND gates, with 2 NOT gates for the
complements.

```check
(choice
  (ask "Which expression is the decoder's output Y1?")
  (right "`A1'A0`")
  (wrong "`A1A0'`"
    "That is 1 for A1 A0 = 10, which is 2: it is Y2. Y1 needs A1 = 0 and A0 = 1.")
  (wrong "A0"
    "A0 is also 1 for A1 A0 = 11. Y1 must be 1 only for 01, so A1 must be primed in its term.")
  (hint "1 is 01 in two bits. Prime the bit that is 0."))
```

---

## What decoders are for

A decoder picks one of many things by number. In a computer, every
place in memory has a number, its address. A decoder can turn the top
bits of an address into one "chip select" wire for each memory chip,
so that only one chip answers.

```example
(example
  (problem "A 3-to-8 decoder gets 110. Which output is 1, and how many are 0?")
  (step "110 in binary is 4 + 2 = 6.")
  (step "So Y6 is 1. The outputs are one-hot.")
  (answer "Y6 is 1, and the other 7 are 0."))
```

```check
(number
  (ask "How many outputs has a decoder with 4 inputs?")
  (answer 16) (from "2^4")
  (wrong-if 4 "Each input pattern gets its own output, and 4 bits make 16 patterns.")
  (wrong-if 8 "8 is for 3 inputs. 4 inputs make $2^4 = 16$ patterns.")
  (hint "One output per pattern."))
```

---

## Practice

```check
(choice
  (ask "Which of these groups of bits is one-hot?")
  (right "0100")
  (wrong "0110"
    "One-hot means exactly one 1. 0110 has two.")
  (wrong "0000"
    "One-hot needs exactly one 1. 0000 has none.")
  (hint "Count the 1s."))
```

```check
(text
  (ask "A 2-to-4 decoder gets A1 A0 = 11. Write its outputs Y3 Y2 Y1 Y0 as 4 bits.")
  (accept "1000")
  (wrong-if "0001" "That is the pattern for input 00. With 11, which is 3, the 1 is on Y3, the leftmost here.")
  (wrong-if "0011" "A decoder does not copy its inputs. It sets exactly one output, number 3.")
  (hint "Y3 is written first."))
```

So: a decoder sets to 1 the one output whose number is on its inputs,
so its outputs are always one-hot.
