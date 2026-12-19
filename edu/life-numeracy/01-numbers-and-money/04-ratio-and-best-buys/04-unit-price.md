# Unit price

```lesson
(objective "Work out a unit price.")
(minutes 20)
(keywords "unit price")
```

A pack of 6 and a pack of 10 are hard to compare by their prices
alone; the price of one item makes it easy.

The **unit price** is the price of one item, or of one measure of
what you buy. To find it, divide the price by the number of items.

A pack of 6 cans for 4.20 dollars: 4.20 ÷ 6 = 0.70 dollars, or 70
cents a can.

```check
(number
  (ask "A pack of 4 light bulbs costs 10 dollars. What is the unit price, in dollars per bulb?")
  (answer 2.5) (unit "dollars") (from "10 / 4")
  (wrong-if 0.4 "That is 4 ÷ 10. Divide the price by the number of bulbs: 10 ÷ 4.")
  (wrong-if 40 "Multiplying gives no price for one bulb. Divide: 10 ÷ 4 = 2.50.")
  (hint "Price ÷ number of bulbs."))
```

---

## Shelf labels

Many shops print the unit price on the shelf label, often in smaller
print beside the price. It may be per item (per roll, per sheet, per
wash) or per some measure of weight or size. Compare like with like:
both per item, or both per the same measure.

```check
(choice
  (ask "A shelf label shows" "\\$6.00" "and, smaller," "\\$0.25 per roll" ". What does the smaller number tell you?")
  (right "The price of one roll")
  (wrong "A discount of 25 cents" "It is not money off. It is the price divided by the number of rolls: what one roll costs.")
  (wrong "The tax on the pack" "Tax is not shown like that. 6.00 ÷ 0.25 = 24 rolls, so it is the price of one roll.")
  (hint "Per roll: for each roll."))
```

---

## Worked example

```example
(example
  (problem "A box of 12 eggs costs 3.60 dollars. What is the price of one egg?")
  (step "Divide the price by the number of eggs: 3.60 ÷ 12.")
  (step "3.60 ÷ 12 = 0.30.")
  (answer "0.30 dollars, or 30 cents an egg"))
```

```example
(example
  (problem "A pack of 24 bottles of water costs 6 dollars. What is the price of one bottle?")
  (step "Divide the price by the number of bottles: 6 ÷ 24.")
  (step (number (ask "Price of one bottle, in dollars?") (answer 0.25) (unit "dollars") (from "6 / 24")
    (wrong-if 4 "That is 24 ÷ 6, the number of bottles per dollar. Divide the price by the bottles: 6 ÷ 24.")))
  (answer "0.25 dollars, or 25 cents a bottle"))
```

---

## With a calculator

```try
(try (app "calc")
  (task "Press Open calc (or open calc from the dock's Desk group). A pack of 18 diapers costs 7.74 dollars. Type 7.74 / 18 and press Enter. Then come back to the lesson.")
  (check (number (ask "What is the price of one diaper, in dollars?") (answer 0.43) (from "7.74 / 18"))))
```

```check
(choice
  (ask "Check by estimating: 7.74 dollars for 18 is about 8 dollars for 20. About how much is one?")
  (right "About 40 cents" (true "8 / 20 = 0.4"))
  (wrong "About 2.50 dollars" "That is 20 ÷ 8. Divide the price by the number of items: 8 ÷ 20 = 0.40.")
  (wrong "About 4 dollars" "One diaper cannot cost half the pack's price when there are 18 in it. 8 ÷ 20 = 0.40.")
  (hint "8 dollars shared among 20."))
```

---

## Practice

```check
(number
  (ask "8 batteries cost 6 dollars. What is the price of one battery, in dollars?")
  (answer 0.75) (unit "dollars") (from "6 / 8")
  (wrong-if 1.33 "That is 8 ÷ 6. Divide the price by the number of batteries: 6 ÷ 8.")
  (hint "6 ÷ 8."))
```

```check
(number
  (ask "A pack of 3 shirts costs 27 dollars. What is the unit price?")
  (answer 9) (unit "dollars") (from "27 / 3")
  (wrong-if 81 "Multiplying gives no price for one shirt. Divide: 27 ÷ 3.")
  (hint "Price ÷ number of shirts."))
```

```check
(number
  (ask "A bag of 50 tea bags costs 4 dollars. What is the price of one tea bag, in cents?")
  (answer 8) (unit "cents") (from "400 / 50")
  (wrong-if 0.08 "0.08 is the price in dollars. In cents, multiply by 100: 8 cents.")
  (wrong-if 12.5 "That is 50 ÷ 4. Divide the price by the number of tea bags.")
  (hint "4 dollars is 400 cents. 400 ÷ 50."))
```

The unit price is the price divided by the number of items: the price
of one.

# Lecture

## Two packs

On a shelf, a pack of 6 cans costs 4 dollars 20. Next to it, a pack of
10 of the same cans costs 6 dollars 50.

By the prices alone, it is hard to tell which is better. The bigger
pack costs more, but it also holds more.

The price of one can makes it easy. In the first pack, one can costs 70
cents. In the second, 65 cents. That price of one is the unit price.

```figure
(still
  (frame 26 66 76 52 'ink 1.5)
  (for-range 0 3 (lambda (i) (ring (+ 40 (* 24 i)) 80 9 'ink 1) (ring (+ 40 (* 24 i)) 104 9 'ink 1)))
  (frame 156 66 124 52 'ink 1.5)
  (for-range 0 5 (lambda (i) (ring (+ 170 (* 24 i)) 80 9 'ink 1) (ring (+ 170 (* 24 i)) 104 9 'ink 1)))
  (text 64 144 "6 for 4.20" 'centre 'small)
  (text 218 144 "10 for 6.50" 'centre 'small))
(if (= (said) 1) (text 160 186 "which is cheaper per can?" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 64 170 "70 cents each" 'centre 'small 'bold)
    (text 218 170 "65 cents each" 'centre 'small 'bold)
    (text 160 206 "the unit price" 'centre 'body 'bold)))
```

