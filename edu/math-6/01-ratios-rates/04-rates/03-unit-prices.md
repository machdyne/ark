# Unit prices

```lesson
(objective "Find unit prices and use them to decide which of two packages is the better buy.")
(standards "6.RP.A.3b")
(minutes 25)
(keywords "unit price (of an item)")
```

You can compare two packages by the price of 1 unit in each.

The **unit price** is the price of 1 unit: 1 item, 1 ounce, 1 pound. It
is a unit rate in dollars (or cents) per unit.

A box of 12 ounces of cereal costs 3.00 dollars. Its unit price is

$$ 3.00 ÷ 12 = 0.25 $$

0.25 dollar per ounce, or 25 cents per ounce.

```check
(text
  (ask "A bag of 5 pounds of rice costs 6.50 dollars. What is the unit price, in dollars per pound?")
  (accept "1.30") (accept "1.3") (accept "$1.30") (accept "$1.3")
  (true "6.50 ÷ 5 = 1.3")
  (wrong-if "32.50" "32.50 is 6.50 × 5. The price of 1 pound is a share of the total: divide.")
  (wrong-if "0.77" "That is about pounds per dollar, 5 ÷ 6.50. Divide the dollars by the pounds.")
  (hint "Divide the price by the number of pounds."))
```

---

## The better buy

To compare two sizes, find each unit price. The lower unit price is
the better buy: you pay less for each unit.

- Small: 12 ounces for 3.00 dollars: 0.25 dollar per ounce.
- Large: 20 ounces for 4.40 dollars: 4.40 ÷ 20 = 0.22 dollar per ounce.

The large box is the better buy, even though it costs more in all.

```check
(choice
  (ask "Why is the large box the better buy, though its price is higher?")
  (right "Each ounce costs less: 0.22 dollar instead of 0.25 dollar." (true "4.40 ÷ 20 < 3.00 ÷ 12"))
  (wrong "Because bigger packages are always the better buy." "Not always. Sometimes a big package has a higher unit price. Compare the unit prices each time.")
  (wrong "It is not: the small box costs less." "The small box costs less in all, but you get fewer ounces. For each ounce, the large box costs less.")
  (hint "Compare the price of 1 ounce in each."))
```

---

## Bigger is not always better

Juice: 4 bottles for 6.00 dollars, or 6 bottles for 9.60 dollars.

- 4 bottles: 6.00 ÷ 4 = 1.50 dollars per bottle.
- 6 bottles: 9.60 ÷ 6 = 1.60 dollars per bottle.

Here the smaller pack is the better buy.

```check
(choice
  (ask "Which is the better buy: 3 pens for 2.40 dollars, or 5 pens for 4.50 dollars?")
  (right "3 pens for 2.40 dollars" (true "2.40 ÷ 3 = 0.80") (true "4.50 ÷ 5 = 0.90"))
  (wrong "5 pens for 4.50 dollars" "1 pen costs 4.50 ÷ 5 = 0.90 dollar here, but 2.40 ÷ 3 = 0.80 dollar in the pack of 3.")
  (wrong "They are the same" "The unit prices are 0.80 and 0.90 dollar per pen, so they differ.")
  (hint "Find the price of 1 pen in each pack."))
```

---

## Worked example

```example
(example
  (problem "Which is the better buy: 16 ounces of yogurt for 2.40 dollars, or 6 ounces for 1.08 dollars?")
  (step "16 ounces: 2.40 ÷ 16 = 0.15 dollar per ounce.")
  (step "6 ounces: 1.08 ÷ 6 = 0.18 dollar per ounce.")
  (step "0.15 is less than 0.18.")
  (answer "16 ounces for 2.40 dollars is the better buy."))
```

Now one to finish: 8 batteries for 6.00 dollars, or 20 batteries for 14.00 dollars.

```check
(text
  (ask "What is the unit price of the pack of 20, in dollars per battery?")
  (accept "0.70") (accept "0.7") (accept ".70") (accept ".7") (accept "$0.70") (accept "$0.7")
  (true "14.00 ÷ 20 = 0.7")
  (wrong-if "7" "14 ÷ 20 is less than 1. 140 tenths ÷ 20 = 7 tenths: 0.70.")
  (wrong-if "1.43" "That is batteries per dollar, about 20 ÷ 14. Divide the dollars by the batteries.")
  (hint "14.00 ÷ 20 = ?"))
```

```check
(choice
  (ask "The pack of 8 costs 0.75 dollar per battery. Which pack is the better buy?")
  (right "the pack of 20" (true "0.70 < 0.75"))
  (wrong "the pack of 8" "The pack of 8 costs 0.75 dollar per battery, and the pack of 20 only 0.70.")
  (hint "Which unit price is lower?"))
```

---

## Practice

