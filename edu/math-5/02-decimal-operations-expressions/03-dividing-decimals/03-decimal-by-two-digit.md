# Dividing by a two-digit number

```lesson
(objective "Divide a decimal by a two-digit whole number with partial quotients or place by place, such as 25.2 ÷ 12 = 2.1.")
(standards "5.NBT.B.7")
(minutes 25)
```

You can divide a decimal by a two-digit number with partial quotients,
as you did with whole numbers.

Take away groups of the divisor that are easy to find. Then add the
partial quotients. For $25.2 ÷ 12$:

- 12 × 2 = 24. Take it away: 25.2 - 24 = 1.2 is left.
- 12 × 0.1 = 1.2. Take it away: 0 is left.
- Add the partial quotients: 2 + 0.1 = 2.1.

$$ 25.2 ÷ 12 = 2.1 $$

```figure
(text 30 40 "25.2 ÷ 12" 'left 'big 'bold)
(text 120 80 "25.2" 'right 'body)
(text 120 102 "- 24.0" 'right 'body) (text 180 102 "12 × 2" 'left 'small)
(line 40 110 124 110 'ink 1.5)
(text 120 130 "1.2" 'right 'body)
(text 120 152 "- 1.2" 'right 'body) (text 180 152 "12 × 0.1" 'left 'small)
(line 40 160 124 160 'ink 1.5)
(text 120 180 "0.0" 'right 'body)
(text 30 220 "2 + 0.1 = 2.1" 'left 'body 'bold)
```

```check
(text
  (ask "Use partial quotients. 14 × 3 = 42, and 14 × 0.2 = 2.8. What is 44.8 ÷ 14?")
  (accept "3.2") (accept "3.20")
  (true "44.8 ÷ 14 = 3 + 0.2")
  (true "44.8 ÷ 14 = 3.2")
  (wrong-if "5.8" "That adds 3 + 2.8. But 2.8 is what is left after taking 42, not a partial quotient. The partial quotients are 3 and 0.2.")
  (wrong-if "5" "Add the partial quotients 3 + 0.2 as decimals: 3.2, not 3 + 2.")
  (hint "44.8 - 42 = 2.8. And 2.8 = 14 × 0.2."))
```

---

## Think in tenths

Another way: 25.2 is 252 tenths. Divide 252 by 12 as whole numbers:
252 ÷ 12 = 21. So the quotient is 21 tenths, which is 2.1.

```check
(text
  (ask "38.4 is 384 tenths, and 384 ÷ 16 = 24. What is 38.4 ÷ 16?")
  (accept "2.4") (accept "2.40")
  (true "38.4 ÷ 16 = 2.4")
  (wrong-if "24" "24 counts tenths, since 384 counts tenths. 24 tenths = 2.4.")
  (wrong-if "0.24" "24 tenths, not 24 hundredths. 24 tenths = 2.4.")
  (hint "384 tenths ÷ 16 = 24 tenths."))
```

---

## Quotients less than 1

When the divisor is greater than the whole part, the quotient is less
than 1. $9.72 ÷ 18$: 18 × 0.5 = 9, and 0.72 is left. 18 × 0.04 = 0.72.

$$ 9.72 ÷ 18 = 0.5 + 0.04 = 0.54 $$

```check
(text
  (ask "What is 6.75 ÷ 25? (25 × 0.2 = 5 and 25 × 0.07 = 1.75.)")
  (accept "0.27") (accept ".27")
  (true "6.75 ÷ 25 = 0.2 + 0.07")
  (true "6.75 ÷ 25 = 0.27")
  (wrong-if "2.7" "6.75 is less than 25, so the quotient is less than 1: 0.27.")
  (hint "Add the partial quotients 0.2 and 0.07."))
```

---

## Worked example

```example
(example
  (problem "Find 59.8 ÷ 23.")
  (step "23 × 2 = 46. 59.8 - 46 = 13.8 is left.")
  (step "23 × 0.6 = 13.8. 0 is left.")
  (step "2 + 0.6 = 2.6.")
  (answer "59.8 ÷ 23 = 2.6"))
```

```example
(example
  (problem "Find 31.5 ÷ 15.")
  (step "15 × 2 = 30. 31.5 - 30 = 1.5 is left.")
  (step "15 × 0.1 = 1.5.")
  (step (text (ask "So 31.5 ÷ 15 = ?")
    (accept "2.1") (accept "2.10")
    (true "31.5 ÷ 15 = 2.1")
    (wrong-if "3.5" "That adds 2 + 1.5. But 1.5 is what was left, not a partial quotient. 1.5 = 15 × 0.1, so add 0.1.")))
  (answer "31.5 ÷ 15 = 2.1"))
```

---

## Practice

```check
(text
  (ask "What is 27.6 ÷ 12?")
  (accept "2.3") (accept "2.30")
  (true "27.6 ÷ 12 = 2.3")
  (wrong-if "23" "276 tenths ÷ 12 = 23 tenths = 2.3.")
  (hint "12 × 2 = 24. 3.6 is left. 12 × 0.3 = 3.6."))
```

