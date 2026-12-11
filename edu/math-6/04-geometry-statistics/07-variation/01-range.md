# The range

```lesson
(objective "Explain a measure of variation as one number that tells how much the values vary, and find the range as the greatest value minus the least.")
(standards "6.SP.A.3")
(minutes 20)
(keywords "measure of variation" "range (of data)")
```

Two data sets can have the same center but vary in very different ways: one number can tell how much.

Two groups of 5 friends counted their pencils. Both groups have a mean of 6.

```figure
(number-line 40 280 100 0 12 1 2)
(m6p4-dots '(5 6 6 6 7) 'ink)
(text 20 40 "Group A" 'small)
(number-line 40 280 200 0 12 1 2)
(m6p4-dots '(2 4 6 8 10) 'ink)
(text 20 150 "Group B" 'small)
(caption "Pencils each friend has")
```

A **measure of variation** is one number that tells how much the values of a data set vary. A measure of center tells where the data are; a measure of variation tells how spread out they are.

```check
(choice
  (ask "Both groups have a mean of 6. What would a measure of variation show?")
  (right "Group B's values vary more than Group A's.")
  (wrong "Both groups vary the same, since their means are equal." "A mean is a measure of center. Data with the same center can be spread out very differently.")
  (wrong "Group A has more pencils." "Both groups have 30 pencils in all. Variation is about how far apart the values are.")
  (hint "Look at how far apart the dots are in each group."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.SP.A.3: a measure of variation describes how its values vary with a single number")
```

---

## The range

The **range** of a data set is its greatest value minus its least value.

Group A: $7 - 5 = 2$. Group B: $10 - 2 = 8$. The greater range shows that Group B varies more.

```check
(number
  (ask "Points in 7 games: 12, 8, 15, 10, 21, 9, 14. What is the range?")
  (answer 13) (unit "points") (from "21 - 8")
  (wrong-if 4 "That subtracts the first two values as written, 12 - 8. The range uses the greatest, 21, and the least, 8.")
  (wrong-if 29 "That adds 21 + 8. The range is the difference: 21 - 8.")
  (hint "Greatest: 21. Least: 8."))
```

---

## Decimals

```check
(text
  (ask "Rain on 5 days, in inches: 3.5, 4, 2.5, 5, 6. What is the range? Write a decimal.")
  (accept "3.5") (accept "3.50") (accept "3.5 in") (accept "3.5 inches")
  (true "6 - 2.5 = 3.5")
  (wrong-if "2.5" "2.5 is the least value. The range is greatest minus least: 6 - 2.5.")
  (wrong-if "2.5 to 6" "That gives the least and greatest values. The range is one number: their difference.")
  (hint "6 - 2.5 = ?"))
```

---

## A worked example

```example
(example
  (problem "Trips to school, in minutes: 5, 6, 6, 7, 7, 8, 8, 8, 9, 10, 25. Find the range with and without the 25.")
  (step "With 25: 25 - 5 = 20 minutes.")
  (step "Without 25: 10 - 5 = 5 minutes.")
  (step "One outlier made the range 4 times as large.")
  (answer "The range is 20 minutes with the outlier and 5 minutes without it."))
```

```check
(choice
  (ask "What does the worked example show about the range?")
  (right "It uses only 2 values, so one outlier can change it a lot.")
  (wrong "It is not changed by outliers." "The range uses the greatest value. When an outlier is the greatest value, the range grows with it.")
  (wrong "It is the same as the median." "The median is a measure of center. The range measures how far apart the ends are.")
  (hint "Which 2 values does the range use?"))
```

---

## Practice

```check
(number
  (ask "Heights of 6 plants, in cm: 18, 25, 21, 30, 19, 24. What is the range?")
  (answer 12) (unit "cm") (from "30 - 18")
  (wrong-if 6 "6 is the number of plants. The range is greatest minus least.")
  (wrong-if 7 "That subtracts the first value from the second as written, 25 - 18. Find the greatest and least first.")
  (hint "Greatest: 30. Least: 18."))
```

```check
(choice
  (ask "Class A's test scores have a range of 10. Class B's have a range of 35. What does that tell you?")
  (right "Class B's scores are more spread out.")
  (wrong "Class B did better on the test." "The range says nothing about which class scored higher, only how spread out the scores are.")
  (wrong "Class B has more students." "The range does not count students. It is greatest minus least.")
  (hint "Range is a measure of variation."))
```

A measure of variation tells how much data vary; the range is the greatest value minus the least.

# Lecture

## Two groups of friends

Two groups of 5 friends count their pencils. In Group A, the friends
have 5, 6, 6, 6 and 7 pencils.

In Group B, they have 2, 4, 6, 8 and 10 pencils.

Look at the two dot plots. They are not alike at all. Group A is
bunched up. Group B is spread out.

```figure
(number-line 40 280 100 0 12 1 2)
(m6p4-dots '(5 6 6 6 7) 'ink)
(text 20 40 "Group A" 'small 'bold)
(if (>= (said) 1)
  (begin
    (number-line 40 280 200 0 12 1 2)
    (m6p4-dots '(2 4 6 8 10) 'ink)
    (text 20 150 "Group B" 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 300 40 "bunched" 'right 'small)
    (text 300 150 "spread out" 'right 'small)))
```

---

## The same center

Here is the odd thing. Both groups have 30 pencils in all. Shared out
equally, that is 6 each, so both groups have a mean of 6. And in both
groups, the middle value, the median, is 6 too.

So a measure of center says the two groups are alike. But you can see
they are not.

You need another kind of number: one that tells how spread out the
values are.

