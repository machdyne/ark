# Summarizing data

```lesson
(objective "Summarize a data set in context with its number of observations, a measure of center and a measure of variation chosen for its shape, and any striking departures from the pattern.")
(standards "6.SP.B.5c" "6.SP.B.5d")
(minutes 30)
```

A good summary of data tells, in a few sentences, what was measured and what the data show.

A full summary says:

- how many observations, what was measured, how, and in which units;
- a measure of center and a measure of variation that fit the shape;
- the overall pattern, and any values that stand out from it.

For roughly symmetric data, use the mean and the MAD. For skewed data or data with outliers, use the median and the IQR. These are the usual choices, not rules for every case.

```check
(choice
  (ask "Which pair of measures usually fits skewed data with an outlier?")
  (right "The median and the interquartile range")
  (wrong "The mean and the mean absolute deviation" "Both use every value, so an outlier pulls them. The median and IQR use the middle of the data.")
  (wrong "The range and the greatest value" "Both depend on the ends, where the outlier is.")
  (hint "Which measures ignore how far out the ends are?"))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.SP.B.5c and 6.SP.B.5d: summarize numerical data sets in relation to their context; relate the choice of measures of center and variability to the shape of the data distribution")
```

---

## Symmetric data

A class measured 8 seedlings with a ruler, in centimeters: 12, 14, 15, 16, 16, 17, 18, 20.

```figure
(number-line 30 290 190 10 22 1 2)
(m6p4-dots '(12 14 15 16 16 17 18 20) 'ink)
(text 160 222 "seedling height (cm)" 'centre 'small)
```

The plot is symmetric around 16. The sum is 128, so the mean is $128 ÷ 8 = 16$ cm.

```check
(text
  (ask "The distances from the mean 16 are 4, 2, 1, 0, 0, 1, 2, 4. What is the MAD, in cm? Write a decimal.")
  (accept "1.75") (accept "1.750") (accept "1.75 cm")
  (true "(4 + 2 + 1 + 0 + 0 + 1 + 2 + 4) / 8 = 1.75")
  (wrong-if "14" "14 is the sum of the distances. Divide by the 8 values.")
  (wrong-if "2" "Check the division: 14 ÷ 8 = 1.75.")
  (hint "Sum of distances: 14.")
  (hint "14 ÷ 8 = ?"))
```

---

## Data with an outlier

10 students wrote down their minutes of exercise yesterday: 20, 25, 30, 30, 35, 40, 40, 45, 50, 125.

```figure
(number-line 20 300 190 0 130 5 20)
(m6p4-dots '(20 25 30 30 35 40 40 45 50 125) 'ink)
(text 160 222 "minutes of exercise" 'centre 'small)
```

125 is an outlier, far from the cluster from 20 to 50. The mean is $440 ÷ 10 = 44$ minutes, more than 7 of the 10 values.

```check
(number
  (ask "What is the median?")
  (answer 37.5) (unit "minutes") (from "(35 + 40) / 2")
  (wrong-if 44 "44 is the mean, pulled up by the 125. The median is halfway between the 5th and 6th values.")
  (wrong-if 35 "35 is the 5th value. With 10 values, the median is halfway between the 5th and 6th: 35 and 40.")
  (hint "The 5th and 6th values are 35 and 40."))
```

```check
(number
  (ask "Lower half 20, 25, 30, 30, 35; upper half 40, 40, 45, 50, 125. What is the IQR?")
  (answer 15) (unit "minutes") (from "45 - 30")
  (wrong-if 105 "105 is the range, 125 - 20. The IQR is Q3 - Q1.")
  (hint "Q1 = 30 and Q3 = 45."))
```

---

## A worked example

```example
(example
  (problem "Write a summary of the exercise data.")
  (step "Observations: 10 students wrote down their minutes of exercise yesterday.")
  (step "Shape: most values cluster from 20 to 50; 125 is an outlier.")
  (step "Center: with the outlier, use the median, 37.5 minutes.")
  (step "Variation: use the IQR, 15 minutes.")
  (answer "10 students reported their minutes of exercise yesterday. Most did 20 to 50 minutes, with a median of 37.5 and an IQR of 15. One student reported 125 minutes, far above the rest: worth checking."))
```

```check
(choice
  (ask "Which summary of the seedling data is best?")
  (right "8 seedlings, measured with a ruler in cm, have a mean height of 16 cm and a MAD of 1.75 cm, symmetric with no outliers.")
  (wrong "The seedlings are 16 cm tall." "Not every seedling is 16 cm. A summary needs the count, a measure of variation and the shape too.")
  (wrong "8 seedlings have a median of 16 and a range of 8." "Those are true, but the summary leaves out how they were measured, the units and the shape.")
  (hint "Look for count, units, center, variation and shape."))
```

---

## Practice

```check
(choice
  (ask "Prices of 9 bikes are skewed right, with one very high price. Which pair should the summary give?")
  (right "The median and the IQR")
  (wrong "The mean and the MAD" "The very high price pulls both the mean and the MAD up. The median and IQR resist it.")
  (hint "Skewed data with an outlier."))
```

```check
(choice
  (ask "A summary says: \"The mean is 52.\" What is missing?")
  (right "The count, what was measured and its units, a measure of variation, and the shape")
  (wrong "Nothing: the mean says it all." "One number cannot tell how many values there are, what they measure, or how they vary.")
  (wrong "Only the units" "Units help, but the summary also needs the count, a measure of variation and the shape.")
  (hint "Think of all the parts of a full summary."))
```

To summarize data, give the count and context, a center and a variation that suit the shape, and any values that stand out.
