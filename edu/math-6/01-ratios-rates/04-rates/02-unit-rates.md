# Unit rates

```lesson
(objective "Find the unit rate a/b of a ratio a : b, such as 3 cups of flour for 4 cups of sugar is 3/4 cup of flour per cup of sugar, and find the other unit rate, b/a.")
(standards "6.RP.A.2")
(minutes 25)
(keywords "unit rate")
```

You can find how much of one quantity goes with exactly 1 of the other.

4 hamburgers cost 20 dollars. 1 hamburger costs 20 ÷ 4 = 5 dollars:
5 dollars per hamburger.

For a ratio a : b, with b not 0, the **unit rate** is $a/b$: the
amount of the first quantity for 1 of the second. For 20 dollars to 4
hamburgers, it is $20/4 = 5$ dollars per hamburger.

```check
(number
  (ask "6 pencils cost 3 dollars. What is the unit rate in pencils per dollar?")
  (answer 2) (from "6 ÷ 3") (unit "pencils per dollar")
  (wrong-if 18 "18 is 6 × 3. Per dollar is for 1 dollar: 6 ÷ 3.")
  (wrong-if 3 "3 is the dollars. The unit rate is pencils for 1 dollar.")
  (hint "Divide the pencils by the dollars."))
```

---

## When the unit rate is a fraction

A cake uses 3 cups of flour for 4 cups of sugar. The unit rate is
$3/4$: $3/4$ cup of flour per cup of sugar. Split 3 cups of flour into 4
equal shares, one for each cup of sugar.

```figure
(m6p1-dnl 80 290 80 4 "flour" "sugar" '("0" "3/4" "1 1/2" "2 1/4" "3") '("0" "1" "2" "3" "4"))
(caption "Cups of flour and cups of sugar")
```

```check
(fraction
  (ask "A drink uses 2 cups of juice for every 5 cups of water. How many cups of juice per cup of water?")
  (answer 2 5) (equivalent)
  (wrong-if (5 2) "5/2 is cups of water per cup of juice. The question asks for juice per 1 cup of water: 2 ÷ 5.")
  (wrong-if (2 7) "7 is all the cups. The unit rate compares juice with water: 2/5.")
  (hint "Juice ÷ water = 2 ÷ 5."))
```

---

## Two unit rates

Every ratio has two unit rates, one for each quantity:

- flour per cup of sugar: $3/4$ cup
- sugar per cup of flour: $4/3$ cups, which is $1 1/3$ cups

Say which quantity is "per 1". The other unit rate of a : b is $b/a$.

```check
(fraction
  (ask "Flour to sugar is 3 : 4. How many cups of sugar per cup of flour?")
  (answer 4 3) (equivalent)
  (wrong-if (3 4) "3/4 is flour per cup of sugar. Now flour is the 1: sugar ÷ flour = 4 ÷ 3.")
  (hint "Divide the sugar by the flour."))
```

---

## Worked example

```example
(example
  (problem "A printer prints 45 pages in 3 minutes. Find both unit rates.")
  (step "Pages per minute: 45 ÷ 3 = 15 pages per minute.")
  (step "Minutes per page: 3 ÷ 45 = 1/15 minute per page.")
  (step "Check: 15 pages per minute and 1/15 minute per page fit together, since 15 × 1/15 = 1.")
  (answer "15 pages per minute, or 1/15 minute per page"))
```

Now one to finish: 12 dollars for 8 pounds of potatoes.

```check
(text
  (ask "What is the unit rate in dollars per pound, as a decimal?")
  (accept "1.50") (accept "1.5") (accept "$1.50") (accept "$1.5")
  (true "12 ÷ 8 = 1.5")
  (wrong-if "0.67" "That is pounds per dollar, about 8 ÷ 12. Dollars per pound is 12 ÷ 8.")
  (wrong-if "96" "96 is 12 × 8. Per pound is for 1 pound: divide.")
  (hint "12 ÷ 8 = ?"))
```

---

## Practice

```check
(number
  (ask "A machine makes 1,500 nails in 5 minutes, the same number each minute. What is the unit rate in nails per minute?")
  (answer 300) (from "1500 ÷ 5") (unit "nails per minute")
  (wrong-if 7500 "7,500 is 1,500 × 5. Per minute is for 1 minute: divide.")
  (hint "1,500 ÷ 5 = ?"))
```

```check
(fraction
  (ask "5 friends share 2 pizzas equally. How many pizzas per friend?")
  (answer 2 5) (equivalent)
  (wrong-if (5 2) "5/2 is friends per pizza. Pizzas per friend: 2 ÷ 5.")
  (hint "Pizzas ÷ friends."))
```

---

