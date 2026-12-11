# Estimating products

```lesson
(objective "Estimate a product by rounding each factor to its greatest place and using powers of ten, such as 382 x 47 is about 400 x 50 = 20,000.")
(standards "5.NBT.B.5" "5.NBT.A.2")
(minutes 20)
```

You can estimate a product by rounding each factor first.

To estimate 382 × 47:

1. Round each factor to its greatest place: 382 is about 400, and 47 is
   about 50.
2. Multiply the digits that are not 0: $4 * 5 = 20$.
3. Multiply by the powers of ten: 400 is $4 * 10^2$ and 50 is
   $5 * 10$. Together that is $20 * 10^3$.

$$ 400 * 50 = 20000 $$

So 382 × 47 is about 20,000.

```figure
(m5p1-area 70 40 200 120 '(400) '(50) 1)
(label 170 190 "382 × 47 is about 400 × 50" 'body)
(label 170 214 "= 20,000" 'body 'bold)
```

```check
(number
  (ask "Estimate 618 × 32 by rounding each factor to its greatest place.")
  (answer 18000) (from "600 * 30")
  (wrong-if 1800 "6 × 3 = 18, but you must also multiply by the powers of ten: 100 × 10 = 1,000. So 18,000.")
  (wrong-if 180000 "Count the zeros: 600 has 2 and 30 has 1. That is 3 zeros: 18,000.")
  (wrong-if 21000 "618 rounds to 600, not 700. The tens digit, 1, is less than 5.")
  (hint "618 is about 600, and 32 is about 30.")
  (hint "6 × 3 = 18. Then 100 × 10 = 1,000."))
```

---

## Count the zeros

The powers of ten in the rounded factors tell how many zeros to write
after the product of the other digits.

$$ 700 * 90 = 63 * 10^3 = 63000 $$

Take care when that product ends in 0: $500 * 40$ is $20 * 10^3$, which
is 20,000, with 4 zeros.

```check
(number
  (ask "What is 500 × 80?")
  (answer 40000) (from "500 * 80")
  (wrong-if 4000 "5 × 8 = 40 already ends in a 0. Then write 3 more zeros for 100 × 10: 40,000.")
  (wrong-if 400000 "5 × 8 = 40, and 100 × 10 = 1,000. 40 × 1,000 = 40,000.")
  (hint "5 × 8 = 40.")
  (hint "40 × 1,000."))
```

---

## Why estimate

An estimate tells you about how big the answer is. If an exact answer
is far from the estimate, check your work.

```check
(choice
  (ask "Mia finds 289 × 61 = 1,763. Use an estimate to judge her answer.")
  (right "It is too small: 300 × 60 = 18,000." (true "300 * 60 = 18000"))
  (wrong "It looks right: 3 × 6 = 18." (false "3 * 6 = 1763")
    "3 × 6 = 18 is only the first part. 300 × 60 is 18 × 1,000, so the answer is near 18,000.")
  (wrong "It is too big: 289 + 61 = 350." (false "289 + 61 = 1763")
    "Adding the factors does not estimate a product. Round and multiply: 300 × 60.")
  (hint "Round 289 and 61 to their greatest places, then multiply."))
```

---

## Worked example

```example
(example
  (problem "Estimate 4,190 × 26.")
  (step "4,190 is about 4,000. 26 is about 30.")
  (step "4 × 3 = 12.")
  (step "1,000 × 10 = 10,000, which is 10 to the 4th power.")
  (answer "4,190 × 26 is about 120,000."))
```

```example
(example
  (problem "Estimate 853 × 7.")
  (step "853 is about 900. 7 stays 7.")
  (step (number (ask "900 × 7 = ?") (answer 6300) (from "900 * 7")
    (wrong-if 630 "9 × 7 = 63, then × 100: 6,300.")))
  (answer "853 × 7 is about 6,300."))
```

---

## Practice

```check
(number
  (ask "Estimate 72 × 48 by rounding each factor to its greatest place.")
  (answer 3500) (from "70 * 50")
  (wrong-if 350 "7 × 5 = 35, and 10 × 10 = 100. So 3,500.")
  (wrong-if 4000 "72 rounds to 70, not 80: its ones digit is 2.")
  (hint "70 × 50."))
```

