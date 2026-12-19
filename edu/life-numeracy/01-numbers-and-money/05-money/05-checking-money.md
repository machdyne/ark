# Checking money sums

```lesson
(objective "Estimate a shopping total, a bill and change, and spot a wrong total.")
(minutes 20)
```

Before you pay, a quick estimate tells you whether the total and the
change are about right.

**Round each price to the nearest dollar**, then add. 3.89 is about 4,
2.15 is about 2, and 6.49 is about 6.

$$ 4 + 2 + 6 = 12 $$

The exact total, 12.53, is close to 12, so it looks right.

```check
(number
  (ask "Estimate the total of 4.79, 1.99 and 8.25 by rounding each to the nearest dollar.")
  (answer 15) (unit "dollars") (from "5 + 2 + 8")
  (wrong-if 15.03 "15.03 is the exact total. The estimate uses the rounded prices: 5 + 2 + 8.")
  (wrong-if 13 "Round to the nearest dollar: 4.79 is nearer 5 than 4, and 1.99 is nearer 2 than 1.")
  (hint "4.79 is about 5. 1.99 is about 2. 8.25 is about 8."))
```

---

## Many small prices

With many items, rounding errors partly cancel: some go up, some go
down. If the prices end in .99 or .95, every one rounds up, so the
estimate is a little over the real total. That is a safe way to be
wrong when you are counting what you can afford.

```check
(choice
  (ask "You buy 5 things at 1.99 dollars each. A quick estimate is 5 * 2 = 10 dollars. Is the real total more or less?")
  (right "A little less: 9.95 dollars" (true "5 * 1.99 = 9.95"))
  (wrong "A little more" (false "5 * 1.99 > 10") "Each price was rounded up by 1 cent, so the estimate is 5 cents too high. The real total is 9.95.")
  (wrong "Exactly 10 dollars" (false "5 * 1.99 = 10") "1.99 is 1 cent less than 2, five times over: 9.95.")
  (hint "Was each price rounded up or down?"))
```

---

## Change

Change is what you hand over minus the total. Count up from the total
to what you gave, as many cashiers do: from 12.53, 47 cents makes 13,
then 7 dollars makes 20. So the change from 20 dollars is 7.47 dollars.

```example
(example
  (problem "The total is 8.65 dollars. You pay with 10 dollars. What is the change?")
  (step "Count up from 8.65 to 9: 35 cents.")
  (step "From 9 to 10: 1 dollar.")
  (answer "1.35 dollars"))
```

```example
(example
  (problem "The total is 16.20 dollars. You pay with 20 dollars. What is the change?")
  (step "Count up from 16.20 to 17: 80 cents. From 17 to 20: 3 dollars.")
  (step (number (ask "So the change is?") (answer 3.8) (unit "dollars") (from "20 - 16.20")
    (wrong-if 4.8 "From 16.20 to 17 is 80 cents, and from 17 to 20 is 3 dollars, not 4: 3.80 in all.")))
  (answer "3.80 dollars"))
```

---

## Spotting a wrong total

Common mistakes on a bill or a receipt: an item charged twice, a price
typed with the decimal point in the wrong place, a discount that was
not taken off. An estimate shows that something is wrong; then look
line by line.

```check
(choice
  (ask "A shelf shows prices of 2.49, 3.10 and 5.25. The receipt for them comes to 38.74. What is most likely wrong?")
  (right "A price was typed with the point in the wrong place, such as 31.00 for 3.10" (true "2.49 + 31.00 + 5.25 = 38.74"))
  (wrong "Nothing: receipts are printed by machines" "Machines print what people type. The estimate 2 + 3 + 5 = 10 is far from 38.74, so check each line.")
  (wrong "The tax was left off" "Leaving tax off would make the total smaller, not bigger. The estimate is about 10, and 38.74 is nearly 4 times that.")
  (hint "Estimate the total."))
```

---

## Practice

```check
(number
  (ask "The total is 7.35 dollars. You pay with a 10 dollar bill. What is the change?")
  (answer 2.65) (unit "dollars") (from "10 - 7.35")
  (wrong-if 3.65 "From 7.35 to 8 is 65 cents, and from 8 to 10 is 2 dollars: 2.65.")
  (wrong-if 3.35 "Count up from 7.35: 65 cents to 8, then 2 dollars to 10.")
  (hint "Count up from 7.35 to 8, then to 10."))
```

