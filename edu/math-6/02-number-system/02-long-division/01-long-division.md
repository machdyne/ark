# Long division

```lesson
(objective "Divide a multi-digit number by a one-digit number with long division: divide, multiply, subtract and bring down the next digit.")
(standards "6.NS.B.2")
(minutes 25)
(keywords "long division")
```

You can divide any whole number by a one-digit number one digit at a time, from the left.

**Long division** is the standard algorithm for dividing. You find the quotient one digit at a time and write each step under the dividend.

In the United States it is written like this: the divisor on the left, the dividend under the bar, and the quotient on top. Some other countries write the same steps in a different layout.

```figure
(m6p2-ldiv 150 40 "4" "852" "213" 2 '(("8" 0 #t) ("05" 1 #f) ("4" 1 #t) ("12" 2 #f) ("12" 2 #t) ("0" 2 #f)))
(text 40 40 "quotient" 'left 'small)
(text 40 62 "divisor" 'left 'small)
(text 230 62 "dividend" 'left 'small)
(caption "852 ÷ 4 = 213")
```

```check
(choice
  (ask "In the layout for 852 ÷ 4, where is 852 written?")
  (right "Under the bar, to the right of the 4")
  (wrong "On top of the bar"
    "The top is for the quotient, the answer. The dividend 852 goes under the bar.")
  (wrong "To the left of the bar"
    "The divisor, 4, goes on the left. The dividend 852 goes under the bar.")
  (hint "Look at the figure."))
```

---

## Four steps, again and again

For each digit of the quotient:

1. Divide: how many 4s fit in 8? $8 ÷ 4 = 2$, so write 2 over the 8.
2. Multiply: $2 * 4 = 8$. Write 8 under the 8.
3. Subtract: $8 - 8 = 0$.
4. Bring down the next digit, 5. Now you have 5.

Then start again: how many 4s fit in 5? 1. $1 * 4 = 4$, and $5 - 4 = 1$. Bring down the 2: 12. $12 ÷ 4 = 3$.

```check
(number
  (ask "In 852 ÷ 4, after you bring down the 2, you have 12. Which digit goes next in the quotient?")
  (answer 3) (from "12 ÷ 4")
  (wrong-if 2 "2 is the digit you brought down. Now divide: how many 4s fit in 12?")
  (hint "How many 4s fit in 12?"))
```

---

## When the first digit is too small

$3745 ÷ 5$: 3 is less than 5, so no 5s fit in 3. Use the first two digits: 37. $37 ÷ 5$ is 7, with 2 left.

The quotient starts over the 7. It has 3 digits: 749.

```figure
(m6p2-ldiv 140 30 "5" "3745" "749" 3 '(("35" 1 #t) ("24" 2 #f) ("20" 2 #t) ("45" 3 #f) ("45" 3 #t) ("0" 3 #f)))
(caption "3,745 ÷ 5 = 749")
```

```check
(number
  (ask "How many digits does the quotient of 2,916 ÷ 6 have?")
  (answer 3) (from "3")
  (true "2916 ÷ 6 = 486")
  (wrong-if 4 "6 does not fit in 2, so the first digit goes over the 9. 29 ÷ 6 starts it: 3 digits.")
  (hint "Does 6 fit in 2? If not, start with 29."))
```

---

## A remainder

Sometimes something is left at the end. $437 ÷ 6$ is 72 with 5 left over: 72 R 5. The remainder must be less than the divisor.

```figure
(m6p2-ldiv 140 40 "6" "437" "72" 2 '(("42" 1 #t) ("17" 2 #f) ("12" 2 #t) ("5" 2 #f)))
(text 198 40 "R 5" 'left 'body 'bold)
(caption "437 = 6 x 72 + 5")
```

```check
(number
  (ask "What is the remainder of 437 ÷ 6?")
  (answer 5) (from "437 - 6 * 72")
  (true "437 = 6 * 72 + 5")
  (wrong-if 72 "72 is the quotient. The remainder is what is left at the bottom: 17 - 12 = 5.")
  (hint "Look at the last subtraction."))
```

---

## Worked example

```example
(example
  (problem "Find 2,916 ÷ 6.")
  (step "6 does not fit in 2. Divide 29 by 6: 4. 4 x 6 = 24, and 29 - 24 = 5.")
  (step "Bring down 1: 51. 51 ÷ 6 is 8. 8 x 6 = 48, and 51 - 48 = 3.")
  (step "Bring down 6: 36. 36 ÷ 6 = 6. 6 x 6 = 36, and 36 - 36 = 0.")
  (step "Check: 486 x 6 = 2,916.")
  (answer "2,916 ÷ 6 = 486"))
```

```check
(number
  (ask "Now you: find 1,488 ÷ 4.")
  (answer 372) (from "1488 ÷ 4")
  (wrong-if 3720 "Too many digits: 4 does not fit in 1, so start with 14 ÷ 4.")
  (wrong-if 362 "Check the middle step: 28 ÷ 4 = 7, not 6.")
  (hint "Start with 14 ÷ 4 = 3, 2 left.")
  (hint "Bring down 8: 28 ÷ 4 = 7."))
```

