# Percent off

```lesson
(objective "Work out a sale price from a percentage off.")
(minutes 20)
(keywords "discount")
```

"30% off" signs are everywhere; you can work out what you will pay
before you reach the till.

A **discount** is an amount taken off a price. "30% off" is a discount
of 30% of the price.

To find the sale price, work out the discount, then take it away from
the price.

```example
(example
  (problem "A coat is 80 dollars, with 25% off. What is the sale price?")
  (step "The discount: 25% of 80 is a quarter of 80, which is 20 dollars.")
  (step "The sale price: 80 - 20 = 60 dollars.")
  (answer "60 dollars"))
```

```check
(number
  (ask "Shoes cost 50 dollars, with 20% off. What is the sale price?")
  (answer 40) (unit "dollars") (from "50 - 0.2 * 50")
  (wrong-if 10 "10 dollars is the discount, 20% of 50. The sale price is what is left: 50 - 10 = 40.")
  (wrong-if 30 "20% off is not 20 dollars off. 20% of 50 is 10 dollars, so you pay 40.")
  (hint "First find 20% of 50.")
  (hint "Then take that away from 50."))
```

---

## A shortcut: what you pay

If 30% is taken off, you pay the rest: 100% - 30% = 70% of the price.
So the sale price is 70% of the price, in one step.

$$ 120 * 0.7 = 84 $$

```figure
(define off (slider 'off 0 90 30 "Percent off" 5))
(frac-bar-at 20 70 280 50 20 (/ (- 100 off) 5) 'cool)
(text 20 60 (string-append "you pay " (fmt (- 100 off) 0) "%") 'left 'small)
(text 300 140 (string-append (fmt off 0) "% off") 'right 'small)
(caption "The shaded part is what you pay.")
```

```check
(choice
  (ask "A sofa has 40% off. What part of the price do you pay?")
  (right "60%" (true "100 - 40 = 60"))
  (wrong "40%" "40% is the part taken off. You pay the rest: 100% - 40% = 60%.")
  (wrong "140%" "A discount takes off, so you pay less than 100%: 60%.")
  (hint "The whole price is 100%."))
```

---

## Watch the wording

"Up to 50% off" says that 50% is the most taken off; many things
may have less off.
"Save 20 dollars" is a discount in dollars, not in percent. Read the
sign before you work it out.

```check
(choice
  (ask "A 200 dollar phone: one shop offers 15% off, another 25 dollars off. Which is cheaper?")
  (right "15% off: 170 dollars" (true "200 - 0.15 * 200 = 170"))
  (wrong "25 dollars off: 175 dollars" "15% of 200 is 30 dollars, more than 25. So 15% off saves more: 170 dollars against 175.")
  (wrong "They are the same" "15% of 200 is 30 dollars, not 25. The prices are 170 and 175.")
  (hint "Find 15% of 200: 10% is 20, 5% is 10."))
```

---

## Practice

```check
(number
  (ask "A 64 dollar jacket with 50% off. What is the sale price?")
  (answer 32) (unit "dollars") (from "64 * 0.5")
  (wrong-if 14 "50% off is not 50 dollars off. 50% is half, so you pay half of 64.")
  (hint "50% is a half."))
```

```check
(number
  (ask "A 350 dollar washing machine with 10% off. What is the sale price?")
  (answer 315) (unit "dollars") (from "350 * 0.9")
  (wrong-if 35 "35 dollars is the discount. Take it away from 350.")
  (wrong-if 340 "10% off is 10% of the price, which is 35 dollars, not 10 dollars.")
  (hint "10% of 350 is 35."))
```

```check
(number
  (ask "A 45 dollar lamp with 20% off. What is the sale price? Use the shortcut: you pay 80%.")
  (answer 36) (unit "dollars") (from "45 * 0.8")
  (wrong-if 9 "9 dollars is the discount (20%). You pay 80% of 45, which is 36.")
  (wrong-if 25 "20% off is not 20 dollars off. 20% of 45 is 9, so you pay 36.")
  (hint "80% is 0.8. Work out 45 * 0.8, or take 9 from 45."))
```

Find the discount and take it from the price, or work out the percent
you pay (100% minus the percent off) of the price.

# Lecture

## Thirty percent off

Sale signs are everywhere: thirty percent off, half price, up to fifty
percent off. With a little arithmetic, you can know what you will pay
before you reach the till.

An amount taken off a price is called a discount. Thirty percent off
means a discount of thirty percent of the price.

So there are two steps. Work out the discount. Then take it away from
the price.

```figure
(still
  (frame 80 40 160 70 'ink 2)
  (text 160 70 "SALE" 'centre 'big 'bold)
  (text 160 96 "30% off" 'centre 'body))
(if (>= (said) 1) (text 160 146 "discount: 30% of the price" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 176 "1. find the discount" 'centre 'small)
    (text 160 196 "2. take it from the price" 'centre 'small)))
```

---

## A coat, step by step

A coat costs 80 dollars, with twenty-five percent off.

First the discount. Twenty-five percent is a quarter, and a quarter of
80 is 20. So the discount is 20 dollars.

Then the sale price. 80 take away 20 is 60. The coat costs 60 dollars.

```figure
(still
  (text 160 44 "coat: 80 dollars, 25% off" 'centre 'body)
  (frac-bar-at 40 64 240 40 4 0 'warm))
(if (>= (said) 1)
  (begin
    (rect 220 64 60 40 'bad)
    (frame 220 64 60 40 'ink 1.5)
    (text 250 128 "20 off" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 130 128 "you pay 60" 'centre 'small 'bold)
    (text 160 180 "80 - 20 = 60" 'centre 'body 'bold)))
```

---

