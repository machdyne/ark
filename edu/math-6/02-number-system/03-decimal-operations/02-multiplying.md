# Multiplying decimals

```lesson
(objective "Multiply multi-digit decimals with the standard algorithm and place the decimal point by the places in the factors, checking with an estimate, such as 3.42 x 1.6 = 5.472.")
(standards "6.NS.B.3")
(minutes 25)
```

To multiply decimals, multiply as if they were whole numbers, then place the decimal point by counting decimal places.

$3.42 * 1.6$: first find $342 * 16$ with the standard algorithm.

```text
     342
  x   16
  ------
    2052
   3420
  ------
    5472
```

3.42 has 2 decimal places and 1.6 has 1. The product has $2 + 1 = 3$ decimal places: 5.472.

Why? $3.42 = 342/100$ and $1.6 = 16/10$. Their product is $5472/1000$, which is 5.472.

```check
(text
  (ask "Find 2.5 x 1.3. (25 x 13 = 325.)")
  (accept "3.25") (accept "3.250")
  (true "2.5 * 1.3 = 3.25")
  (wrong-if "32.5" "2.5 has 1 decimal place and 1.3 has 1. The product has 2: 3.25.")
  (wrong-if "0.325" "1 + 1 = 2 decimal places, not 3. 3.25.")
  (hint "Count the decimal places in both factors."))
```

---

## Count the places

The number of decimal places in the product is the sum of the decimal places in the factors.

```check
(number
  (ask "How many decimal places does 0.27 x 4.13 have, before any zeros at the end are dropped?")
  (answer 4) (from "2 + 2")
  (true "0.27 * 4.13 = 1.1151")
  (wrong-if 2 "Each factor has 2 decimal places. Add them: hundredths times hundredths are ten-thousandths, 4 places.")
  (hint "Add the places of the two factors."))
```

---

## An estimate catches a misplaced point

Round the factors to estimate: $3.42 * 1.6$ is about $3 * 2 = 6$. The product 5.472 is near 6. A product like 54.72 or 0.5472 cannot be right.

```check
(choice
  (ask "Which is the product 23.4 x 5.6? (234 x 56 = 13,104.)")
  (right "131.04" (true "23.4 * 5.6 = 131.04"))
  (wrong "1310.4" (false "23.4 * 5.6 = 1310.4")
    "Estimate: 23 x 6 is about 140. 1,310.4 is ten times too big. 1 + 1 = 2 decimal places: 131.04.")
  (wrong "13.104" (false "23.4 * 5.6 = 13.104")
    "Estimate: 23 x 6 is about 140. 13.104 is ten times too small. The product has 2 decimal places.")
  (hint "23 x 6 = ?"))
```

---

## Zeros in the product

$0.25 * 0.04$: $25 * 4 = 100$. The product needs $2 + 2 = 4$ decimal places, so write zeros in front: 0.0100. That is 0.01.

```check
(text
  (ask "Find 0.7 x 0.08. (7 x 8 = 56.)")
  (accept "0.056") (accept ".056") (accept "0.0560")
  (true "0.7 * 0.08 = 0.056")
  (wrong-if "0.56" "1 + 2 = 3 decimal places. 56 has only 2 digits, so write a 0 in front: 0.056.")
  (wrong-if "5.6" "Tenths times hundredths are thousandths: 3 decimal places. 0.056.")
  (hint "The product needs 3 decimal places."))
```

---

## Worked example

```example
(example
  (problem "Find 12.5 x 0.32.")
  (step "Multiply whole numbers: 125 x 32 = 4,000.")
  (step "12.5 has 1 decimal place, 0.32 has 2: the product has 3.")
  (step "4.000, which is 4.")
  (step "Estimate: 12 x 0.3 is about 3.6. 4 is close.")
  (answer "12.5 x 0.32 = 4"))
```

```check
(text
  (ask "Now you: find 4.06 x 2.5. (406 x 25 = 10,150.)")
  (accept "10.15") (accept "10.150")
  (true "4.06 * 2.5 = 10.15")
  (wrong-if "101.5" "2 + 1 = 3 decimal places: 10.150. Estimate: 4 x 2.5 = 10.")
  (wrong-if "1.015" "Estimate: 4 x 2.5 = 10. 1.015 is too small. 3 places from 10150 give 10.150.")
  (hint "Count 3 places from the right of 10150."))
```

---

## Practice

```check
(text
  (ask "Find 1.25 x 8.")
  (accept "10") (accept "10.00") (accept "10.0")
  (true "1.25 * 8 = 10")
  (wrong-if "100" "1.25 has 2 decimal places: 125 x 8 = 1000, so 10.00. Estimate: 1 x 8 = 8.")
  (hint "125 x 8 = 1,000."))
```

