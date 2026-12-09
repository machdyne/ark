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