```check
(text
  (ask "What is 8.64 ÷ 32?")
  (accept "0.27") (accept ".27")
  (true "8.64 ÷ 32 = 0.27")
  (wrong-if "2.7" "8.64 is less than 32, so the quotient is less than 1.")
  (hint "32 × 0.2 = 6.4. 2.24 is left.")
  (hint "32 × 0.07 = 2.24."))
```

---

```check
(text
  (ask "A rope 49.5 meters long is cut into 15 equal pieces. How long is each piece, in meters?")
  (accept "3.3") (accept "3.30")
  (unit "meters")
  (true "49.5 ÷ 15 = 3.3")
  (wrong-if "33" "33 counts tenths: 495 tenths ÷ 15 = 33 tenths = 3.3.")
  (hint "15 × 3 = 45. 4.5 is left.")
  (hint "15 × 0.3 = 4.5."))
```

```check
(choice
  (ask "Kai finds 52.8 ÷ 24 with 24 × 2 = 48, then 24 × 0.2 = 4.8. What is the quotient?")
  (right "2.2" (true "52.8 ÷ 24 = 2.2"))
  (wrong "50.4" (false "52.8 ÷ 24 = 50.4")
    "48 and 4.8 are what he took away. The quotient is the count of 24s: 2 + 0.2.")
  (wrong "4" (false "52.8 ÷ 24 = 4")
    "Add 2 and 0.2 as decimals: 2.2. 0.2 is 2 tenths, not 2.")
  (hint "Add the partial quotients."))
```

So: take away easy groups of the divisor and add the partial quotients, or divide the tenths or hundredths as whole numbers.

# Lecture

## A long walk

A hiking trail is 25.2 kilometers long. Tomas walks it in 12 days, the
same distance each day.

How far is each day's walk? That is 25.2 divided by 12.

You have divided decimals by one-digit numbers. Now the divisor has two
digits. Partial quotients, which you used for whole numbers, work here
too.

```figure
(still
  (line 30 90 290 90 'ink 2)
  (for-range 0 13 (lambda (i)
    (line (+ 30 (* (/ 260 12) i)) 84 (+ 30 (* (/ 260 12) i)) 96 'ink 1)))
  (text 160 70 "25.2 km trail" 'centre 'body 'bold)
  (text 160 120 "12 equal days" 'centre 'small))
(if (>= (said) 1) (text 160 165 "25.2 ÷ 12 = ?" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 205 "partial quotients" 'centre 'body))
```

---

## Easy groups first

Start with groups of 12 that are easy to find. 12 times 2 is 24, and 24
fits in 25.2.

Take it away. 25.2 minus 24 leaves 1.2.

Now 1.2 is less than 12. So the next group must be part of a 12: a
decimal.

```figure
(still
  (text 150 50 "25.2" 'right 'big 'bold)
  (text 230 50 "÷ 12" 'centre 'big 'bold)
  (text 150 76 "- 24.0" 'right 'big)
  (text 170 76 "12 × 2" 'left 'small)
  (line 60 84 156 84 'ink 1.5))
(if (>= (said) 1) (text 150 106 "1.2" 'right 'big 'bold))
(if (>= (said) 2)
  (begin
    (text 160 170 "1.2 is less than 12" 'centre 'body)
    (text 160 195 "next: a decimal group" 'centre 'small)))
```

---

## A tenth of a group

What times 12 gives 1.2? Think of 12 times 1, which is 12.

A tenth as many groups gives a tenth as much. So 12 times 0.1 is 1.2.

Take it away. 1.2 minus 1.2 leaves 0.

Now add the partial quotients: 2 plus 0.1 is 2.1. So each day's walk
is 2.1 kilometers.

```figure
(still
  (text 150 50 "25.2" 'right 'big 'bold)
  (text 230 50 "÷ 12" 'centre 'big 'bold)
  (text 150 76 "- 24.0" 'right 'big)
  (text 170 76 "12 × 2" 'left 'small)
  (line 60 84 156 84 'ink 1.5)
  (text 150 106 "1.2" 'right 'big 'bold))
(if (< (said) 2)
  (text 160 185 (if (>= (said) 1) "12 × 0.1 = 1.2" "12 × 1 = 12") 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 150 132 "- 1.2" 'right 'big)
    (text 170 132 "12 × 0.1" 'left 'small)
    (line 60 140 156 140 'ink 1.5)
    (text 150 162 "0.0" 'right 'big 'bold)))
(if (>= (said) 3) (text 160 200 "2 + 0.1 = 2.1" 'centre 'big 'bold))
```

---

## Think in tenths

Here is another way. 25.2 is 252 tenths.

Divide 252 by 12 as whole numbers. 12 times 20 is 240, and 12 times 1
is 12. So 252 divided by 12 is 21.

But you divided tenths. So the quotient is 21 tenths, which is 2.1. It
is the same answer.

Share tenths, and you get tenths, just as sharing apples gives apples.

