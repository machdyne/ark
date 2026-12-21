# Reading binary

```lesson
(objective "Read a binary number of up to 5 digits by adding the place values of its 1s.")
(minutes 20)
```

To read a binary number, add the place values of the places that hold
a 1.

A 1 in a place means "count this place". A 0 means "do not count it".

Take the binary number 101. Its places are worth 4, 2 and 1. There is a
1 under the 4 and a 1 under the 1. So 101 is 4 + 1 = 5.

Move the slider. Watch which places hold a 1, and the sum below.

```figure
(define n (slider 'n 0 31 5 "Number" 1))
(cs2-places 70 5 n 48)
(text 160 160 (cs2-sum n 5) 'centre 'big)
(text 160 195 (string-append "= " (fmt n 0)) 'centre 'big 'bold)
```

```sources
(source "Timeless Computing (Zeitlos docs, tc.md), Information: Counting in Binary")
```

```check
(number
  (ask "What number is the binary number 110?")
  (answer 6) (from "4 + 2")
  (wrong-if 110 "That reads the digits as an everyday number. In binary, the places are worth 4, 2 and 1.")
  (wrong-if 3 "That reads the places from the wrong end. The left place is worth the most: 4.")
  (hint "The places of 110 are worth 4, 2 and 1.")
  (hint "Add the places with a 1: 4 and 2."))
```

---

## Longer numbers

A longer number works the same way. Write the place values over the
digits first, so you do not mix them up.

| 16 | 8 | 4 | 2 | 1 |
|---|---|---|---|---|
| 1 | 0 | 0 | 1 | 1 |

The 1s are under 16, 2 and 1. So 10011 is 16 + 2 + 1 = 19.

```check
(number
  (ask "What number is the binary number 1011?")
  (answer 11) (from "8 + 2 + 1")
  (wrong-if 13 "That reads the digits from the right end. A 4-digit number has the places 8, 4, 2, 1, from left to right.")
  (wrong-if 3 "Count every 1. There are three: under 8, 2 and 1.")
  (hint "The places of a 4-digit binary number are 8, 4, 2, 1."))
```

---

## Worked example

```example
(example
  (problem "What number is the binary number 11010?")
  (step "It has 5 digits. The places are worth 16, 8, 4, 2, 1.")
  (step "The 1s are under 16, 8 and 2.")
  (step "16 + 8 + 2 = 26.")
  (answer "11010 is 26."))
```

```example
(example
  (problem "What number is the binary number 1110?")
  (step "It has 4 digits. The places are worth 8, 4, 2, 1.")
  (step "The 1s are under 8, 4 and 2.")
  (step (number (ask "What is 8 + 4 + 2?")
    (answer 14) (from "8 + 4 + 2")
    (wrong-if 15 "That adds the 1 too. The last digit is 0, so the 1s place does not count.")))
  (answer "1110 is 14."))
```

---

## Practice

```check
(number
  (ask "What number is the binary number 10000?")
  (answer 16) (from "16")
  (wrong-if 1 "The 1 is not on the right. It is in the fifth place, which is worth 16.")
  (wrong-if 10000 "That reads it as an everyday number. In binary, the fifth place from the right is worth 16.")
  (hint "Only one place has a 1. Which place is it?"))
```

---

```check
(number
  (ask "What number is the binary number 11111?")
  (answer 31) (from "16 + 8 + 4 + 2 + 1")
  (wrong-if 5 "That counts the 1s. Each 1 is worth its place: 16, 8, 4, 2 and 1.")
  (wrong-if 32 "Close! Add again: 16 + 8 + 4 + 2 + 1.")
  (hint "Every place holds a 1, so add all 5 place values."))
```

```check
(choice
  (ask "Which binary number is 9?")
  (right "1001" (true "8 + 1 = 9"))
  (wrong "1100" (false "8 + 4 = 9")
    "1100 has 1s under 8 and 4. That is 12, not 9.")
  (wrong "0110" (false "4 + 2 = 9")
    "0110 has 1s under 4 and 2. That is 6.")
  (wrong "1010" (false "8 + 2 = 9")
    "1010 has 1s under 8 and 2. That is 10.")
  (hint "Read each one: the places are 8, 4, 2, 1. Which adds up to 9?"))
```

So: write the place values over the digits, and add the places that
hold a 1.

# Lecture

## Count this place

In the last lesson, you met the binary place values: 1, 2, 4, 8 and 16. Now you can read a binary number.

A 1 in a place means: count this place. A 0 means: do not count it.

Then add up the places you counted. That sum is the number.

```figure
(define n (if (>= (said) 1) 5 0))
(cs2-places 70 5 n 48)
(if (>= (said) 1)
  (for-range 0 5
    (lambda (k)
      (text (+ 64 (* 48 k)) 140 (if (= 1 (cs2-bit n (- 4 k))) "count" "skip") 'centre 'small))))
(if (>= (said) 2) (text 160 190 "4 + 1 = 5" 'centre 'big 'bold))
```

---

## Reading 101

Take the binary number 101. It has three places, worth 4, 2 and 1.

There is a 1 under the 4. Count it. There is a 0 under the 2. Skip it.