```check
(text
  (ask "A 3-pound bag of apples costs 4.20 dollars. What is the unit price, in dollars per pound?")
  (accept "1.40") (accept "1.4") (accept "$1.40") (accept "$1.4")
  (true "4.20 ÷ 3 = 1.4")
  (wrong-if "12.60" "12.60 is 4.20 × 3. Divide to find the price of 1 pound.")
  (hint "4.20 ÷ 3 = ?"))
```

```check
(text
  (ask "Apples cost 1.40 dollars per pound. What do 5 pounds cost, in dollars?")
  (accept "7.00") (accept "7") (accept "$7.00") (accept "$7")
  (true "5 * 1.40 = 7")
  (wrong-if "6.40" "6.40 adds 5 to 1.40. Multiply the unit price by the number of pounds.")
  (hint "5 × 1.40 = ?"))
```

So: the unit price is the price of 1 unit; find it by dividing the price by the number of units, and the lower unit price is the better buy.

# Lecture

## Two boxes

At the store, cereal comes in two sizes. A small box has 12 ounces
for 3 dollars. A large box has 20 ounces for 4 dollars 40 cents.

The large box costs more. But you get more cereal, too. So which one
is the better buy?

You can't tell from the prices alone. You need to compare the price
of the same amount in each.

```figure
(still
  (frame 60 70 50 70 'ink 2)
  (frame 190 40 70 100 'ink 2)
  (text 85 160 "12 oz" 'centre 'small)
  (text 85 180 "3.00 dollars" 'centre 'small 'bold)
  (text 225 160 "20 oz" 'centre 'small)
  (text 225 180 "4.40 dollars" 'centre 'small 'bold))
(if (>= (said) 1) (text 160 30 "the better buy?" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 210 "compare the same amount" 'centre 'small))
```

---

## The price of 1

In the last lesson, you found unit rates: an amount for exactly 1 of
something.

A unit rate in dollars or cents per unit has its own name: the unit
price. It is the price of 1 unit, such as 1 ounce, 1 pound or 1 item.

For the small box, divide the price by the ounces. 3 dollars divided
by 12 is 0.25 dollar per ounce. That is 25 cents per ounce.

```figure
(text 160 30 (if (>= (said) 1) "unit price: the price of 1 unit" "unit rate: an amount for 1") 'centre 'small 'bold)
(if (>= (said) 2)
  (begin
    (m6p1-table 40 80 90 70 '(("dollars" "3.00" "0.25") ("ounces" "12" "1")))
    (m6p1-hop 40 80 90 70 0 1 -1 "÷ 12")
    (m6p1-hop 40 132 90 70 0 1 1 "÷ 12")
    (text 160 200 "0.25 dollar = 25 cents" 'centre 'body 'bold)))
```

---

## Which way to divide

Divide the price by the number of units. The unit comes after the word
per, so you divide by it.

12 divided by 3 is 4. That is 4 ounces per dollar. It is a true unit
rate, but it is not a price.

And 3 times 12 is 36, which is no help at all. One ounce must cost
less than the whole box, not more.

```figure
(still (text 160 34 "price ÷ units" 'centre 'big 'bold))
(text 160 66 "3.00 ÷ 12 = 0.25 dollar per ounce" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 110 "12 ÷ 3 = 4 ounces per dollar" 'centre 'small)
    (text 160 130 "not a price" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 174 "3 x 12 = 36?" 'centre 'small)
    (text 160 194 "1 ounce costs less than the box" 'centre 'small 'bold)))
```

---

## Cents make it easy

Now the large box: 4 dollars 40 cents for 20 ounces.

Here is a trick. Write the price in cents: 440 cents. Then 440
divided by 20 is 22.

So the large box costs 22 cents per ounce. In dollars, that is 0.22
dollar per ounce.

```figure
(text 20 40 "4.40 dollars for 20 ounces" 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 20 84 "4.40 dollars = 440 cents" 'body)
    (text 20 116 "440 ÷ 20 = 22" 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 20 160 "22 cents per ounce" 'body 'bold)
    (text 20 184 "= 0.22 dollar per ounce" 'body)))
```

---

## The better buy

Now compare the price of 1 ounce. The small box is 25 cents. The large
box is 22 cents.

The lower unit price is the better buy, because you pay less for each
ounce. So the large box is the better buy, even though it costs more
in all.

Of course, it is only a good deal if you will eat 20 ounces of
cereal!

```figure
(still
  (text 160 26 "cents per ounce" 'centre 'small 'bold)
  (bar-chart '(("small box" 25) ("large box" 22)) 'cool 30))
(if (>= (said) 1) (text 226 52 "lower: better" 'centre 'small 'bold))
```

---

## Another way to check

You can check another way: buy the same amount of cereal both ways.
60 ounces works, because 60 is the least common multiple of 12
and 20.

60 ounces is 5 small boxes. 5 times 3 dollars is 15 dollars.

