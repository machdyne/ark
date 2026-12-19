# The cost of borrowing

```lesson
(objective "Work out the simple interest and total cost of a loan.")
(minutes 25)
(keywords "loan")
```

Borrowing costs money, and a little arithmetic shows how much more
than the price you pay in the end.

A **loan** is money you borrow and pay back later, usually with
interest. With simple interest, the interest on a loan is worked out
just as on savings: amount times rate times years. The total you pay
back is the loan plus the interest.

```example
(example
  (problem "You borrow 1000 dollars for 2 years at 8% a year simple interest. What do you pay back in all?")
  (step "One year's interest: 0.08 * 1000 = 80 dollars.")
  (step "Two years: 2 * 80 = 160 dollars.")
  (step "Total: 1000 + 160 = 1160 dollars.")
  (answer "1160 dollars"))
```

```check
(number
  (ask "You borrow 500 dollars for 1 year at 10% a year simple interest. How much do you pay back in all?")
  (answer 550) (unit "dollars") (from "500 + 0.1 * 500")
  (wrong-if 50 "50 dollars is the interest. You pay back the 500 you borrowed as well: 550.")
  (wrong-if 510 "10% is not 10 dollars. 10% of 500 is 50 dollars.")
  (hint "Interest: 10% of 500."))
```

---

## Paying in monthly amounts

Loans are often paid back in equal monthly payments. Divide the total
by the number of months.

```example
(example
  (problem "The 1160 dollar total above is paid over 2 years. What is each monthly payment?")
  (step "2 years is 24 months.")
  (step "1160 ÷ 24 = 48.33..., about 48.33 dollars a month.")
  (answer "About 48.33 dollars a month"))
```

```check
(number
  (ask "A loan costs 1800 dollars in all, paid over 1 year in equal monthly payments. How much is each payment?")
  (answer 150) (unit "dollars") (from "1800 / 12")
  (wrong-if 34.62 "That divides by 52, the weeks. Monthly payments: divide by 12 months.")
  (wrong-if 1800 "That is the whole total. Spread over 12 months, each payment is 1800 ÷ 12.")
  (hint "How many months are in 1 year?"))
```

---

## Comparing two offers

The total you pay back is the fairest way to compare two loans for
the same amount. A lower monthly payment over more years often costs
more in all.

```check
(choice
  (ask "You borrow 2000 dollars. Offer A: 6% a year simple interest for 2 years. Offer B: 5% a year simple interest for 3 years. Which costs less in interest?")
  (right "A: 240 dollars" (true "2000 * 0.06 * 2 < 2000 * 0.05 * 3"))
  (wrong "B: it has the lower rate" (false "2000 * 0.05 * 3 < 2000 * 0.06 * 2") "B's rate is lower, but it runs a year longer. A: 2000 * 0.06 * 2 = 240. B: 2000 * 0.05 * 3 = 300.")
  (wrong "They cost the same" "Work out each: A is 240 dollars and B is 300 dollars.")
  (hint "Work out amount times rate times years for each."))
```

---

## Real loans

Real loans and credit cards usually work out interest on what you
still owe, often every month, and may add fees. So the real cost can
differ from simple interest. The lender's papers give the yearly rate,
and for a loan usually the total you will pay back; read them before
you sign.

```check
(choice
  (ask "A store card offers to spread a 600 dollar sofa over 2 years at 20% a year simple interest. What would you pay in all?")
  (right "840 dollars" (true "600 + 600 * 0.2 * 2 = 840"))
  (wrong "720 dollars" "720 dollars is one year at 20%. Over 2 years the interest is 2 * 120 = 240, so 840 in all.")
  (wrong "620 dollars" "20% is not 20 dollars. 20% of 600 is 120 dollars each year.")
  (hint "One year's interest: 20% of 600 = 120."))
```

---

## Practice

```check
(number
  (ask "You borrow 3000 dollars for 3 years at 7% a year simple interest. How much interest is that?")
  (answer 630) (unit "dollars") (from "3000 * 0.07 * 3")
  (wrong-if 210 "210 dollars is one year. For 3 years, 3 * 210.")
  (wrong-if 3630 "3630 is the total paid back. The question asks for the interest only.")
  (hint "One year: 7% of 3000 = 210."))
```

