# Two-digit divisors

```lesson
(objective "Divide by a two-digit number with long division, estimating each digit of the quotient and fixing a guess that is too big or too small, such as 7,848 ÷ 24 = 327.")
(standards "6.NS.B.2")
(minutes 30)
```

Long division by a two-digit number uses the same four steps, but each digit of the quotient starts as an estimate.

$7848 ÷ 24$: 24 does not fit in 7, so use 78. How many 24s fit in 78? Round 24 to 20: $78 ÷ 20$ is about 3. Try 3: $3 * 24 = 72$, and $78 - 72 = 6$. That works, since 6 is less than 24.

```figure
(m6p2-ldiv 140 30 "24" "7848" "327" 3 '(("72" 1 #t) ("64" 2 #f) ("48" 2 #t) ("168" 3 #f) ("168" 3 #t) ("0" 3 #f)))
(caption "7,848 ÷ 24 = 327")
```

```check
(number
  (ask "Find the first digit of the quotient of 2,688 ÷ 32. (32 does not fit in 2 or 26, so start with 268.)")
  (answer 8) (from "(268 - 12) ÷ 32")
  (true "8 * 32 < 268")
  (true "9 * 32 > 268")
  (wrong-if 9 "9 x 32 = 288, more than 268. That guess is too big: try 8.")
  (wrong-if 2 "2 is the first digit of 268. Divide: 268 ÷ 30 is about 8.")
  (hint "Round 32 to 30: how many 30s fit in 268?"))
```

---

## A guess that is too big

In $7848 ÷ 24$, the last step is 168. Round 24 to 20: $168 ÷ 20$ is about 8. But $8 * 24 = 192$, and 192 is more than 168. The guess is too big.

Try one less: $7 * 24 = 168$. That fits exactly.

When the product is more than the number you are dividing, make the digit smaller.

```check
(choice
  (ask "In a long division you try 6 and multiply: 6 x 47 = 282. You are dividing 270. What do you do?")
  (right "Try 5: 282 is more than 270" (true "6 * 47 > 270") (true "5 * 47 < 270"))
  (wrong "Keep 6 and write 270 - 282" (false "6 * 47 < 270")
    "You cannot take 282 from 270 here. The product is too big, so the digit is too big. Try 5.")
  (wrong "Try 7"
    "7 x 47 is even bigger than 282. The product must not be more than 270, so go down to 5.")
  (hint "Is 282 more or less than 270?"))
```

---

## A guess that is too small

$92 ÷ 18$: round 18 to 20, and $92 ÷ 20$ is about 4. $4 * 18 = 72$, and $92 - 72 = 20$.

But 20 is more than 18: another 18 fits. The guess is too small. Try 5: $5 * 18 = 90$, and $92 - 90 = 2$.

When what is left is as big as the divisor or bigger, make the digit bigger.

```check
(number
  (ask "In 92 ÷ 18 you tried 4 and had 20 left. What is the right digit?")
  (answer 5) (from "(92 - 2) ÷ 18")
  (true "5 * 18 < 92")
  (wrong-if 4 "20 is left, and 20 is more than 18. Another 18 fits, so the digit is 5.")
  (wrong-if 6 "6 x 18 = 108, more than 92. That is too big.")
  (hint "One more 18 fits in the 20 left over."))
```

---

## Worked example

```example
(example
  (problem "Find 5,712 ÷ 42.")
  (step "42 fits in 57 once. 1 x 42 = 42, and 57 - 42 = 15.")
  (step "Bring down 1: 151. Round 42 to 40: 151 ÷ 40 is about 3. 3 x 42 = 126, and 151 - 126 = 25.")
  (step "Bring down 2: 252. 252 ÷ 40 is about 6. 6 x 42 = 252, and 252 - 252 = 0.")
  (step "Check: 136 x 42 = 5,712.")
  (answer "5,712 ÷ 42 = 136"))
```

```check
(number
  (ask "Now you: find 3,995 ÷ 85.")
  (answer 47) (from "3995 ÷ 85")
  (wrong-if 470 "85 does not fit in 3 or 39, so the quotient starts over the 9 of 399. It has 2 digits.")
  (wrong-if 46 "After 46 x 85 = 3,910, 85 is left, and 85 fits once more. The guess is too small.")
  (hint "Round 85 to 90: 399 ÷ 90 is about 4.")
  (hint "4 x 85 = 340, and 399 - 340 = 59. Bring down 5: 595."))
```

---

## Practice

```check
(number
  (ask "Find 936 ÷ 18.")
  (answer 52) (from "936 ÷ 18")
  (wrong-if 62 "6 x 18 = 108, more than 93. The first digit is 5.")
  (hint "93 ÷ 18: round 18 to 20.")
  (hint "5 x 18 = 90, 3 left. Bring down 6: 36."))
```