```check
(choice
  (ask "A ratio is 10 apples to 4 bags. Which pair lists both unit rates?")
  (right "5/2 apples per bag and 2/5 bag per apple" (true "10/4 = 5/2") (true "4/10 = 2/5"))
  (wrong "5/2 apples per bag and 5/2 bags per apple" "The second unit rate turns the ratio around: bags ÷ apples = 4/10 = 2/5.")
  (wrong "40 apples per bag and 6 bags per apple" "40 is 10 × 4 and 6 is 10 - 4. A unit rate divides: 10 ÷ 4 and 4 ÷ 10.")
  (hint "Divide each quantity by the other."))
```

So: the unit rate of a : b is a/b of the first quantity per 1 of the second, and the other unit rate is b/a.

# Lecture

## For just one

Last time, 8 dollars for 2 tickets became 4 dollars per ticket. You
divided both numbers to get down to 1 ticket.

A rate for exactly 1 of the second amount has its own name. It is
called the unit rate.

Here is another. 4 hamburgers cost 20 dollars. Divide both numbers by
4, and you get 5 dollars for 1 hamburger. The unit rate is 5 dollars
per hamburger.

```figure
(still (text 160 34 "for just one" 'centre 'body 'bold))
(define hb (>= (said) 2))
(m6p1-table 40 70 90 70 (if hb '(("dollars" "20" "5") ("hamburgers" "4" "1")) '(("dollars" "8" "4") ("tickets" "2" "1"))))
(m6p1-hop 40 70 90 70 0 1 -1 (if hb "÷ 4" "÷ 2"))
(m6p1-hop 40 122 90 70 0 1 1 (if hb "÷ 4" "÷ 2"))
(if (>= (said) 1) (text 160 186 "for exactly 1: the unit rate" 'centre 'small))
(if (>= (said) 2) (text 160 210 "5 dollars per hamburger" 'centre 'small 'bold))
```

---

## Divide the first by the second

For a ratio a : b, the unit rate is $a/b$. It is the amount of the
first quantity for 1 of the second.

```say
(say "For a ratio a to b, the unit rate is a over b. It is the amount of the first quantity for 1 of the second.")
```

Why divide? Dividing by 4 shares the 20 dollars into 4 equal parts,
one part for each hamburger.

So 20 divided by 4 is 5. Each hamburger gets 5 dollars of the cost.

```figure
(still (text 160 34 "a : b" 'centre 'big 'bold))
(math 160 80 "a/b" 24)
(text 160 118 "of the first, per 1 of the second" 'centre 'small)
(if (>= (said) 1)
  (begin
    (m6p1-tapes 90 136 45 '(("20" 4 "5")))
    (text 160 184 "4 equal parts, 1 per hamburger" 'centre 'small)))
(if (>= (said) 2) (text 160 210 "20 ÷ 4 = 5" 'centre 'body 'bold))
```

---

## A fraction for a unit rate

A unit rate does not have to be a whole number. A cake uses 3 cups of
flour for 4 cups of sugar.

Flour per cup of sugar is 3 divided by 4. Share the 3 cups of flour
into 4 equal shares, one for each cup of sugar. Each share is $3/4$ of
a cup.

```say
(say "Flour per cup of sugar is 3 divided by 4. Share the 3 cups of flour into 4 equal shares, one for each cup of sugar. Each share is three fourths of a cup.")
```

So the unit rate is $3/4$ cup of flour per cup of sugar. On the double
number line, it sits right above 1 cup of sugar.

```say
(say "So the unit rate is three fourths cup of flour per cup of sugar. On the double number line, it sits right above 1 cup of sugar.")
```

```figure
(still (text 160 34 "3 cups of flour, 4 cups of sugar" 'centre 'small 'bold))
(m6p1-dnl 80 280 80 4 "flour" "sugar"
  (cond ((>= (said) 2) '("0" "3/4" "1 1/2" "2 1/4" "3"))
        ((>= (said) 1) '("0" "3/4" "" "" "3"))
        (else '("0" "" "" "" "3")))
  '("0" "1" "2" "3" "4"))
(if (>= (said) 1) (text 160 186 "3 ÷ 4 = 3/4" 'centre 'body))
(if (>= (said) 2) (text 160 210 "3/4 cup of flour per cup of sugar" 'centre 'small 'bold))
```

---

## Two unit rates

Every ratio has two unit rates. You can also ask: how much sugar goes
with 1 cup of flour?

Now the flour is the 1. Divide the sugar by the flour. 4 divided by 3
is $4/3$, which is $1 1/3$ cups of sugar.

```say
(say "Now the flour is the 1. Divide the sugar by the flour. 4 divided by 3 is four thirds, which is one and one third cups of sugar.")
```