```check
(number
  (ask "Estimate to the nearest dollar: a meal of 11.80, 3.25 and 4.90 dollars.")
  (answer 20) (unit "dollars") (from "12 + 3 + 5")
  (wrong-if 19.95 "19.95 is the exact total. An estimate uses the rounded prices: 12 + 3 + 5.")
  (wrong-if 18 "11.80 is nearer 12 than 11, and 4.90 is nearer 5 than 4.")
  (hint "12 + 3 + 5."))
```

```check
(choice
  (ask "You have 25 dollars. You pick up items at 6.99, 8.49, 3.75 and 5.20. Is 25 dollars enough?")
  (right "Only just: the estimate is about 24, so work out the exact total (24.43)" (true "6.99 + 8.49 + 3.75 + 5.20 = 24.43"))
  (wrong "Yes, easily: the estimate is about 15" "Round each: 7 + 8 + 4 + 5 = 24. That is close to 25, so it is not easy: check the exact total.")
  (wrong "No: the estimate is about 30" "Rounded, the prices are 7, 8, 4 and 5, which add to 24, not 30.")
  (hint "Round each price to the nearest dollar and add."))
```

Round each price to the nearest dollar to estimate a total, count up
to find change, and check any total that is far from your estimate.

# Lecture

## A check before you pay

At a till, there is rarely time to work out a total exactly. But there
is time for a quick estimate.

An estimate tells you whether the total and the change are about
right. It will not catch a mistake of a few cents. It will catch the
big ones, and those are the ones that cost.

```figure
(still
  (frame 100 40 120 130 'ink 1.5)
  (for-range 0 4 (lambda (i) (line 114 (+ 62 (* 18 i)) 206 (+ 62 (* 18 i)) 'grey 1)))
  (line 114 140 206 140 'ink 1.5)
  (text 206 158 "total" 'right 'small 'bold))
(if (>= (said) 1) (text 160 200 "about right?" 'centre 'body 'bold))
```

---

## Round, then add

Round each price to the nearest dollar, then add.

Look at the cents. Fifty cents or more rounds up; less rounds down.
So 3.89 is about 4, 2.15 is about 2, and 6.49 is about 6.

Four and 2 and 6 make 12. The exact total is 12.53. That is close to
12, so it looks right.

```figure
(still
  (text 120 50 "price" 'right 'small 'bold)
  (text 120 76 "3.89" 'right 'body)
  (text 120 100 "2.15" 'right 'body)
  (text 120 124 "6.49" 'right 'body))
(if (>= (said) 1)
  (begin
    (text 220 50 "about" 'right 'small 'bold)
    (text 220 76 "4" 'right 'body)
    (text 220 100 "2" 'right 'body)
    (text 220 124 "6" 'right 'body)))
(if (>= (said) 2)
  (begin
    (line 60 136 230 136 'ink 1.5)
    (text 120 158 "12.53" 'right 'body)
    (text 220 158 "12" 'right 'body 'bold)
    (text 160 200 "close: it looks right" 'centre 'small)))
```

---

## Many small prices

With many items, rounding errors partly cancel. Some prices go up a
little, and some go down.

But prices that end in 99 or 95 cents all round up. Then the estimate
comes out a little high.

Four things at 2.99: the estimate is 4 times 3, which is 12. The real
total is 11.96, four cents less.

```figure
(still (text 160 50 "up a little, down a little" 'centre 'small))
(if (>= (said) 1) (text 160 96 "all .99: all round up" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 140 "4 x 2.99: about 4 x 3 = 12" 'centre 'small)
    (text 160 166 "real: 11.96" 'centre 'body 'bold)))
```

---

## Enough money?

When you are counting what you can afford, a little high is a safe way
to be wrong.

Say you have 30 dollars, and you pick up things at 9.99, 7.49, 6.20
and 4.85. Rounded, that is 10, 7, 6 and 5: about 28.

That is close to 30. When the estimate is close to what you have, work
out the exact total. Here it is 28.53, so 30 is enough.

```figure
(still (text 160 46 "you have: 30" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 84 "9.99  7.49  6.20  4.85" 'centre 'small)
    (text 160 108 "10 + 7 + 6 + 5 = about 28" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 150 "close to 30: work it out" 'centre 'small)
    (text 160 180 "exact: 28.53, enough" 'centre 'body 'bold)))
```

