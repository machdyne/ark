# Interest on savings

```lesson
(objective "Work out simple interest earned on savings in a year and over several years.")
(minutes 25)
(keywords "interest" "interest rate" "simple interest" "compound interest")
```

Many savings accounts pay you for keeping money in them, and the
amount is a percentage you can work out.

**Interest** is money paid for the use of money: a bank may pay you
interest on savings, and you pay interest on money you borrow. The
**interest rate** is the interest as a percentage of the amount, for a
stated time, usually one year: such as 3% a year.

For one year, the interest is the rate times the amount:

$$ 3% * 500 = 0.03 * 500 = 15 $$

So 500 dollars saved for a year at 3% earns 15 dollars.

```check
(number
  (ask "You save 800 dollars for one year at an interest rate of 2% a year. How much interest do you earn?")
  (answer 16) (unit "dollars") (from "0.02 * 800")
  (wrong-if 2 "2 is the rate, not the interest. 2% of 800 is 0.02 * 800 = 16 dollars.")
  (wrong-if 160 "160 is 20% of 800. 2% is a tenth of that: 16.")
  (hint "1% of 800 is 8."))
```

---

## Several years

With **simple interest**, the same interest is paid every year, worked
out on the amount you first put in. For several years, multiply one
year's interest by the number of years.

Interest = amount times rate times years.

```figure
(define y (slider 'y 0 5 3 "Years" 1))
(number-line 20 300 120 500 600 5 25)
(nl-mark 500 'cool)
(nl-mark (+ 500 (* 15 y)) 'warm (fmt (+ 500 (* 15 y)) 0))
(text 160 180 (string-append "500 at 3%: " (fmt (* 15 y) 0) " dollars interest") 'centre 'small 'bold)
(caption "The mark is the account: 15 dollars more each year.")
```

```check
(number
  (ask "Simple interest on 500 dollars at 3% a year. How much interest after 4 years?")
  (answer 60) (unit "dollars") (from "500 * 0.03 * 4")
  (wrong-if 15 "15 dollars is one year's interest. After 4 years it is 4 times that.")
  (wrong-if 560 "560 dollars is the money in the account: the 500 plus the 60 dollars of interest. The interest alone is 60.")
  (hint "One year's interest is 15 dollars."))
```

---

## Worked example

```example
(example
  (problem "You save 2000 dollars at 4% a year simple interest for 3 years. How much do you have at the end?")
  (step "One year's interest: 0.04 * 2000 = 80 dollars.")
  (step "Three years: 3 * 80 = 240 dollars.")
  (step "At the end: 2000 + 240 = 2240 dollars.")
  (answer "2240 dollars"))
```

```example
(example
  (problem "You save 1500 dollars at 2% a year simple interest for 5 years. How much interest do you earn?")
  (step "One year's interest: 0.02 * 1500 = 30 dollars.")
  (step (number (ask "Interest for 5 years?") (answer 150) (unit "dollars") (from "1500 * 0.02 * 5")
    (wrong-if 1650 "1650 dollars is what you would have at the end. The question asks only for the interest.")))
  (answer "150 dollars"))
```

---

## Real accounts

Many real savings accounts add the interest to the balance, and later
interest is then worked out on the bigger amount. That is called
**compound interest**. At the same rate, it gives more than simple
interest once interest has been added, and the gap grows the longer the
money stays in. The account's papers say how its interest is
worked out. This course works with simple interest.

```check
(choice
  (ask "Two accounts both pay 5% a year on 1000 dollars. One pays simple interest; the other adds the interest to the balance each year. After 3 years, which has more?")
  (right "The one that adds the interest to the balance")
  (wrong "The simple interest one" "With simple interest you get 50 dollars each year. The other account pays 5% of a bigger balance in years 2 and 3, so it pays a little more.")
  (wrong "They are always the same" "They are the same after 1 year. After that, the account that adds interest earns interest on its interest too.")
  (hint "In year 2, which balance is bigger?"))
```

---

## Practice

