# Sales tax and VAT

```lesson
(objective "Add sales tax or VAT given as a percentage.")
(minutes 20)
(keywords "sales tax" "VAT")
```

Many prices have a tax added as a percentage, and you can work out
the total yourself.

In the US, **sales tax** is a tax on things you buy, set as a
percentage of the price by the state and often by the city or county
too; a few states have no state sales tax. It is usually added at the till, so the
price on the shelf does not include it.

To find the total, work out the tax, then add it to the price.

```example
(example
  (problem "A 40 dollar toaster, in a made-up place with 8% sales tax. What is the total?")
  (step "The tax: 8% of 40 = 0.08 * 40 = 3.20 dollars.")
  (step "The total: 40 + 3.20 = 43.20 dollars.")
  (answer "43.20 dollars"))
```

```check
(number
  (ask "A 60 dollar shirt, with a made-up sales tax of 5%. What is the total to pay?")
  (answer 63) (unit "dollars") (from "60 + 0.05 * 60")
  (wrong-if 3 "3 dollars is the tax. The total is the price and the tax: 60 + 3.")
  (wrong-if 65 "5% is not 5 dollars. 5% of 60 is 3 dollars, so the total is 63.")
  (hint "10% of 60 is 6, so 5% is 3."))
```

---

## A shortcut: the total in one step

The price is 100%. With 8% tax added, you pay 108% of it: multiply by
1.08.

$$ 40 * 1.08 = 43.2 $$

So the total is \$43.20. When the tax comes to part of a cent, it is
rounded to a whole cent.

```check
(choice
  (ask "With a made-up sales tax of 6%, what do you multiply the price by to get the total?")
  (right "1.06" (true "100 + 6 = 106"))
  (wrong "0.06" "Multiplying by 0.06 gives only the tax. The total is the price (100%) plus the tax (6%): 106%, or 1.06.")
  (wrong "1.6" "1.6 would be 160%, a 60% tax. 6% is 0.06, so 106% is 1.06.")
  (wrong "0.94" "0.94 takes 6% off, as a discount does. Tax is added, so the total is 106%.")
  (hint "Price (100%) + tax (6%) = ?"))
```

---

## VAT

Many other countries, including the UK and those of the European
Union, have **VAT** (value added tax): a tax on most things sold, also
a percentage. There, the price a shop shows a shopper must include
VAT already, so the shelf price is the price you pay.

```sources
(source "Directive 98/6/EC of the European Parliament and of the Council (1998), on consumer protection in the indication of the prices of products offered to consumers, Article 2 (selling price)")
(source "The Price Marking Order 2004 (UK statutory instrument 2004/102), definition of selling price")
```

```check
(choice
  (ask "In France, a shop shows a price of 30 euros. What do you pay at the till?")
  (right "30 euros")
  (wrong "30 euros plus VAT" "That is how US sales tax usually works. Where VAT is used, the shop's price for shoppers already includes it.")
  (wrong "30 euros less VAT" "VAT is not taken off at the till. The price shown already includes it.")
  (hint "Is VAT added at the till, or already in the price?"))
```

---

## Practice

```check
(number
  (ask "A 25 dollar book, with a made-up sales tax of 4%. What is the total?")
  (answer 26) (unit "dollars") (from "25 * 1.04")
  (wrong-if 29 "4% is not 4 dollars. 4% of 25 is 1 dollar, so the total is 26.")
  (wrong-if 1 "1 dollar is the tax. Add it to the price: 26.")
  (hint "1% of 25 is 0.25. 4% is 4 times that."))
```

```check
(number
  (ask "A 200 dollar bike, with a made-up sales tax of 7.5%. What is the total?")
  (answer 215) (unit "dollars") (from "200 * 1.075")
  (wrong-if 15 "15 dollars is the tax. The total is 200 + 15.")
  (wrong-if 207.5 "7.5% is not 7.5 dollars. 7.5% of 200 is 15 dollars.")
  (hint "1% of 200 is 2. 7.5% is 7.5 times that."))
```

