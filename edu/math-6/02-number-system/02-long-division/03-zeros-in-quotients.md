# Zeros and bigger numbers

```lesson
(objective "Divide when the quotient has a zero in it, and divide 5-digit numbers and by 3-digit numbers, such as 20,604 ÷ 34 = 606.")
(standards "6.NS.B.2")
(minutes 30)
```

Sometimes the divisor does not fit at all in a step. Then that digit of the quotient is 0, and you must write it.

$6328 ÷ 7$: $63 ÷ 7 = 9$, with nothing left. Bring down 2. 7 does not fit in 2, so write 0 in the quotient. $0 * 7 = 0$, and 2 is left. Bring down 8: $28 ÷ 7 = 4$.

```figure
(m6p2-ldiv 140 30 "7" "6328" "904" 3 '(("63" 1 #t) ("02" 2 #f) ("0" 2 #t) ("28" 3 #f) ("28" 3 #t) ("0" 3 #f)))
(caption "6,328 ÷ 7 = 904")
```

```check
(choice
  (ask "Kai finds 6,328 ÷ 7 = 94. What went wrong?")
  (right "He left out the 0: 7 does not fit in 2, so the quotient is 904" (true "6328 ÷ 7 = 904"))
  (wrong "Nothing: 94 is right" (false "94 * 7 = 6328")
    "Check: 94 x 7 = 658, far less than 6,328. A step where 7 does not fit still needs a digit: 0.")
  (wrong "The answer should be 940" (false "940 * 7 = 6328")
    "940 x 7 = 6,580. The 0 belongs where 7 does not fit in 2, in the middle.")
  (hint "Every digit you bring down gives one digit of the quotient."))
```

---

## Five digits

$20604 ÷ 34$: 34 does not fit in 2 or in 20. Start with 206, so the first digit goes over the 6.

$206 ÷ 34$ is 6: $6 * 34 = 204$, 2 left. Bring down 0: 20. 34 does not fit in 20, so write 0. Bring down 4: 204, and $204 ÷ 34 = 6$.

```figure
(m6p2-ldiv 150 30 "34" "20604" "606" 4 '(("204" 2 #t) ("20" 3 #f) ("0" 3 #t) ("204" 4 #f) ("204" 4 #t) ("0" 4 #f)))
(caption "20,604 ÷ 34 = 606")
```

```check
(number
  (ask "How many digits does the quotient of 20,604 ÷ 34 have?")
  (answer 3) (from "3") (true "20604 ÷ 34 = 606")
  (wrong-if 5 "The quotient starts over the 6 of 206, not over the first 2. So it has 3 digits.")
  (wrong-if 2 "Do not forget the 0: 34 does not fit in 20, and that step still gives a digit.")
  (hint "Where does the first digit go?"))
```

---

## Three-digit divisors

$9594 ÷ 123$: 123 does not fit in 95, so use 959. Round 123 to 120: $959 ÷ 120$ is about 7.

$7 * 123 = 861$, and $959 - 861 = 98$. Bring down 4: 984. $8 * 123 = 984$.

```figure
(m6p2-ldiv 150 40 "123" "9594" "78" 3 '(("861" 2 #t) ("984" 3 #f) ("984" 3 #t) ("0" 3 #f)))
(caption "9,594 ÷ 123 = 78")
```

```check
(number
  (ask "Find 9,594 ÷ 123.")
  (answer 78) (from "9594 ÷ 123")
  (wrong-if 87 "The first step is 959 ÷ 123, which is 7. The second is 984 ÷ 123 = 8.")
  (wrong-if 780 "123 does not fit in 95, so the quotient starts over the 9 of 959. It has 2 digits.")
  (hint "959 ÷ 120 is about 7."))
```

---

## Worked example