## Two slips

Shoes cost 50 dollars, with twenty percent off. Twenty percent of 50
is 10, so the discount is 10 dollars.

The first slip is to stop there, and say the shoes cost 10. But 10 is
what comes off. You pay what is left: 50 take away 10, which is 40.

The second slip is to take 20 dollars off, and say 30. But twenty
percent off is not 20 dollars off. The percent is a part of the price,
and here that part is 10 dollars.

```figure
(still (text 160 44 "shoes: 50 dollars, 20% off" 'centre 'body))
(if (>= (said) 0) (text 160 84 "20% of 50 = 10" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 124 "you pay 50 - 10 = 40" 'centre 'body 'bold)
    (text 160 146 "not 10: that is the discount" 'centre 'small)))
(if (>= (said) 2) (text 160 190 "not 30: 20% is not 20 dollars" 'centre 'small))
```

---

## A shortcut: what you pay

There is a quicker way. The whole price is a hundred percent. If
thirty percent is taken off, you pay the rest.

A hundred percent take away thirty percent leaves seventy percent. So
the sale price is seventy percent of the price.

That turns two steps into one. You find the part you pay, straight
away.

```figure
(still
  (frac-bar-at 20 70 280 50 20 0 'cool)
  (text 160 50 "the whole price: 100%" 'centre 'small))
(if (>= (said) 1)
  (begin
    (frac-bar-at 20 70 280 50 20 14 'cool)
    (text 26 146 "you pay 70%" 'left 'small 'bold)
    (text 294 146 "30% off" 'right 'small)))
(if (>= (said) 2) (text 160 196 "100% - 30% = 70%" 'centre 'body 'bold))
```

---

## Using the shortcut

Take a price of 120 dollars with thirty percent off. You pay seventy
percent, which is 0.7 as a decimal. 0.7 times 120 is 84 dollars.

Check it the long way. Thirty percent of 120 is 36, and 120 take away
36 is 84. The same answer.

Another: a lamp at 45 dollars with twenty percent off. You pay eighty
percent: 0.8 times 45 is 36 dollars.

```figure
(still (text 160 44 "120 dollars, 30% off" 'centre 'body))
(if (>= (said) 0) (text 160 84 "pay 70%: 0.7 x 120 = 84" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 116 "check: 120 - 36 = 84" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 164 "lamp: 45 dollars, 20% off" 'centre 'body)
    (text 160 190 "pay 80%: 0.8 x 45 = 36" 'centre 'body 'bold)))
```

---

## Ten percent off

Ten percent off is easy in your head. A washing machine costs 350
dollars, with ten percent off.

Ten percent of 350 is 35. Take 35 from 350, and the price is 315
dollars.

Watch out for 340. That takes off 10 dollars, not ten percent. And 35
on its own is only the discount.

```figure
(still (text 160 44 "350 dollars, 10% off" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 90 "10% of 350 = 35" 'centre 'body)
    (text 160 118 "350 - 35 = 315" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 170 "not 340, not 35" 'centre 'small))
```

---

## Half price

Fifty percent off means half price. A jacket at 64 dollars, with
fifty percent off, costs half of 64: 32 dollars.

It does not mean 50 dollars off. That would leave 14 dollars, which is
far too cheap. Fifty percent is always half, whatever the price.

```figure
(still
  (text 160 44 "64 dollars, 50% off" 'centre 'body)
  (frac-bar-at 40 64 240 40 2 1 'cool))
(if (>= (said) 0) (text 100 128 "you pay 32" 'centre 'small 'bold))
(if (>= (said) 1) (text 160 176 "50% off is half, not 50 dollars" 'centre 'small))
```

---

## Read the sign

Read the wording on a sign before you work it out.

Up to fifty percent off means fifty percent is the most taken off.
Some things may have that much off. Many may have less.

Save 20 dollars is a discount in dollars, not in percent. Take the 20
straight off the price.

```figure
(still
  (frame 40 50 240 44 'ink 1.5)
  (text 160 78 "UP TO 50% OFF" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 118 "50% is the most, not for all" 'centre 'small))
(if (>= (said) 2)
  (begin
    (frame 40 140 240 44 'ink 1.5)
    (text 160 168 "SAVE 20 DOLLARS" 'centre 'body 'bold)
    (text 160 206 "dollars off, not percent" 'centre 'small)))
```

---

## Comparing two offers

A phone costs 200 dollars. One shop offers fifteen percent off.
Another offers 25 dollars off. Which price is lower?

Work out the first in dollars. Ten percent of 200 is 20, and five
percent is 10. So fifteen percent is 30 dollars off, and the price
is 170.

The second price is 200 take away 25, which is 175. So fifteen percent
off gives the lower price, by 5 dollars. To compare, turn both into
dollars first.

```figure
(still (text 160 44 "phone: 200 dollars" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 40 90 "15% off" 'left 'body)
    (text 280 90 "30 off: 170" 'right 'body)))
(if (>= (said) 2)
  (begin
    (text 40 124 "25 dollars off" 'left 'body)
    (text 280 124 "175" 'right 'body)
    (frame 168 72 118 26 'good 2)
    (text 160 176 "turn both into dollars" 'centre 'small 'bold)))
```

---

## In short

A discount is an amount taken off a price. Find the discount and take
it away, or work out the percent you pay: a hundred percent minus the
percent off.

A percent off is a part of the price, not simply that many
dollars. And read the sign before you start. Next, the practice.

```figure
(still
  (text 160 60 "price - discount" 'centre 'body 'bold)
  (text 160 86 "or" 'centre 'small)
  (text 160 112 "(100% - % off) of the price" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 170 "30% off: 30% of the price" 'centre 'small))
```