```check
(number
  (ask "A 2400 dollar loan, with 360 dollars of interest, is paid back over 24 months. How much is each monthly payment?")
  (answer 115) (unit "dollars") (from "(2400 + 360) / 24")
  (wrong-if 100 "100 dollars a month pays back only the 2400. The interest is paid too: (2400 + 360) ÷ 24.")
  (hint "Total first: 2400 + 360 = 2760."))
```

```check
(choice
  (ask "Estimate: a 4950 dollar loan at 10% a year for 2 years. About how much interest?")
  (right "About 1000 dollars" (true "5000 * 0.1 * 2 = 1000"))
  (wrong "About 100 dollars" "10% of about 5000 is about 500 a year, so about 1000 for 2 years, not 100.")
  (wrong "About 5000 dollars" "That is the loan itself. The interest is 10% of it each year.")
  (hint "4950 is about 5000. 10% of 5000 is 500."))
```

With simple interest, a loan costs amount times rate times years in
interest; add the loan to get the total, and compare loans by that
total.

# Lecture

## Borrowing costs money

A loan is money you borrow now and pay back later. Usually you pay back
more than you borrowed.

The extra is interest. It is the price of using someone else's money
for a while.

A little arithmetic shows how much more you will pay in the end. That
is worth knowing before you borrow, not after.

```figure
(still
  (frame 40 60 90 50 'ink 1.5)
  (text 85 90 "lender" 'centre 'body)
  (frame 190 60 90 50 'ink 1.5)
  (text 235 90 "you" 'centre 'body)
  (arrow 132 74 188 74 'ink 1.5)
  (text 160 52 "loan" 'centre 'small))
(if (>= (said) 1)
  (begin
    (arrow 188 98 132 98 'warm 2)
    (text 160 128 "loan + interest" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 186 "know the total before" 'centre 'body))
```

---

## The same sum as savings

With simple interest, the interest on a loan is worked out just as on
savings: amount times rate times years.

The difference is the direction. On savings, the interest comes to
you. On a loan, it goes from you.

The total you pay back is the loan plus the interest.

```figure
(still (text 160 60 "interest = amount x rate x years" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 90 110 "savings: to you" 'centre 'small)
    (text 230 110 "loan: from you" 'centre 'small)))
(if (>= (said) 2) (text 160 170 "total = loan + interest" 'centre 'body 'bold))
```

---

## Two years, slowly

Here is one slowly. You borrow 1000 dollars for 2 years, at 8% a year
simple interest.

One year's interest is 8% of 1000. One percent is 10, so 8% is 80
dollars.

Two years is twice that: 160 dollars of interest.

The total you pay back is 1000 and 160: 1160 dollars.

```figure
(still (text 160 44 "1000 for 2 years at 8%" 'centre 'body))
(if (>= (said) 1) (text 160 84 "one year: 8% of 1000 = 80" 'centre 'small))
(if (>= (said) 2) (text 160 112 "two years: 2 x 80 = 160" 'centre 'small))
(if (>= (said) 3)
  (begin
    (rect 40 140 200 24 'grey) (frame 40 140 200 24 'ink 1)
    (rect 240 140 32 24 'warm) (frame 240 140 32 24 'ink 1)
    (text 140 182 "1000" 'centre 'small)
    (text 256 182 "160" 'centre 'small)
    (text 160 208 "total: 1160" 'centre 'body 'bold)))
```

---

## Two slips

The first slip is to stop at the interest. Borrow 500 dollars for a
year at 10%, and the interest is 50. But you pay back 550: the 500 as
well.

The second is to read a percent as dollars. Ten percent of 500 is not
10 dollars. It is 50.

```figure
(still
  (text 160 44 "500 for 1 year at 10%" 'centre 'body)
  (text 160 90 "interest: 50" 'centre 'small)
  (text 160 114 "pay back: 550" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 170 "10% of 500 is 50, not 10" 'centre 'small 'bold))
```

---

## Monthly payments

