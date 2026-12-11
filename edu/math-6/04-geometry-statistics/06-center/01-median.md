# The median

```lesson
(objective "Explain a measure of center as one number that sums up a data set, and find the median of a data set with an odd number of values.")
(standards "6.SP.A.3" "6.SP.B.5c")
(minutes 25)
(keywords "measure of center" "median")
```

One number can sum up where the values of a data set center: here is one such number, the middle value.

A **measure of center** is one number that sums up all the values of a data set. It tells a typical value, near the center of the distribution.

```check
(choice
  (ask "What does a measure of center tell you about a data set?")
  (right "One number that sums up all the values, near their center")
  (wrong "How spread out the values are" "That is spread. A measure of center tells where the values center, not how far apart they are.")
  (wrong "How many observations there are" "That is the count. A measure of center is a typical value of the data.")
  (hint "Think of the word center."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.SP.A.3: a measure of center for a numerical data set summarizes all of its values with a single number")
```

---

## The median

The **median** is the middle value when the values are put in order from least to greatest.

A team scored these points in 7 games: 12, 8, 15, 10, 21, 9, 14.

In order: 8, 9, 10, 12, 14, 15, 21.

There are 3 values below 12 and 3 above it. So the median is 12 points.

```figure
(number-line 30 290 190 5 25 1 5)
(m6p4-dots '(8 9 10 12 14 15 21) 'ink)
(line (nl-x 12) 120 (nl-x 12) 182 'cool 1.5)
(text (nl-x 12) 112 "median 12" 'centre 'small)
(text 160 222 "points scored" 'centre 'small)
```

```check
(choice
  (ask "Why must you put the values in order first?")
  (right "The median is the middle of the values in order; the middle of the list as written can be any value.")
  (wrong "You do not need to: the middle of the list as written is the median." "As written, the 4th value is 10. In order, the middle value is 12.")
  (hint "Compare the 4th value as written and in order."))
```

---

## Find the median

With an odd number of values, exactly one value is in the middle. Cross off the least and the greatest, one pair at a time, until one is left.

```check
(number
  (ask "Find the median of 3, 7, 2, 9, 5, 5, 8, 4, 6.")
  (answer 5) (from "5")
  (wrong-if 5.5 "That is halfway between 2 and 9. The median is the middle value in order, not halfway between the ends.")
  (hint "In order: 2, 3, 4, 5, 5, 6, 7, 8, 9.")
  (hint "9 values: the 5th one is the middle."))
```

---

## A worked example

```example
(example
  (problem "5 bean plants are 14, 11, 17, 12 and 20 cm tall. Find the median height.")
  (step "Put them in order: 11, 12, 14, 17, 20.")
  (step "5 values: the middle one is the 3rd.")
  (step "The 3rd value is 14.")
  (answer "The median height is 14 cm."))
```

Now one for you.

```check
(number
  (ask "Find the median of 31, 25, 40, 28, 33.")
  (answer 31) (from "31")
  (wrong-if 40 "40 is the middle of the list as written. In order: 25, 28, 31, 33, 40.")
  (wrong-if 32.5 "That is halfway between 25 and 40. The median is the middle value of the ordered list.")
  (hint "Order them first."))
```

---

## Practice

```figure
(number-line 30 290 190 0 10 1 1)
(m6p4-dots '(1 2 2 3 3 3 3 4 4 4 5 5 6 6 8) 'ink)
(text 160 222 "books read last month" 'centre 'small)
```

```check
(number
  (ask "This dot plot shows 15 values. What is the median?")
  (answer 4) (unit "books") (from "4")
  (wrong-if 3 "3 has the tallest stack, but the median is the middle value: the 8th of 15.")
  (wrong-if 5 "5 is halfway along the number line. Count dots from the left to the 8th dot.")
  (hint "The middle of 15 values is the 8th.")
  (hint "Count dots from the left: 1, then 2 at 2, then 4 at 3 ... which value holds the 8th?"))
```

```check
(number
  (ask "Times to run a lap, in seconds: 72, 68, 75, 70, 81, 69, 74. What is the median?")
  (answer 72) (unit "seconds") (from "72")
  (wrong-if 70 "70 is the 4th value as written. In order: 68, 69, 70, 72, 74, 75, 81.")
  (hint "Order the 7 times; the 4th is the middle."))
```

A measure of center sums up a data set in one number; the median is the middle value of the data in order.

# Lecture

## How many points?

A school team played 7 games. It scored 12, 8, 15, 10, 21, 9 and 14
points.

Someone asks: about how many points does the team score in a game?

You could read out all 7 numbers. But it would help to have one number
that sums them up.

```figure
(text 160 50 "12, 8, 15, 10, 21, 9, 14" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 100 "about how many a game?" 'centre 'body))
(if (>= (said) 2) (text 160 160 "one number to sum them up" 'centre 'body 'bold))
```

---

## A measure of center

One number that sums up all the values of a data set is called a
measure of center.

It tells you a typical value, near the middle of the data.

There is more than one measure of center. In this lesson, you meet the
median.

```figure
(number-line 30 290 170 5 25 1 5)
(m6p4-dots '(8 9 10 12 14 15 21) 'ink)
(if (>= (said) 1)
  (begin
    (rect (nl-x 9.5) 126 (- (nl-x 14.5) (nl-x 9.5)) 6 'cool)
    (text 160 116 "typical values" 'centre 'small)))
(if (>= (said) 2) (text 160 50 "the median" 'centre 'big 'bold))
(text 160 205 "points scored" 'centre 'small)
```

---

## The middle value

The median is the middle value, when the values are in order from
least to greatest.