So for a : b, the other unit rate is $b/a$. Always say which amount is
per 1.

```say
(say "So for a to b, the other unit rate is b over a. Always say which amount is per 1.")
```

```figure
(still (text 160 34 "flour to sugar 3 : 4" 'centre 'body 'bold))
(text 160 72 "flour per cup of sugar" 'centre 'small)
(text 160 96 "3/4 cup" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 160 136 "sugar per cup of flour" 'centre 'small)
    (text 160 160 "4/3 = 1 1/3 cups" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 204 "a : b gives a/b and b/a" 'centre 'body))
```

---

## Which way to divide

The usual slip is to divide the wrong way round. Some people always
divide the bigger number by the smaller one.

Say 3 pizzas are shared equally by 8 friends. How much pizza does each
friend get?

The question asks for pizza per friend, so a friend is the 1. Divide
the pizzas by the friends: each friend gets $3/8$ of a pizza.

```say
(say "The question asks for pizza per friend, so a friend is the 1. Divide the pizzas by the friends: each friend gets three eighths of a pizza.")
```

8 divided by 3 answers a different question: friends per pizza. The
amount after the word per goes on the bottom.

```figure
(still (text 160 34 "3 pizzas, 8 friends" 'centre 'body 'bold))
(define sh (if (>= (said) 2) 1 0))
(for-each (lambda (cx) (frac-circle cx 84 30 8 sh 'warm)) '(80 160 240))
(if (>= (said) 1) (text 160 140 "pizza per friend?" 'centre 'small))
(if (>= (said) 2) (text 160 164 "3 ÷ 8 = 3/8 of a pizza each" 'centre 'small 'bold))
(if (>= (said) 3)
  (begin
    (text 160 188 "8 ÷ 3: friends per pizza" 'centre 'small)
    (text 160 210 "after per: on the bottom" 'centre 'small 'bold)))
```

---

## An example, slowly

A tap fills a tub with 10 liters in 4 minutes, the same amount each
minute. Find both unit rates.

Liters per minute: the minute is the 1. 10 divided by 4 is $10/4$,
which is $5/2$, or $2 1/2$ liters per minute.

```say
(say "Liters per minute: the minute is the 1. 10 divided by 4 is ten fourths, which is five halves, or two and a half liters per minute.")
```

Minutes per liter: now the liter is the 1. 4 divided by 10 is $4/10$,
or $2/5$ of a minute per liter.

```say
(say "Minutes per liter: now the liter is the 1. 4 divided by 10 is four tenths, or two fifths of a minute per liter.")
```

Do they fit together? $5/2$ times $2/5$ is 1. The two unit rates are
the same fraction turned upside down, so their product is always 1.

```say
(say "Do they fit together? Five halves times two fifths is 1. The two unit rates are the same fraction turned upside down, so their product is always 1.")
```

```figure
(text 20 34 "10 liters in 4 minutes" 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 20 70 "liters per minute:" 'body)
    (text 20 92 "10/4 = 5/2 = 2 1/2" 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 20 128 "minutes per liter:" 'body)
    (text 20 150 "4/10 = 2/5" 'body 'bold)))
(if (>= (said) 3) (text 20 190 "5/2 x 2/5 = 1" 'body 'bold))
```

---

## All around you

Unit rates are everywhere. A shelf tag may show a 4-pound bag for 10
dollars, and also 2.50 dollars per pound.

A car's fuel use is told in miles per gallon. A recipe card may say 2
eggs per cake.

Each one is an amount for exactly 1 of something.

```figure
(still
  (frame 40 50 110 70 'ink 2)
  (text 95 78 "4 lb bag" 'centre 'small)
  (text 95 100 "10 dollars" 'centre 'small 'bold))
(text 95 144 "2.50 dollars per lb" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 235 80 "miles per gallon" 'centre 'small)
    (text 235 104 "eggs per cake" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "an amount for exactly 1" 'centre 'body 'bold))
```

---

## In short

The unit rate of a : b is $a/b$: the amount of the first quantity for
1 of the second.

```say
(say "The unit rate of a to b is a over b: the amount of the first quantity for 1 of the second.")
```

Every ratio has two unit rates. The other one is $b/a$.

```say
(say "Every ratio has two unit rates. The other one is b over a.")
```

Divide by the amount that comes after per. And always say which amount
is per 1.

```figure
(still (text 160 44 "unit rate" 'centre 'big 'bold))
(text 160 84 "a : b gives a/b per 1" 'centre 'body)
(if (>= (said) 1) (text 160 120 "the other one: b/a" 'centre 'body))
(if (>= (said) 2) (text 160 170 "divide by the amount after per" 'centre 'small 'bold))
```