---

## Practice

```check
(number
  (ask "Find 936 ÷ 3.")
  (answer 312) (from "936 ÷ 3")
  (wrong-if 32 "Each step gives a digit. 9 ÷ 3 = 3, then 3 ÷ 3 = 1, then 6 ÷ 3 = 2.")
  (hint "9 ÷ 3 first."))
```

```check
(number
  (ask "Find 5,175 ÷ 9.")
  (answer 575) (from "5175 ÷ 9")
  (wrong-if 5750 "9 does not fit in 5, so the quotient starts over the 1: 51 ÷ 9. It has 3 digits.")
  (hint "51 ÷ 9 = 5, 6 left."))
```

---

```check
(number
  (ask "850 ÷ 7 has a remainder. What is the quotient (the whole number part)?")
  (answer 121) (from "(850 - 3) ÷ 7")
  (true "850 = 7 * 121 + 3")
  (wrong-if 12 "After 8 and 15, bring down the 0: 10 ÷ 7 = 1. Every digit of 850 gives a digit of the quotient.")
  (hint "8 ÷ 7 = 1, 1 left. Bring down 5: 15."))
```

```check
(number
  (ask "And the remainder of 850 ÷ 7?")
  (answer 3) (from "850 - 7 * 121")
  (wrong-if 1 "Look at the last step: 10 - 7 = 3.")
  (hint "121 x 7 = 847."))
```

Long division repeats divide, multiply, subtract and bring down until no digits are left.

# Lecture

## Sharing stickers

Four friends share 852 stickers equally. How many does each friend get?

That is 852 divided by 4. It is too big to do all at once in your head.

Long division breaks it into small steps. You work one digit at a time,
from the left.

```figure
(still (text 160 30 "852 stickers, 4 friends" 'centre 'body 'bold))
(for-range 0 8 (lambda (i) (frame (+ 30 (* 26 i)) 60 22 22 'ink 1.5)))
(for-range 0 5 (lambda (i) (rect (+ 30 (* 10 i)) 100 5 22 'cool)))
(rect 100 112 4 4 'ink)
(rect 108 112 4 4 'ink)
(text 240 76 "8 hundreds" 'left 'tiny)
(text 130 116 "5 tens, 2 ones" 'left 'tiny)
(if (>= (said) 1) (math 160 170 "852 ÷ 4 = ?" 22))
(if (>= (said) 2) (text 160 215 "one digit at a time, from the left" 'centre 'small 'bold))
```

---

## How it is written

In the United States, long division is written like this.

The number you divide, 852, goes under the bar. It is the dividend.

The number you divide by, 4, goes on the left. It is the divisor.

The answer, the quotient, is built on top, one digit at a time.

```figure
(m6p2-ldiv 150 70 "4" "852" (if (>= (said) 3) "213" "") 2 '())
(if (>= (said) 1) (text 230 92 "dividend" 'left 'small))
(if (>= (said) 2) (text 60 92 "divisor" 'left 'small))
(if (>= (said) 3) (text 230 70 "quotient" 'left 'small))
```

---

## Four steps

Start at the left, with the 8. Divide: how many 4s fit in 8? Two. Write
the 2 over the 8.

Multiply: 2 times 4 is 8. Write the 8 under the 8.

Subtract: 8 minus 8 is 0.

Bring down the next digit, the 5. Now you have 5.

```figure
(define (step i w)
  (if (= i (said))
    (text 20 (+ 70 (* 24 i)) w 'left 'body 'bold)
    (text 20 (+ 70 (* 24 i)) w 'left 'small)))
(step 0 "1. divide")
(step 1 "2. multiply")
(step 2 "3. subtract")
(step 3 "4. bring down")
(m6p2-ldiv 190 50 "4" "852" "2" 0
  (cond ((>= (said) 3) '(("8" 0 #t) ("05" 1 #f)))
        ((>= (said) 2) '(("8" 0 #t) ("0" 0 #f)))
        ((>= (said) 1) '(("8" 0 #t)))
        (else '())))
```

---

## And again

Now do the four steps again with 5. How many 4s fit in 5? One. Write 1
over the 5.

1 times 4 is 4. 5 minus 4 is 1. Bring down the 2, and you have 12.

12 divided by 4 is 3. 3 times 4 is 12, and 12 minus 12 is 0.

No digits are left. The quotient is 213. Check: 213 times 4 is 852.