Loans are often paid back in equal monthly payments. To find each one,
divide the total by the number of months.

The 1160 dollars above is paid over 2 years. Two years is 24 months.

So 1160 divided by 24 is 48.333, and so on: about 48 dollars 33 a
month.

```figure
(still (text 160 50 "payment = total / months" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 96 "2 years = 24 months" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 136 "1160 / 24 = 48.33..." 'centre 'body)
    (for-range 0 24 (lambda (i) (rect (+ 40 (* 10 i)) 160 8 20 'warm)))
    (text 160 206 "about 48.33 a month" 'centre 'small 'bold)))
```

---

## Do not forget the interest

The monthly payments must cover the interest as well as the loan.

Say you borrow 1200 dollars over 12 months, with 120 dollars of
interest. The total is 1320. Divided by 12, each payment is 110
dollars.

Divide only the 1200 by 12, and you get 100. That pays back the loan
but not the interest.

```figure
(still (text 160 50 "1200 + 120 interest" 'centre 'body))
(if (>= (said) 1) (text 160 100 "1320 / 12 = 110 a month" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 160 "1200 / 12 = 100: no interest" 'centre 'small))
```

---

## Comparing two offers

The total you pay back is the fairest way to compare two loans for
the same amount.

You borrow 3000 dollars. Offer A is 8% for 2 years: 480 dollars of
interest, 3480 in all, or 145 a month.

Offer B is 6% for 4 years: 720 dollars of interest, 3720 in all. That is
only 77 dollars 50 a month.

B's rate and monthly payment are lower, but it costs 240 dollars more in
all. A lower payment over more years often does. Which suits you is
your choice: the total shows the cost.

```figure
(still
  (text 30 52 "A: 8% for 2 years" 'left 'small)
  (text 30 120 "B: 6% for 4 years" 'left 'small))
(if (>= (said) 1)
  (begin
    (rect 30 60 174 20 'grey) (frame 30 60 174 20 'ink 1)
    (text 212 76 "3480" 'left 'small)
    (text 30 98 "145 a month" 'left 'small)))
(if (>= (said) 2)
  (begin
    (rect 30 128 186 20 'warm) (frame 30 128 186 20 'ink 1)
    (text 224 144 "3720" 'left 'small)
    (text 30 166 "77.50 a month" 'left 'small)))
(if (>= (said) 3) (text 160 204 "B: 240 more in all" 'centre 'body 'bold))
```

---

## Estimate first

A rough guess catches big mistakes. Say you borrow 2980 dollars at 6%
for 3 years.

Round it to 3000. Six percent of 3000 is 180 a year, so about 540 over 3
years.

The exact answer is 536 dollars 40, close to the guess.

```figure
(still (text 160 50 "2980 at 6% for 3 years" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 96 "about 3000: 180 a year" 'centre 'small)
    (text 160 120 "about 540" 'centre 'body)))
(if (>= (said) 2) (text 160 170 "exact: 536.40" 'centre 'body 'bold))
```

---

## Real loans

Real loans and credit cards usually work out interest on what you still
owe, often every month. They may add fees as well.

So the real cost can differ from simple interest. The lender's papers
give the yearly rate, and for a loan usually the total you will pay
back. Read them before you sign.

```figure
(still
  (frame 90 40 140 110 'ink 1.5)
  (for-range 0 5 (lambda (i) (line 104 (+ 60 (* 14 i)) 216 (+ 60 (* 14 i)) 'grey 1)))
  (text 160 176 "on what you still owe, + fees" 'centre 'small))
(if (>= (said) 1) (text 160 204 "find the rate and the total" 'centre 'small 'bold))
```

---

## In short

The interest on a loan is amount times rate times years. Add the loan
to get the total you pay back.

Divide the total by the months for each payment. Compare loans by the
total.

Next, the practice: interest, payments and an estimate.

```figure
(still
  (text 160 60 "amount x rate x years" 'centre 'body 'bold)
  (text 160 96 "total = loan + interest" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 124 "payment = total / months" 'centre 'small)
    (text 160 148 "compare by the total" 'centre 'small 'bold)))
```