```figure
(still (text 160 45 "25.2 ÷ 12" 'centre 'big 'bold))
(text 160 80 "25.2 = 252 tenths" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 160 108 "12 × 20 = 240,  12 × 1 = 12" 'centre 'small)
    (text 160 130 "252 ÷ 12 = 21" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 165 "21 tenths = 2.1" 'centre 'big 'bold))
(if (>= (said) 3) (text 160 200 "share tenths, get tenths" 'centre 'small))
```

---

## Less than one group

Sometimes the divisor is bigger than the whole number part. Try 9.72
divided by 18.

There are only 9 ones, and 9 is less than 18. Not even one group of 18
fits. So the quotient is less than 1.

Half of 18 is 9. So 18 times 0.5 is 9. Take it away, and 0.72 is left.

And 18 times 0.04 is 0.72. Add the partial quotients: 0.5 plus 0.04
is 0.54.

```figure
(still
  (text 150 50 "9.72" 'right 'big 'bold)
  (text 230 50 "÷ 18" 'centre 'big 'bold))
(if (= (said) 1) (text 160 190 "9 is less than 18" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 150 76 "- 9.00" 'right 'big)
    (text 170 76 "18 × 0.5" 'left 'small)
    (line 60 84 156 84 'ink 1.5)
    (text 150 106 "0.72" 'right 'big 'bold)))
(if (>= (said) 3)
  (begin
    (text 150 132 "- 0.72" 'right 'big)
    (text 170 132 "18 × 0.04" 'left 'small)
    (line 60 140 156 140 'ink 1.5)
    (text 150 162 "0.00" 'right 'big 'bold)
    (text 160 200 "0.5 + 0.04 = 0.54" 'centre 'big 'bold)))
```

---

## A common slip

Here is a slip to watch for. Someone finds 31.5 divided by 15.

They take away 15 times 2, which is 30. That leaves 1.5. Then they add
2 and 1.5, and write 3.5.

But 1.5 is what is left, not a number of groups. Ask: what times 15
is 1.5? It is 0.1.

So the quotient is 2 plus 0.1, which is 2.1. Check: 15 times 2.1
is 31.5.

```figure
(still
  (text 150 50 "31.5" 'right 'big 'bold)
  (text 230 50 "÷ 15" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 150 76 "- 30.0" 'right 'big)
    (text 170 76 "15 × 2" 'left 'small)
    (line 60 84 156 84 'ink 1.5)
    (text 150 106 "1.5" 'right 'big 'bold)
    (text 160 145 "2 + 1.5 = 3.5 ?" 'centre 'big)))
(if (>= (said) 2)
  (begin
    (line 85 138 235 138 'ink 2)
    (text 160 175 "15 × 0.1 = 1.5" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 205 "2 + 0.1 = 2.1" 'centre 'big 'bold))
```

---

## An example, slowly

Let us find 59.8 divided by 23.

Take away 23 times 2, which is 46. Then 59.8 minus 46 leaves 13.8.

What times 23 is 13.8? Since 23 times 6 is 138, 23 times 0.6 is 13.8.

Take it away, and 0 is left. The partial quotients are 2 and 0.6, so
the answer is 2.6.

Check by multiplying: 2.6 times 23 is 59.8.

```figure
(still
  (text 150 50 "59.8" 'right 'big 'bold)
  (text 230 50 "÷ 23" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 150 76 "- 46.0" 'right 'big)
    (text 170 76 "23 × 2" 'left 'small)
    (line 60 84 156 84 'ink 1.5)
    (text 150 106 "13.8" 'right 'big 'bold)))
(if (>= (said) 2)
  (begin
    (text 150 132 "- 13.8" 'right 'big)
    (text 170 132 "23 × 0.6" 'left 'small)))
(if (= (said) 2) (text 160 190 "23 × 6 = 138" 'centre 'small))
(if (>= (said) 3)
  (begin
    (line 60 140 156 140 'ink 1.5)
    (text 150 162 "0.0" 'right 'big 'bold)
    (text 160 192 "2 + 0.6 = 2.6" 'centre 'big 'bold)))
(if (>= (said) 4) (text 160 214 "check: 2.6 × 23 = 59.8" 'centre 'small))
```

---

## In short

So Tomas walks 2.1 kilometers each day.

To divide a decimal by a two-digit number, take away easy groups of the
divisor. When less than one group is left, use decimal groups, like 0.1
or 0.5 of it.

Then add the partial quotients. Or divide the tenths as whole numbers.
Next, you will try it yourself.

```figure
(still
  (text 160 45 "25.2 ÷ 12 = 2.1" 'centre 'big 'bold)
  (text 160 68 "2.1 km each day" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 110 "take away easy groups:" 'centre 'body)
    (text 160 132 "12 × 2, then 12 × 0.1" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 170 "add the partial quotients" 'centre 'body 'bold)
    (text 160 195 "or: 252 tenths ÷ 12 = 21 tenths" 'centre 'small)))
```
