# Dividing by multiples of 10

```lesson
(objective "Divide by a multiple of 10 with place value and related facts, such as 2,400 ÷ 60 = 40.")
(standards "5.NBT.B.6")
(minutes 20)
```

You can divide by a multiple of 10 with a basic fact and place value.

Find 2,400 ÷ 60. Think in tens:

- 2,400 is 240 tens. 60 is 6 tens.
- 240 tens ÷ 6 tens is the same as $240 ÷ 6 = 40$.

The related fact $24 ÷ 6 = 4$ helps you find $240 ÷ 6 = 40$.

$$ 2400 ÷ 60 = 40 $$

Check with multiplying: $40 * 60 = 2400$.

```figure
(frame 120 40 80 120 'ink 1.5)
(label 160 108 "2,400" 'big 'bold)
(label 160 32 "?" 'big 'bold)
(text 112 106 "60" 'right 'body 'bold)
(label 160 180 "60 × ? = 2,400" 'body)
(label 160 205 "6 × 4 = 24, so 60 × 40 = 2,400" 'body 'bold)
(caption "An area of 2,400 with one side 60")
```

```check
(number
  (ask "Find 3,500 ÷ 70.")
  (answer 50) (from "3500 ÷ 70") (true "50 * 70 = 3500")
  (wrong-if 5 "70 × 5 is only 350. 3,500 is 350 tens, and 350 ÷ 7 = 50.")
  (wrong-if 500 "70 × 500 = 35,000, which is too big. Check: 70 × 50 = 3,500.")
  (hint "The related fact is 35 ÷ 7 = 5.")
  (hint "3,500 is 350 tens. 70 is 7 tens."))
```

---

## Take a 0 from each

A quick way: take away the same number of zeros at the end of both
numbers. It works because both are divided by 10: the groups are 10
times smaller, and so is the amount, so the number of groups is the
same.

$$ 2400 ÷ 60 = 240 ÷ 6 $$

Then use a basic fact and place value: $240 ÷ 6 = 40$.

```check
(number
  (ask "Find 4,800 ÷ 80.")
  (answer 60) (from "4800 ÷ 80") (true "60 * 80 = 4800")
  (wrong-if 600 "Take one 0 from each: 480 ÷ 8 = 60. Check: 600 × 80 = 48,000, too big.")
  (wrong-if 6 "80 × 6 = 480, not 4,800. 480 ÷ 8 = 60.")
  (hint "Take one 0 from each number: 480 ÷ 8.")
  (hint "48 ÷ 8 = 6, so 480 ÷ 8 = 60."))
```

---

## When the fact has a 0

Sometimes the basic fact itself ends in 0, like $40 ÷ 5 = 8$. Then
4,000 ÷ 50 is 400 ÷ 5 = 80. Check: $80 * 50 = 4000$.

```check
(number
  (ask "Find 3,000 ÷ 60.")
  (answer 50) (from "3000 ÷ 60") (true "50 * 60 = 3000")
  (wrong-if 500 "60 × 500 = 30,000. Take one 0 from each: 300 ÷ 6 = 50.")
  (wrong-if 5 "60 × 5 = 300, not 3,000.")
  (hint "The fact is 30 ÷ 6 = 5.")
  (hint "300 ÷ 6 = 50."))
```

---

## Worked example

```example
(example
  (problem "Find 5,600 ÷ 80.")
  (step "Take one 0 from each: 560 ÷ 8.")
  (step "The fact 56 ÷ 8 = 7, so 560 ÷ 8 = 70.")
  (step "Check: 70 × 80 = 5,600.")
  (answer "5,600 ÷ 80 = 70"))
```

```example
(example
  (problem "Find 1,800 ÷ 20.")
  (step "Take one 0 from each: 180 ÷ 2.")
  (step (number (ask "180 ÷ 2 = ?") (answer 90) (from "180 ÷ 2") (true "90 * 20 = 1800")
    (wrong-if 9 "18 ÷ 2 = 9, so 180 ÷ 2 = 90.")))
  (answer "1,800 ÷ 20 = 90"))
```

---

## Practice

```check
(number
  (ask "Find 2,700 ÷ 90.")
  (answer 30) (from "2700 ÷ 90") (true "30 * 90 = 2700")
  (wrong-if 300 "90 × 300 = 27,000. Try 270 ÷ 9.")
  (hint "27 ÷ 9 = 3."))
```