```check
(text
  (ask "Find 6.03 x 0.9.")
  (accept "5.427")
  (true "6.03 * 0.9 = 5.427")
  (wrong-if "54.27" "2 + 1 = 3 decimal places. Estimate: 6 x 1 = 6.")
  (wrong-if "5.4027" "Multiply 603 x 9 = 5,427 as a whole number first. Then count 3 places: 5.427.")
  (hint "603 x 9 = 5,427."))
```

---

```check
(text
  (ask "Find 0.15 x 0.6.")
  (accept "0.09") (accept ".09") (accept "0.090") (accept ".090")
  (true "0.15 * 0.6 = 0.09")
  (wrong-if "0.9" "15 x 6 = 90, and the product needs 3 decimal places: 0.090. That is 0.09.")
  (hint "15 x 6 = 90."))
```

```check
(text
  (ask "Find 3.42 x 1.6.")
  (accept "5.472")
  (true "3.42 * 1.6 = 5.472")
  (wrong-if "54.72" "Estimate: 3 x 2 = 6. 54.72 is far too big. 2 + 1 = 3 decimal places.")
  (hint "342 x 16 = 5,472."))
```

Multiply as whole numbers, give the product as many decimal places as the factors have together, and check with an estimate.

# Lecture

## A garden bed

A garden bed is 3.42 meters long and 1.6 meters wide. Its area is 3.42
times 1.6 square meters.

Last time, you lined up the points to add and subtract. Multiplying
is different. You do not line up the points at all.

Instead, you multiply as if there were no points. Then you put the
point back in the right place.

```figure
(still
  (rect 70 56 205 96 'grey)
  (frame 70 56 205 96 'ink 1.5)
  (text 172 48 "3.42 m" 'centre 'small)
  (text 62 108 "1.6 m" 'right 'small))
(text 160 178 "area = 3.42 x 1.6" 'centre 'body)
(if (>= (said) 1)
  (text 160 204 (if (>= (said) 2) "multiply, then place the point" "do not line up the points") 'centre 'small 'bold))
```

---

## Forget the points

First, forget the points. Find 342 times 16 with the standard
algorithm.

342 times 6 is 2,052.

342 times 10 is 3,420.

Add the two partial products: 5,472.

```figure
(define (put s y)
  (let ((n (string-length s)))
    (for-range 0 n (lambda (i) (label (- 200 (* 18 (- n 1 i))) y (substring s i (+ i 1)) 'body 'bold)))))
(still
  (put "342" 50)
  (put "16" 76)
  (text 120 76 "x" 'centre 'body 'bold)
  (line 120 86 210 86 'ink 1.5))
(if (>= (said) 1)
  (begin
    (put "2052" 110)
    (text 222 110 "342 x 6" 'left 'small)))
(if (>= (said) 2)
  (begin
    (put "3420" 134)
    (text 222 134 "342 x 10" 'left 'small)))
(if (>= (said) 3)
  (begin
    (line 120 144 210 144 'ink 1.5)
    (put "5472" 168)
    (text 222 168 "add" 'left 'small)))
```

---

## Count the places

Now put the point back. 3.42 has 2 decimal places, and 1.6 has 1.

Together, that makes 3 decimal places. So count 3 places from the
right of 5472.

The product is 5.472. The garden bed has an area of 5.472 square
meters.

```figure
(text 160 50 "3.42: 2 decimal places" 'centre 'body)
(text 160 76 "1.6: 1 decimal place" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 160 116 "2 + 1 = 3 places" 'centre 'body 'bold)
    (text 160 142 "5472 becomes 5.472" 'centre 'body)))
(if (>= (said) 2) (text 160 190 "5.472 square meters" 'centre 'body 'bold))
```

---

## Why counting works

Why does counting places work? Write the factors as fractions. 3.42 is
$342/100$, and 1.6 is $16/10$.

```say
(say "Why does counting places work? Write the factors as fractions. 3.42 is 342 hundredths, and 1.6 is 16 tenths.")
```

Multiply the fractions. The top is 342 times 16, which is 5,472. The
bottom is 100 times 10, which is 1,000.

So the product is 5,472 thousandths, which is 5.472. Hundredths times
tenths make thousandths.

```figure
(math 160 40 "3.42 = 342/100" 16)
(math 160 86 "1.6 = 16/10" 16)
(if (>= (said) 1)
  (begin
    (text 160 132 "top: 342 x 16 = 5,472" 'centre 'small)
    (text 160 152 "bottom: 100 x 10 = 1,000" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 184 "5,472 thousandths = 5.472" 'centre 'body 'bold)
    (text 160 208 "hundredths x tenths = thousandths" 'centre 'small)))
```

