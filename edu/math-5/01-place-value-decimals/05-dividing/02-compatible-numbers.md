# Compatible numbers

```lesson
(objective "Estimate a quotient with compatible numbers, such as 2,350 ÷ 58 is about 2,400 ÷ 60 = 40.")
(standards "5.NBT.B.6")
(minutes 20)
(keywords "compatible numbers")
```

You can estimate a quotient with numbers that are easy to divide.

Estimate 2,350 ÷ 58. First round the divisor: 58 is about 60.

Now find a number near 2,350 that 60 divides easily. 6 goes into 24,
so 60 goes into 2,400.

$$ 2400 ÷ 60 = 40 $$

So 2,350 ÷ 58 is about 40. Numbers that are close to the real ones
and easy to divide, like 2,400 and 60, are **compatible numbers**.

```figure
(m5p1-nl 20 300 110 2000 2800 100 400 0)
(nl-mark 2350 'cool "2,350")
(nl-mark 2400 'warm)
(label (nl-x 2400) 150 "2,400 = 60 × 40" 'small 'bold)
(caption "2,400 is near 2,350, and 60 divides it easily")
```

```check
(number
  (ask "Estimate 3,150 ÷ 42 with compatible numbers. Use 40 for the divisor.")
  (answer 80) (from "3200 ÷ 40")
  (wrong-if 8 "40 × 8 is only 320. 3,200 is 320 tens: 3,200 ÷ 40 = 80.")
  (wrong-if 800 "40 × 800 = 32,000, too big. 3,200 ÷ 40 = 80.")
  (hint "4 goes into 32. So 40 goes into 3,200.")
  (hint "32 ÷ 4 = 8."))
```

---

## Look for a basic fact

To choose a compatible number, look at the first digits and find a
basic fact that is close.

For 4,120 ÷ 73: 73 is about 70. Facts for 7 near 41 are $7 * 6 = 42$
and $7 * 5 = 35$. 42 is closer, so use 4,200.

$$ 4200 ÷ 70 = 60 $$

```check
(choice
  (ask "Which compatible numbers fit 1,780 ÷ 29 best?")
  (right "1,800 ÷ 30" (true "1800 ÷ 30 = 60"))
  (wrong "1,780 ÷ 30" "1,780 is not easy to divide by 30. Change it to a number near it that 3 goes into: 1,800.")
  (wrong "2,000 ÷ 20" "Both numbers moved far from the real ones. 29 is closest to 30, and 1,800 to 1,780.")
  (wrong "1,700 ÷ 30" "3 does not go evenly into 17. Look for a fact: 3 × 6 = 18, so use 1,800.")
  (hint "29 is about 30. Which number near 1,780 does 30 divide easily?"))
```

---

## Estimate, not answer

An estimate is close to the quotient, not equal to it. Use it to know
about how big the answer is, or to check one.

```check
(choice
  (ask "Sam says 5,530 ÷ 91 = 6. Use compatible numbers to judge.")
  (right "5,400 ÷ 90 = 60, so 6 is far too small." (true "5400 ÷ 90 = 60"))
  (wrong "54 ÷ 9 = 6, so he is right." (false "5400 ÷ 90 = 6")
    "54 ÷ 9 = 6 is the basic fact. 5,400 is 540 tens and 90 is 9 tens: 540 ÷ 9 = 60.")
  (wrong "5,500 ÷ 100 = 550, so 6 is too small." (false "5500 ÷ 100 = 550")
    "5,500 ÷ 100 = 55, not 550. The estimate is near 60, so 6 is too small.")
  (hint "91 is about 90. What number near 5,530 does 90 divide easily?"))
```

---

## Worked example

```example
(example
  (problem "Estimate 2,760 ÷ 38.")
  (step "38 is about 40.")
  (step "4 goes into 28: use 2,800.")
  (step "2,800 ÷ 40 = 280 ÷ 4 = 70.")
  (answer "2,760 ÷ 38 is about 70."))
```

```example
(example
  (problem "Estimate 1,215 ÷ 31.")
  (step "31 is about 30.")
  (step "3 goes into 12: use 1,200.")
  (step (number (ask "1,200 ÷ 30 = ?") (answer 40) (from "1200 ÷ 30") (true "40 * 30 = 1200")
    (wrong-if 4 "30 × 4 = 120. 1,200 ÷ 30 = 40.")))
  (answer "1,215 ÷ 31 is about 40."))
```

---

## Practice