---

## The price of one

The unit price is the price of one item, or of one measure of what you
buy.

To find it, divide the price by the number of items. The price is
shared out equally among them.

```figure
(still
  (text 160 70 "unit price" 'centre 'big 'bold)
  (text 160 104 "the price of one" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 150 "price / number of items" 'centre 'body 'bold)
    (text 160 180 "shared out equally" 'centre 'small)))
```

---

## Cans, slowly

Here is one slowly. A pack of 6 cans costs 4 dollars 20. What does one
can cost?

Divide the price by the number of cans: 4.20 divided by 6.

If dividing a decimal feels awkward, think in cents. 4 dollars 20 is
420 cents, and 420 divided by 6 is 70. So one can costs 70 cents,
or 0.70 dollars.

Check by multiplying back. Six cans at 70 cents each is 420 cents:
exactly the price of the pack.

```figure
(still
  (frame 40 40 76 52 'ink 1.5)
  (for-range 0 3 (lambda (i) (ring (+ 54 (* 24 i)) 54 9 'ink 1) (ring (+ 54 (* 24 i)) 78 9 'ink 1)))
  (text 140 72 "4.20 dollars" 'left 'body))
(if (>= (said) 1) (text 160 124 "4.20 / 6" 'centre 'body))
(if (>= (said) 2) (text 160 156 "420 cents / 6 = 70 cents" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 196 "check: 6 x 70 = 420" 'centre 'small))
```

---

## The right way round

The order of the division matters. The price comes first, then the
number of items.

Four light bulbs cost 10 dollars. So 10 divided by 4 is 2.50: two
dollars fifty a bulb.

Divide the other way, 4 by 10, and you get 0.4. That is how much of a
bulb one dollar buys. It is not the price of one bulb.

A quick sense check helps. One item must cost less than the whole
pack. If your answer is more than the pack's price, you have multiplied
by mistake.

```figure
(still (text 160 50 "price / number" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 90 "10 / 4 = 2.50 a bulb" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 130 "not 4 / 10 = 0.4" 'centre 'small))
(if (>= (said) 3)
  (begin
    (text 160 176 "one costs less than the pack" 'centre 'small)
    (text 160 200 "10 x 4 = 40? no" 'centre 'small)))
```

---

## Dollars and cents

Unit prices are often less than a dollar. So it helps to move between
dollars and cents.

A box of 12 eggs costs 3 dollars 60. That is 360 cents, and 360 divided
by 12 is 30. One egg costs 30 cents.

Written in dollars, 30 cents is 0.30. From dollars to cents, multiply
by 100. From cents to dollars, divide by 100.

```figure
(still
  (frame 70 34 180 50 'ink 1.5)
  (for-range 0 6 (lambda (i) (ring (+ 90 (* 28 i)) 48 8 'ink 1) (ring (+ 90 (* 28 i)) 70 8 'ink 1))))
(if (>= (said) 1)
  (begin
    (text 160 114 "3.60 dollars = 360 cents" 'centre 'small)
    (text 160 138 "360 / 12 = 30 cents" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 178 "30 cents = 0.30 dollars" 'centre 'small)
    (text 160 202 "x 100 to cents, / 100 to dollars" 'centre 'small)))
```

---

## Shelf labels

Many shops do this sum for you. Look at the shelf label. Beside the
price, often in smaller print, is the unit price.

A pack of toilet rolls costs 5 dollars, and the small print says 20
cents per roll. That is not money off. It is the price of one roll, and
it tells you the pack holds 25.

Some labels give a price per item: per roll, per sheet, per wash.
Others give it per measure of weight or size. To compare, use like with
like: both per item, or both per the same measure.

```figure
(still
  (frame 80 40 160 80 'ink 2)
  (text 160 82 "5.00" 'centre 'big 'bold)
  (text 228 108 "0.20 per roll" 'right 'small))
(if (>= (said) 1) (text 160 156 "5.00 / 0.20 = 25 rolls" 'centre 'small))
(if (>= (said) 2) (text 160 200 "compare like with like" 'centre 'body 'bold))
```

---

## A calculator and an estimate

For awkward numbers, use a calculator. Type the price, then divide,
then the number of items.

A pack of 12 sponges costs 5 dollars 88. And 5.88 divided by 12
is 0.49: 49 cents a sponge.

Then check with an estimate. 5 dollars 88 is about 6 dollars, and 6
dollars shared among 12 is 50 cents each. 49 cents is close, so the
answer makes sense.

Had you typed 12 divided by 5.88, the screen would show about 2.04. An
estimate catches that at once.

```figure
(still (frame 70 36 180 56 'ink 2))
(if (>= (said) 1)
  (begin
    (text 236 58 "5.88 / 12 =" 'right 'small)
    (text 236 84 "0.49" 'right 'big 'bold)))
(if (>= (said) 2) (text 160 140 "about 6 / 12 = 0.50" 'centre 'body))
(if (>= (said) 3) (text 160 186 "12 / 5.88 = 2.04: wrong way" 'centre 'small))
```

---

## In short

The unit price is the price of one: one item, or one measure.

Divide the price by the number of items, price first. Check by
multiplying back, or with an estimate.

Next, the practice: batteries, shirts and tea bags.

```figure
(still (text 160 70 "unit price = price / number" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 112 "price first" 'centre 'small)
    (text 160 136 "check: multiply back, or estimate" 'centre 'small)))
```
