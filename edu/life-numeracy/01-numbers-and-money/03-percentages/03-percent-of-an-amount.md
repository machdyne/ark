# A percentage of an amount

```lesson
(objective "Find a percentage of an amount, in your head (10%, 5%, 50%, 25%) and with a calculator.")
(minutes 25)
```

"15% of your pay" or "a 20% deposit": you can find most percentages in
your head by starting from 10%.

**10% is a tenth**, so divide by 10. 10% of 80 dollars is 8 dollars.
Dividing by 10 moves every digit one place to the right: 10% of 45 is
4.5.

From 10% you can build others:

- 20% is 2 times 10%; 30% is 3 times 10%.
- 5% is half of 10%.
- 1% is a tenth of 10%: divide by 100.

```check
(number
  (ask "What is 10% of 250 dollars?")
  (answer 25) (unit "dollars") (from "250 / 10")
  (wrong-if 2.5 "That is 1% of 250. 10% is a tenth: 250 ÷ 10 = 25.")
  (wrong-if 240 "10% of 250 is the part, not what is left. 250 ÷ 10 = 25.")
  (hint "Divide by 10."))
```

---

## 50% and 25%

50% is a half: divide by 2. 25% is a quarter: divide by 4, or halve
twice.

```check
(number
  (ask "What is 25% of 64 dollars?")
  (answer 16) (unit "dollars") (from "64 / 4")
  (wrong-if 32 "32 is 50%, a half. 25% is a quarter: halve again to get 16.")
  (wrong-if 39 "25% of 64 is not 64 - 25. It is a quarter of 64: 16.")
  (hint "Half of 64 is 32. Half of that is?"))
```

---

## Building a percentage

```example
(example
  (problem "Find 15% of 60 dollars.")
  (step "10% of 60 is 6.")
  (step "5% is half of that: 3.")
  (step "15% = 10% + 5% = 6 + 3.")
  (answer "9 dollars"))
```

```example
(example
  (problem "Find 35% of 80 dollars.")
  (step "10% of 80 is 8, so 30% is 3 times 8 = 24.")
  (step "5% is half of 10%: 4.")
  (step (number (ask "So 35% of 80 is?") (answer 28) (unit "dollars") (from "35/100 * 80")
    (wrong-if 24 "24 is 30%. Add the 5% as well: 24 + 4.")))
  (answer "28 dollars"))
```

---

## With a calculator

For any percentage, change it to a decimal and multiply: 17% of 340 is
0.17 * 340. The calculator in Zeitlos has no % button, so this is the
way to do it there; it works on every calculator.

```try
(try (app "calc")
  (task "Press Open calc (or open calc from the dock's Desk group). To find 17% of 340, type 0.17 * 340 and press Enter. Then come back to the lesson.")
  (check (number (ask "What is 17% of 340?") (answer 57.8) (from "0.17 * 340"))))
```

```check
(choice
  (ask "Estimate first: about how much should 17% of 340 be?")
  (right "A bit less than 20% of 340, which is 68" (true "0.2 * 340 = 68"))
  (wrong "About 17" "17 is the percentage, not the answer. 10% of 340 alone is 34, so 17% is more than that.")
  (wrong "About 340" "340 is the whole, 100%. 17% is a small part of it.")
  (hint "10% of 340 is 34. 20% is twice that."))
```

---

## Practice

```check
(number
  (ask "What is 5% of 120 dollars?")
  (answer 6) (unit "dollars") (from "120 * 5 / 100")
  (wrong-if 12 "12 is 10%. 5% is half of that: 6.")
  (wrong-if 24 "Dividing by 5 gives 20%, not 5%. Find 10% (12), then halve it.")
  (hint "Find 10% first."))
```

```check
(number
  (ask "A tip of 20% on a 45 dollar meal. How much is the tip?")
  (answer 9) (unit "dollars") (from "0.2 * 45")
  (wrong-if 4.5 "4.5 is 10%. 20% is twice that: 9.")
  (wrong-if 20 "20 is the percentage, not the amount. 20% of 45 is 2 times 4.5.")
  (hint "10% of 45 is 4.5."))
```

```check
(number
  (ask "A 15% deposit on a 2400 dollar car repair. How much is the deposit?")
  (answer 360) (unit "dollars") (from "0.15 * 2400")
  (wrong-if 240 "240 is 10%. Add 5% (120) to make 15%.")
  (wrong-if 160 "Dividing by 15 does not give 15%. Find 10% (240) and 5% (120), then add.")
  (hint "10% of 2400 is 240. 5% is half of that."))
```

