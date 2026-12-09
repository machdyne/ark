# Problems with one-step equations

```lesson
(objective "Solve real-world problems with one-step equations, such as finding a price from a total or a time from a distance at a constant speed.")
(standards "6.EE.B.7")
(minutes 25)
```

You can solve real problems about prices, distances and times with
one-step equations.

First, a price from a total. 5 notebooks cost 13.75 dollars in all. Let n
be the price of one notebook, in dollars.

$$ 5n = 13.75 $$

$$ n = 13.75 ÷ 5 = 2.75 $$

One notebook costs 2.75 dollars. Check: $5 * 2.75 = 13.75$.

```check
(text
  (ask "4 movie tickets cost 38 dollars. Solve 4t = 38. What is the price of one ticket, in dollars?")
  (accept "9.5") (accept "9.50") (accept "$9.50") (accept "$9.5")
  (true "38 ÷ 4 = 9.5")
  (wrong-if "34" "34 is 38 - 4. 4t is 4 times t: divide by 4.")
  (wrong-if "152" "152 is 38 · 4, the cost of 16 tickets. Divide 38 by 4.")
  (hint "38 ÷ 4."))
```

---

## A time from a distance

A car goes at a constant speed of 55 miles per hour. How long does it
take to go 220 miles? Let t be the time in hours.

$$ 55t = 220 $$

$$ t = 220 ÷ 55 = 4 $$

It takes 4 hours. Check: $55 * 4 = 220$.

```figure
(define t (slider 't 0.5 4 4 "Hours t" 0.5))
(number-line 30 290 120 0 220 55 55)
(arrow 30 100 (+ 30 (* 260 (/ (* 55 t) 220))) 100 'ink 2)
(label 160 70 (string-append "55 · " (fmt t 1) " = " (fmt (* 55 t) 1) " miles") 'body 'bold)
(caption "55 miles each hour, at a constant speed")
```

```check
(text
  (ask "A train goes at a constant speed of 80 kilometers per hour. Solve 80t = 200: how many hours does it take to go 200 kilometers?")
  (accept "2.5") (accept "2.50") (accept "2 1/2") (accept "5/2")
  (true "200 ÷ 80 = 2.5")
  (wrong-if "120" "120 is 200 - 80. 80t is 80 times t: divide by 80.")
  (wrong-if "0.4" "0.4 is 80 ÷ 200. Divide the distance by the speed: 200 ÷ 80.")
  (hint "200 ÷ 80 = 20 ÷ 8."))
```

---

## A part from a total

A shirt and a 4.50-dollar hat cost 23 dollars together. Let s be the
price of the shirt.

$$ s + 4.5 = 23 $$

$$ s = 23 - 4.5 = 18.5 $$

The shirt costs 18.50 dollars.

```check
(text
  (ask "A book and a 2.75-dollar bookmark cost 15 dollars together. What does the book cost, in dollars?")
  (accept "12.25") (accept "$12.25") (accept "12.250")
  (true "15 - 2.75 = 12.25")
  (wrong-if "17.75" "17.75 is 15 + 2.75. The book costs less than the total: subtract.")
  (wrong-if "13.75" "13.75 takes 2 from 15 and keeps the .75. Write 15 as 15.00 and regroup: 15.00 - 2.75 = 12.25.")
  (hint "b + 2.75 = 15."))
```

---

## Worked example

```example
(example
  (problem "A recipe uses 3/4 cup of oats for each batch. How many batches use 6 cups?")
  (step "Let b be the number of batches: $(3/4)b = 6$.")
  (step "Divide both sides by $3/4$: $b = 6 ÷ (3/4) = 6 * (4/3) = 8$.")
  (step "Check: $(3/4) * 8 = 6$. True.")
  (answer "8 batches"))
```

Now you finish one. A cyclist rides at a constant speed of 12 miles
per hour. Let t be the time in hours for 30 miles: $12t = 30$.

```check
(text
  (ask "How many hours does the ride take?")
  (accept "2.5") (accept "2.50") (accept "2 1/2") (accept "5/2")
  (true "30 ÷ 12 = 2.5")
  (wrong-if "18" "18 is 30 - 12. Divide the distance by the speed.")
  (wrong-if "360" "360 is 12 · 30. Divide both sides by 12.")
  (hint "30 ÷ 12."))
```

---

## Practice

```check
(number
  (ask "A pool holds 900 gallons. It fills at 60 gallons per minute. Solve 60m = 900: how many minutes does it take?")
  (answer 15) (from "900 ÷ 60") (unit "minutes")
  (wrong-if 840 "840 is 900 - 60. 60m is 60 times m: divide.")
  (hint "900 ÷ 60."))
```

```check
(number
  (ask "Jo's height plus 14 inches is her dad's height, 72 inches. Solve h + 14 = 72: how tall is Jo, in inches?")
  (answer 58) (from "72 - 14") (unit "inches")
  (wrong-if 86 "86 is 72 + 14. Jo is shorter than her dad: subtract.")
  (hint "72 - 14."))
```

---

```check
(choice
  (ask "A bag of 6 oranges costs 4.20 dollars. Which equation gives the price p of one orange?")
  (right "6p = 4.20")
  (wrong "p + 6 = 4.20" "6 is a count, not a price. 6 oranges at p dollars each cost 6p.")
  (wrong "4.20p = 6" "That says 4.20 oranges cost 6 dollars. 6 oranges cost 4.20.")
  (hint "Number of oranges times price of one = total."))
```

```check
(text
  (ask "Solve 6p = 4.20. What is the price of one orange, in dollars?")
  (accept "0.7") (accept ".7") (accept "0.70") (accept ".70") (accept "$0.70") (accept "$.70")
  (true "4.20 ÷ 6 = 0.7")
  (wrong-if "25.2" "25.2 is 6 · 4.20. Divide the total by 6.")
  (wrong-if "1.43" "That is 6 ÷ 4.20. Divide the cost by the count: 4.20 ÷ 6.")
  (hint "420 cents ÷ 6 = 70 cents."))
```

So: write an equation for the unknown, solve it in one step, check it, and answer with the unit.