```check
(number
  (ask "Find 6,300 ÷ 70.")
  (answer 90) (from "6300 ÷ 70") (true "90 * 70 = 6300")
  (wrong-if 9 "70 × 9 = 630. You need 6,300: 630 ÷ 7 = 90.")
  (hint "63 ÷ 7 = 9."))
```

---

```check
(number
  (ask "Find 4,200 ÷ 70.")
  (answer 60) (from "4200 ÷ 70") (true "60 * 70 = 4200")
  (wrong-if 600 "70 × 600 = 42,000. Take one 0 from each: 420 ÷ 7 = 60.")
  (wrong-if 6 "70 × 6 = 420, not 4,200.")
  (hint "Take one 0 from each number: 420 ÷ 7.")
  (hint "42 ÷ 7 = 6."))
```

```check
(number
  (ask "A school has 1,200 chairs. It puts them in rows of 40. How many rows?")
  (answer 30) (from "1200 ÷ 40") (unit "rows") (true "30 * 40 = 1200")
  (wrong-if 3 "40 × 3 = 120 chairs. 1,200 is 10 times as many: 30 rows.")
  (wrong-if 48000 "Putting chairs in rows makes groups: divide.")
  (hint "120 ÷ 4 = 30."))
```

So: think in tens, use a basic fact, and check by multiplying.

# Lecture

## Chairs in rows

A school has 1,200 chairs for a big show. It sets them out in rows
of 40. How many rows will there be?

Putting things into equal groups is dividing. So you need 1,200
divided by 40.

That looks hard. But numbers that end in zeros are friendly. By the
end, you will do this one in your head.

```figure
(still
  (dot-array 40 40 5 20 12 'ink)
  (text 300 100 "..." 'right 'body)
  (text 160 130 "1,200 chairs, 40 in each row" 'centre 'small))
(if (>= (said) 1) (text 160 175 "1,200 ÷ 40 = ?" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 215 "in your head!" 'centre 'body))
```

---

## Think in tens

Start with 2,400 divided by 60. Think of each number as so many tens.

2,400 is 240 tens. And 60 is 6 tens.

How many groups of 6 tens fit in 240 tens? The same number as groups
of 6 in 240. The tens match, so they drop out.

```figure
(still (text 160 40 "2,400 ÷ 60" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 90 "2,400 = 240 tens" 'centre 'body)
    (text 160 115 "60 = 6 tens" 'centre 'body)))
(if (>= (said) 2) (text 160 170 "240 tens ÷ 6 tens = 240 ÷ 6" 'centre 'body 'bold))
```

---

## A basic fact helps

Now use a fact you know. 24 divided by 6 is 4.

So 24 tens divided by 6 is 4 tens. That means
240 divided by 6 is 40.

So $2400 ÷ 60 = 40$.

```say
(say "So two thousand four hundred divided by sixty equals forty.")
```

```figure
(still (text 160 40 "2,400 ÷ 60" 'centre 'big 'bold))
(text 160 90 "24 ÷ 6 = 4" 'centre 'body)
(if (>= (said) 1) (text 160 125 "24 tens ÷ 6 = 4 tens: 240 ÷ 6 = 40" 'centre 'small))
(if (>= (said) 2) (text 160 180 "2,400 ÷ 60 = 40" 'centre 'big 'bold))
```

---

## Take a zero from each

Here is a quick way. Take the same number of end zeros off both
numbers. 2,400 divided by 60 becomes 240 divided by 6.

Why is that fair? Picture bags that hold 60 marbles, and 2,400 marbles
to put in them.

Now make every bag hold one tenth as many, just 6. And use one tenth as
many marbles, just 240. You still fill the same number of bags.

```figure
(still
  (text 100 50 "2,400 ÷ 60" 'centre 'big 'bold)
  (text 100 150 "240 ÷ 6" 'centre 'big 'bold))
(if (>= (said) 0)
  (begin
    (arrow 100 64 100 128 'ink 1.5)
    (text 108 100 "take a 0 from each" 'left 'small)))
(if (>= (said) 1) (text 230 50 "bags of 60" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 230 150 "bags of 6" 'centre 'small)
    (text 160 205 "the same number of bags: 40" 'centre 'body 'bold)))
```

