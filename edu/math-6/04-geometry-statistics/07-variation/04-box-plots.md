# Box plots

```lesson
(objective "Make and read a box plot from a five-number summary, and read the median, the quartiles, the range and the interquartile range from it.")
(standards "6.SP.B.4")
(minutes 30)
(keywords "box plot" "five-number summary")
```

Five numbers can sum up the whole spread of a data set, and you can draw them above a number line.

The **five-number summary** of a data set is its least value, lower quartile, median, upper quartile and greatest value.

For 2, 4, 5, 7, 8, 10, 11, 13, 14, 15, 18, it is: 2, 5, 10, 14, 18.

```check
(choice
  (ask "Which list is a five-number summary, in its usual order?")
  (right "Least value, lower quartile, median, upper quartile, greatest value")
  (wrong "Least value, mean, median, range, greatest value" "The mean and the range are not part of it. It uses the quartiles.")
  (wrong "The first 5 values of the data" "It is not the first values. It is 5 numbers that mark the ends, the quartiles and the middle.")
  (hint "The ends, the quartiles and the middle."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.SP.B.4: display numerical data in plots on a number line, including box plots")
```

---

## Drawing a box plot

A **box plot** shows a five-number summary above a number line:

- a box from the lower quartile to the upper quartile;
- a line across the box at the median;
- whiskers out to the least and the greatest values.

```figure
(number-line 30 290 190 0 20 1 5)
(m6p4-bp 130 2 5 10 14 18)
(text (nl-x 2) 108 "2" 'centre 'small)
(text (nl-x 5) 108 "5" 'centre 'small)
(text (nl-x 10) 108 "10" 'centre 'small)
(text (nl-x 14) 108 "14" 'centre 'small)
(text (nl-x 18) 108 "18" 'centre 'small)
(caption "Box plot of 2, 5, 10, 14, 18")
```

```check
(number
  (ask "In this box plot, where is the line inside the box?")
  (answer 10) (from "10")
  (wrong-if 9.5 "The line marks the median, a value of the summary, not the middle of the box. Here it is 10.")
  (wrong-if 5 "5 is the left edge of the box, the lower quartile.")
  (hint "The line in the box is the median."))
```

---

## Reading the range and IQR

- The whole plot, whisker to whisker, shows the range: $18 - 2 = 16$.
- The box shows the IQR: $14 - 5 = 9$.

About a quarter of the values lie in each whisker and in each part of the box, so the box holds about the middle half of the data.

```check
(number
  (ask "What is the interquartile range of this box plot?")
  (answer 9) (from "14 - 5")
  (wrong-if 16 "16 is the range, from whisker to whisker. The IQR is the length of the box: 14 - 5.")
  (wrong-if 4 "That is from the median to the upper quartile, 14 - 10. The IQR is the whole box, 14 - 5.")
  (hint "The box goes from 5 to 14."))
```

---

## A worked example

```example
(example
  (problem "Draw a box plot of 3, 5, 6, 8, 9, 11, 12, 14, 15, 20.")
  (step "Five-number summary: least 3, Q1 6, median 10, Q3 14, greatest 20.")
  (step "Draw a number line from 0 to 20 with even spaces.")
  (step "Draw a box from 6 to 14 with a line at 10.")
  (step "Draw whiskers from 6 down to 3 and from 14 up to 20.")
  (answer "The plot has a long right whisker: the top quarter of the data is spread out."))
```

```figure
(number-line 30 290 190 0 20 1 5)
(m6p4-bp 130 3 6 10 14 20)
(caption "Box plot of 3, 5, 6, 8, 9, 11, 12, 14, 15, 20")
```

```check
(number
  (ask "What is the range shown by this box plot?")
  (answer 17) (from "20 - 3")
  (wrong-if 8 "8 is the IQR, the length of the box. The range runs from whisker end to whisker end.")
  (hint "20 - 3 = ?"))
```

---

## Practice

Test scores of a class: least 55, lower quartile 70, median 78, upper quartile 85, greatest 98.

```figure
(number-line 30 290 190 50 100 5 10)
(m6p4-bp 130 55 70 78 85 98)
(caption "Test scores")
```

```check
(number
  (ask "What is the interquartile range of the test scores?")
  (answer 15) (from "85 - 70")
  (wrong-if 43 "43 is the range, 98 - 55. The IQR is the box: 85 - 70.")
  (hint "85 - 70 = ?"))
```

```check
(choice
  (ask "About what part of the class scored between 70 and 85?")
  (right "About half")
  (wrong "About a quarter" "70 to 85 is the whole box, from Q1 to Q3. Each part of the box holds about a quarter, so the box holds about half.")
  (wrong "All of them" "Some scored as low as 55 and some as high as 98, outside the box.")
  (hint "The box goes from the lower quartile to the upper quartile."))
```

```check
(choice
  (ask "What can you NOT read from this box plot?")
  (right "Each student's exact score")
  (wrong "The median" "The line in the box shows the median: 78.")
  (wrong "The highest score" "The right whisker ends at the highest score: 98.")
  (hint "A box plot shows only 5 numbers."))
```

A box plot draws the five-number summary: whiskers to the least and greatest values and a box from the lower to the upper quartile, split at the median.