And there is a 1 under the 1. Count it too.

So 101 is 4 plus 1. That makes 5.

```figure
(still (cs2-places 80 3 5 56))
(if (>= (said) 1)
  (begin
    (text 104 158 "count" 'centre 'small 'bold)
    (text 160 158 "skip" 'centre 'small)))
(if (>= (said) 2) (text 216 158 "count" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 200 "4 + 1 = 5" 'centre 'big 'bold))
```

---

## Not one hundred ten

Now read 110. Its places are worth 4, 2 and 1.

The 1s are under the 4 and the 2. So 110 is 4 plus 2, which is 6.

A common mistake is to read it as one hundred ten. That is how our everyday numbers work. In binary, these places are worth 4, 2 and 1.

```figure
(still (cs2-places 70 3 6 56))
(if (>= (said) 1) (text 160 165 "4 + 2 = 6" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 205 "not one hundred ten!" 'centre 'body 'bold))
```

---

## Start on the left

Another mistake is to read from the wrong end. The place on the left is worth the most.

Read 110 from the right, and you might say 1 plus 2, which is 3. That is wrong.

So always write the place values over the digits first. Then you cannot mix them up.

```figure
(still (cs2-places 70 3 6 56))
(text 104 150 "worth the most" 'centre 'small 'bold)
(if (>= (said) 1) (text 160 180 "from the right: 1 + 2 = 3 ?" 'centre 'body))
(if (>= (said) 2) (text 160 210 "write the place values first" 'centre 'body 'bold))
```

---

## Longer numbers

A longer number works the same way. Take 10011. It has five digits.

Write the place values over it: 16, 8, 4, 2 and 1.

The 1s are under 16, 2 and 1. So 10011 is 16 plus 2 plus 1. That makes 19.

```figure
(if (= (said) 0) (text 160 110 "10011" 'centre 'big 'bold))
(if (>= (said) 1) (cs2-places 80 5 19 48))
(if (>= (said) 2)
  (begin
    (text 160 165 (cs2-sum 19 5) 'centre 'big)
    (text 160 200 "= 19" 'centre 'big 'bold)))
```

---

## Each 1 is worth its place

What is 11111? Every place holds a 1.

Some people just count the 1s, and say 5. But each 1 is worth its own place.

So add them all: 16 plus 8 plus 4 plus 2 plus 1. That makes 31.

```figure
(still (cs2-places 70 5 31 48))
(if (>= (said) 1) (text 160 150 "five 1s, but not 5" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 182 "16 + 8 + 4 + 2 + 1" 'centre 'big)
    (text 160 210 "= 31" 'centre 'big 'bold)))
```

---

## An example, slowly

Let's read one together: 11010.

It has 5 digits. So the places are worth 16, 8, 4, 2 and 1.

The 1s are under 16, 8 and 2. The 0s are under 4 and 1, so skip those.

Now add. 16 plus 8 is 24, and 24 plus 2 is 26. So 11010 is 26.

```figure
(if (= (said) 0) (text 160 110 "11010" 'centre 'big 'bold))
(if (>= (said) 1) (cs2-places 70 5 26 48))
(if (>= (said) 2)
  (for-range 0 5
    (lambda (k)
      (text (+ 64 (* 48 k)) 140 (if (= 1 (cs2-bit 26 (- 4 k))) "count" "skip") 'centre 'small))))
(if (>= (said) 3)
  (begin
    (text 160 172 "16 + 8 + 2" 'centre 'big)
    (text 160 205 "= 26" 'centre 'big 'bold)))
```

---

## A 0 at the end

Watch the last digit. Take 1110. It has 4 digits, so the places are 8, 4, 2 and 1.

The 1s are under 8, 4 and 2. So 1110 is 8 plus 4 plus 2, which is 14.

It is easy to add the 1 as well, and get 15. But the last digit is 0. So the ones place does not count.

```figure
(still (cs2-places 70 4 14 48))
(if (>= (said) 1) (text 160 165 "8 + 4 + 2 = 14" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 205 "not 15: the last digit is 0" 'centre 'body))
```

---

## Lamps

Remember the lamps? A row of lamps is a binary number too. A lit lamp is a 1.

Here, the first and last lamps are lit: 1001. The places are 8, 4, 2 and 1.

So these lamps show 8 plus 1. That is 9.

```figure
(still (cs2-lamps 80 4 9 60))
(if (>= (said) 1)
  (begin
    (text 70 40 "8" 'centre 'body 'bold)
    (text 130 40 "4" 'centre 'body 'bold)
    (text 190 40 "2" 'centre 'body 'bold)
    (text 250 40 "1" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 175 "8 + 1 = 9" 'centre 'big 'bold))
```

---

## In short

To read a binary number, write the place values over the digits.

Then add the places that hold a 1, and skip the places that hold a 0.

Next, you will read some binary numbers yourself.

```figure
(still (cs2-places 70 5 19 48))
(if (>= (said) 1)
  (begin
    (text 160 160 (cs2-sum 19 5) 'centre 'big)
    (text 160 192 "= 19" 'centre 'big 'bold)))
```