---

## Estimate to check

An estimate catches a point in the wrong place. Round each factor. Then
the 3.42 is about 3, and the 1.6 is about 2.

3 times 2 is 6. So the product should be near 6.

The product we found, 5.472, is near 6. But 54.72 would be about ten
times too big, and 0.5472 would be about ten times too small.

```figure
(text 160 44 "3.42 x 1.6" 'centre 'big 'bold)
(text 160 76 "3.42: about 3     1.6: about 2" 'centre 'small)
(if (>= (said) 1) (text 160 108 "3 x 2 = 6" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 70 160 "0.5472" 'centre 'body)
    (text 160 160 "5.472" 'centre 'body 'bold)
    (text 250 160 "54.72" 'centre 'body)
    (line 40 155 100 155 'bad 2)
    (line 224 155 276 155 'bad 2)
    (text 70 184 "too small" 'centre 'small)
    (text 160 184 "near 6" 'centre 'small 'bold)
    (text 250 184 "too big" 'centre 'small)))
```

---

## Zeros in front

Sometimes the product is too short for its places. Find 0.06
times 0.4.

6 times 4 is 24. The factors have 2 and 1 decimal places, so the
product needs 3.

But 24 has only 2 digits. Write a zero in front to fill the third
place: 0.024.

Does that make sense? 0.4 is less than a half. So the product is less
than half of 0.06, which is 0.03. And 0.024 is less than 0.03.

```figure
(text 160 44 "0.06 x 0.4" 'centre 'big 'bold)
(if (>= (said) 1)
  (begin
    (text 160 84 "6 x 4 = 24" 'centre 'body)
    (text 160 108 "2 + 1 = 3 places" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (text 160 150 "0.024" 'centre 'big 'bold)
    (text 160 172 "a 0 fills the third place" 'centre 'small)))
(if (>= (said) 3) (text 160 206 "less than half of 0.06, or 0.03" 'centre 'small))
```

---

## Zeros at the end

Zeros at the end work the other way. Find 2.5 times 0.8.

25 times 8 is 200. Two decimal places make 2.00.

Zeros at the end of a decimal can be dropped, so the product is 2.
Count the places first, and drop the zeros after.

```figure
(text 160 44 "2.5 x 0.8" 'centre 'big 'bold)
(if (>= (said) 1)
  (begin
    (text 160 88 "25 x 8 = 200" 'centre 'body)
    (text 160 112 "1 + 1 = 2 places: 2.00" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (text 160 156 "2.00 = 2" 'centre 'big 'bold)
    (text 160 190 "count places, then drop end zeros" 'centre 'small)))
```

---

## An example, slowly

Here is one slowly: 4.7 times 2.36. Estimate first. It is about 5
times 2, which is 10.

Now multiply 236 by 47. 236 times 7 is 1,652. 236 times 40 is 9,440.

Add them: 11,092.

Now the point. 4.7 has 1 decimal place, and 2.36 has 2. So the
product has 3: 11.092.

That is close to the estimate of 10. It makes sense.

```figure
(define (put s y)
  (let ((n (string-length s)))
    (for-range 0 n (lambda (i) (label (- 150 (* 16 (- n 1 i))) y (substring s i (+ i 1)) 'body 'bold)))))
(put "236" 50)
(put "47" 74)
(text 70 74 "x" 'centre 'body 'bold)
(line 70 84 158 84 'ink 1.5)
(text 180 50 "about 5 x 2 = 10" 'left 'small)
(if (>= (said) 1)
  (begin
    (put "1652" 106)
    (put "9440" 128)))
(if (>= (said) 2)
  (begin
    (line 70 138 158 138 'ink 1.5)
    (put "11092" 160)))
(if (>= (said) 3)
  (begin
    (text 180 110 "1 + 2 = 3 places" 'left 'small)
    (text 180 140 "11.092" 'left 'body 'bold)))
(if (>= (said) 4) (text 160 204 "close to 10: it makes sense" 'centre 'small 'bold))
```

---

## In short

To multiply decimals, multiply as if they were whole numbers.

Then add up the decimal places in the factors. The product gets that
many places. Write zeros in front if you need them.

Finally, estimate. A product far from your estimate has its point in
the wrong place.

```figure
(still (text 160 50 "multiply, then place" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 100 "places in the product =" 'centre 'body)
    (text 160 124 "places in the factors, added" 'centre 'body)))
(if (>= (said) 2) (text 160 180 "estimate to check" 'centre 'body 'bold))
```
