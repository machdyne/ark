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