```example
(example
  (problem "Find 24,360 ÷ 12.")
  (step "24 ÷ 12 = 2, nothing left. Bring down 3.")
  (step "12 does not fit in 3: write 0. Bring down 6: 36.")
  (step "36 ÷ 12 = 3, nothing left. Bring down 0.")
  (step "12 does not fit in 0: write 0.")
  (step "Check: 2,030 x 12 = 24,360.")
  (answer "24,360 ÷ 12 = 2,030"))
```

```check
(number
  (ask "Now you: find 18,450 ÷ 45.")
  (answer 410) (from "18450 ÷ 45")
  (wrong-if 41 "After 45 ÷ 45 = 1, bring down 0. 45 does not fit in 0: write a last 0. So 410.")
  (hint "184 ÷ 45 is 4, with 4 left.")
  (hint "Bring down 5: 45 ÷ 45 = 1. Then bring down 0."))
```

---

## Practice

```check
(number
  (ask "Find 4,212 ÷ 6.")
  (answer 702) (from "4212 ÷ 6")
  (wrong-if 72 "6 does not fit in 1: that step needs a 0. 42 ÷ 6 = 7, then 0, then 12 ÷ 6 = 2.")
  (hint "42 ÷ 6 = 7. Then bring down 1."))
```

```check
(number
  (ask "Find 31,725 ÷ 75.")
  (answer 423) (from "31725 ÷ 75")
  (wrong-if 4230 "75 does not fit in 3 or 31, so the quotient starts over the 7 of 317. It has 3 digits.")
  (hint "317 ÷ 75: round 75 to 80. About 4."))
```

---

```check
(number
  (ask "Find 50,925 ÷ 105.")
  (answer 485) (from "50925 ÷ 105")
  (wrong-if 4850 "105 does not fit in 50, so the quotient starts over the 9 of 509. It has 3 digits.")
  (hint "509 ÷ 105 is about 4: 4 x 105 = 420.")
  (hint "Bring down 2: 892. 8 x 105 = 840."))
```

```check
(choice
  (ask "Which is 6,030 ÷ 3?")
  (right "2,010" (true "6030 ÷ 3 = 2010"))
  (wrong "201" (false "6030 ÷ 3 = 201")
    "201 x 3 = 603. After 3 ÷ 3 = 1, you still bring down the last 0, and 3 does not fit: one more 0.")
  (wrong "21" (false "6030 ÷ 3 = 21")
    "21 x 3 = 63. Each step needs a digit, also where 3 does not fit: 2, 0, 1, 0.")
  (hint "Every digit after the first step gives one digit of the quotient."))
```

When the divisor does not fit in a step, write 0 in the quotient and bring down the next digit.

# Lecture

## When nothing fits

Most steps of a long division give a digit from 1 to 9. But
sometimes a step gives 0. Try 6,328 divided by 7.

7 does not fit in 6, so start with 63. 63 divided by 7 is 9, and
nothing is left.

Bring down the 2. How many 7s fit in 2? None at all.

```figure
(m6p2-ldiv 140 40 "7" "6328" (if (>= (said) 1) "9" "") 1
  (cond ((>= (said) 2) '(("63" 1 #t) ("02" 2 #f)))
        ((>= (said) 1) '(("63" 1 #t) ("0" 1 #f)))
        (else '())))
(if (>= (said) 1) (text 210 104 "63 ÷ 7 = 9" 'left 'small))
(if (>= (said) 2) (text 210 124 "7 in 2? none" 'left 'small 'bold))
```

---

## Write the 0

So the next digit of the quotient is 0. Write it over the 2: zero 7s
fit.

Then do the steps anyway. 0 times 7 is 0, and 2 minus 0 is 2. Bring
down the 8, and you have 28.

28 divided by 7 is 4. So the quotient is 904. Check: 904 times 7
is 6,328.

