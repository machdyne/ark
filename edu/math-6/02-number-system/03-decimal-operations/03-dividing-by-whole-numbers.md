# Dividing a decimal by a whole number

```lesson
(objective "Divide a decimal by a whole number with long division, keeping the decimal point of the quotient above the decimal point of the dividend, such as 45.36 ÷ 12 = 3.78.")
(standards "6.NS.B.3")
(minutes 25)
```

You divide a decimal by a whole number with long division, as with whole numbers. Put the decimal point of the quotient straight above the decimal point of the dividend.

$45.36 ÷ 12$: $45 ÷ 12 = 3$, with 9 left. Write the decimal point above. Bring down 3: $93 ÷ 12 = 7$, 9 left. Bring down 6: $96 ÷ 12 = 8$.

```figure
(m6p2-ldiv 140 30 "12" "45.36" "3.78" 4 '(("36" 1 #t) ("9 3" 3 #f) ("8 4" 3 #t) ("96" 4 #f) ("96" 4 #t) ("0" 4 #f)))
(caption "45.36 ÷ 12 = 3.78")
```

```check
(text
  (ask "Find 45.36 ÷ 12.")
  (accept "3.78") (accept "3.780")
  (true "45.36 ÷ 12 = 3.78")
  (wrong-if "378" "The quotient needs a decimal point straight above the one in 45.36. Estimate: 45 ÷ 12 is a little under 4.")
  (wrong-if "37.8" "The point goes above the point of the dividend, after the 3. Estimate: 45 ÷ 12 is about 4.")
  (hint "Estimate first: 48 ÷ 12 = 4."))
```

---

## Quotients less than 1

$2.94 ÷ 7$: 7 does not fit in 2, so write 0 over the 2 and the decimal point above. Then $29 ÷ 7 = 4$, 1 left, and $14 ÷ 7 = 2$.

$$ 2.94 ÷ 7 = 0.42 $$

```check
(text
  (ask "Find 3.6 ÷ 24.")
  (accept "0.15") (accept ".15") (accept "0.150")
  (true "3.6 ÷ 24 = 0.15")
  (wrong-if "1.5" "24 does not fit in 3, so the ones digit is 0: 0.1... The quotient is less than 1.")
  (wrong-if "0.015" "The decimal point goes straight above the point in 3.6. 36 tenths ÷ 24 = 1 tenth, 12 left.")
  (hint "24 does not fit in 3: write 0. Then 36 ÷ 24 = 1, 12 left.")
  (hint "Write a 0 after 3.6 and bring it down: 120 ÷ 24 = 5."))
```

---

## Writing zeros

When something is left after the last digit, write a 0 after it and keep dividing. A 0 at the end of a decimal does not change its value.

$5.4 ÷ 8$: write 5.400. $54 ÷ 8 = 6$, 6 left. $60 ÷ 8 = 7$, 4 left. $40 ÷ 8 = 5$. So 0.675.

```check
(text
  (ask "Find 5.4 ÷ 8.")
  (accept "0.675") (accept ".675")
  (true "5.4 ÷ 8 = 0.675")
  (wrong-if "0.6" "6 tenths are left after 0.6. Write zeros and keep dividing: 60 hundredths ÷ 8.")
  (wrong-if "0.6 R 6" "With decimals, write zeros and divide on instead of stopping with a remainder.")
  (hint "Write 5.400 and keep dividing."))
```

---

## Worked example

```example
(example
  (problem "Find 61.2 ÷ 18.")
  (step "18 does not fit in 6. 61 ÷ 18 = 3: 3 x 18 = 54, 7 left.")
  (step "Write the decimal point above. Bring down 2: 72 ÷ 18 = 4, nothing left.")
  (step "Estimate: 60 ÷ 20 = 3. 3.4 is close.")
  (answer "61.2 ÷ 18 = 3.4"))
```

