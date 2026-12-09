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
