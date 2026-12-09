# Percent

```lesson
(objective "Explain a percent as a rate per 100, and show percents on a 10 by 10 square, such as 30% as 30 of 100 small squares.")
(standards "6.RP.A.3c")
(minutes 20)
(keywords "percent")
```

You can describe part of a whole as a number per 100.

**Percent** says "per 100": it is a rate out of 100. Its sign is %. 30
percent, written 30%, is 30 per 100, or 30 out of every 100.

On a 10 by 10 square of 100 small squares, each small square is 1% of
the whole. 30 shaded squares are 30%.

```figure
(m6p1-hund 90 25 14 30 'cool)
(label 160 195 "30 of 100 squares: 30%" 'body)
(caption "Each small square is 1%")
```

```check
(number
  (ask "A 10 by 10 square has 45 small squares shaded. What percent is shaded?")
  (answer 45) (from "45 * 100 ÷ 100") (unit "%")
  (wrong-if 55 "55 is the part not shaded. 45 of the 100 squares are shaded: 45%.")
  (wrong-if 4.5 "Each small square is 1%, not 0.1%. 45 squares are 45%.")
  (hint "Each small square is 1 of 100."))
```

---

## The whole is 100%

All 100 squares are 100%: the whole. Half the square, 50 squares, is
50%. None of it is 0%. So the shaded part and the part not shaded add
to 100%.

```figure
(m6p1-hund 90 25 14 65 'cool)
(label 160 195 "65 shaded, 35 not" 'body)
(caption "65% + 35% = 100%")
```

```check
(number
  (ask "65% of a square is shaded. What percent is not shaded?")
  (answer 35) (from "100 - 65") (unit "%")
  (wrong-if 65 "65% is the shaded part. The whole is 100%: 100 - 65.")
  (wrong-if 45 "100 - 65 = 35, not 45.")
  (hint "The whole is 100%."))
```

---

## A rate per 100

Percent is a rate per 100. "20 per 100" and 20% say the same thing. A
school where 20% of students walk has 20 walkers for every 100
students: 40 for every 200, and so on.

```check
(number
  (ask "In a town, 15% of the houses have a pool. How many houses with a pool are there for every 100 houses?")
  (answer 15) (from "15 * 1")
  (wrong-if 85 "85 houses have no pool. 15% is 15 per 100.")
  (wrong-if 115 "15% is 15 out of 100, not 100 + 15.")
  (hint "Percent is per 100."))
```

---

## Worked example

```example
(example
  (problem "In a box of 100 crayons, 8 are red. What percent are red?")
  (step "The whole is 100 crayons.")
  (step "8 out of 100 is 8 per 100.")
  (answer "8% of the crayons are red."))
```

Now one to finish: 200 seats, 60 of them taken. 60 for every 200 is
how many for every 100?

```check
(number
  (ask "What percent of the seats are taken?")
  (answer 30) (from "60 ÷ 2") (unit "%")
  (wrong-if 60 "60 is out of 200, not out of 100. Halve both: 30 out of 100.")
  (wrong-if 140 "140 seats are empty. Taken: 60 of 200, so 30 of 100.")
  (hint "Halve 60 out of 200."))
```

---

## Practice

```check
(choice
  (ask "Which is the same as 7%?")
  (right "7 out of every 100")
  (wrong "7 out of every 10" "7 out of 10 would be 70 out of 100, 70%. Percent is per 100.")
  (wrong "7 out of 7" "7 out of 7 is the whole, 100%.")
  (wrong "7 hundreds" "7% is 7 per 100, not 700.")
  (hint "Percent is per 100."))
```

```check
(number
  (ask "A 10 by 10 square has 9 whole columns of 10 shaded. What percent is shaded?")
  (answer 90) (from "9 * 10") (unit "%")
  (wrong-if 9 "Each column is 10 small squares, so 9 columns are 90 squares: 90%.")
  (hint "Each column has 10 small squares."))
```

So: percent is per 100, so n% is n out of every 100, and the whole is 100%.