```check
(choice
  (ask "A 90 dollar coat has 10% off, and then a made-up 10% sales tax is added to the sale price. What is the total?")
  (right "89.10 dollars" (true "90 * 0.9 * 1.1 = 89.1"))
  (wrong "90 dollars" (false "90 * 0.9 * 1.1 = 90") "The two 10%s are of different amounts. The discount is 10% of 90 (9 dollars); the tax is 10% of the sale price, 81 (8.10 dollars). 81 + 8.10 = 89.10.")
  (wrong "99 dollars" "The discount comes first: 90 - 9 = 81. Then 10% tax on 81 is 8.10, so the total is 89.10.")
  (hint "Sale price: 90 - 9 = 81.")
  (hint "Tax: 10% of 81."))
```

Sales tax is added at the till: multiply the price by 1 plus the tax
as a decimal. VAT is usually in the price already.

# Lecture

## A tax on top

Many prices have a tax that is worked out as a percentage. Knowing how
it works, you can find the total yourself, before you pay.

There are two common kinds. Sales tax, used in the US, is usually
added at the till. VAT, used in many other countries, is usually in
the price already.

This lecture takes them one at a time. The rates in the examples are
made up, so the arithmetic stays simple.

```figure
(still (text 160 60 "price + tax = total" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 90 110 "sales tax" 'centre 'body)
    (text 90 132 "added at the till" 'centre 'small)
    (text 230 110 "VAT" 'centre 'body)
    (text 230 132 "in the price" 'centre 'small)))
(if (>= (said) 2) (text 160 190 "rates here are made up" 'centre 'small))
```

---

## Sales tax

In the US, sales tax is a tax on things you buy. It is a percentage of
the price.

The state sets a rate, and often the city or the county adds its own.
A few states have no state sales tax at all. So the rate depends on
where you shop.

It is usually added at the till. The price on the shelf does not
include it, so the total you pay is more than the shelf price.

```figure
(still
  (frame 90 40 140 60 'ink 1.5)
  (text 160 62 "shelf" 'centre 'small)
  (text 160 88 "40.00" 'centre 'big))
(if (>= (said) 1) (text 160 130 "state + city or county" 'centre 'small))
(if (>= (said) 2)
  (begin
    (frame 90 150 140 54 'ink 1.5)
    (text 160 170 "till" 'centre 'small)
    (text 160 194 "40.00 + tax" 'centre 'body 'bold)))
```

---

## A toaster, step by step

A toaster costs 40 dollars, in a made-up place with eight percent
sales tax.

First the tax. Eight percent is 0.08. 0.08 times 40 is 3.2, which is
3 dollars and 20 cents.

Then the total. 40 plus 3.20 is 43.20. You pay 43 dollars and 20
cents.

```figure
(still (text 160 44 "40 dollars, 8% tax" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 96 "tax: 0.08 x 40 = 3.20" 'centre 'body))
(if (>= (said) 2) (text 160 140 "total: 40 + 3.20 = 43.20" 'centre 'body 'bold))
```

---

## In your head

Often you can do it in your head, building from ten percent. A shirt
costs 60 dollars, with a made-up sales tax of five percent.

Ten percent of 60 is 6, so five percent is 3. The tax is 3 dollars,
and the total is 63.

Two slips again. 3 is only the tax, not the total. And five percent is
not 5 dollars: 65 would be wrong.

```figure
(still (text 160 44 "60 dollars, 5% tax" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 90 "10% = 6, so 5% = 3" 'centre 'body)
    (text 160 120 "total: 63" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 170 "not 3, not 65" 'centre 'small))
```

---

## The total in one step

There is a shortcut, as with discounts. The price is a hundred
percent. With eight percent tax added, you pay a hundred and eight
percent.

A hundred and eight percent is 1.08 as a decimal. So multiply the
price by 1.08. 40 times 1.08 is 43.2, the same 43 dollars and 20
cents.

When the tax comes to part of a cent, it is rounded to a whole cent.

