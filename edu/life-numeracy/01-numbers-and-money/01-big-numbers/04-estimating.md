# Estimating

```lesson
(objective "Estimate a sum or a product by rounding first, and use it to check a calculator answer.")
(minutes 20)
(keywords "estimate")
```

Before you trust a calculator or a bill, you can tell in your head
whether its answer is about right.

An **estimate** is a rough answer, worked out from rounded numbers.
It is not exact, but it is quick, and it shows when an answer is far
off.

To estimate 389 + 512: round each number first, to 400 and 500. Then
400 + 500 = 900. The exact answer, 901, is close.

$$ 400 + 500 = 900 $$

```check
(number
  (ask "Estimate 298 + 703 by rounding each number to the nearest 100 first.")
  (answer 1000) (from "300 + 700")
  (wrong-if 1001 "1001 is the exact answer. An estimate uses the rounded numbers: 300 + 700.")
  (hint "298 is about 300. 703 is about 700."))
```

---

## Round to one digit for products

For multiplying, round each number so it has just one digit that is
not zero. Then multiply the digits and count the zeros.

To estimate 48 * 21: round to 50 and 20. 5 times 2 is 10, and there
are two zeros to add, so the estimate is 1000. The exact answer is
1008.

```example
(example
  (problem "Estimate 32 boxes at 19 dollars each.")
  (step "Round: 32 is about 30, 19 is about 20.")
  (step "3 times 2 is 6. Add the two zeros: 600.")
  (answer "About 600 dollars (exactly 608)."))
```

```example
(example
  (problem "Estimate 61 hours at 22 dollars an hour.")
  (step "Round: 61 is about 60, 22 is about 20.")
  (step (number (ask "So the estimate is?") (answer 1200) (from "60 * 20")
    (wrong-if 120 "6 times 2 is 12, but there are two zeros to add back, one from 60 and one from 20: 1200.")))
  (answer "About 1200 dollars (exactly 1342)."))
```

---

## Checking a calculator

A calculator does exactly what you type. If you miss a button or press
one twice, it gives a wrong answer without a warning. An estimate
catches that.

```try
(try (app "calc")
  (task "Press Open calc (or open calc from the dock's Desk group). Type 47 * 31 and press Enter. Then come back to the lesson.")
  (check (number (ask "What did the calculator show?") (answer 1457) (from "47 * 31"))))
```

```check
(choice
  (ask "Someone works out 47 * 31 and gets 14,570. Which estimate shows that this is wrong?")
  (right "50 * 30 = 1500, so the answer should be about 1500" (true "50 * 30 = 1500"))
  (wrong "40 * 30 = 1200, so the answer should be less than 1200" "47 rounds to 50, not 40: 7 is 5 or more. With 50 * 30 = 1500, the exact answer 1457 is close.")
  (wrong "An estimate cannot help with multiplying" "It can: 50 * 30 = 1500 is quick, and it shows the answer should be in the thousands.")
  (hint "Round 47 and 31 to one digit each."))
```

---

## Practice

```check
(choice
  (ask "A shop bill adds 19 + 42 + 61 and says the total is 212. Is that about right?")
  (right "No: the estimate is 20 + 40 + 60 = 120" (true "20 + 40 + 60 = 120"))
  (wrong "Yes: it is in the hundreds" "The estimate 20 + 40 + 60 = 120 is a long way from 212. The exact total is 122; perhaps a digit was swapped.")
  (wrong "Yes: a bill is always right" "Machines and people make mistakes. 20 + 40 + 60 = 120 shows 212 is far too much.")
  (hint "Round each number to the nearest 10 and add."))
```

```check
(number
  (ask "Estimate 395 * 8 by rounding 395 to the nearest 100.")
  (answer 3200) (from "400 * 8")
  (wrong-if 320 "4 times 8 is 32, and 400 has two zeros: 3200.")
  (wrong-if 3160 "3160 is the exact answer. The estimate uses 400 * 8.")
  (hint "395 is about 400."))
```