```check
(number
  (ask "Simple interest on 3000 dollars at 1.5% a year for 2 years. How much interest?")
  (answer 90) (unit "dollars") (from "3000 * 0.015 * 2")
  (wrong-if 45 "45 dollars is one year's interest. For 2 years, double it.")
  (wrong-if 9000 "1.5% is 0.015, not 1.5. One year is 0.015 * 3000 = 45.")
  (hint "1% of 3000 is 30, so 1.5% is 45."))
```

```check
(number
  (ask "You put 600 dollars in an account at 5% a year simple interest. How much is in the account after 1 year?")
  (answer 630) (unit "dollars") (from "600 + 0.05 * 600")
  (wrong-if 30 "30 dollars is the interest. The account holds the 600 as well: 630.")
  (wrong-if 605 "5% is not 5 dollars. 5% of 600 is 30 dollars.")
  (hint "10% of 600 is 60, so 5% is 30."))
```

```check
(choice
  (ask "An advert says 3% interest. What does that tell you?")
  (right "3 dollars a year for every 100 dollars saved" (true "0.03 * 100 = 3"))
  (wrong "3 dollars a year in all" "3% is a percentage, not an amount: it is 3 for every 100. On 1000 dollars it is 30 dollars a year.")
  (wrong "3 dollars a month for every 100 dollars saved" "Interest rates on savings are usually given per year, as this lesson's are.")
  (hint "Percent is out of 100."))
```

Simple interest is amount times rate times years: one year's interest,
once for each year.

# Lecture

## Paid for keeping money

Many savings accounts pay you for keeping money in them. That payment
is called interest.

Interest is money paid for the use of money. A bank may pay you
interest on your savings. And when you borrow, you pay interest to the
lender.

This lesson is about the first kind: interest you earn. It is a
percentage, and you can work it out yourself.

```figure
(still
  (frame 40 60 90 50 'ink 1.5)
  (text 85 90 "you" 'centre 'body)
  (frame 190 60 90 50 'ink 1.5)
  (text 235 90 "bank" 'centre 'body))
(if (>= (said) 1)
  (begin
    (arrow 132 74 188 74 'ink 1.5)
    (text 160 50 "savings" 'centre 'small)
    (arrow 188 98 132 98 'warm 2)
    (text 160 128 "interest" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 190 "a percentage you can work out" 'centre 'small))
```

---

## The rate

The interest rate is the interest as a percentage of the amount, for a
stated time. Usually that time is one year.

So 3% a year means 3 dollars each year for every 100 dollars saved. On
1000 dollars, it is 30 dollars a year.

It does not mean 3 dollars in all. A percentage is always out of 100.

```figure
(still (text 160 50 "3% a year" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 96 "3 for every 100, each year" 'centre 'small)
    (text 160 124 "on 1000: 30 a year" 'centre 'body)))
(if (>= (said) 2) (text 160 180 "not 3 dollars in all" 'centre 'small 'bold))
```

---

## One year

For one year, the interest is the rate times the amount.

Say you save 500 dollars for a year at 3%. Three percent is 0.03,
and 0.03 times 500 is 15. You earn 15 dollars.

There is an easy way in your head. One percent of 500 is 5: move the
point two places. Three percent is three of those: 15.

```figure
(still (text 160 46 "interest = rate x amount" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 90 "3% of 500" 'centre 'body)
    (text 160 116 "0.03 x 500 = 15" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 164 "1% of 500 = 5" 'centre 'small)
    (text 160 188 "3% = 3 x 5 = 15" 'centre 'small)))
```

---

## Two slips

Two slips are common here. One is to give the rate as the answer. The
rate is 3 percent. The interest is 15 dollars.

The other is to get the decimal wrong. Three percent is 0.03, not 0.3.
And 0.3 times 500 is 150: ten times too much.

A rough check helps. A few percent of an amount should be small beside
it.

```figure
(still
  (text 160 46 "500 at 3%" 'centre 'body)
  (text 160 86 "the rate: 3%   the interest: 15" 'centre 'small))
(if (>= (said) 1) (text 160 126 "3% = 0.03, not 0.3" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 176 "a few %: small beside it" 'centre 'small))
```

---

## Year after year

With simple interest, the same interest is paid every year. It is
always worked out on the amount you first put in.

