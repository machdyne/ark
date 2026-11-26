# Writing binary

```lesson
(objective "Write a decimal number in binary.")
(standards "3A-DA-09")
(minutes 20)
(keywords "most significant bit" "least significant bit")
```

To write a decimal number in binary, take away the largest place value
that fits, mark a 1 in that place, and repeat with what is left.

The rightmost bit, worth 1, is the **least significant bit**. The
leftmost is the **most significant bit**: it is worth the most.

```sources
(source "Timeless Computing (docs/tc.md), Information: Counting in Binary")
```

```check
(choice
  (ask "In the 8-bit number 1000 0000, which bit is 1?")
  (right "The most significant bit")
  (wrong "The least significant bit"
    "The least significant bit is the rightmost one, worth 1. Here it is the leftmost bit, worth 128, that is 1.")
  (hint "Is the 1 at the left end or the right end?"))
```

---

## Take away the largest place

```example
(example
  (problem "Write 75 in 8 bits.")
  (step "The places are 128, 64, 32, 16, 8, 4, 2, 1. 128 is too big, so that bit is 0.")
  (step "64 fits: 75 - 64 = 11. Mark a 1 in the 64 place.")
  (step "32 and 16 are too big for 11: 0 and 0.")
  (step "8 fits: 11 - 8 = 3. Mark a 1.")
  (step "4 is too big: 0. 2 fits: 3 - 2 = 1. Then 1 fits: 1 - 1 = 0.")
  (answer "75 is 0100 1011."))
```

Check your answer by reading it back: 64 + 8 + 2 + 1 = 75.

```check
(text
  (ask "Write 13 in 4 bits.")
  (accept "1101")
  (wrong-if "1011" "1011 is 8 + 2 + 1 = 11. For 13, take away 8, then 4 from the 5 that is left, then 1.")
  (wrong-if "13" "That is 13 in decimal. Write it with the place values 8, 4, 2, 1.")
  (hint "13 - 8 = 5, and 5 - 4 = 1. Which places did you use?"))
```

---

## Find the bits with the slider

Move the slider to a number and see which places it uses.

```figure
(define n (slider 'n 0 255 75 "Number" 1))
(sy1-bits 28 70 8 n 32 #t)
(text 160 150 (string-append (fmt n 0) " = " (sy1-bin n 8)) 'centre 'big 'bold)
(text 74 120 "most significant" 'centre 'tiny)
(text 252 120 "least significant" 'centre 'tiny)
(caption "Each number has exactly one pattern of bits.")
```

```check
(text
  (ask "Write 200 in 8 bits.")
  (accept "11001000") (accept "1100 1000")
  (wrong-if "11000100" "That is 128 + 64 + 4 = 196. After 128 and 64 you have 8 left: the 8 place.")
  (wrong-if "10011000" "That is 128 + 16 + 8 = 152. After taking away 128, 72 is left, and 64 fits.")
  (hint "200 - 128 = 72. 72 - 64 = 8. Which place is 8?"))
```

---

## Doubling and halving

Moving every bit one place to the left doubles a number, because each
bit is then worth twice as much. Moving every bit one place to the
right halves it, and the bit that falls off the end is lost.

```check
(text
  (ask "6 is 0000 0110. Move every bit one place left. What is the new pattern, in 8 bits?")
  (accept "00001100") (accept "0000 1100") (accept "1100")
  (wrong-if "00000011" "That moves the bits to the right, which halves 6 to 3. Moving left doubles it to 12.")
  (hint "Doubling 6 gives 12, which is 8 + 4."))
```

---

## Practice

```check
(text
  (ask "Write 100 in 8 bits.")
  (accept "01100100") (accept "0110 0100") (accept "1100100")
  (wrong-if "00100110" "Check by reading back: that is 32 + 4 + 2 = 38. For 100 use 64, then 32, then 4.")
  (hint "100 - 64 = 36. 36 - 32 = 4."))
```

---

```check
(number
  (ask "What is the largest number you can write in 6 bits?")
  (answer 63) (from "32 + 16 + 8 + 4 + 2 + 1")
  (wrong-if 64 "64 needs a seventh bit. With 6 bits all set you get 32 + 16 + 8 + 4 + 2 + 1.")
  (wrong-if 6 "That is the number of bits. Set all of them to 1 and add their places.")
  (hint "Set all 6 bits to 1 and add the places 32 down to 1."))
```

So: write a number in binary by taking away the largest place value
that fits, again and again, until nothing is left.