```check
(number
  (ask "Estimate 6,320 ÷ 79 with compatible numbers.")
  (answer 80) (from "6400 ÷ 80")
  (wrong-if 8 "80 × 8 = 640. 6,400 ÷ 80 = 80.")
  (hint "79 is about 80. 8 goes into 64."))
```

```check
(number
  (ask "Estimate 4,475 ÷ 52 with compatible numbers. Use 50 for the divisor.")
  (answer 90) (from "4500 ÷ 50")
  (wrong-if 9 "50 × 9 = 450. You need 4,500: 4,500 ÷ 50 = 90.")
  (wrong-if 900 "50 × 900 = 45,000, too big.")
  (hint "5 goes into 45."))
```

---

```check
(choice
  (ask "Which are compatible numbers for 3,620 ÷ 62?")
  (right "3,600 ÷ 60" (true "3600 ÷ 60 = 60"))
  (wrong "3,620 ÷ 60" "60 does not divide 3,620 easily. Change 3,620 to 3,600.")
  (wrong "4,000 ÷ 62" "Round the divisor first, to 60. Then pick a number 60 divides easily.")
  (hint "62 is about 60. 6 goes into 36."))
```

```check
(number
  (ask "A farmer packs 2,450 eggs into cartons of 48. About how many cartons? Use compatible numbers.")
  (answer 50) (from "2500 ÷ 50") (unit "cartons")
  (wrong-if 5 "50 × 5 = 250 eggs. 2,500 ÷ 50 = 50 cartons.")
  (hint "48 is about 50. 5 goes into 25."))
```

So: round the divisor, then change the dividend to a nearby number that
divides easily.

# Lecture

## Cookies in tins

A bakery has 2,350 cookies. It packs 58 cookies in each tin.

How many tins does it need? That is 2,350 divided by 58.

To order tins in time, the bakery only needs to know about how many. So
you will estimate.

```figure
(still
  (text 160 60 "2,350 cookies" 'centre 'big 'bold)
  (text 160 92 "58 in each tin" 'centre 'body))
(if (>= (said) 1) (text 160 145 "2,350 ÷ 58 = ?" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 190 "about how many?" 'centre 'body))
```

---

## Round the divisor

In the last lesson, 2,400 divided by 60 was easy. Both numbers had end
zeros, and a basic fact did the work.

Here, 58 has no end zero. So first round the divisor. It is between 50
and 60.

It is much closer to 60. So use 60 as the divisor.

```figure
(still (text 160 40 "2,350 ÷ 58" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (m5p1-nl 30 290 120 50 60 1 10 0)
    (nl-mark 58 'warm)
    (text (nl-x 58) 104 "58" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (arrow 246 84 286 84 'ink 1.5)
    (text 160 180 "58 is about 60" 'centre 'body 'bold)))
```

---

## Find a friendly number

Now look at 2,350. Is there a number near it that 60 divides easily?

Think of facts for 6. 6 times 3 is 18, 6 times 4 is 24, and 6 times 5
is 30.

The first two digits of 2,350 are 23. That is close to 24. So change
2,350 to 2,400.

Why not 2,300? Because 6 does not go evenly into 23. But 2,400 is near,
and it is easy.

```figure
(still (text 160 40 "2,350 ÷ 60" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 100 80 "6 × 3 = 18" 'centre 'body)
    (text 100 104 "6 × 4 = 24" 'centre 'body)
    (text 100 128 "6 × 5 = 30" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (frame 45 88 110 22 'ink 2)
    (text 235 104 "23 is near 24" 'centre 'small)
    (text 160 170 "use 2,400" 'centre 'big 'bold)))
(if (>= (said) 3) (text 160 205 "6 does not go evenly into 23" 'centre 'small))
```

---

## Divide, and a name

Now divide: 2,400 divided by 60. Take a zero from each, and you get 240
divided by 6.

24 divided by 6 is 4. So 240 divided by 6 is 40.

So $2400 ÷ 60 = 40$, and 2,350 divided by 58 is about 40.

```say
(say "So 2,400 divided by 60 equals 40, and 2,350 divided by 58 is about 40.")
```

Numbers like 2,400 and 60 have a name. They are close to the real
numbers, and easy to divide. They are called compatible numbers.

```figure
(still (text 160 40 "2,400 ÷ 60" 'centre 'big 'bold))
(text 160 76 "= 240 ÷ 6" 'centre 'body)
(if (>= (said) 1) (text 160 104 "24 ÷ 6 = 4, so 240 ÷ 6 = 40" 'centre 'body))
(if (>= (said) 2) (text 160 142 "2,350 ÷ 58 is about 40" 'centre 'body 'bold))
(if (>= (said) 3)
  (begin
    (text 160 185 "compatible numbers" 'centre 'big 'bold)
    (text 160 207 "close, and easy to divide" 'centre 'small)))
```