To find a percentage of an amount, build it from 10% in your head, or
multiply by the percentage written as a decimal.

# Lecture

## Start from ten percent

Percentages of amounts are everywhere. Fifteen percent of your pay. A
twenty percent deposit. A tip on a meal.

You can work most of them out in your head, with no calculator. The
trick is to start from ten percent, and build the rest from there.

```figure
(still (text 160 60 "15% of pay" 'centre 'body))
(if (>= (said) 0)
  (begin
    (text 160 90 "a 20% deposit" 'centre 'body)
    (text 160 120 "a tip on a meal" 'centre 'body)))
(if (>= (said) 1) (text 160 176 "start from 10%" 'centre 'big 'bold))
```

---

## Ten percent is a tenth

Ten percent is 10 out of 100, and that is one tenth. So to find ten
percent, divide by 10.

Ten percent of 80 dollars is 8 dollars. Ten percent of 250 is 25.

Dividing by 10 moves every digit one place to the right. So ten
percent of 45 is 4.5: four dollars fifty.

```figure
(still
  (frac-bar-at 20 60 280 40 10 0 'warm)
  (text 160 46 "80 dollars in 10 equal parts" 'centre 'small))
(if (>= (said) 1)
  (begin
    (frac-bar-at 20 60 280 40 10 1 'warm)
    (text 34 124 "8" 'centre 'body 'bold)
    (text 160 160 "10% of 80 = 8" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 196 "10% of 45 = 4.5" 'centre 'body))
```

---

## Building from ten percent

Once you have ten percent, the others follow. Twenty percent is two
lots of ten percent. Thirty percent is three lots.

Five percent is half of ten percent. And one percent is a tenth of ten
percent, which is the same as dividing by 100.

Take 80 dollars again. Ten percent is 8. So twenty percent is 16, five
percent is 4, and one percent is 80 cents.

```figure
(still
  (frac-bar-at 20 50 280 36 10 0 'warm)
  (for-range 0 10 (lambda (i) (text (+ 34 (* 28 i)) 108 "8" 'centre 'small))))
(if (>= (said) 0)
  (begin
    (frac-bar-at 20 50 280 36 10 2 'warm)
    (text 160 136 "20% = 2 x 10%" 'centre 'small)))
(if (>= (said) 1)
  (begin
    (text 160 158 "5% = half of 10%" 'centre 'small)
    (text 160 178 "1% = 10% / 10" 'centre 'small)))
(if (>= (said) 2) (text 160 206 "of 80: 16, 4 and 0.80" 'centre 'small 'bold))
```

---

## Fifty and twenty-five

Two more are easy. Fifty percent is a half, so divide by 2.

Twenty-five percent is a quarter. Divide by 4, or halve twice. For 64
dollars, half is 32, and half again is 16.

One slip is to take 25 away from 64, and get 39. But a percentage is a
part of the amount, not a number to subtract.

```figure
(still (frac-bar-at 40 60 240 40 4 0 'warm))
(if (= (said) 0)
  (begin
    (frac-bar-at 40 60 240 40 4 2 'warm)
    (text 160 46 "50%: a half" 'centre 'small)))
(if (>= (said) 1)
  (begin
    (frac-bar-at 40 60 240 40 4 1 'warm)
    (text 160 130 "64, half 32, half again 16" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 180 "not 64 - 25" 'centre 'small))
```

---

## Fifteen percent

Now put two pieces together. Find fifteen percent of 60 dollars.

Ten percent of 60 is 6. Five percent is half of that, 3.

Fifteen percent is ten percent and five percent together: 6 and 3
make 9. So fifteen percent of 60 dollars is 9 dollars.

```figure
(still (text 160 50 "15% of 60" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 100 100 "10%" 'right 'body)
    (text 140 100 "6" 'left 'body)
    (text 100 128 "5%" 'right 'body)
    (text 140 128 "3" 'left 'body)))
(if (>= (said) 2)
  (begin
    (line 60 138 180 138 'ink 1.5)
    (text 100 160 "15%" 'right 'body 'bold)
    (text 140 160 "9" 'left 'body 'bold)))
```

---

## Thirty-five percent