```figure
(still
  (rect 40 70 200 40 'cool)
  (frame 40 70 200 40 'ink 1.5)
  (text 140 58 "price: 100%" 'centre 'small))
(if (>= (said) 0)
  (begin
    (rect 240 70 16 40 'warm)
    (frame 240 70 16 40 'ink 1.5)
    (text 262 132 "tax 8%" 'centre 'small)))
(if (>= (said) 1)
  (begin
    (text 160 168 "108% = 1.08" 'centre 'body)
    (text 160 194 "40 x 1.08 = 43.20" 'centre 'body 'bold)))
```

---

## Which number to multiply by

With a made-up tax of six percent, what do you multiply by? A hundred
and six percent, which is 1.06.

Three other numbers are easy to mix up with it. 0.06 gives only the
tax. 1.6 would be a sixty percent tax. And 0.94 takes six percent off,
as a discount does.

Here is the pattern. A discount multiplies by less than 1, because you
pay less. A tax multiplies by more than 1, because you pay more.

```figure
(still (text 160 44 "6% tax: x 1.06" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 90 "0.06: the tax only" 'centre 'small)
    (text 160 110 "1.6: a 60% tax" 'centre 'small)
    (text 160 130 "0.94: 6% off" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 176 "discount: less than 1" 'centre 'body)
    (text 160 200 "tax: more than 1" 'centre 'body 'bold)))
```

---

## Other rates

Rates are not always round. Take a 200 dollar bike, with a made-up tax
of seven and a half percent.

One percent of 200 is 2. Seven and a half percent is seven and a half
times that: 15 dollars. The total is 215 dollars.

Or a 25 dollar book with a four percent tax. One percent of 25 is 25
cents, so four percent is 1 dollar. The total is 26.

```figure
(still (text 160 44 "200 dollars, 7.5% tax" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 86 "1% = 2, 7.5% = 15" 'centre 'body)
    (text 160 112 "total: 215" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 160 "25 dollars, 4% tax" 'centre 'body)
    (text 160 186 "1% = 0.25, 4% = 1: total 26" 'centre 'body 'bold)))
```

---

## VAT

Many other countries, including the UK and those of the European
Union, have VAT, short for value added tax. It is a tax on most things
sold, and it is also a percentage.

But there, the price a shop shows to shoppers must already include the
VAT. So the shelf price is the price you pay.

In France, say, a shop shows 30 euros. At the till, you pay 30 euros:
nothing is added.

```figure
(still
  (frame 90 50 140 60 'ink 1.5)
  (text 160 72 "shelf" 'centre 'small)
  (text 160 98 "30 euros" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 140 "VAT already in" 'centre 'small))
(if (>= (said) 2) (text 160 186 "pay: 30 euros" 'centre 'body 'bold))
```

---

## Discount, then tax

Sometimes a discount and a tax meet. A coat costs 90 dollars, with ten
percent off, and then a made-up ten percent tax on the sale price.

First the discount. Ten percent of 90 is 9, so the sale price is 81.

Then the tax. Ten percent of 81 is 8.10, so the total is 89.10
dollars.

It is not back to 90. The two ten percents are of different amounts.
The discount was ten percent of 90; the tax is ten percent of the
smaller 81.

```figure
(still (text 160 44 "90 dollars" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 86 "10% off: 90 - 9 = 81" 'centre 'body))
(if (>= (said) 2) (text 160 120 "10% tax: 81 + 8.10 = 89.10" 'centre 'body 'bold))
(if (>= (said) 3)
  (begin
    (text 160 168 "not 90:" 'centre 'small)
    (text 160 188 "10% of 90, then 10% of 81" 'centre 'small)))
```

---

## In short

Sales tax is usually added at the till. Find the tax and add it, or
multiply the price by 1 plus the tax as a decimal.

VAT is usually in the shelf price already. And when there is a
discount too, take it off first, then work out the tax on what is
left. Next, the practice.

```figure
(still
  (text 160 60 "sales tax: price x 1.08" 'centre 'body 'bold)
  (text 160 82 "(for 8%)" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 130 "VAT: in the price" 'centre 'body)
    (text 160 170 "discount first, then tax" 'centre 'small)))
```