---

## How close is it?

How good is this estimate? Multiply to check. 58 times 40 is 2,320.

That is only 30 less than 2,350. So 40 tins hold almost all the
cookies. One more tin takes the last 30.

On a number line, 2,350 and 2,400 sit close together. That is why the
estimate works so well.

An estimate is not the exact answer. It tells you about how big the
answer is.

```figure
(still (text 160 40 "58 × 40 = 2,320" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 62 "30 less than 2,350" 'centre 'small)
    (text 160 82 "40 tins, and 1 more" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (m5p1-nl 50 270 140 2000 2800 100 400 0)
    (nl-mark 2350 'cool)
    (nl-mark 2400 'warm)
    (text (nl-x 2350) 122 "2,350" 'right 'small)))
(if (>= (said) 3) (text 160 205 "close to the answer, not equal" 'centre 'small 'bold))
```

---

## Pick the closest fact

Sometimes two facts are near. Estimate 4,120 divided by 73.

The divisor, 73, is about 70. Now look for facts for 7 near 41.

7 times 5 is 35, and 7 times 6 is 42. And 41 is much closer to 42. So
use 4,200.

Then 4,200 divided by 70 is the same as 420 divided by 7. That is 60.
So 4,120 divided by 73 is about 60.

```figure
(still (text 160 40 "4,120 ÷ 73" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 74 "about 4,120 ÷ 70" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 100 106 "7 × 5 = 35" 'centre 'body)
    (text 100 130 "7 × 6 = 42" 'centre 'body)
    (frame 45 114 110 22 'ink 2)
    (text 235 130 "41 is near 42" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (text 160 170 "4,200 ÷ 70 = 420 ÷ 7" 'centre 'body)
    (text 160 200 "about 60" 'centre 'big 'bold)))
```

---

## A common slip

Pim estimates 5,530 divided by 91. Pim uses 5,400 and 90. That is a
good choice.

Then Pim thinks: 54 divided by 9 is 6. So the answer must be 6.

Check it. 6 times 90 is only 540. That is far less than 5,400.

The zeros got lost. 5,400 is 540 tens, and 90 is 9 tens. And 540
divided by 9 is 60. The estimate is 60.

```figure
(still
  (text 160 36 "5,530 ÷ 91" 'centre 'big 'bold)
  (text 160 62 "about 5,400 ÷ 90" 'centre 'body))
(if (>= (said) 1) (text 160 102 "54 ÷ 9 = 6, so 6?" 'centre 'big))
(if (>= (said) 2)
  (begin
    (line 75 95 245 95 'ink 2)
    (text 160 126 "6 × 90 = 540: far too small" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (text 160 168 "540 ÷ 9 = 60" 'centre 'big 'bold)
    (text 160 198 "60 × 90 = 5,400" 'centre 'body)))
```

---

## An example, slowly

Let us estimate 2,760 divided by 38.

First the divisor. 38 is about 40.

Now facts for 4. 4 times 7 is 28, and 27 is close to 28. So use 2,800.

Then 2,800 divided by 40 is 280 divided by 4, which is 70.

So 2,760 divided by 38 is about 70. Check: 70 times 40 is 2,800. It
fits.

```figure
(still (text 160 36 "2,760 ÷ 38" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 70 "38 is about 40" 'centre 'body))
(if (>= (said) 2) (text 160 98 "4 × 7 = 28: use 2,800" 'centre 'body))
(if (>= (said) 3) (text 160 126 "2,800 ÷ 40 = 280 ÷ 4 = 70" 'centre 'body))
(if (>= (said) 4)
  (begin
    (text 160 170 "about 70" 'centre 'big 'bold)
    (text 160 198 "check: 70 × 40 = 2,800" 'centre 'body)))
```

---

## In short

Back to the cookies: the bakery needs about 40 tins.

To estimate a quotient, round the divisor first.

Then change the dividend to a nearby number that the divisor goes into
easily. A basic fact shows you which.

Those two numbers are compatible numbers. Next, you will pick some
yourself.

```figure
(still (text 160 40 "2,350 ÷ 58" 'centre 'big 'bold))
(text 160 76 "about 2,400 ÷ 60 = 40" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 116 "round the divisor" 'centre 'body))
(if (>= (said) 2) (text 160 146 "change the dividend: use a fact" 'centre 'small))
(if (>= (said) 3) (text 160 195 "compatible numbers" 'centre 'big 'bold))
```