```check
(number
  (ask "Find 2,688 ÷ 32.")
  (answer 84) (from "2688 ÷ 32")
  (wrong-if 94 "9 x 32 = 288, more than 268. The first digit is 8.")
  (hint "268 ÷ 32: 8 x 32 = 256."))
```

---

```check
(number
  (ask "Find 6,059 ÷ 73.")
  (answer 83) (from "6059 ÷ 73")
  (wrong-if 82 "After 82 x 73 = 5,986, 73 is left, and 73 fits once more.")
  (hint "Round 73 to 70: 605 ÷ 70 is about 8.")
  (hint "8 x 73 = 584, 21 left. Bring down 9: 219."))
```

```check
(number
  (ask "1,000 ÷ 27 has a remainder. What is the quotient (the whole number part)?")
  (answer 37) (from "(1000 - 1) ÷ 27")
  (true "1000 = 27 * 37 + 1")
  (wrong-if 38 "38 x 27 = 1,026, more than 1,000. That is too big.")
  (hint "100 ÷ 27 is 3, with 19 left. Bring down 0: 190."))
```

To divide by a two-digit number, estimate each digit by rounding the divisor, then make it smaller or bigger if the product or what is left shows it is wrong.

# Lecture

## A bigger divisor

Last time, you divided by one-digit numbers. Now the divisor has two
digits: 7,848 divided by 24.

The steps are the same: divide, multiply, subtract, bring down. But
how many 24s fit in a number is hard to see at a glance.

So you estimate each digit of the quotient. Then you check it.

```figure
(still
  (text 160 30 "7,848 ÷ 24" 'centre 'body 'bold)
  (m6p2-ldiv 140 60 "24" "7848" "" 0 '()))
(if (>= (said) 1)
  (begin
    (text 160 140 "divide, multiply," 'centre 'body)
    (text 160 162 "subtract, bring down" 'centre 'body)))
(if (>= (said) 2) (text 160 204 "estimate each digit, then check" 'centre 'small 'bold))
```

---

## Estimate by rounding

24 does not fit in 7, so start with 78.

Round 24 to 20. About how many 20s fit in 78? 3, because 4 twenties
would make 80.

Try 3. 3 times 24 is 72, and 78 minus 72 is 6.

6 is less than 24, so the 3 is right. It goes over the 8.

```figure
(m6p2-ldiv 90 40 "24" "7848" (if (>= (said) 2) "3" "") 1
  (if (>= (said) 2) '(("72" 1 #t) ("6" 1 #f)) '()))
(if (= (said) 0)
  (text 180 70 "not in 7: use 78" 'left 'small)
  (begin
    (text 180 70 "24: about 20" 'left 'small)
    (text 180 90 "78 ÷ 20: about 3" 'left 'small)))
(if (>= (said) 2) (text 180 120 "3 x 24 = 72" 'left 'small))
(if (>= (said) 3) (text 180 140 "6 < 24: right" 'left 'small 'bold))
```

---

## A guess that is too big

Bring down the 4. Now you have 64.

Round again: 64 divided by 20 is about 3. But 3 times 24 is 72, and
72 is more than 64.

The guess is too big, so try one less. 2 times 24 is 48, and 64 minus
48 is 16.

When the product is more than the number you are dividing, make the
digit smaller.

```figure
(m6p2-ldiv 90 30 "24" "7848" (if (>= (said) 2) "32" "3") (if (>= (said) 2) 2 1)
  (if (>= (said) 2)
    '(("72" 1 #t) ("64" 2 #f) ("48" 2 #t) ("16" 2 #f))
    '(("72" 1 #t) ("64" 2 #f))))
(if (>= (said) 1)
  (begin
    (text 172 70 "64 ÷ 20: about 3" 'left 'small)
    (text 172 90 "3 x 24 = 72" 'left 'small)
    (text 172 108 "too big!" 'left 'small 'bold)))
(if (>= (said) 2) (text 172 136 "2 x 24 = 48" 'left 'small))
(if (>= (said) 3) (text 160 200 "product too big: smaller digit" 'centre 'small 'bold))
```

---

## The last digit

Bring down the 8. Now you have 168.

168 divided by 20 is about 8. But 8 times 24 is 192. That is too big
again.

Try 7. 7 times 24 is exactly 168, so nothing is left.

The quotient is 327. Check: 327 times 24 is 7,848.

```figure
(m6p2-ldiv 90 30 "24" "7848" (if (>= (said) 2) "327" "32") (if (>= (said) 2) 3 2)
  (if (>= (said) 2)
    '(("72" 1 #t) ("64" 2 #f) ("48" 2 #t) ("168" 3 #f) ("168" 3 #t) ("0" 3 #f))
    '(("72" 1 #t) ("64" 2 #f) ("48" 2 #t) ("168" 3 #f))))
(if (>= (said) 1)
  (begin
    (text 172 70 "168 ÷ 20: about 8" 'left 'small)
    (text 172 90 "8 x 24 = 192" 'left 'small)
    (text 172 108 "too big!" 'left 'small 'bold)))
(if (>= (said) 2) (text 172 136 "7 x 24 = 168" 'left 'small))
(if (>= (said) 3) (text 160 206 "327 x 24 = 7,848" 'centre 'body 'bold))
```