```check
(choice
  (ask "Someone works out 52 * 98 and gets 50,960. What should the answer be near?")
  (right "5000" (true "50 * 100 = 5000"))
  (wrong "500" "50 * 100 is 5000, not 500: count the zeros, one from 50 and two from 100.")
  (wrong "50000" "50 * 100 has three zeros in all, so it is 5000.")
  (hint "52 is about 50 and 98 is about 100."))
```

Round first, then work it out in your head: if the real answer is far
from the estimate, check it again.

# Lecture

## Is that about right?

A bill, a pay slip, a calculator: each hands you an answer. Before you
trust it, you can ask a simple question. Is that about right?

You can answer it in your head with an estimate. An estimate is a rough
answer, worked out from rounded numbers.

It is not exact, and it is not meant to be. But it is quick, and it
shows at once when an answer is far off.

```figure
(still
  (frame 90 40 140 60 'ink 1.5)
  (text 160 62 "total" 'centre 'small 'bold)
  (text 160 88 "212" 'centre 'big))
(if (>= (said) 0) (text 160 136 "is that about right?" 'centre 'body))
(if (>= (said) 1) (text 160 170 "estimate: round, then work it out" 'centre 'small))
(if (>= (said) 2) (text 160 200 "quick, and catches big mistakes" 'centre 'small 'bold))
```

---

## Estimating a sum

Take 389 plus 512. First round each number. To the nearest hundred,
389 is about 400, and 512 is about 500.

Now the sum is easy: 400 plus 500 is 900.

The exact answer is 901. The estimate is very close, and it took no
pencil at all.

```figure
(still (text 160 50 "389 + 512" 'centre 'big))
(if (>= (said) 0)
  (begin
    (text 110 90 "about 400" 'centre 'small)
    (text 210 90 "about 500" 'centre 'small)))
(if (>= (said) 1) (text 160 136 "400 + 500 = 900" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 176 "exact: 901" 'centre 'body))
```

---

## A shop bill

A shop bill lists three items: 19, 42 and 61. The total says 212.

Round each to the nearest ten: 20, 40 and 60. They add up to 120.

That is a long way from 212. Something is wrong. The exact total is
122, so perhaps two digits were swapped when it was typed in.

The estimate did not give the exact total. It did not need to. It
showed that 212 could not be right.

```figure
(still
  (frame 70 30 180 100 'ink 1.5)
  (text 90 54 "item" 'left 'small)
  (text 230 54 "19" 'right 'body)
  (text 90 74 "item" 'left 'small)
  (text 230 74 "42" 'right 'body)
  (text 90 94 "item" 'left 'small)
  (text 230 94 "61" 'right 'body)
  (text 90 120 "total" 'left 'small 'bold)
  (text 230 120 "212" 'right 'body 'bold))
(if (>= (said) 1) (text 160 158 "20 + 40 + 60 = 120" 'centre 'body))
(if (>= (said) 2)
  (begin
    (frame 182 104 54 22 'bad 2)
    (text 160 184 "exact: 122, not 212" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 208 "far from the estimate: check" 'centre 'small))
```

---

## Estimating a product

For multiplying, there is a neat way to round. Round each number so it
has just one digit that is not zero.

Take 48 times 21. Then 48 becomes 50, and 21 becomes 20.

Now multiply the digits: 5 times 2 is 10. Then add the zeros. There is
one in 50 and one in 20, two in all. So the estimate is 1000.

The exact answer is 1008.

```figure
(still (text 160 50 "48 x 21" 'centre 'big))
(if (>= (said) 1) (text 160 90 "50 x 20" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 126 "5 x 2 = 10" 'centre 'body)
    (text 160 150 "add two zeros: 1000" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 190 "exact: 1008" 'centre 'body))
```

---

## Count the zeros

Why can you just count the zeros? Because 50 is 5 tens, and 20 is 2
tens. Five times two is ten, and ten times ten is a hundred. So it is
10 hundreds: 1000.

Here is where people slip. Say you work 61 hours at 22 dollars an hour.
Round to 60 and 20. Six times two is 12.

It is easy to stop there and say 120. But 60 has a zero, and so
does 20. Put both back, and the estimate is 1200 dollars.