```figure
(number-line 40 280 100 0 12 1 2)
(m6p4-dots '(5 6 6 6 7) 'ink)
(number-line 40 280 200 0 12 1 2)
(m6p4-dots '(2 4 6 8 10) 'ink)
(text 20 40 "Group A" 'small 'bold)
(text 20 150 "Group B" 'small 'bold)
(line (nl-x 6) 40 (nl-x 6) 205 'cool 1.5)
(text (nl-x 6) 30 "median 6" 'centre 'small 'bold)
(if (>= (said) 2) (text 300 130 "how spread out?" 'right 'small 'bold))
```

---

## A measure of variation

A measure of variation is one number that tells how much the values
vary.

A measure of center tells where the data are. A measure of variation
tells how spread out they are.

The simplest measure of variation is the range.

```figure
(text 160 60 "measure of variation:" 'centre 'body 'bold)
(text 160 85 "how much the values vary" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 160 130 "center: where" 'centre 'body)
    (text 160 155 "variation: how spread out" 'centre 'body)))
(if (>= (said) 2) (text 160 205 "the range" 'centre 'big 'bold))
```

---

## The range

The range of a data set is its greatest value minus its least value.

For Group A, 7 minus 5 is 2. For Group B, 10 minus 2 is 8.

Group B has the greater range. That matches what you see: Group B
varies more.

```figure
(number-line 40 280 100 0 12 1 2)
(m6p4-dots '(5 6 6 6 7) 'ink)
(number-line 40 280 200 0 12 1 2)
(m6p4-dots '(2 4 6 8 10) 'ink)
(text 20 40 "Group A" 'small 'bold)
(text 20 150 "Group B" 'small 'bold)
(if (>= (said) 1)
  (begin
    (m6p1-over (nl-x 5) (nl-x 7) 80 "7 - 5 = 2")
    (m6p1-over (nl-x 2) (nl-x 10) 180 "10 - 2 = 8")))
(if (>= (said) 2) (text 300 230 "B varies more" 'right 'small 'bold))
```

---

## Watch it spread

Now watch a set of values spread out and bunch up again. The center
stays at 6.

As the ends move apart, the range grows. As they come together, it
shrinks.

The range measures the distance from one end of the data to the other.

```figure
(define s (+ 0.5 (* 2 (+ 1 (sin (* 0.9 (seconds)))))))
(number-line 40 280 160 0 12 1 2)
(m6p4-dots (list (- 6 s) (- 6 (/ s 2)) 6 (+ 6 (/ s 2)) (+ 6 s)) 'ink)
(m6p1-over (nl-x (- 6 s)) (nl-x (+ 6 s)) 140 (string-append "range " (fmt (* 2 s) 1)))
(if (>= (said) 2) (text 160 210 "one end to the other" 'centre 'body 'bold))
```

---

## Find the ends first

Here is a common slip. Points in 7 games: 12, 8, 15, 10, 21,
9, 14. Some people subtract the first two numbers, 12 minus 8.

But the range uses the greatest value and the least value. Find them
first. The greatest is 21. The least is 8.

21 minus 8 is 13. And it is a minus, not a plus: 21 plus 8 is not the
range.

```figure
(text 160 50 "12, 8, 15, 10, 21, 9, 14" 'centre 'body 'bold)
(if (>= (said) 0) (text 160 85 "12 - 8 = 4 ?  no" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 125 "greatest: 21     least: 8" 'centre 'body)))
(if (>= (said) 2) (text 160 175 "21 - 8 = 13 points" 'centre 'big 'bold))
```

---

## A far-off value

The range uses only two values: the greatest and the least. So one
far-off value can change it a lot.

Trips to school take 5, 6, 6, 7, 7, 8, 8, 8, 9 and 10 minutes. Then one
day, the trip takes 25 minutes.

Without the 25, the range is 10 minus 5, which is 5. With it, the range
is 25 minus 5, which is 20. One value made it 4 times as big.

```figure
(number-line 30 290 170 0 26 1 5)
(m6p4-dots (if (>= (said) 1) '(5 6 6 7 7 8 8 8 9 10 25) '(5 6 6 7 7 8 8 8 9 10)) 'ink)
(text 160 205 "minutes to school" 'centre 'small)
(if (>= (said) 2)
  (begin
    (m6p1-over (nl-x 5) (nl-x 10) 100 "5")
    (m6p1-over (nl-x 5) (nl-x 25) 70 "20")))
```

---

## What the range does not say

The range tells you how spread out the data are. It does not tell you
which data set has bigger values.

Say Class A's test scores have a range of 10, and Class B's have a
range of 35. Class B's scores are more spread out.

That does not mean Class B did better. It only means their scores are
farther apart.

```figure
(text 160 60 "range: how spread out" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 160 110 "Class A: range 10" 'centre 'body)
    (text 160 135 "Class B: range 35" 'centre 'body)))
(if (>= (said) 2) (text 160 190 "not: who did better" 'centre 'body 'bold))
```

---

## In short

A measure of variation is one number that tells how much the values
vary.

The range is the greatest value minus the least value. Find those two
first.

Because it uses only two values, one far-off value can change the range
a lot.

```figure
(number-line 40 280 150 0 12 1 2)
(m6p4-dots '(2 4 6 8 10) 'ink)
(if (>= (said) 1) (m6p1-over (nl-x 2) (nl-x 10) 130 "10 - 2 = 8"))
(text 160 50 "how much the values vary" 'centre 'body 'bold)
(if (>= (said) 2) (text 160 200 "only two values count" 'centre 'small 'bold))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.SP.A.3: a measure of variation describes how its values vary with a single number")
```
