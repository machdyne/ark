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

# Lecture

## Out of 100

Your phone says its battery is at 30%. A shop has 20% off. A test
score is 85%. What do these mean?

The word percent means "per 100". So 30% means 30 out of every 100.

The sign for percent is %, so 30 percent is written with the number 30
and that sign.

```figure
(text 160 50 "battery 30%" 'centre 'body)
(text 160 75 "20% off" 'centre 'body)
(text 160 100 "test score 85%" 'centre 'body)
(if (>= (said) 1) (text 160 150 "percent = per 100" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 195 "30% = 30 out of every 100" 'centre 'body))
```

---

## A square of 100

Here is a big square cut into 10 rows of 10. That makes 100 small
squares.

Each small square is 1 out of 100. So each small square is 1% of the
whole.

Every square you shade adds 1%. Shade 10 squares, and that is 10%.

```figure
(define n (if (>= (said) 2) 10 (if (>= (said) 1) 1 0)))
(m6p1-hund 90 25 14 n 'cool)
(label 160 195 (string-append (fmt n 0) " of 100 squares: " (fmt n 0) "%") 'body)
```

---

## 30 percent

Now shade 30 of the small squares. That is 3 whole columns of 10.

30 out of 100 is 30%.

A column is 10 squares, so a column is 10%. 9 columns would be 90%.

```figure
(m6p1-hund 90 25 14 30 'cool)
(if (>= (said) 1) (label 160 195 "30 of 100 squares: 30%" 'body 'bold))
(if (>= (said) 2) (label 160 222 "1 column = 10 squares = 10%" 'small))
```

---

## The whole is 100%

All 100 squares are the whole square. So the whole is 100%.

Now shade 65 squares. That is 65%. The part not shaded is 35 squares,
or 35%.

The two parts make the whole. 65% plus 35% is 100%.

```figure
(define n (if (>= (said) 1) 65 100))
(m6p1-hund 90 25 14 n 'cool)
(if (= (said) 0) (label 160 195 "all 100: 100%" 'body 'bold))
(if (>= (said) 1) (label 160 195 "65 shaded, 35 not" 'body))
(if (>= (said) 2) (label 160 222 "65% + 35% = 100%" 'body 'bold))
```

---

## A rate per 100

Percent is a rate, just like miles per hour. It is a number per 100.

At a school, 20% of students walk to school. That means 20 walkers for
every 100 students.

So if there are 200 students, there are 40 walkers. 20 for each 100,
twice.

```figure
(m6p1-hund 40 30 10 20 'cool)
(label 90 150 "20 of 100" 'small)
(if (>= (said) 2)
  (begin
    (m6p1-hund 180 30 10 20 'cool)
    (label 230 150 "20 of 100" 'small)
    (label 160 190 "200 students: 40 walk" 'body 'bold)))
(if (>= (said) 1) (label 160 220 "20% = 20 per 100" 'small))
```

---

## When the whole is not 100

A theater has 200 seats, and 60 are taken. What percent is that?

60 out of 200 is not out of 100. So halve both numbers: 30 out of 100.

So 30% of the seats are taken. Answering 60% is a common slip. 60 is
out of 200, not out of 100.

```figure
(m6p1-table 40 70 90 70 (if (>= (said) 1) '(("taken" "60" "30") ("seats" "200" "100")) '(("taken" "60") ("seats" "200"))))
(if (>= (said) 1)
  (begin
    (m6p1-hop 40 70 90 70 0 1 -1 "/ 2")
    (m6p1-hop 40 122 90 70 0 1 1 "/ 2")))
(if (>= (said) 2) (text 160 200 "30 per 100 = 30%" 'centre 'body 'bold))
```

---

## Careful with the 100

Here are two more slips. 7% is 7 out of every 100, not 7 out of 10.

7 out of 10 would be 70 out of 100. That is 70%, ten times as much.

And each small square is 1%, not one tenth of a percent. 45 squares are
45%, not 4.5%.

```figure
(m6p1-hund 30 40 10 7 'cool)
(label 80 160 "7%" 'body 'bold)
(if (>= (said) 1)
  (begin
    (m6p1-hund 190 40 10 70 'cool)
    (label 240 160 "70%" 'body 'bold)
    (label 160 195 "7 of 10 is 70 of 100" 'small)))
(if (>= (said) 2) (label 160 222 "45 squares: 45%" 'small 'bold))
```

---

## An example, slowly

A box has 100 crayons, and 8 are red. What percent are red?

The whole is 100 crayons. That is already 100, so nothing needs to
change.

8 out of 100 is 8 per 100. So 8% of the crayons are red.

And the rest? 100 minus 8 is 92. So 92% are not red.

```figure
(m6p1-hund 90 20 14 8 'bad)
(if (>= (said) 2) (label 160 190 "8 of 100: 8% red" 'body 'bold))
(if (>= (said) 3) (label 160 218 "100% - 8% = 92% not red" 'small))
```

---

## In short

Percent means per 100. n% is n out of every 100.

On a 10 by 10 square, each small square is 1%.

The whole is 100%. The part shaded and the part not shaded add to 100%.

```figure
(m6p1-hund 20 50 12 45 'cool)
(text 220 80 "n% =" 'centre 'body 'bold)
(text 220 100 "n per 100" 'centre 'body 'bold)
(if (>= (said) 1) (text 220 140 "1 square = 1%" 'centre 'small))
(if (>= (said) 2) (text 220 170 "whole = 100%" 'centre 'small 'bold))
```