```check
(text
  (ask "Now you: find 9.03 ÷ 3.")
  (accept "3.01") (accept "3.010")
  (true "9.03 ÷ 3 = 3.01")
  (wrong-if "3.1" "3 does not fit in 0 tenths: that place needs a 0. 3.01.")
  (wrong-if "0.301" "The decimal point goes straight above the point in 9.03. 9 ÷ 3 = 3 ones.")
  (hint "9 ÷ 3 = 3. Then 0 ÷ 3 = 0, then 3 ÷ 3 = 1."))
```

---

## Practice

```check
(text
  (ask "Find 7.65 ÷ 5.")
  (accept "1.53") (accept "1.530")
  (true "7.65 ÷ 5 = 1.53")
  (wrong-if "15.3" "The point goes straight above the point in 7.65. Estimate: 7.65 ÷ 5 is a little over 1.")
  (hint "7 ÷ 5 = 1, 2 left."))
```

```check
(text
  (ask "Find 0.396 ÷ 12.")
  (accept "0.033") (accept ".033")
  (true "0.396 ÷ 12 = 0.033")
  (wrong-if "0.33" "12 does not fit in 3 tenths: write 0 in the tenths. 39 hundredths ÷ 12 = 3, 3 left.")
  (hint "12 does not fit in 0 or 3. Start with 39 hundredths."))
```

---

```check
(text
  (ask "Find 104.5 ÷ 22.")
  (accept "4.75") (accept "4.750")
  (true "104.5 ÷ 22 = 4.75")
  (wrong-if "4.7" "1.1 is left after 4.7. Write a 0 and keep dividing: 110 ÷ 22 = 5.")
  (hint "104 ÷ 22 = 4, 16 left.")
  (hint "Bring down 5: 165 ÷ 22 = 7, 11 left. Write a 0."))
```

```check
(choice
  (ask "Where does the decimal point of the quotient go in long division by a whole number?")
  (right "Straight above the decimal point of the dividend")
  (wrong "After the last digit of the quotient"
    "That gives a whole number, which is often far too big. Estimate to see: 45.36 ÷ 12 is about 4, not 378.")
  (wrong "Count the decimal places of the dividend and the divisor and add them"
    "That rule is for multiplying. For dividing by a whole number, the point goes straight up.")
  (hint "Each digit of the quotient sits above the place it came from."))
```

When you divide a decimal by a whole number, the quotient's decimal point goes straight above the dividend's, and you write zeros to divide on.

# Lecture

## Sharing a bill

Twelve friends share a bill of 45 dollars 36 cents equally. How much
does each one pay?

That is 45.36 divided by 12. In the last lesson, you multiplied
decimals and counted places to put the point back.

Dividing by a whole number is easier than that. You use long division,
and the point goes straight up.

```figure
(still (text 160 40 "a bill of 45.36 dollars" 'centre 'body 'bold))
(for-range 0 12 (lambda (i) (circle (+ 50 (* 20 i)) 80 7 'cool)))
(text 160 106 "12 friends" 'centre 'small)
(if (>= (said) 1) (text 160 150 "45.36 ÷ 12 = ?" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 196 "the point goes straight up" 'centre 'small 'bold))
```

---

## Estimate first

Before you divide, estimate. 45.36 is close to 48, and 48 divided by
12 is 4.

45.36 is a little less than 48. So each friend pays a little less than
4 dollars.

Keep that in mind. It will tell you if the point ends up in the wrong
place.

```figure
(text 160 50 "45.36 is close to 48" 'centre 'body)
(text 160 80 "48 ÷ 12 = 4" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 126 "a little less than 4" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 176 "3.something, not 37 or 378" 'centre 'small))
```

---

## Divide as usual

12 does not fit in 4, so start with 45. 45 divided by 12 is 3, and 9
is left. Write the 3 over the 5.

Now you reach the decimal point of 45.36. Write a point in the
quotient, straight above it.

Bring down the 3: 93. 93 divided by 12 is 7, because 7 times 12
is 84. 9 is left.

Bring down the 6: 96. 96 divided by 12 is 8 exactly. Each friend pays
3 dollars 78 cents.

