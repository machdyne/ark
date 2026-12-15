# A budget

```lesson
(objective "Make a monthly budget from income and expenses.")
(minutes 25)
(keywords "budget" "income" "expense")
```

A budget is simple arithmetic: what comes in, what goes out, and what
is left.

**Income** is money that comes in: pay, benefits, money from a lodger.
An **expense** is money that goes out: rent, food, travel, bills. A
**budget** is a plan that lists your income and expenses for a period,
such as a month, so you can see what is left.

What is left over = income - expenses.

```check
(choice
  (ask "Which of these is an expense?")
  (right "A phone bill")
  (wrong "Wages from a job" "Wages come in, so they are income. An expense is money that goes out, such as a phone bill.")
  (wrong "A tax refund paid to you" "A refund paid to you comes in, so it is income for that month.")
  (hint "Does the money come in or go out?"))
```

---

## Adding it up

Here is a made-up monthly budget.

| Income | | Expenses | |
|---|---|---|---|
| Pay | 2100 | Rent | 950 |
| | | Food | 400 |
| | | Bills | 220 |
| | | Travel | 150 |
| | | Phone | 40 |

Income: 2100 dollars. Expenses: 950 + 400 + 220 + 150 + 40 = 1760
dollars.

```check
(number
  (ask "How much is left over at the end of the month?")
  (answer 340) (unit "dollars") (from "2100 - (950 + 400 + 220 + 150 + 40)")
  (wrong-if 1760 "1760 dollars is the total of the expenses. What is left is the income minus that: 2100 - 1760.")
  (wrong-if 3860 "Expenses go out, so take them away from the income; do not add them.")
  (hint "Income minus total expenses.")
  (hint "2100 - 1760."))
```

---

## When expenses are more than income

If the expenses add up to more than the income, the result is
negative: you are short. A budget shows this before it happens, so you
can change a plan: spend less on something, or find more income.

```check
(number
  (ask "Income is 1500 dollars a month. Expenses are 1620 dollars. What is left over? (Use a minus sign if it is short.)")
  (answer -120) (unit "dollars") (from "1500 - 1620")
  (wrong-if 120 "The expenses are more than the income, so the result is below zero: -120. You would be 120 dollars short.")
  (hint "Income minus expenses: 1500 - 1620."))
```

---

## Worked example

```example
(example
  (problem "Income 1800 dollars. Expenses: rent 800, food 350, bills 180, travel 120. What is left over?")
  (step "Total expenses: 800 + 350 + 180 + 120 = 1450.")
  (step "Left over: 1800 - 1450 = 350.")
  (answer "350 dollars"))
```

```example
(example
  (problem "Income 2400 dollars. Expenses: rent 1100, food 500, bills 260, travel 200, other 300. What is left over?")
  (step "Total expenses: 1100 + 500 + 260 + 200 + 300 = 2360.")
  (step (number (ask "What is left over?") (answer 40) (unit "dollars") (from "2400 - 2360")
    (wrong-if 2360 "2360 is the total of the expenses. Take it from the income: 2400 - 2360.")))
  (answer "40 dollars"))
```

---

## Practice

```check
(number
  (ask "Estimate first, then work it out: income 1950 dollars, expenses 1210, 380 and 145. What is left over?")
  (answer 215) (unit "dollars") (from "1950 - (1210 + 380 + 145)")
  (wrong-if 1735 "1735 is the total of the expenses. What is left is 1950 - 1735.")
  (wrong-if 3685 "Expenses go out: take them away from the income.")
  (hint "Estimate: 2000 - (1200 + 400 + 100) = 300. The exact answer is near that.")
  (hint "Total expenses: 1210 + 380 + 145 = 1735."))
```

```check
(choice
  (ask "Your budget is 60 dollars short each month. Which change fixes it?")
  (right "Cut food spending by 80 dollars a month" (true "80 > 60"))
  (wrong "Cut the phone bill by 20 dollars a month" (false "20 > 60") "That saves 20 dollars, but you are 60 short, so you would still be 40 short.")
  (wrong "Spend 60 dollars more on travel" "Spending more makes the gap bigger, not smaller.")
  (hint "The change must save at least 60 dollars."))
```

