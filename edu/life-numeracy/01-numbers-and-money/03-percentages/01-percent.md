# Percent

```lesson
(objective "Read a percentage as a number out of 100.")
(minutes 15)
(keywords "percent" "percentage")
```

Prices, pay rises, battery levels and survey results are given in
percent, which is just a way of saying "out of 100".

**Percent** is "out of 100" (from the Latin *per centum*, "by the
hundred"), and its sign is %. 35% is 35 out of
every 100. A number written with % is a **percentage**.

On the square, the whole is 100 small squares. Each square is 1%.

```figure
(define p (slider 'p 0 100 35 "Percent" 1))
(nu1-hundred 60 20 15 p 'warm)
(text 160 195 (string-append (fmt p 0) "% shaded") 'centre 'body 'bold)
(caption "100 equal squares: each is 1%.")
```

```check
(number
  (ask "A square of 100 parts has 62 shaded. What percent is shaded?")
  (answer 62) (unit "%")
  (wrong-if 38 "38% is the part that is not shaded. 62 of the 100 parts are shaded: 62%.")
  (hint "Percent is out of 100. How many of the 100 are shaded?"))
```

---

## The whole is 100%

All of something is 100%. Half of it is 50%, and a quarter is 25%.
None of it is 0%.

The parts always add up to the whole: if 70% of a bill is paid, 30% is
still to pay.

$$ 70% + 30% = 100% $$

```check
(number
  (ask "A phone battery shows 23%. What percent of a full charge is used?")
  (answer 77) (unit "%") (from "100 - 23")
  (wrong-if 23 "23% is what is left. The whole is 100%, so 100 - 23 = 77% is used.")
  (wrong-if 87 "Take 23 from 100 carefully: 100 - 23 = 77.")
  (hint "The full battery is 100%."))
```

---

## More than 100%

A percentage can be more than 100. A price that rises to 150% of what
it was is one and a half times as much. 200% is twice as much.

```check
(choice
  (ask "Rent this year is 200% of rent 10 years ago. What does that say?")
  (right "Rent is now twice what it was" (true "200/100 = 2"))
  (wrong "Rent has gone up by 200 dollars" "A percentage is a part of 100, not an amount of money. 200% is 200 out of 100, which is 2 times as much.")
  (wrong "Rent is the same" "100% would be the same. 200% is twice as much.")
  (hint "100% is the whole old rent. How many of those is 200%?"))
```

---

## Practice

```check
(choice
  (ask "A survey says 45% of 100 workers cycle to work. How many workers is that?")
  (right "45" (true "45/100 * 100 = 45"))
  (wrong "55" "55 is the workers who do not cycle. 45% of 100 is 45 out of 100.")
  (wrong "4.5" "With exactly 100 workers, 45% is 45 of them. A percentage of 100 is the same number.")
  (hint "Percent is out of 100, and there are exactly 100 workers."))
```

```check
(number
  (ask "A jar is 40% full. What percent of it is empty?")
  (answer 60) (unit "%") (from "100 - 40")
  (wrong-if 40 "40% is the full part. The whole jar is 100%, so 60% is empty.")
  (hint "Full part + empty part = 100%."))
```

```check
(choice
  (ask "Which is the most?")
  (right "100% of a pizza" (true "100 > 75"))
  (wrong "75% of a pizza" "75% is three quarters. 100% is the whole pizza, which is more.")
  (wrong "50% of a pizza" "50% is half the pizza. 100% is all of it.")
  (hint "100% is all of it."))
```

Percent is "out of 100": the whole is 100%, half is 50%, a quarter is
25%.

# Lecture

## Out of a hundred

Percentages are everywhere. A pay rise, a sale price, a phone's
battery, the result of a survey.

Percent means out of a hundred. The word comes from the Latin per
centum: by the hundred. Its sign is the percent sign, a small circle,
a slash and another small circle.

So 35% means 35 out of every 100. A number written with the sign is
called a percentage.

```figure
(still (text 160 110 "%" 64 'centre))
(if (= (said) 0) (text 160 160 "pay, prices, batteries, surveys" 'centre 'small))
(if (>= (said) 1) (text 160 160 "per centum: by the hundred" 'centre 'small))
(if (>= (said) 2) (text 160 196 "35% = 35 out of every 100" 'centre 'body 'bold))
```

---

## A hundred squares

Here is a square cut into 100 small squares, all the same size. The
big square is the whole.

Each small square is one out of a hundred: 1%.

Shade 35 of them, and 35% of the square is shaded. Count them by rows:
three full rows of ten, and five more.

```figure
(nu1-hundred 85 34 15 (if (>= (said) 2) 35 (if (>= (said) 1) 1 0)) 'warm)
(if (= (said) 1) (text 72 46 "1%" 'right 'body 'bold))
(if (>= (said) 2) (text 160 208 "35% shaded" 'centre 'body 'bold))
```

---

## Shaded and not

Now 62 of the squares are shaded. That is 62%.

The squares not shaded are the rest: 38 of them, so 38%.

Be careful which part a question asks about. The shaded part is 62%.
The part not shaded is 38%. Together they make 100%.

```figure
(still
  (nu1-hundred 85 34 15 62 'warm)
  (text 262 66 "62%" 'left 'body 'bold)
  (text 262 80 "shaded" 'left 'tiny))
(if (>= (said) 1)
  (begin
    (text 262 156 "38%" 'left 'body 'bold)
    (text 262 170 "not" 'left 'tiny)))
(if (>= (said) 2) (text 160 208 "62 + 38 = 100" 'centre 'body 'bold))
```

---

## The whole is 100%

All of something is 100%. Half of it is 50%. A quarter of it is 25%.
And none of it is 0%.

These four are worth knowing by heart. Half price is 50% off. A quarter
of an hour is 25% of the hour.

They match fractions you already know. A half of 100 is 50, and a
quarter of 100 is 25. So a half is 50% and a quarter is 25%.

```figure
(still
  (nu1-hundred 30 70 6 100 'warm)
  (nu1-hundred 100 70 6 50 'warm)
  (nu1-hundred 170 70 6 25 'warm)
  (nu1-hundred 240 70 6 0 'warm)
  (text 60 58 "all" 'centre 'tiny)
  (text 130 58 "half" 'centre 'tiny)
  (text 200 58 "a quarter" 'centre 'tiny)
  (text 270 58 "none" 'centre 'tiny)
  (text 60 154 "100%" 'centre 'body)
  (text 130 154 "50%" 'centre 'body)
  (text 200 154 "25%" 'centre 'body)
  (text 270 154 "0%" 'centre 'body))
(if (>= (said) 1) (text 160 198 "half price: 50% off" 'centre 'small 'bold))
```

---

## The parts add up

The parts of a whole always add up to 100%.

Say you have paid 70% of a bill. Then 30% is still to pay, because 70
and 30 make 100.

The same works for a jar that is 40% full. The other 60% is empty.

```figure
(still (text 160 44 "the parts make 100%" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (nu1-strip 40 70 240 40 7 3 'warm 'paper)
    (text 124 132 "paid: 70%" 'centre 'small)
    (text 244 132 "to pay: 30%" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (nu1-strip 40 160 240 30 4 6 'cool 'paper)
    (text 88 210 "full: 40%" 'centre 'small)
    (text 208 210 "empty: 60%" 'centre 'small)))
```

---

## A battery, slowly

Your phone shows 23%. How much of a full charge has been used?

A full battery is the whole: 100%. What is left is 23%.

So the part used is 100 take away 23. That is 77%.

The easy mistake is to answer 23. That is what is left, not what is
used. Read the question twice.

```figure
(still
  (frame 60 70 180 60 'ink 2)
  (rect 240 88 10 24 'ink)
  (rect 64 74 40 52 'good)
  (text 160 108 "23%" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 160 "full: 100%" 'centre 'small))
(if (>= (said) 2) (text 160 186 "used: 100 - 23 = 77%" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 212 "not 23: that is what is left" 'centre 'small))
```

---

## More than 100%

A percentage can be more than 100. That happens when something grows.

Say a price rises to 150% of what it was. That is the whole old price,
and half as much again: one and a half times as much.

And 200% is twice as much. If rent today is 200% of the rent ten years
ago, it has doubled.

```figure
(still
  (rect 90 60 80 24 'grey)
  (frame 90 60 80 24 'ink 1)
  (text 80 77 "100%" 'right 'small)
  (text 176 77 "the same" 'left 'small))
(if (>= (said) 1)
  (begin
    (rect 90 110 120 24 'warm)
    (frame 90 110 120 24 'ink 1)
    (line 170 110 170 134 'ink 1)
    (text 80 127 "150%" 'right 'small)
    (text 216 127 "1.5 times" 'left 'small)))
(if (>= (said) 2)
  (begin
    (rect 90 160 160 24 'warm)
    (frame 90 160 160 24 'ink 1)
    (line 170 160 170 184 'ink 1)
    (text 80 177 "200%" 'right 'small)
    (text 256 177 "twice" 'left 'small)))
```

---

## A share, not an amount

A percentage on its own is not an amount. It is a share of something.

Rent at 200% of its old level does not mean 200 more. It means two
times the old rent, whatever that was.

A survey of exactly 100 workers finds that 45% cycle to work. Here 45%
is 45 people, because there are exactly 100.

With 200 workers, 45% would be 90 people: 45 in each hundred. The
percentage stays the same; the count depends on the whole.

```figure
(if (< (said) 2) (text 160 90 "a percentage is a share" 'centre 'body 'bold))
(if (= (said) 1) (text 160 130 "200% means 2 times, not 200 more" 'centre 'small))
(if (>= (said) 2)
  (begin
    (nu1-hundred 40 50 10 45 'warm)
    (text 90 174 "45 of 100" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (nu1-hundred 180 50 10 45 'warm)
    (text 230 174 "45 more" 'centre 'small)
    (text 160 206 "45% of 200 = 90" 'centre 'body 'bold)))
```

---

## Pay rises and sales

Here is why percentages are so useful. A 10% pay rise means 10 more
for every 100 you earned.

If you earned 100 a day, you now earn 110. If you earned 300, you now
earn 330: three hundreds, and each one gets 10 more.

A 10% sale works the other way: 10 off every 100 of the price.

```figure
(still
  (nu1-hundred 40 50 10 100 'warm)
  (text 90 170 "100" 'centre 'small))
(rect 150 50 10 100 'cool)
(grid 150 50 1 10 10)
(text 155 170 "+10" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 240 90 "100 becomes 110" 'centre 'small)
    (text 240 114 "300 becomes 330" 'centre 'small)))
(if (>= (said) 2) (text 160 206 "a 10% sale: 10 off each 100" 'centre 'small 'bold))
```

---

## In short

Percent means out of 100. The whole of anything is 100%.

Half is 50%, a quarter is 25%, and the parts always add up to 100.

More than 100% means more than the whole: 200% is twice as much.

```figure
(still (text 160 70 "percent = out of 100" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 110 "half: 50%     a quarter: 25%" 'centre 'small)
    (text 160 132 "the parts add up to 100%" 'centre 'small)))
(if (>= (said) 2) (text 160 170 "200% = twice as much" 'centre 'body 'bold))
```