---

## Check by multiplying

You can always check a division with a multiplication.

If 2,400 divided by 60 is 40, then 40 times 60 must be 2,400.

Think of a rectangle with an area of 2,400 and one side of 60. The
other side is 40. And 6 times 4 is 24, so 60 times 40 is 2,400. It
checks!

```figure
(still
  (frame 120 40 80 120 'ink 1.5)
  (label 160 108 "2,400" 'big 'bold)
  (text 112 106 "60" 'right 'body 'bold))
(label 160 32 (if (>= (said) 2) "40" "?") 'big 'bold)
(if (>= (said) 1) (label 160 185 "40 × 60 = 2,400?" 'body))
(if (>= (said) 2) (label 160 210 "6 × 4 = 24, so 60 × 40 = 2,400" 'body 'bold))
```

---

## When the fact has a zero

Sometimes the basic fact ends in zero itself. Try 4,000 divided by 50.

Take a zero from each: 400 divided by 5.

The fact is 40 divided by 5, which is 8. So 400 divided by 5 is 80.

Check: 80 times 50 is 4,000. The zero in 40 belongs to the fact, so
do not take it away.

```figure
(still (text 160 40 "4,000 ÷ 50" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 85 "= 400 ÷ 5" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 120 "40 ÷ 5 = 8" 'centre 'body)
    (text 160 150 "400 ÷ 5 = 80" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 200 "check: 80 × 50 = 4,000" 'centre 'body))
```

---

## A common slip

A common slip is an answer 10 times too big or too small.
Someone finds 4,800 divided by 80 and writes 600.

Check it. 600 times 80 is 48,000. That is far too big.

Take one zero from each instead: 480 divided by 8. Since 48 divided by
8 is 6, the answer is 60. And 60 times 80 is 4,800.

```figure
(still (text 160 40 "4,800 ÷ 80" 'centre 'big 'bold))
(text 160 85 "600?" 'centre 'big)
(if (>= (said) 1)
  (begin
    (line 130 79 190 79 'ink 2)
    (text 160 115 "600 × 80 = 48,000: too big" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 160 "480 ÷ 8 = 60" 'centre 'big 'bold)
    (text 160 190 "60 × 80 = 4,800" 'centre 'body)))
```

---

## An example, slowly

Let us find 5,600 divided by 80.

Take one zero from each. Now it is 560 divided by 8.

The fact is 56 divided by 8, which is 7. So 560 divided by 8 is 70.

Check: 70 times 80 is 5,600. So the answer is 70.

```figure
(still (text 160 40 "5,600 ÷ 80" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 85 "560 ÷ 8" 'centre 'body))
(if (>= (said) 2) (text 160 120 "56 ÷ 8 = 7, so 560 ÷ 8 = 70" 'centre 'body))
(if (>= (said) 3)
  (begin
    (text 160 160 "70 × 80 = 5,600" 'centre 'body)
    (text 160 200 "5,600 ÷ 80 = 70" 'centre 'big 'bold)))
```

---

## Back to the chairs

Now the chairs. You need 1,200 divided by 40.

Take a zero from each: 120 divided by 4. The fact is 12 divided by 4,
which is 3. So the answer is 30.

There are 30 rows. Check: 30 rows of 40 chairs is 1,200 chairs.

```figure
(still (text 160 40 "1,200 ÷ 40" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 85 "120 ÷ 4" 'centre 'body)
    (text 160 115 "12 ÷ 4 = 3, so 120 ÷ 4 = 30" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (text 160 165 "30 rows" 'centre 'big 'bold)
    (text 160 195 "30 × 40 = 1,200" 'centre 'body)))
```

---

## In short

Think in tens, or take the same number of end zeros off both numbers.

Use a basic fact you know, and place value.

Then check by multiplying the answer by the number you divided by.

```figure
(still (text 160 40 "2,400 ÷ 60" 'centre 'big 'bold))
(text 160 85 "= 240 ÷ 6" 'centre 'body)
(if (>= (said) 1) (text 160 120 "24 ÷ 6 = 4, so 40" 'centre 'body))
(if (>= (said) 2) (text 160 170 "check: 40 × 60 = 2,400" 'centre 'body 'bold))
```