```check
(number
  (ask "Your income is 2000 dollars a month and you plan to save 10% of it. How much is that each month?")
  (answer 200) (unit "dollars") (from "0.1 * 2000")
  (wrong-if 20 "That is 1% of 2000. 10% is a tenth: 200.")
  (wrong-if 1800 "1800 is what is left after saving. 10% of 2000 is 200.")
  (hint "10% is a tenth."))
```

A budget lists income and expenses; income minus expenses is what is
left over, or how much you are short.

# Lecture

## In, out, and what is left

Money matters can feel complicated. But a budget is simple arithmetic:
what comes in, what goes out, and what is left.

You do not need to be good at maths to keep one. You need to add up,
take away, and be honest about the numbers.

```figure
(still
  (frame 26 80 74 40 'ink 1.5)
  (frame 123 80 74 40 'ink 1.5)
  (frame 220 80 74 40 'ink 1.5)
  (text 63 104 "comes in" 'centre 'small)
  (text 160 104 "goes out" 'centre 'small)
  (text 257 104 "left" 'centre 'small 'bold)
  (text 111 105 "-" 'centre 'body 'bold)
  (text 208 105 "=" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 170 "add, take away, be honest" 'centre 'small))
```

---

## Income and expenses

Income is money that comes in. Pay from a job, benefits, money from a
lodger.

An expense is money that goes out. Rent, food, travel, bills.

To sort one, ask a single question: does this money come in, or go
out? A tax refund paid to you comes in, so it is income. A phone bill
goes out, so it is an expense.

```figure
(still
  (text 90 50 "income" 'centre 'body 'bold)
  (text 90 80 "pay" 'centre 'small)
  (text 90 100 "benefits" 'centre 'small)
  (text 90 120 "a lodger" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 230 50 "expenses" 'centre 'body 'bold)
    (text 230 80 "rent" 'centre 'small)
    (text 230 100 "food" 'centre 'small)
    (text 230 120 "travel" 'centre 'small)
    (text 230 140 "bills" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 184 "a refund paid to you: in" 'centre 'small)
    (text 160 204 "a phone bill: out" 'centre 'small)))
```

---

## A plan for a month

A budget is a plan. It lists your income and your expenses for a
period of time, usually a month.

Then one line does the work: what is left over equals income take away
expenses.

The point is to see it before the month happens, not after. A plan
can still be changed.

```figure
(still
  (grid 100 36 7 5 17)
  (text 160 142 "one month" 'centre 'small))
(if (>= (said) 1) (text 160 176 "left = income - expenses" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 204 "plan it before, not after" 'centre 'small))
```

---

## Adding up the expenses

Here is a made-up month. The pay is 2100. The expenses are rent, 950;
food, 400; bills, 220; travel, 150; and a phone, 40.

Add the expenses: 950 and 400 make 1350. Add 220: 1570. Add
150: 1720. And add 40: 1760 in all.

```figure
(define (row y name v)
  (begin (text 80 y name 'left 'small) (text 200 y v 'right 'small)))
(still
  (text 160 36 "pay: 2100" 'centre 'small 'bold)
  (row 64 "rent" "950")
  (row 84 "food" "400")
  (row 104 "bills" "220")
  (row 124 "travel" "150")
  (row 144 "phone" "40"))
(if (>= (said) 1)
  (begin
    (text 280 84 "1350" 'right 'tiny)
    (text 280 104 "1570" 'right 'tiny)
    (text 280 124 "1720" 'right 'tiny)
    (text 280 144 "1760" 'right 'tiny)
    (line 80 154 204 154 'ink 1.5)
    (text 80 176 "expenses" 'left 'small 'bold)
    (text 200 176 "1760" 'right 'small 'bold)))
```

---

## What is left over

Now take the expenses from the income: 2100 take away 1760. That
leaves 340 for the month.

Two slips are common. One is to stop at 1760 and give that as the
answer. That is what goes out, not what is left.

The other is to add the expenses to the income. Expenses go out, so
they are always taken away.

```figure
(still
  (text 40 62 "income: 2100" 'left 'small)
  (rect 40 68 240 26 'grey)
  (frame 40 68 240 26 'ink 1)
  (text 40 122 "expenses: 1760" 'left 'small)
  (rect 40 128 201 26 'cool)
  (frame 40 128 201 26 'ink 1))
(frame 241 128 39 26 'warm 2)
(text 260 176 "left: 340" 'centre 'small 'bold)
(if (>= (said) 1) (text 100 200 "not 1760" 'centre 'small))
(if (>= (said) 2) (text 220 200 "take away, never add" 'centre 'small))
```