60 ounces is also 3 large boxes. 3 times 4 dollars 40 cents is 13
dollars 20 cents.

The large boxes cost less for the same cereal. Both ways agree.

```figure
(still (text 160 34 "60 ounces both ways" 'centre 'body 'bold))
(frac-bar-at 70 60 220 26 5 0 'cool)
(for-range 0 5 (lambda (i) (text (+ 92 (* 44 i)) 78 "12" 'centre 'small)))
(text 62 78 "small" 'right 'small)
(frac-bar-at 70 110 220 26 3 0 'cool)
(for-range 0 3 (lambda (i) (text (+ 106.7 (* 73.3 i)) 128 "20" 'centre 'small)))
(text 62 128 "large" 'right 'small)
(if (>= (said) 1) (text 160 165 "5 x 3.00 = 15.00 dollars" 'centre 'small))
(if (>= (said) 2) (text 160 189 "3 x 4.40 = 13.20 dollars" 'centre 'small))
(if (>= (said) 3) (text 160 213 "the large boxes cost less" 'centre 'small 'bold))
```

---

## Bigger is not always better

Bigger is not always the better buy. Juice comes 4 bottles for 6
dollars, or 6 bottles for 9 dollars 60 cents.

For the 4-pack, 6 dollars divided by 4 is 1 dollar 50 cents a bottle.

For the 6-pack, 960 cents divided by 6 is 160 cents. That is 1 dollar
60 cents a bottle.

Here the smaller pack wins. So find the unit prices every time. Don't
just grab the biggest pack.

```figure
(still (text 160 34 "juice" 'centre 'body 'bold))
(text 160 66 "4 for 6.00   or   6 for 9.60" 'centre 'small)
(if (>= (said) 1) (text 160 106 "6.00 ÷ 4 = 1.50 dollars a bottle" 'centre 'small))
(if (>= (said) 2) (text 160 136 "960 ÷ 6 = 160 cents = 1.60 dollars" 'centre 'small))
(if (>= (said) 3) (text 160 186 "the smaller pack wins here" 'centre 'body 'bold))
```

---

## Using a unit price

A unit price also tells you what any amount costs. Grapes cost 4
dollars 50 cents for 3 pounds.

The unit price is 4 dollars 50 cents divided by 3. That is 1 dollar
50 cents per pound.

So 7 pounds cost 7 times 1 dollar 50 cents. That is 10 dollars 50
cents.

```figure
(still (text 160 34 "grapes" 'centre 'body 'bold))
(m6p1-table 30 80 70 60
  (cond ((>= (said) 2) '(("dollars" "4.50" "1.50" "10.50") ("pounds" "3" "1" "7")))
        ((>= (said) 1) '(("dollars" "4.50" "1.50" "?") ("pounds" "3" "1" "7")))
        (else '(("dollars" "4.50" "" "?") ("pounds" "3" "" "7")))))
(if (>= (said) 1)
  (begin
    (m6p1-hop 30 80 70 60 0 1 -1 "÷ 3")
    (m6p1-hop 30 132 70 60 0 1 1 "÷ 3")))
(if (>= (said) 2)
  (begin
    (m6p1-hop 30 80 70 60 1 2 -1 "x 7")
    (m6p1-hop 30 132 70 60 1 2 1 "x 7")
    (text 160 200 "7 x 1.50 = 10.50 dollars" 'centre 'small 'bold)))
```

---

## One more, slowly

Which is the better buy: a 2-pound box of pasta for 3 dollars 20
cents, or a 5-pound bag for 7 dollars 50 cents?

The box: 320 cents divided by 2 is 160 cents. That is 1 dollar 60
cents per pound.

The bag: 750 cents divided by 5 is 150 cents. That is 1 dollar 50
cents per pound.

150 is less than 160, so the bag is the better buy. You save 10 cents
on every pound.

```figure
(text 20 34 "3.20 for 2 lb, or 7.50 for 5 lb?" 'small 'bold)
(if (>= (said) 1) (text 20 74 "box: 320 ÷ 2 = 160 cents a lb" 'body))
(if (>= (said) 2) (text 20 108 "bag: 750 ÷ 5 = 150 cents a lb" 'body))
(if (>= (said) 3)
  (begin
    (text 20 152 "150 is less than 160" 'body)
    (text 20 180 "the bag is the better buy" 'body 'bold)))
```

---

## In short

The unit price is the price of 1 unit. Find it by dividing the price
by the number of units.

Writing the price in cents can make the dividing easier.

The lower unit price is the better buy, whatever the size of the
package.

```figure
(still (text 160 44 "unit price" 'centre 'big 'bold))
(text 160 84 "price ÷ number of units" 'centre 'body)
(if (>= (said) 1) (text 160 120 "cents can make it easier" 'centre 'small))
(if (>= (said) 2) (text 160 166 "lower unit price: better buy" 'centre 'body 'bold))
```