Watch 500 dollars at 3%. Each year it earns 15 dollars, the same each
time. After 5 years, that is 75 dollars of interest, and 575 dollars in
the account.

```figure
(still
  (number-line 40 280 120 500 600 5 25)
  (text 160 196 "15 more each year" 'centre 'small))
(define k (if (>= (said) 1) (clamp (floor (/ (seconds) 1.5)) 0 5) 0))
(define v (+ 500 (* 15 k)))
(define x (+ 40 (* 2.4 (- v 500))))
(circle x 120 5 'warm)
(text x 98 (fmt v 0) 'centre 'small 'bold)
(text 160 170 (string-append "after " (fmt k 0) " years: " (fmt (* 15 k) 0) " interest") 'centre 'small)
```

---

## Amount, rate, years

So for several years, multiply one year's interest by the number of
years.

Put together: interest equals amount times rate times years.

Notice what this gives you: the interest only. To find what is in the
account at the end, add the amount you put in.

```figure
(still (text 160 60 "interest =" 'centre 'body))
(if (>= (said) 1) (text 160 96 "amount x rate x years" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 156 "at the end: amount + interest" 'centre 'small))
```

---

## Three years, slowly

Here is one slowly. You save 2000 dollars at 4% a year, simple
interest, for 3 years. How much do you have at the end?

One year's interest: 1% of 2000 is 20, so 4% is 80 dollars.

Three years: 3 times 80 is 240 dollars of interest.

At the end, add it to what you put in: 2000 and 240 make 2240 dollars.
If the question asks only for the interest, the answer is 240.

```figure
(still (text 160 44 "2000 at 4% for 3 years" 'centre 'body))
(if (>= (said) 1) (text 160 84 "one year: 4% of 2000 = 80" 'centre 'small))
(if (>= (said) 2) (text 160 116 "3 years: 3 x 80 = 240" 'centre 'small))
(if (>= (said) 3)
  (begin
    (text 160 160 "at the end: 2240" 'centre 'body 'bold)
    (text 160 190 "the interest alone: 240" 'centre 'small)))
```

---

## Rates with a point

Rates are often not whole numbers. Take 1200 dollars at 2.5% a year.

One percent of 1200 is 12. Two percent is 24, and half a percent is 6.
Together, 2.5% is 30 dollars a year.

As a decimal, 2.5% is 0.025. And 0.025 times 1200 is also 30.

```figure
(still (text 160 50 "1200 at 2.5%" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 94 "1% = 12" 'centre 'small)
    (text 160 116 "2% = 24     0.5% = 6" 'centre 'small)
    (text 160 146 "2.5% = 30 a year" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 190 "0.025 x 1200 = 30" 'centre 'small))
```

---

## Real accounts

Many real accounts add the interest to the balance. Later interest is
then worked out on the bigger amount. This is called compound
interest.

Take 1000 dollars at 5%. After one year, both kinds give 1050. In the
second year, simple interest pays 50 again: 1100. Compound interest
pays 5% of 1050, which is 52 dollars 50: 1102 dollars 50.

The gap grows the longer the money stays in. An account's papers say
how its interest is worked out. This course works with simple interest.

```figure
(still
  (text 120 50 "simple" 'centre 'small 'bold)
  (text 240 50 "added in" 'centre 'small 'bold)
  (text 30 50 "year" 'left 'small))
(if (>= (said) 1)
  (begin
    (text 30 82 "1" 'left 'small)
    (text 120 82 "1050" 'centre 'small)
    (text 240 82 "1050" 'centre 'small)
    (text 30 110 "2" 'left 'small)
    (text 120 110 "1100" 'centre 'small)
    (text 240 110 "1102.50" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 170 "the gap grows over time" 'centre 'small))
```

---

## In short

Interest is money paid for the use of money. The rate is a percentage,
usually per year.

For one year, interest is rate times amount. With simple interest, it
is the same every year: amount times rate times years.

Next, the practice: rates, years, and what an advert's percent means.

```figure
(still (text 160 60 "amount x rate x years" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 104 "one year: rate x amount" 'centre 'small)
    (text 160 128 "the same each year" 'centre 'small)))
```