```figure
(m6p2-ldiv 130 30 "12" "45.36"
  (cond ((>= (said) 3) "3.78") ((>= (said) 2) "3.7") ((>= (said) 1) "3.") (else "3"))
  (cond ((>= (said) 3) 4) ((>= (said) 2) 3) ((>= (said) 1) 2) (else 1))
  (cond ((>= (said) 3) '(("36" 1 #t) ("9 3" 3 #f) ("8 4" 3 #t) ("96" 4 #f) ("96" 4 #t) ("0" 4 #f)))
        ((>= (said) 2) '(("36" 1 #t) ("9 3" 3 #f) ("8 4" 3 #t) ("9" 3 #f)))
        (else '(("36" 1 #t) ("9" 1 #f)))))
(if (>= (said) 1) (text 160 192 "the point: straight up" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 214 "45.36 ÷ 12 = 3.78" 'centre 'body 'bold))
```

---

## Why straight up?

Why does the point go straight up? Think in cents. 45 dollars 36 cents
is 4,536 cents.

4,536 divided by 12 is 378 cents, with whole numbers only. And 378
cents is 3 dollars 78 cents, or 3.78 dollars.

The same digits, 3, 7 and 8, came out. Each one sits above the place
it came from: ones over ones, tenths over tenths, hundredths over
hundredths.

```figure
(text 160 44 "45.36 dollars = 4,536 cents" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 160 84 "4,536 ÷ 12 = 378 cents" 'centre 'body)
    (text 160 112 "= 3.78 dollars" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 160 "ones over ones," 'centre 'small)
    (text 160 180 "tenths over tenths" 'centre 'small 'bold)))
```

---

## Less than 1

Sometimes the quotient is less than 1. Try 3.15 divided by 9.

9 does not fit in 3, so write 0 in the ones place, and the point next
to it.

Then 31 tenths divided by 9 is 3 tenths, because 3 times 9 is 27. 4
is left.

Bring down the 5: 45. 45 divided by 9 is 5. So 3.15 divided by 9
is 0.35.

```figure
(m6p2-ldiv 140 30 "9" "3.15"
  (cond ((>= (said) 3) "0.35") ((>= (said) 2) "0.3") ((>= (said) 1) "0.") (else ""))
  (cond ((>= (said) 3) 3) ((>= (said) 2) 2) ((>= (said) 1) 1) (else 0))
  (cond ((>= (said) 3) '(("2 7" 2 #t) ("45" 3 #f) ("45" 3 #t) ("0" 3 #f)))
        ((>= (said) 2) '(("2 7" 2 #t) ("4" 2 #f)))
        (else '())))
(if (>= (said) 1) (text 212 30 "9 in 3? 0" 'left 'small 'bold))
(if (>= (said) 3) (text 160 200 "3.15 ÷ 9 = 0.35" 'centre 'body 'bold))
```

---

## Writing zeros

What if something is left after the last digit? Try 6.3 divided by 4.

6 divided by 4 is 1, with 2 left. Bring down the 3: 23. That gives 5,
and 3 is left. But there are no digits left to bring down.

A 0 at the end of a decimal does not change its value. 6.3 is the same
as 6.300. So write zeros, and keep dividing.

30 divided by 4 is 7, with 2 left. 20 divided by 4 is 5, with nothing
left. The quotient is 1.575.

```figure
(define z (>= (said) 2))
(m6p2-ldiv 130 30 "4" (if z "6.300" "6.3")
  (cond ((>= (said) 3) "1.575") ((>= (said) 1) "1.5") (else "1"))
  (cond ((>= (said) 3) 4) ((>= (said) 1) 2) (else 0))
  (cond ((>= (said) 3) '(("4" 0 #t) ("2 3" 2 #f) ("2 0" 2 #t) ("30" 3 #f) ("28" 3 #t) ("20" 4 #f) ("20" 4 #t) ("0" 4 #f)))
        ((>= (said) 1) '(("4" 0 #t) ("2 3" 2 #f) ("2 0" 2 #t) ("3" 2 #f)))
        (else '(("4" 0 #t) ("2" 0 #f)))))
(if (= (said) 1) (text 220 132 "3 left" 'left 'small))
(if (>= (said) 2) (text 220 52 "6.3 = 6.300" 'left 'small 'bold))
```

