# Quartiles and the interquartile range

```lesson
(objective "Find the lower and upper quartiles as the medians of the two halves of the data, leaving out the median when the count is odd, and the interquartile range between them.")
(standards "6.SP.B.5c")
(minutes 30)
(keywords "quartile" "interquartile range")
```

The median cuts the data into 2 halves; cutting each half again shows how spread out the middle of the data is.

The **quartiles** of a data set are the values that cut the ordered data into 4 parts with about the same number of values:

- the **lower quartile** (Q1) is the median of the lower half;
- the median is in the middle;
- the **upper quartile** (Q3) is the median of the upper half.

This course leaves out the median when it makes the halves, if the count is odd. Some books and calculators use other methods and can give slightly different quartiles.

```check
(choice
  (ask "What is the lower quartile?")
  (right "The median of the lower half of the ordered data")
  (wrong "The least value" "The least value is the bottom end. The lower quartile is the middle of the lower half.")
  (wrong "A quarter of the median" "It is not found by dividing. It is a value of the data's lower half: its median.")
  (hint "Quartiles are medians of halves."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.SP.B.5c: give quantitative measures of variability (interquartile range and/or mean absolute deviation)")
```

---

## An odd count

11 values in order: 2, 4, 5, 7, 8, 10, 11, 13, 14, 15, 18.

- The median is the 6th value: 10.
- Leave it out. The lower half is 2, 4, 5, 7, 8; its median is 5.
- The upper half is 11, 13, 14, 15, 18; its median is 14.

```figure
(number-line 30 290 180 0 20 1 5)
(m6p4-dots '(2 4 5 7 8 10 11 13 14 15 18) 'ink)
(line (nl-x 5) 120 (nl-x 5) 176 'cool 1.5)
(line (nl-x 10) 120 (nl-x 10) 176 'ink 2)
(line (nl-x 14) 120 (nl-x 14) 176 'cool 1.5)
(text (nl-x 5) 112 "Q1 = 5" 'centre 'small)
(text (nl-x 10) 92 "median 10" 'centre 'small)
(text (nl-x 14) 112 "Q3 = 14" 'centre 'small)
```

```check
(number
  (ask "Data: 3, 4, 4, 6, 8, 9, 12. What is the upper quartile?")
  (answer 9) (from "9")
  (wrong-if 8.5 "That keeps the median 6 in the upper half. This course leaves it out: the upper half is 8, 9, 12.")
  (wrong-if 12 "12 is the greatest value. The upper quartile is the middle of the upper half.")
  (hint "The median is 6. The upper half is 8, 9, 12."))
```

---

## The interquartile range

The **interquartile range** (IQR) is the upper quartile minus the lower quartile. It is the spread of the middle half of the data.

For the 11 values above: $14 - 5 = 9$.

```check
(number
  (ask "Data: 3, 4, 4, 6, 8, 9, 12. The lower quartile is 4 and the upper quartile is 9. What is the IQR?")
  (answer 5) (from "9 - 4")
  (wrong-if 9 "9 is the range, 12 - 3. The IQR uses the quartiles: 9 - 4.")
  (wrong-if 13 "That adds the quartiles. The IQR is their difference.")
  (hint "Q3 - Q1"))
```

---

## An even count

10 values in order: 3, 5, 6, 8, 9, 11, 12, 14, 15, 20.

- The median is halfway between the 5th and 6th values: $(9 + 11) ÷ 2 = 10$.
- No value is left out. The lower half is 3, 5, 6, 8, 9: Q1 = 6.
- The upper half is 11, 12, 14, 15, 20: Q3 = 14.
- IQR: $14 - 6 = 8$.

```check
(number
  (ask "Data: 10, 12, 12, 14, 16, 18, 20, 26. What is the lower quartile?")
  (answer 12) (from "(12 + 12) / 2")
  (wrong-if 10 "10 is the least value. The lower half is 10, 12, 12, 14; its median is (12 + 12) ÷ 2.")
  (wrong-if 15 "15 is the median of all 8 values. The lower quartile is the median of the lower half.")
  (hint "Lower half: 10, 12, 12, 14."))
```

---

## A worked example

```example
(example
  (problem "Find the quartiles and IQR of 21, 25, 18, 30, 27, 22, 35, 24, 28.")
  (step "In order: 18, 21, 22, 24, 25, 27, 28, 30, 35.")
  (step "9 values: the median is the 5th, 25. Leave it out.")
  (step "Lower half 18, 21, 22, 24: Q1 = (21 + 22) ÷ 2 = 21.5.")
  (step "Upper half 27, 28, 30, 35: Q3 = (28 + 30) ÷ 2 = 29.")
  (step "IQR = 29 - 21.5 = 7.5.")
  (answer "Q1 = 21.5, median 25, Q3 = 29, IQR 7.5."))
```

```check
(number
  (ask "Data: 10, 12, 12, 14, 16, 18, 20, 26. The lower quartile is 12. What is the upper quartile?")
  (answer 19) (from "(18 + 20) / 2")
  (wrong-if 20 "20 is one of the 2 middle values of the upper half 16, 18, 20, 26. Take halfway between 18 and 20.")
  (wrong-if 26 "26 is the greatest value.")
  (hint "Upper half: 16, 18, 20, 26."))
```

---

## Practice

```check
(number
  (ask "For 10, 12, 12, 14, 16, 18, 20, 26, with quartiles 12 and 19, what is the IQR?")
  (answer 7) (from "19 - 12")
  (wrong-if 16 "16 is the range, 26 - 10. The IQR is Q3 - Q1.")
  (hint "19 - 12 = ?"))
```

```check
(choice
  (ask "Why can the IQR be a better measure of variation than the range when there is an outlier?")
  (right "It uses the middle half of the data, so an outlier at one end hardly changes it.")
  (wrong "It is always greater than the range." "The IQR is never greater than the range. It measures only the middle half.")
  (wrong "It uses every value, like the mean." "The IQR uses only the quartiles. That is why an extreme value hardly moves it.")
  (hint "Which values does the IQR leave out?"))
```

The quartiles are the medians of the lower and upper halves, and the interquartile range is the upper quartile minus the lower.