```figure
(m6p2-ldiv 140 36 "7" "6328" (if (>= (said) 2) "904" "90") (if (>= (said) 2) 3 2)
  (cond ((>= (said) 2) '(("63" 1 #t) ("02" 2 #f) ("0" 2 #t) ("28" 3 #f) ("28" 3 #t) ("0" 3 #f)))
        ((>= (said) 1) '(("63" 1 #t) ("02" 2 #f) ("0" 2 #t) ("28" 3 #f)))
        (else '(("63" 1 #t) ("02" 2 #f)))))
(text 210 36 (if (>= (said) 2) "" "write 0") 'left 'small 'bold)
(if (>= (said) 2) (text 160 205 "904 x 7 = 6,328" 'centre 'body 'bold))
```

---

## Why the 0 matters

Leave out the 0, and you get 94. Check it: 94 times 7 is only 658.
That is far too small.

The digits of 904 stand for 9 hundreds, 0 tens and 4 ones. The 0 holds
the tens place, so the 9 stays in the hundreds.

An estimate catches the slip too. 6,328 divided by 7 is about 6,300
divided by 7, which is 900. So the answer must be in the hundreds.

```figure
(still
  (for-range 0 3 (lambda (i) (frame (+ 55 (* 70 i)) 90 70 44 'ink 1.5)))
  (text 90 82 "hundreds" 'centre 'small)
  (text 160 82 "tens" 'centre 'small)
  (text 230 82 "ones" 'centre 'small)
  (text 90 120 "9" 'centre 'big 'bold)
  (text 160 120 "0" 'centre 'big 'bold)
  (text 230 120 "4" 'centre 'big 'bold))
(text 160 40 "94 x 7 = 658: far too small" 'centre 'small)
(if (>= (said) 1) (text 160 160 "the 0 holds the tens place" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 196 "6,300 ÷ 7 = 900: in the hundreds" 'centre 'small))
```

---

## A 0 at the end

A 0 can come at the end too. Try 4,850 divided by 5.

48 divided by 5 is 9, with 3 left. Bring down the 5: 35. And 35
divided by 5 is 7, with nothing left.

It is tempting to stop here. But the last 0 has not been brought down
yet. 5 fits in 0 zero times, so write 0. The quotient is 970.

Check: 970 times 5 is 4,850.

```figure
(m6p2-ldiv 130 30 "5" "4850"
  (cond ((>= (said) 2) "970") ((>= (said) 1) "97") (else "")) (if (>= (said) 2) 3 2)
  (cond ((>= (said) 2) '(("45" 1 #t) ("35" 2 #f) ("35" 2 #t) ("00" 3 #f) ("0" 3 #t) ("0" 3 #f)))
        ((>= (said) 1) '(("45" 1 #t) ("35" 2 #f) ("35" 2 #t) ("0" 2 #f)))
        (else '())))
(if (>= (said) 2) (text 160 194 "one more digit: 0" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 214 "970 x 5 = 4,850" 'centre 'small 'bold))
```

---

## Where it starts

Bigger numbers use the same steps. Try 20,604 divided by 34.

34 does not fit in 2, or in 20. So start with 206. The first digit of
the quotient goes over the 6.

That tells you the size before you begin. The 6, the 0 and the 4 each
give one digit, so the quotient has 3 digits.

```figure
(m6p2-ldiv 120 50 "34" "20604" (if (>= (said) 2) "___" "") 4 '())
(if (>= (said) 1)
  (begin
    (frame 126 56 44 22 'grey 2)
    (text 148 120 "start with 206" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 160 "3 digits in the quotient" 'centre 'small))
```

---

## Finish it

Round 34 to 30. 206 divided by 30 is about 6. 6 times 34 is 204, and
2 is left.

Bring down the 0, and you have 20. 34 does not fit in 20, so write 0.

Bring down the 4: 204. That is 6 times 34 again. The quotient is 606.

Check: 606 times 34 is 20,604.