---

## A 0 inside

A 0 can be needed inside the quotient too, just as in whole numbers.
Try 8.24 divided by 4.

8 divided by 4 is 2. Then 4 does not fit in 2 tenths, so write 0 in the
tenths place.

Bring down the 4: 24 hundredths. That is 6 hundredths. The quotient
is 2.06, not 2.6.

```figure
(m6p2-ldiv 140 30 "4" "8.24"
  (cond ((>= (said) 2) "2.06") ((>= (said) 1) "2.0") (else "2"))
  (cond ((>= (said) 2) 3) ((>= (said) 1) 2) (else 0))
  (cond ((>= (said) 2) '(("8" 0 #t) ("0 2" 2 #f) ("0" 2 #t) ("24" 3 #f) ("24" 3 #t) ("0" 3 #f)))
        ((>= (said) 1) '(("8" 0 #t) ("0 2" 2 #f) ("0" 2 #t) ("2" 2 #f)))
        (else '(("8" 0 #t) ("0" 0 #f)))))
(if (>= (said) 1) (text 212 30 "4 in 2? 0" 'left 'small 'bold))
(if (>= (said) 2) (text 160 206 "2.06, not 2.6" 'centre 'body 'bold))
```

---

## Two slips

Watch for two slips. The first is forgetting the point. Then 45.36
divided by 12 comes out as 378. Your estimate said a little less than 4.

The second is counting places, as you do when you multiply. That rule
is not for dividing by a whole number. Here the point simply goes
straight up.

```figure
(text 160 44 "45.36 ÷ 12 = 378?" 'centre 'body)
(text 160 68 "the estimate said about 4" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 160 120 "count places? no" 'centre 'body)
    (text 160 144 "that is for multiplying" 'centre 'small)
    (text 160 190 "the point goes straight up" 'centre 'body 'bold)))
```

---

## One more, slowly

Find 27.3 divided by 14. Estimate first: 28 divided by 14 is 2. So the
answer is a little less than 2.

14 does not fit in 2. 27 divided by 14 is 1, with 13 left. Write the 1,
and the point straight above the point.

Bring down the 3: 133. 9 times 14 is 126, so write 9. 7 is left.

There are no digits left, so write a 0 and bring it down: 70. 70
divided by 14 is 5. The quotient is 1.95, a little less than 2.

```figure
(m6p2-ldiv 130 30 "14" (if (>= (said) 3) "27.30" "27.3")
  (cond ((>= (said) 3) "1.95") ((>= (said) 2) "1.9") ((>= (said) 1) "1.") (else ""))
  (cond ((>= (said) 3) 4) ((>= (said) 2) 3) ((>= (said) 1) 2) (else 0))
  (cond ((>= (said) 3) '(("14" 1 #t) ("13 3" 3 #f) ("12 6" 3 #t) ("70" 4 #f) ("70" 4 #t) ("0" 4 #f)))
        ((>= (said) 2) '(("14" 1 #t) ("13 3" 3 #f) ("12 6" 3 #t) ("7" 3 #f)))
        ((>= (said) 1) '(("14" 1 #t) ("13" 1 #f)))
        (else '())))
(text 212 30 "about 2" 'left 'small)
(if (>= (said) 3) (text 160 206 "27.3 ÷ 14 = 1.95" 'centre 'body 'bold))
```

---

## In short

To divide a decimal by a whole number, use long division.

Put the point of the quotient straight above the point of the
dividend. Write zeros where a place needs one, and at the end to keep
dividing.

Estimate first, so you know about how big the answer should be.

```figure
(still (text 160 50 "the point goes straight up" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 100 "write 0 where a place needs it" 'centre 'small)
    (text 160 124 "add zeros at the end, divide on" 'centre 'small)))
(if (>= (said) 2) (text 160 176 "estimate first" 'centre 'body 'bold))
```
