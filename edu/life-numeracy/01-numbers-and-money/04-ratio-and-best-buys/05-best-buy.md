# The better buy

```lesson
(objective "Compare offers by unit price to find the better buy.")
(minutes 20)
```

The bigger pack is often, but not always, the cheaper way to buy:
comparing unit prices tells you which is.

To compare two packs, work out the unit price of each, then compare.
The lower unit price is the better value for money.

```example
(example
  (problem "Pack A: 6 rolls for 3.00 dollars. Pack B: 9 rolls for 4.05 dollars. Which is better value?")
  (step "A: 3.00 ÷ 6 = 0.50 dollars a roll.")
  (step "B: 4.05 ÷ 9 = 0.45 dollars a roll.")
  (step "0.45 is less than 0.50.")
  (answer "Pack B, at 45 cents a roll"))
```

```check
(choice
  (ask "4 soaps for 3.60 dollars, or 6 soaps for 6.00 dollars. Which is better value?")
  (right "4 for 3.60: 90 cents each" (true "3.6 / 4 < 6 / 6"))
  (wrong "6 for 6.00: 1 dollar each" (false "6 / 6 < 3.6 / 4") "The bigger pack costs 1 dollar a soap; the smaller costs 3.60 ÷ 4 = 90 cents. Here the smaller pack is better value.")
  (wrong "They are the same" "3.60 ÷ 4 = 0.90 and 6.00 ÷ 6 = 1.00. They differ by 10 cents a soap.")
  (hint "Divide each price by its number of soaps."))
```

---

## Multi-buy offers

With "3 for 2" you take 3 and pay for 2. So each item costs $2/3$ of
its price. "Buy one, get one free" is 2 for the price of 1, so each
costs half.

For any offer, work out what you pay, and divide by how many you get.

```check
(number
  (ask "Juice is 1.50 dollars a bottle, with an offer of 3 for 2. What do you pay for each bottle if you take 3?")
  (answer 1) (unit "dollars") (from "1.5 * 2 / 3")
  (wrong-if 0.5 "You pay for 2 bottles, which is 3.00 dollars, and get 3. 3.00 ÷ 3 = 1.00 a bottle.")
  (wrong-if 1.5 "That is the price without the offer. You pay 3.00 for 3 bottles: 1.00 each.")
  (hint "You pay for 2 bottles: 2 * 1.50.")
  (hint "Then share that among 3 bottles."))
```

---

## Better value is not always better

A lower unit price helps only if you will use it all. A big pack that
goes off, or money you need for something else this week, can make the
smaller pack the right choice. The maths says which is cheaper per
item; you decide what suits you.

```check
(choice
  (ask "A 12-pack of yogurts has a lower unit price than a 4-pack, but they last 5 days and you eat 1 a day. Which is true?")
  (right "The 12-pack may cost more per yogurt eaten, if 7 are thrown away")
  (wrong "The 12-pack is always the better buy" "A lower unit price saves money only on what you use. Yogurts thrown away are paid for and not eaten.")
  (wrong "Unit prices never help" "They help compare price per item. Here you also need to think about how many you will use.")
  (hint "How many of the 12 would you eat in 5 days?"))
```

---

## Practice

```check
(choice
  (ask "10 pens for 4.00 dollars, or 25 pens for 9.00 dollars. Which is better value?")
  (right "25 for 9.00: 36 cents each" (true "9 / 25 < 4 / 10"))
  (wrong "10 for 4.00: 40 cents each" (false "4 / 10 < 9 / 25") "4.00 ÷ 10 = 40 cents, but 9.00 ÷ 25 = 36 cents. The bigger pack is cheaper per pen.")
  (wrong "They are the same" "40 cents and 36 cents are not the same: compare the unit prices.")
  (hint "Divide each price by the number of pens."))
```