```figure
(m6p2-ldiv 150 30 "4" "852"
  (cond ((>= (said) 2) "213") (else "21"))
  (if (>= (said) 2) 2 1)
  (cond ((>= (said) 2) '(("8" 0 #t) ("05" 1 #f) ("4" 1 #t) ("12" 2 #f) ("12" 2 #t) ("0" 2 #f)))
        ((>= (said) 1) '(("8" 0 #t) ("05" 1 #f) ("4" 1 #t) ("12" 2 #f)))
        (else '(("8" 0 #t) ("05" 1 #f)))))
(if (>= (said) 3) (text 160 220 "213 x 4 = 852" 'centre 'body 'bold))
```

---

## Why it works

Why does this work? Think of the stickers as 8 hundreds, 5 tens and 2
ones.

Share the hundreds first. 8 hundreds for 4 friends is 2 hundreds each.

Then the 5 tens. Each friend gets 1 ten, and 1 ten is left over.

Trade that ten for 10 ones. With the 2 ones, that is 12 ones: 3 each.
So each friend gets 2 hundreds, 1 ten and 3 ones: 213.

```figure
(define (friend k)
  (let ((x (+ 14 (* 74 k))))
    (frame x 60 66 90 'grey 1)
    (text (+ x 33) 52 (string-append "friend " (fmt (+ k 1) 0)) 'centre 'tiny)
    (if (>= (said) 1)
      (begin (frame (+ x 6) 68 20 20 'ink 1.5) (frame (+ x 30) 68 20 20 'ink 1.5)))
    (if (>= (said) 2) (rect (+ x 8) 96 5 20 'cool))
    (if (>= (said) 3)
      (begin
        (rect (+ x 8) 124 4 4 'ink) (rect (+ x 16) 124 4 4 'ink) (rect (+ x 24) 124 4 4 'ink)))))
(for-range 0 4 friend)
(text 160 26 "8 hundreds, 5 tens, 2 ones" 'centre 'small 'bold)
(if (>= (said) 2) (text 160 175 "1 ten left: trade it for 10 ones" 'centre 'small))
(if (>= (said) 3) (text 160 205 "each: 2 hundreds, 1 ten, 3 ones = 213" 'centre 'small 'bold))
```

---

## A small first digit

Now try 3,745 divided by 5. The first digit is 3. No 5s fit in 3.

So use the first two digits: 37. 37 divided by 5 is 7, with 2 left.

The quotient starts over the 7, not over the 3. Keep going, and it comes
out as 749. It has 3 digits, not 4.

```figure
(m6p2-ldiv 140 30 "5" "3745"
  (if (>= (said) 2) "749" (if (>= (said) 1) "7" ""))
  (if (>= (said) 2) 3 1)
  (if (>= (said) 2)
    '(("35" 1 #t) ("24" 2 #f) ("20" 2 #t) ("45" 3 #f) ("45" 3 #t) ("0" 3 #f))
    (if (>= (said) 1) '(("35" 1 #t) ("2" 1 #f)) '())))
(if (= (said) 0) (text 160 150 "5 does not fit in 3" 'centre 'small))
```

---

## Something left over

Sometimes a little is left at the end. Try 437 divided by 6.

The steps give 72, and then 5 is left over. You write 72 R 5. The R
stands for remainder.

The remainder must be less than the divisor. If it were 6 or more,
another 6 would fit.

```figure
(m6p2-ldiv 140 40 "6" "437" "72" 2
  (if (>= (said) 1) '(("42" 1 #t) ("17" 2 #f) ("12" 2 #t) ("5" 2 #f)) '()))
(if (>= (said) 1) (text 198 40 "R 5" 'left 'body 'bold))
(if (>= (said) 2) (text 160 210 "5 is less than 6" 'centre 'small 'bold))
```

---

## Every digit counts

Here is a common slip. In 850 divided by 7, some people stop too soon
and get 12.

But each digit you bring down gives one more digit on top. 8, then 15,
then 10. That is three digits.

So the quotient is 121, with 3 left over. Check: 121 times 7 is 847, and
847 plus 3 is 850.

```figure
(m6p2-ldiv 140 30 "7" "850" (if (>= (said) 1) "121" "12") (if (>= (said) 1) 2 1)
  (if (>= (said) 1)
    '(("7" 0 #t) ("15" 1 #f) ("14" 1 #t) ("10" 2 #f) ("7" 2 #t) ("3" 2 #f))
    '(("7" 0 #t) ("15" 1 #f) ("14" 1 #t) ("1" 1 #f))))
(if (>= (said) 2)
  (begin
    (text 198 30 "R 3" 'left 'body 'bold)
    (text 160 226 "121 x 7 + 3 = 850" 'centre 'small 'bold)))
```

---

## In short

Long division works from the left, one digit at a time.

Divide, multiply, subtract, and bring down. Then do it again.

At the end, any remainder must be less than the divisor. And you can
always check by multiplying.

```figure
(text 160 50 "from the left, digit by digit" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 160 90 "divide, multiply," 'centre 'body)
    (text 160 112 "subtract, bring down" 'centre 'body)))
(if (>= (said) 2) (text 160 170 "remainder < divisor" 'centre 'body 'bold))
```