---

## Estimate first

Before working it out exactly, make a rough guess. It catches big
mistakes.

Say the income is 2050, and the expenses are 990, 610 and 180. Round
them: 2000 take away 1000, 600 and 200. That is about 200 left.

Now exactly. The expenses add to 1780, and 2050 take away 1780 is 270.
That is close to the guess, so it is probably right.

```figure
(still
  (text 30 66 "in" 'left 'small)
  (text 30 110 "out" 'left 'small)
  (line 60 140 290 140 'ink 1)
  (text 30 160 "left" 'left 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 140 42 "rough" 'right 'small 'bold)
    (text 140 66 "2000" 'right 'small)
    (text 140 90 "1000" 'right 'small)
    (text 140 110 "600" 'right 'small)
    (text 140 130 "200" 'right 'small)
    (text 140 160 "about 200" 'right 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 270 42 "exact" 'right 'small 'bold)
    (text 270 66 "2050" 'right 'small)
    (text 270 90 "990" 'right 'small)
    (text 270 110 "610" 'right 'small)
    (text 270 130 "180" 'right 'small)
    (text 270 160 "270" 'right 'small 'bold)
    (text 160 204 "close to the guess" 'centre 'small)))
```

---

## When you are short

Sometimes the expenses add up to more than the income. Then the answer
goes below zero.

Say the income is 1500 and the expenses are 1620. Then 1500 take away
1620 is minus 120. You would be 120 short.

This is the real value of a budget. It shows the gap before it
happens, while there is still time to change the plan.

```figure
(still (number-line 40 280 120 -200 200 50 100))
(text 160 60 "below zero: short" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (nl-mark -120 'bad "-120")
    (text 160 170 "1500 - 1620 = -120: 120 short" 'centre 'small)))
(if (>= (said) 2) (text 160 204 "time to change the plan" 'centre 'small 'bold))
```

---

## Closing a gap

Say a budget is 60 short each month. What fixes it?

Cutting the phone bill by 20 helps, but you would still be 40 short.

Cutting food spending by 80 closes the gap, with 20 to spare. Spending
more on anything only makes the gap bigger.

```figure
(still
  (line 220 46 220 188 'grey 1)
  (text 90 76 "short" 'right 'small)
  (rect 100 62 120 22 'warm)
  (frame 100 62 120 22 'ink 1)
  (text 226 78 "60" 'left 'small))
(if (>= (said) 1)
  (begin
    (text 90 126 "cut 20" 'right 'small)
    (rect 100 112 40 22 'good)
    (frame 100 112 40 22 'ink 1)
    (text 148 128 "still 40 short" 'left 'small)))
(if (>= (said) 2)
  (begin
    (text 90 176 "cut 80" 'right 'small)
    (rect 100 162 160 22 'good)
    (frame 100 162 160 22 'ink 1)
    (text 180 210 "20 to spare" 'centre 'small 'bold)))
```

---

## Paying yourself first

Many people put saving into the budget as if it were a bill. It goes
out first, before anything else.

A common plan is to save a tenth of the income: 10%. On an income of
2500, that is 250 a month.

Over a year, 250 a month adds up to 3000. Small amounts, kept up,
grow.

```figure
(still (text 160 50 "save first, like a bill" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (nu1-strip 40 74 240 36 1 9 'good 'paper)
    (text 52 130 "save" 'centre 'tiny)
    (text 52 142 "250" 'centre 'tiny)
    (text 172 136 "the rest: 2250" 'centre 'small)))
(if (>= (said) 2) (text 160 186 "12 x 250 = 3000 a year" 'centre 'body 'bold))
```

---

## In short

A budget lists what comes in and what goes out, for a month.

Income take away expenses is what is left over. If it is below zero,
that is how much you are short, and the plan needs changing.

Next, the practice: you will add up budgets of your own.

```figure
(still (text 160 70 "a budget: in, out, left" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 110 "left = income - expenses" 'centre 'small)
    (text 160 132 "below zero: you are short" 'centre 'small)))
```