```check
(number
  (ask "Bread is 2.40 dollars a loaf, buy one get one free. What does each loaf cost if you take 2?")
  (answer 1.2) (unit "dollars") (from "2.4 / 2")
  (wrong-if 2.4 "You pay 2.40 for 2 loaves, so each costs half: 1.20.")
  (wrong-if 4.8 "The second loaf is free: you pay 2.40 in all, not 4.80.")
  (hint "You pay for 1 loaf and get 2."))
```

```check
(choice
  (ask "Pack A: 8 cans for 6.00 dollars. Pack B: 12 cans for 9.00 dollars. Which is better value?")
  (right "They are the same: 75 cents a can" (true "6 / 8 = 9 / 12"))
  (wrong "Pack B, because it is bigger" "Bigger is not always cheaper. 9.00 ÷ 12 = 0.75 and 6.00 ÷ 8 = 0.75: the same.")
  (wrong "Pack A, because it costs less" "Pack A costs less in all, but has fewer cans. Per can, both are 75 cents.")
  (hint "Work out both unit prices."))
```

Compare unit prices to find the better value, and then think about
whether you will use it all.

# Lecture

## Bigger is not always cheaper

Many people assume that the bigger pack is the cheaper way to buy.
Often it is. But not always.

The way to know is to compare the price of one item in each pack: the
unit prices.

The pack with the lower unit price is the better value for money.

```figure
(still
  (frame 40 50 90 60 'ink 1.5)
  (text 85 86 "small" 'centre 'small)
  (frame 170 40 120 80 'ink 1.5)
  (text 230 86 "big" 'centre 'small))
(if (= (said) 0) (text 160 156 "big = cheaper?" 'centre 'body))
(if (>= (said) 1) (text 160 156 "compare unit prices" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 196 "lower = better value" 'centre 'body 'bold))
```

---

## Two packs of rolls, slowly

Pack A has 6 rolls for 3 dollars. Pack B has 9 rolls for 4 dollars and
5 cents.

For A, 3 dollars divided by 6 is 50 cents a roll.

For B, 4.05 divided by 9 is 45 cents a roll. Check it: 9 times 45
cents is 405 cents.

Forty-five cents is less than 50. So pack B is the better value.

```figure
(still
  (text 30 58 "A: 6 rolls for 3.00" 'left 'small)
  (text 30 126 "B: 9 rolls for 4.05" 'left 'small))
(if (>= (said) 1)
  (begin
    (rect 30 66 150 20 'grey) (frame 30 66 150 20 'ink 1)
    (text 188 82 "0.50 a roll" 'left 'small)))
(if (>= (said) 2)
  (begin
    (rect 30 134 135 20 'warm) (frame 30 134 135 20 'ink 1)
    (text 173 150 "0.45 a roll" 'left 'small)))
(if (>= (said) 3) (text 160 200 "B: lower, better value" 'centre 'body 'bold))
```

---

## When the smaller pack wins

Now soap. You can buy 5 bars for 4 dollars, or 8 bars for 7 dollars
20.

The small pack: 4 dollars divided by 5 is 80 cents a bar. The big pack:
7.20 divided by 8 is 90 cents a bar.

Here the smaller pack is the better value, by 10 cents a bar. Shops do
not always price the big pack lower.

```figure
(still
  (text 30 58 "5 bars for 4.00" 'left 'small)
  (text 30 126 "8 bars for 7.20" 'left 'small))
(if (>= (said) 1)
  (begin
    (rect 30 66 160 20 'warm) (frame 30 66 160 20 'ink 1)
    (text 198 82 "0.80 a bar" 'left 'small)
    (rect 30 134 180 20 'grey) (frame 30 134 180 20 'ink 1)
    (text 218 150 "0.90 a bar" 'left 'small)))
(if (>= (said) 2) (text 160 200 "the small pack wins" 'centre 'body 'bold))
```

---

## A tie, and a trap

Sometimes two packs come out the same. Six tins for 4 dollars 80 is 80
cents a tin. Fifteen tins for 12 dollars is also 80 cents a tin.