```check
(number
  (ask "Estimate 2,815 × 91 by rounding each factor to its greatest place.")
  (answer 270000) (from "3000 * 90")
  (wrong-if 27000 "3 × 9 = 27, and 1,000 × 10 = 10,000. So 270,000.")
  (wrong-if 180000 "2,815 rounds to 3,000, not 2,000. The hundreds digit, 8, is 5 or more.")
  (hint "3,000 × 90."))
```

---

```check
(choice
  (ask "Which is the best estimate of 47 × 52?")
  (right "2,500" (true "50 * 50 = 2500"))
  (wrong "250" (false "50 * 50 = 250")
    "5 × 5 = 25, but 10 × 10 = 100. 25 × 100 = 2,500.")
  (wrong "25,000" (false "50 * 50 = 25000")
    "There are only 2 zeros in 50 × 50, one in each factor.")
  (wrong "99" (false "47 + 52 = 2500")
    "99 is the sum, 47 + 52. A product of two numbers near 50 is near 2,500.")
  (hint "Both are about 50."))
```

```check
(number
  (ask "What is 6,000 × 50?")
  (answer 300000) (from "6000 * 50")
  (wrong-if 30000 "6 × 5 = 30, which has its own 0. Then 4 more zeros: 300,000.")
  (wrong-if 3000000 "Count again: 6 × 5 = 30, then × 10,000 = 300,000.")
  (hint "6 × 5 = 30, and 1,000 × 10 = 10,000."))
```

So: round each factor to its greatest place, multiply the digits, then
write the zeros for the powers of ten.

# Lecture

## About how many?

A school orders 47 boxes of paper. Each box holds 382 sheets.

How many sheets is that? You could multiply 382 by 47. That takes some
work.

Often you only need to know about how many. That is an estimate, and
you can find it in your head.

```figure
(still
  (for-range 0 6 (lambda (i)
    (frame (+ 30 (* 44 i)) 60 38 38 'ink 1.5)
    (text (+ 49 (* 44 i)) 83 "382" 'centre 'tiny)))
  (text 300 83 "..." 'right 'body)
  (text 160 130 "47 boxes, 382 sheets in each" 'centre 'small))
(if (>= (said) 1) (text 160 170 "382 × 47 = ?" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 210 "about how many?" 'centre 'body))
```

---

## Round each factor

Step one is to round each factor to its greatest place.

The greatest place of 382 is the hundreds. So 382 is somewhere between
300 and 400.

Its tens digit is 8, which is 5 or more. So 382 rounds up to 400.

The greatest place of 47 is the tens. Its ones digit is 7, so 47 rounds
up to 50.

```figure
(still
  (text 160 20 "round to the greatest place" 'centre 'body 'bold)
  (m5p1-nl 30 290 80 300 400 10 50 0)
  (m5p1-nl 30 290 170 40 50 1 5 0))
(if (>= (said) 1) (begin (dot 243.2 80 'ink) (text 243.2 66 "382" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (arrow 243 48 288 48 'ink 1.5)
    (text 288 40 "about 400" 'right 'small)))
(if (>= (said) 3)
  (begin
    (dot 212 170 'ink)
    (text 212 156 "47" 'centre 'small 'bold)
    (arrow 212 138 288 138 'ink 1.5)
    (text 288 130 "about 50" 'right 'small)))
```

---

## The front digits

Now multiply 400 by 50. Start with the digits that are not zero.

That is 4 times 5, which is 20.

That part is easy in your head. But 20 is not the answer yet. The
zeros still count.

```figure
(still (text 160 60 "400 × 50" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 120 "4 × 5 = 20" 'centre 'big))
(if (>= (said) 2) (text 160 180 "now the zeros ..." 'centre 'body))
```

---

## Count the zeros

Think of 400 as 4 hundreds, and 50 as 5 tens.

Hundreds times tens makes thousands, because 100 times 10 is 1,000.

So the answer is 20 thousands. Write 20, then three zeros: one for
each zero in the factors.

So $400 * 50 = 20000$.