The exact pay is 1342 dollars. The estimate is a little low, but it is
the right size. 120 would be ten times too small.

```figure
(still (text 160 44 "61 hours at 22 an hour" 'centre 'body))
(if (= (said) 0)
  (begin
    (text 160 96 "5 tens x 2 tens" 'centre 'body)
    (text 160 122 "= 10 hundreds = 1000" 'centre 'body 'bold)))
(if (>= (said) 1) (text 160 84 "60 x 20: 6 x 2 = 12" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 100 122 "120" 'centre 'big)
    (line 80 116 120 116 'bad 2)
    (text 220 122 "1200" 'centre 'big 'bold)
    (text 220 144 "two zeros back" 'centre 'small)))
(if (>= (said) 3) (text 160 196 "exact: 1342" 'centre 'body))
```

---

## How close is close?

An estimate is rough. How rough depends on the rounding.

With 61 and 22, both numbers were rounded down. So the estimate came
out low, 1200 against 1342.

With 32 boxes at 19 dollars, one number goes down, to 30, and one goes
up, to 20. The changes partly cancel. The estimate is 600, and the
exact cost is 608.

So do not expect an estimate to match. Expect it to be the right size:
hundreds, or thousands.

```figure
(still
  (text 60 70 "61 x 22" 'left 'body)
  (text 60 130 "32 x 19" 'left 'body))
(if (>= (said) 1)
  (begin
    (text 160 70 "60 x 20" 'left 'body)
    (text 160 92 "1200 vs 1342: low" 'left 'small)))
(if (>= (said) 2)
  (begin
    (text 160 130 "30 x 20" 'left 'body)
    (text 160 152 "600 vs 608: close" 'left 'small)))
(if (>= (said) 3) (text 160 200 "the right size, not exact" 'centre 'small 'bold))
```

---

## Checking a calculator

A calculator does exactly what you type. Miss a button or press one
twice, and it gives a wrong answer without any warning.

Say someone works out 47 times 31 and gets 14,570. Estimate: 50
times 30. Five times three is 15, and two zeros make 1500.

So the answer should be near 1500. 14,570 is about ten times too big;
perhaps an extra 0 was typed. The right answer is 1457.

Round to the nearer ten, though. Rounding 47 down to 40 gives 1200,
which is further off, and could fool you.

```figure
(still (text 160 44 "47 x 31 = 14,570 ?" 'centre 'body))
(if (>= (said) 1) (text 160 80 "50 x 30 = 1500" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (rect 40 106 22 18 'cool)
    (frame 40 106 22 18 'ink 1)
    (text 70 120 "1500" 'left 'small)
    (rect 40 136 218 18 'warm)
    (frame 40 136 218 18 'ink 1)
    (text 40 172 "14,570: about 10 times too big" 'left 'small)))
(if (>= (said) 3) (text 160 204 "47 is about 50, not 40" 'centre 'small))
```

---

## Another check

One more. Someone works out 52 times 98 and gets 50,960.

Round: 52 is about 50, and 98 is about 100. Five times one is 5. Now
count the zeros: one in 50, two in 100, so three in all. The estimate
is 5000.

So 50,960 is far too big. The true answer, 5096, is close to the
estimate.

```figure
(still (text 160 44 "52 x 98 = 50,960 ?" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 90 "50 x 100" 'centre 'body)
    (text 160 116 "5, and three zeros: 5000" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 170 "exact: 5096, near 5000" 'centre 'body))
```

---

## In short

An estimate is a rough answer from rounded numbers. For adding, round
to a sensible place. For multiplying, round each number to one digit
that is not zero, multiply, then add back the zeros.

If the real answer is far from your estimate, check it again. Next,
the practice.

```figure
(still
  (text 160 60 "round first" 'centre 'body 'bold)
  (text 160 92 "work it out in your head" 'centre 'small)
  (text 160 116 "count the zeros" 'centre 'small))
(if (>= (said) 1) (text 160 170 "far off? check it again" 'centre 'body 'bold))
```