So first, put the points in order: 8, 9, 10, 12, 14, 15, 21.

There are 3 values below 12, and 3 above it. So the median is 12
points.

```figure
(define vals (if (>= (said) 1) '("8" "9" "10" "12" "14" "15" "21") '("12" "8" "15" "10" "21" "9" "14")))
(for-range 0 7 (lambda (i) (text (+ 40 (* 40 i)) 90 (list-ref vals i) 'centre 'body 'bold)))
(text 160 50 (if (>= (said) 1) "in order" "as written") 'centre 'small)
(if (>= (said) 2)
  (begin
    (ring 160 85 16 'ink 2)
    (text 80 130 "3 below" 'centre 'small)
    (text 240 130 "3 above" 'centre 'small)
    (text 160 180 "median: 12" 'centre 'big 'bold)))
```

---

## Cross off pairs

Here is a handy way to find the middle. Cross off the least and the
greatest values together.

Then cross off the next least and the next greatest. Keep going, one
pair at a time.

With an odd number of values, exactly one is left. That is the median.

```figure
(define vals '("8" "9" "10" "12" "14" "15" "21"))
(define k (if (>= (said) 1) (min 3 (floor (/ (seconds) 1.2))) (if (>= (said) 0) 1 0)))
(for-range 0 7 (lambda (i) (text (+ 40 (* 40 i)) 100 (list-ref vals i) 'centre 'body 'bold)))
(for-range 0 k (lambda (j)
  (line (+ 28 (* 40 j)) 96 (+ 52 (* 40 j)) 96 'bad 2)
  (line (+ 28 (* 40 (- 6 j))) 96 (+ 52 (* 40 (- 6 j))) 96 'bad 2)))
(if (>= (said) 2) (text 160 170 "one left: the median" 'centre 'body 'bold))
```

---

## On a dot plot

On a dot plot, each dot is one value. The dots are already in order,
from left to right.

Count in from both ends. The middle dot of these 7 is the 4th one. It
sits at 12.

```figure
(number-line 30 290 190 5 25 1 5)
(m6p4-dots '(8 9 10 12 14 15 21) 'ink)
(text 160 222 "points scored" 'centre 'small)
(if (>= (said) 1)
  (begin
    (line (nl-x 12) 120 (nl-x 12) 182 'cool 1.5)
    (text (nl-x 12) 112 "median 12" 'centre 'small 'bold)))
```

---

## Two traps

The first trap is to skip ordering. As written, the 4th number is 10.
But the median is 12. The middle of a messy list can be any value.

The second trap is to go halfway between the least and the greatest.
Halfway between 8 and 21 is 14 and a half. That is not the median
either.

The median is the middle value of the list in order.

```figure
(text 160 40 "12, 8, 15, 10, 21, 9, 14" 'centre 'body)
(if (>= (said) 0)
  (begin
    (ring 160 36 14 'bad 2)
    (text 160 70 "4th as written: 10, not the median" 'centre 'small)))
(if (>= (said) 1)
  (begin
    (number-line 30 290 150 5 25 1 5)
    (m6p4-dots '(8 9 10 12 14 15 21) 'ink)
    (nl-mark 14.5 'bad "")
    (text (nl-x 14.5) 180 "halfway: 14.5" 'centre 'small)))
(if (>= (said) 2) (text 160 220 "the median is 12" 'centre 'body 'bold))
```

---

## One big game

Here is something useful about the median. Say the team had one amazing
game, and scored 50 instead of 21.

The order is still 8, 9, 10, 12, 14, 15, then 50. The middle value is
still 12.

One very big or very small value hardly moves the median. That makes it
a good typical value.

```figure
(define big (if (>= (said) 0) (+ 21 (* 29 (* 0.5 (+ 1 (sin (* 1.2 (seconds))))))) 21))
(number-line 30 290 170 5 55 1 10)
(m6p4-dots (list 8 9 10 12 14 15 big) 'ink)
(line (nl-x 12) 100 (nl-x 12) 162 'cool 1.5)
(text (nl-x 12) 92 "median 12" 'centre 'small 'bold)
(text (nl-x big) 140 (fmt big 0) 'centre 'small)
(if (>= (said) 2) (text 160 210 "the median hardly moves" 'centre 'body 'bold))
```

---

## An example, slowly

Five bean plants are 14, 11, 17, 12 and 20 centimeters tall. What is
the median height?

First, put them in order: 11, 12, 14, 17, 20.

There are 5 values, so the middle one is the 3rd. Two are below it,
and two are above.

The 3rd value is 14. So the median height is 14 centimeters.

```figure
(text 160 40 "14, 11, 17, 12, 20" 'centre 'body)
(if (>= (said) 1) (text 160 90 "11, 12, 14, 17, 20" 'centre 'big 'bold))
(if (>= (said) 2) (ring 160 84 18 'ink 2))
(if (>= (said) 2) (text 160 130 "2 below, 2 above" 'centre 'small))
(if (>= (said) 3) (text 160 190 "median: 14 cm" 'centre 'big 'bold))
```

---

## In short

A measure of center is one number that sums up a data set.

The median is one measure of center. It is the middle value, when the
values are in order.

Order first. Then find the middle, or cross off pairs from the ends.

```figure
(text 160 50 "median: the middle value" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 90 "8, 9, 10, 12, 14, 15, 21" 'centre 'body))
(if (>= (said) 1) (ring 151 85 16 'ink 2))
(if (>= (said) 2) (text 160 150 "order first" 'centre 'big 'bold))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.SP.A.3: a measure of center for a numerical data set summarizes all of its values with a single number")
```