```say
(say "So four hundred times fifty equals twenty thousand.")
```

```figure
(still (text 160 40 "400 × 50" 'centre 'big 'bold))
(text 160 80 "4 hundreds × 5 tens" 'centre 'body)
(if (>= (said) 1) (text 160 110 "100 × 10 = 1,000" 'centre 'body))
(if (>= (said) 2) (text 160 150 "20, then 3 zeros" 'centre 'body))
(if (>= (said) 3) (text 160 200 "400 × 50 = 20,000" 'centre 'big 'bold))
```

---

## A picture of it

Here is a rectangle 400 by 50. Its area is the product, 20,000.

Inside it is the real rectangle, 382 by 47. It is a little smaller.

Its area is 17,954. The estimate, 20,000, is close. Close is all an
estimate needs to be.

```figure
(still
  (frame 40 40 240 120 'ink 2)
  (text 160 32 "400" 'centre 'body 'bold)
  (text 34 105 "50" 'right 'body 'bold))
(text 160 190 "400 × 50 = 20,000" 'centre 'body)
(if (>= (said) 1)
  (begin
    (rect 40 40 229 113 'grey)
    (frame 40 40 229 113 'ink 1)
    (rect 108 86 84 22 'paper)
    (text 150 102 "382 × 47" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 215 "382 × 47 = 17,954" 'centre 'body 'bold))
```

---

## Watch the zeros

Here is a trap. Try 500 times 40.

Five times 4 is 20. The factors have three zeros, so write three more.

The answer is 20,000. It has four zeros. The extra one comes from 5
times 4, which is 20.

Some people see four zeros, think they made a mistake, and drop one.
Do not! 500 times 40 is 20,000.

```figure
(still (text 160 40 "500 × 40" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 85 "5 × 4 = 20" 'centre 'body)
    (text 160 110 "3 zeros in the factors" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (text 160 160 "20,000" 'centre 'big 'bold)
    (text 160 182 "20 from 5 × 4, then 3 zeros" 'centre 'small)))
(if (>= (said) 3) (text 160 220 "not 2,000" 'centre 'body))
```

---

## Is it right?

An estimate also checks your work. Mia works out 289 times 61. She
gets 1,763.

Estimate first. 289 is about 300, and 61 is about 60. And 300 times 60
is 18,000.

Her answer is far too small, so she should work it again. The real
answer is 17,629, close to the estimate.

```figure
(still (m5p1-nl 30 280 140 0 20000 2000 10000 0))
(dot 52 140 'ink)
(text 52 120 "Mia: 1,763" 'centre 'small)
(if (>= (said) 1)
  (begin
    (dot 255 140 'ink)
    (text 255 120 "about 18,000" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (dot 250 140 'grey)
    (text 160 200 "far apart: work it again!" 'centre 'body 'bold)))
```

---

## An example, slowly

Let us estimate 4,190 times 26.

First round. The hundreds digit of 4,190 is 1, so it rounds down. It
is about 4,000. And 26 rounds up to 30.

Multiply the front digits: 4 times 3 is 12.

Now the zeros. 4,000 has three, and 30 has one. That makes four zeros.

So the estimate is 12 with four zeros after it: 120,000.

```figure
(still (text 160 34 "4,190 × 26" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 70 "about 4,000 × 30" 'centre 'body))
(if (>= (said) 2) (text 160 100 "4 × 3 = 12" 'centre 'body))
(if (>= (said) 3) (text 160 130 "3 zeros + 1 zero = 4 zeros" 'centre 'body))
(if (>= (said) 4) (text 160 180 "about 120,000" 'centre 'big 'bold))
```

---

## In short

Round each factor to its greatest place.

Multiply the digits that are not zero.

Then write one zero for each zero in the rounded factors. Use the
estimate to check exact answers.

```figure
(still (text 160 36 "382 × 47" 'centre 'big 'bold))
(text 160 80 "about 400 × 50" 'centre 'body)
(if (>= (said) 1) (text 160 115 "4 × 5 = 20" 'centre 'body))
(if (>= (said) 2) (text 160 160 "20,000" 'centre 'big 'bold))
```
