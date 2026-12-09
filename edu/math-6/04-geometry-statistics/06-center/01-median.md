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