And do not compare the totals. The 6-tin pack costs less in all, but
you get fewer tins. Only the price of one tells you the value.

```figure
(still
  (text 160 50 "6 for 4.80" 'centre 'small)
  (text 160 74 "4.80 / 6 = 0.80" 'centre 'body)
  (text 160 112 "15 for 12.00" 'centre 'small)
  (text 160 136 "12.00 / 15 = 0.80" 'centre 'body)
  (text 160 166 "the same value" 'centre 'small 'bold))
(if (>= (said) 1) (text 160 202 "compare one, not totals" 'centre 'body 'bold))
```

---

## Three for two

Shops also make offers. With 3 for 2, you take 3 items and pay for
only 2.

Say cheese is 2 dollars 40 a pack. Take 3, and you pay for 2: that is
4 dollars 80.

Share that among the 3 packs. 4.80 divided by 3 is 1 dollar 60 each:
two thirds of the usual price.

```figure
(still
  (for-range 0 3 (lambda (i) (frame (+ 50 (* 80 i)) 50 60 40 'ink 1.5)))
  (text 80 76 "2.40" 'centre 'small)
  (text 160 76 "2.40" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 240 76 "free" 'centre 'small 'bold)
    (text 160 132 "pay 2 x 2.40 = 4.80" 'centre 'body)))
(if (>= (said) 2) (text 160 176 "4.80 / 3 = 1.60 each" 'centre 'body 'bold))
```

---

## Buy one, get one free

Buy one, get one free is 2 for the price of 1. Each item costs half.

A bag of coffee costs 5 dollars, buy one get one free. You pay 5
dollars for 2 bags, so each costs 2 dollars 50.

The rule for any offer is the same. Work out what you pay, and divide
by how many you get.

Two loaves for 5 dollars, when one alone costs 2 dollars 80? In the
offer, each is 2 dollars 50: 30 cents less than one alone.

```figure
(still (text 160 46 "2 for the price of 1" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 82 "5.00 / 2 = 2.50 a bag" 'centre 'small))
(if (>= (said) 2) (text 160 128 "each = what you pay / how many" 'centre 'body))
(if (>= (said) 3)
  (begin
    (text 160 170 "2 for 5.00: 2.50 each" 'centre 'small)
    (text 160 194 "alone: 2.80" 'centre 'small)))
```

---

## Better value is not always better

A lower unit price saves money only on what you use.

Say yogurts last 5 days, and you eat 1 a day. A 4-pack costs 2
dollars: 50 cents each. A 12-pack costs 4 dollars 80: just 40 cents
each.

But in 5 days you eat only 5 of the 12. Throw 7 away, and you have paid
4 dollars 80 for 5 yogurts. That is 96 cents for each one eaten.

Money matters too. A big pack takes money you may need for something
else this week. The maths says which is cheaper per item. You decide
what suits you.

```figure
(still (for-range 0 12 (lambda (i) (frame (+ 28 (* 22 i)) 100 18 28 'ink 1))))
(if (>= (said) 1)
  (begin
    (text 160 56 "4-pack: 0.50 each" 'centre 'small)
    (text 160 80 "12-pack: 0.40 each" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (for-range 0 5 (lambda (i) (rect (+ 30 (* 22 i)) 102 14 24 'warm)))
    (text 160 156 "eat 5, throw 7 away" 'centre 'small)
    (text 160 180 "4.80 / 5 = 0.96 each eaten" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 208 "you decide what suits you" 'centre 'small))
```

---

## In short

To compare offers, find the unit price of each: what you pay, divided
by how many you get.

The lower unit price is the better value. Then ask whether you will use
it all.

Next, the practice: pens, bread and cans.

```figure
(still (text 160 70 "what you pay / how many" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 112 "lower unit price: better value" 'centre 'small)
    (text 160 136 "will you use it all?" 'centre 'small 'bold)))
```