```figure
(m6p2-ldiv 90 30 "34" "20604"
  (cond ((>= (said) 2) "606") ((>= (said) 1) "60") (else "6")) (cond ((>= (said) 2) 4) ((>= (said) 1) 3) (else 2))
  (cond ((>= (said) 2) '(("204" 2 #t) ("20" 3 #f) ("0" 3 #t) ("204" 4 #f) ("204" 4 #t) ("0" 4 #f)))
        ((>= (said) 1) '(("204" 2 #t) ("20" 3 #f) ("0" 3 #t) ("20" 3 #f)))
        (else '(("204" 2 #t) ("2" 2 #f)))))
(text 175 72 "206 ÷ 30: about 6" 'left 'small)
(if (>= (said) 1) (text 175 112 "34 in 20? none: 0" 'left 'small 'bold))
(if (>= (said) 2) (text 175 152 "204 ÷ 34 = 6" 'left 'small))
(if (>= (said) 3) (text 160 206 "606 x 34 = 20,604" 'centre 'body 'bold))
```

---

## Three-digit divisors

A three-digit divisor works the same way. Try 8,856 divided by 123.

123 does not fit in 88, so start with 885. Round 123 to 120. 885
divided by 120 is about 7.

7 times 123 is 861, and 885 minus 861 is 24. Bring down the 6: 246.

246 divided by 120 is about 2. And 2 times 123 is exactly 246. The
quotient is 72.

```figure
(m6p2-ldiv 100 30 "123" "8856" (cond ((>= (said) 3) "72") ((>= (said) 2) "7") (else "")) (if (>= (said) 3) 3 2)
  (cond ((>= (said) 3) '(("861" 2 #t) ("246" 3 #f) ("246" 3 #t) ("0" 3 #f)))
        ((>= (said) 2) '(("861" 2 #t) ("246" 3 #f)))
        (else '())))
(if (>= (said) 1) (text 172 52 "885 ÷ 120: about 7" 'left 'small))
(if (>= (said) 2) (text 172 76 "7 x 123 = 861" 'left 'small))
(if (>= (said) 3)
  (begin
    (text 172 100 "2 x 123 = 246" 'left 'small)
    (text 160 196 "8,856 ÷ 123 = 72" 'centre 'body 'bold)))
```

---

## One more, slowly

Here is one with both: 25,375 divided by 125.

125 does not fit in 25, so start with 253. 2 times 125 is 250, and 3
is left.

Bring down the 7: 37. 125 does not fit in 37, so write 0.

Bring down the 5: 375. 3 times 125 is 375, and nothing is left. The
quotient is 203.

Check with an estimate: 25,000 divided by 125 is 200. And 203 times
125 is 25,375 exactly.

```figure
(m6p2-ldiv 120 30 "125" "25375"
  (cond ((>= (said) 3) "203") ((>= (said) 2) "20") ((>= (said) 1) "2") (else ""))
  (cond ((>= (said) 3) 4) ((>= (said) 2) 3) (else 2))
  (cond ((>= (said) 3) '(("250" 2 #t) ("37" 3 #f) ("0" 3 #t) ("375" 4 #f) ("375" 4 #t) ("0" 4 #f)))
        ((>= (said) 2) '(("250" 2 #t) ("37" 3 #f) ("0" 3 #t) ("375" 4 #f)))
        ((>= (said) 1) '(("250" 2 #t) ("3" 2 #f)))
        (else '())))
(if (>= (said) 2) (text 210 112 "125 in 37? 0" 'left 'small 'bold))
(if (>= (said) 4)
  (begin
    (text 160 196 "25,000 ÷ 125 = 200" 'centre 'small)
    (text 160 214 "203 x 125 = 25,375" 'centre 'small 'bold)))
```

---

## In short

The same four steps work for any size of number.

When the divisor does not fit after you bring down a digit, write 0 in
the quotient. Never skip it.

Every digit you bring down gives one digit of the quotient. An
estimate tells you how big the answer should be.

```figure
(still (text 160 50 "the same four steps" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 100 "it does not fit? write 0" 'centre 'body 'bold)
    (text 160 124 "never skip it" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 170 "each digit brought down: one digit" 'centre 'small)
    (text 160 192 "estimate the size first" 'centre 'small)))
```