---

## Why the guess misses

Why was the guess too big twice? You rounded 24 down to 20.

A 20 is smaller than a 24, so more 20s fit in a number. Eight 20s fit
in 168, but only seven 24s do. So the estimate comes out a little too
big.

If you round a divisor up, the estimate can come out too small
instead. Either way, multiplying shows you.

```figure
(still (text 160 34 "168" 'centre 'body 'bold))
(frame 34 70 252 24 'grey 1)
(text 160 62 "in 20s: 8 fit, 8 left" 'centre 'small)
(for-range 0 8 (lambda (i) (frame (+ 34 (* 30 i)) 70 30 24 'ink 1.5)))
(if (>= (said) 1)
  (begin
    (text 160 122 "in 24s: 7 fit" 'centre 'small)
    (for-range 0 7 (lambda (i) (frame (+ 34 (* 36 i)) 130 36 24 'ink 1.5)))))
(if (>= (said) 2)
  (begin
    (text 160 186 "round down: maybe too big" 'centre 'small 'bold)
    (text 160 206 "round up: maybe too small" 'centre 'small 'bold)))
```

---

## A guess that is too small

Now a guess that is too small. How many 17s fit in 87?

Round 17 up to 20. 87 divided by 20 is about 4. 4 times 17 is 68, and
87 minus 68 is 19.

But 19 is more than 17. Another 17 fits! The guess is too small.

Try 5. 5 times 17 is 85, and 2 is left. When what is left is as big
as the divisor or bigger, make the digit bigger.

```figure
(still (text 160 34 "how many 17s fit in 87?" 'centre 'small 'bold))
(m6p2-ldiv 90 60 "17" "87" (cond ((>= (said) 3) "5") ((>= (said) 1) "4") (else "")) 1
  (cond ((>= (said) 3) '(("85" 1 #t) ("2" 1 #f)))
        ((>= (said) 1) '(("68" 1 #t) ("19" 1 #f)))
        (else '())))
(if (>= (said) 1)
  (begin
    (text 168 90 "87 ÷ 20: about 4" 'left 'small)
    (text 168 110 "4 x 17 = 68" 'left 'small)))
(if (>= (said) 2) (text 168 134 "19 left: too small" 'left 'small 'bold))
(if (>= (said) 3)
  (begin
    (text 168 158 "5 x 17 = 85" 'left 'small)
    (text 160 204 "too much left: bigger digit" 'centre 'small 'bold)))
```

---

## An example, slowly

Here is one slowly: 4,368 divided by 52.

52 does not fit in 4 or in 43. So start with 436. The quotient starts
over the 6.

Round 52 to 50. 436 divided by 50 is about 8. 8 times 52 is 416, and
436 minus 416 is 20.

20 is less than 52, so the 8 stays. Bring down the 8, and you
have 208.

208 divided by 50 is about 4. 4 times 52 is 208, and nothing is left.
The quotient is 84.

Check: 84 times 52 is 4,368.

```figure
(m6p2-ldiv 80 30 "52" "4368" (cond ((>= (said) 4) "84") ((>= (said) 2) "8") (else "")) (if (>= (said) 4) 3 2)
  (cond ((>= (said) 4) '(("416" 2 #t) ("208" 3 #f) ("208" 3 #t) ("0" 3 #f)))
        ((>= (said) 3) '(("416" 2 #t) ("208" 3 #f)))
        ((>= (said) 2) '(("416" 2 #t) ("20" 2 #f)))
        (else '())))
(if (>= (said) 1) (text 172 52 "start with 436" 'left 'small))
(if (>= (said) 2)
  (begin
    (text 172 76 "436 ÷ 50: about 8" 'left 'small)
    (text 172 96 "8 x 52 = 416" 'left 'small)))
(if (>= (said) 3) (text 172 120 "20 < 52: keep 8" 'left 'small))
(if (>= (said) 4) (text 172 144 "4 x 52 = 208" 'left 'small))
(if (>= (said) 5) (text 160 200 "84 x 52 = 4,368" 'centre 'body 'bold))
```

---

## In short

To divide by a two-digit number, use the same four steps.

Estimate each digit by rounding the divisor. Then multiply to check
your guess.

If the product is too big, make the digit smaller. If what is left is
as big as the divisor, make the digit bigger.

```figure
(still (text 160 50 "the same four steps" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 96 "round the divisor to estimate" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 140 "product too big: smaller" 'centre 'body)
    (text 160 166 "too much left: bigger" 'centre 'body)))
```