A bigger one: thirty-five percent of 80 dollars.

Ten percent of 80 is 8. Thirty percent is three lots of that: 24.

Five percent is half of ten percent: 4.

Add them, 24 and 4, and you get 28 dollars. It is easy to stop at 24,
but that is only thirty percent. Check that the pieces add up to the
percent you want: 30 and 5 make 35.

```figure
(still (text 160 44 "35% of 80" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 100 90 "30%" 'right 'body)
    (text 140 90 "3 x 8 = 24" 'left 'body)))
(if (>= (said) 2)
  (begin
    (text 100 118 "5%" 'right 'body)
    (text 140 118 "4" 'left 'body)))
(if (>= (said) 3)
  (begin
    (line 60 128 260 128 'ink 1.5)
    (text 100 152 "35%" 'right 'body 'bold)
    (text 140 152 "28" 'left 'body 'bold)
    (text 160 196 "30% + 5% = 35%" 'centre 'small)))
```

---

## A deposit

A car repair costs 2400 dollars, and the garage asks for a fifteen
percent deposit.

Ten percent of 2400 is 240. Five percent is half of that, 120.
Together they make 360. The deposit is 360 dollars.

The same steps work for any amount. Only the numbers change size.

```figure
(still (text 160 50 "15% of 2400" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 120 100 "10%" 'right 'body)
    (text 160 100 "240" 'left 'body)
    (text 120 128 "5%" 'right 'body)
    (text 160 128 "120" 'left 'body)
    (line 80 138 220 138 'ink 1.5)
    (text 120 160 "15%" 'right 'body 'bold)
    (text 160 160 "360" 'left 'body 'bold)))
(if (>= (said) 2) (text 160 200 "same steps, bigger numbers" 'centre 'small))
```

---

## Do not divide by the percent

Here is a slip worth knowing. To find five percent of 120, some people
divide 120 by 5, and get 24.

But dividing by 5 finds a fifth, and a fifth is twenty percent. That is
four times too much.

Ten percent of 120 is 12, and five percent is half of that: 6. Divide
by 10 for ten percent, and build from there.

```figure
(still (text 160 50 "5% of 120" 'centre 'big 'bold))
(if (>= (said) 0)
  (begin
    (text 160 96 "120 / 5 = 24" 'centre 'body)
    (line 106 91 214 91 'bad 2)))
(if (>= (said) 1) (text 160 124 "a fifth is 20%, not 5%" 'centre 'small))
(if (>= (said) 2) (text 160 176 "10% = 12, 5% = 6" 'centre 'body 'bold))
```

---

## With a calculator

For an awkward percentage, use a calculator. Change the percentage to
a decimal, then multiply. Seventeen percent of 340 is 0.17 times 340,
which is 57.8.

The calculator in Zeitlos has no percent button, so this is the way to
do it there. It works on every calculator.

Estimate first, so you can trust the answer. Ten percent of 340 is 34,
and twenty percent is 68. Seventeen percent must lie between them, a
bit under 68. 57.8 fits.

```figure
(still (text 160 50 "17% of 340" 'centre 'big 'bold))
(if (>= (said) 0) (text 160 92 "0.17 x 340 = 57.8" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (line 40 160 280 160 'ink 1.5)
    (line 40 154 40 166 'ink 1)
    (line 280 154 280 166 'ink 1)
    (text 40 186 "34" 'centre 'small)
    (text 280 186 "68" 'centre 'small)
    (text 40 144 "10%" 'centre 'small)
    (text 280 144 "20%" 'centre 'small)
    (circle (+ 40 (* 240 (/ (- 57.8 34) 34))) 160 5 'warm)
    (text 208 144 "57.8" 'centre 'small 'bold)))
```

---

## In short

Ten percent is a tenth: divide by 10. Build other percentages from it:
double for twenty, halve for five, and add the pieces.

Fifty percent is a half, and twenty-five is a quarter. For anything
awkward, multiply by the percentage as a decimal, and estimate first.
Next, the practice.

```figure
(still
  (text 160 60 "10%: divide by 10" 'centre 'body 'bold)
  (text 160 88 "20%: double it" 'centre 'small)
  (text 160 108 "5%: halve it" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 150 "50%: half, 25%: a quarter" 'centre 'small)
    (text 160 176 "awkward? decimal x amount" 'centre 'small 'bold)))
```