---

## Change, by counting up

Change is what you hand over minus the total. Many cashiers find it by
counting up, from the total to what you gave.

The total is 12.53 and you pay with 20. From 12.53, 47 cents makes 13.
Then 7 dollars makes 20.

So the change is 7 dollars 47. Counting up turns a hard subtraction
into two easy steps.

```figure
(still
  (line 30 130 290 130 'ink 1.5)
  (line 40 124 40 136 'ink 1.5) (text 40 154 "12.53" 'centre 'small)
  (line 80 124 80 136 'ink 1.5) (text 80 154 "13" 'centre 'small)
  (line 280 124 280 136 'ink 1.5) (text 280 154 "20" 'centre 'small))
(if (>= (said) 1)
  (begin
    (arrow 42 112 78 112 'warm 2)
    (text 60 100 "0.47" 'centre 'small)
    (arrow 82 112 278 112 'warm 2)
    (text 180 100 "7.00" 'centre 'small)))
(if (>= (said) 2) (text 160 196 "change: 7.47" 'centre 'body 'bold))
```

---

## Change, slowly

Another. The total is 13.45, and you pay with 20.

From 13.45 to 14 is 55 cents. From 14 to 20 is 6 dollars. The change is
6 dollars 55.

The slip is to count the dollars from 13 instead of 14. That gives 7
dollars, and 7.55: a dollar too much.

```figure
(still
  (line 30 130 290 130 'ink 1.5)
  (line 40 124 40 136 'ink 1.5) (text 40 154 "13.45" 'centre 'small)
  (line 80 124 80 136 'ink 1.5) (text 80 154 "14" 'centre 'small)
  (line 280 124 280 136 'ink 1.5) (text 280 154 "20" 'centre 'small))
(if (>= (said) 1)
  (begin
    (arrow 42 112 78 112 'warm 2)
    (text 60 100 "0.55" 'centre 'small)
    (arrow 82 112 278 112 'warm 2)
    (text 180 100 "6.00" 'centre 'small)
    (text 160 186 "change: 6.55" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 210 "from 14, not 13" 'centre 'small))
```

---

## What goes wrong

Receipts and bills are printed by machines, but machines print what
people type. A few mistakes are common.

An item charged twice. A price typed with the point in the wrong
place. A discount that was not taken off.

An estimate shows that something is wrong. Then look line by line.

```figure
(still (text 160 46 "common mistakes" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 86 "charged twice" 'centre 'small)
    (text 160 110 "the point in the wrong place" 'centre 'small)
    (text 160 134 "a discount not taken off" 'centre 'small)))
(if (>= (said) 2) (text 160 186 "estimate, then line by line" 'centre 'small 'bold))
```

---

## A receipt, slowly

Here is one slowly. The shelf prices are 4.20, 1.85 and 6.10. The
receipt says 28.80.

Estimate: 4 and 2 and 6 make 12. The receipt is more than twice that,
so something is wrong.

Now look line by line. The second line says 18.50. The 1.85 was typed
with the point in the wrong place.

With 1.85, the total is 12.15, close to the estimate.

```figure
(still
  (frame 40 40 120 150 'ink 1.5)
  (text 140 66 "4.20" 'right 'body)
  (text 140 92 "18.50" 'right 'body)
  (text 140 118 "6.10" 'right 'body)
  (line 56 132 144 132 'ink 1.5)
  (text 140 156 "28.80" 'right 'body 'bold))
(if (>= (said) 1) (text 280 70 "estimate: 12" 'right 'small))
(if (>= (said) 2)
  (begin
    (frame 70 76 80 22 'warm 2)
    (text 280 110 "should be 1.85" 'right 'small 'bold)))
(if (>= (said) 3) (text 280 156 "right: 12.15" 'right 'small 'bold))
```

---

## In short

Round each price to the nearest dollar and add, for a quick estimate.

Count up from the total to find the change. And check any total that
is far from your estimate, line by line.

Next, the practice: change, a meal, and a basket.

```figure
(still (text 160 60 "round, then add" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 100 "count up for change" 'centre 'small)
    (text 160 124 "far from the estimate? check" 'centre 'small 'bold)))
```
