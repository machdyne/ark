# Histograms

```lesson
(objective "Make and read a histogram with equal intervals, and say what it shows and what it hides, such as the single values.")
(standards "6.SP.B.4")
(minutes 30)
(keywords "histogram" "frequency (in data)")
```

When a data set has many different values, you can count them in equal intervals and draw the counts as bars.

20 students' test scores:

62, 65, 68, 71, 73, 74, 76, 78, 79, 81, 82, 84, 85, 85, 87, 88, 90, 93, 95, 98

The **frequency** of an interval is how many values fall in it. In 60-69 there are 3 scores: 62, 65 and 68. So its frequency is 3.

```check
(number
  (ask "What is the frequency of the interval 90-99?")
  (answer 4) (unit "scores") (from "4")
  (wrong-if 90 "90 is a score, the start of the interval. The frequency counts the scores in it.")
  (wrong-if 3 "Count again: 90, 93, 95 and 98 are all in 90-99.")
  (hint "Count the scores from 90 to 99."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.SP.B.4: display numerical data in plots on a number line, including histograms")
```

---

## Drawing a histogram

A **histogram** shows the frequency of each interval as a bar. The intervals are equal in width and the bars touch, because the intervals follow each other along the number line.

```figure
(m6p4-hist 70 40 220 150 8 2 '("60-69" "70-79" "80-89" "90-99") '(3 6 7 4))
(text 40 26 "number of students" 'small)
(text 180 228 "score" 'centre 'small)
```

Each interval is 10 points wide. A score of 70 goes in 70-79, not in 60-69.

```check
(number
  (ask "How many students scored from 80 to 89?")
  (answer 7) (unit "students") (from "7")
  (wrong-if 6 "6 is the bar for 70-79. Read the bar above 80-89.")
  (hint "Read the height of the bar over 80-89 on the scale at the left."))
```

---

## A histogram is not a bar chart

A bar chart's bars stand apart and name categories, such as colors or pets. A histogram's bars stand for number intervals, in order, so they touch.

```check
(number
  (ask "How many students scored 80 or more?")
  (answer 11) (unit "students") (from "7 + 4")
  (wrong-if 7 "7 is only 80-89. Scores of 90-99 are also 80 or more.")
  (hint "Add the bars for 80-89 and 90-99."))
```

---

## What it hides

A histogram shows the shape of the data, but not the single values. From the bar for 60-69, you know 3 scores are in it, but not which ones.

So you cannot read the median or the mean exactly. You can only say which interval holds the median: here the 10th and 11th scores are in 80-89.

```check
(choice
  (ask "From the histogram alone, what can you tell about the lowest score?")
  (right "It is somewhere from 60 to 69.")
  (wrong "It is 60." "The bar shows 3 scores in 60-69, not their values. The lowest is in that interval, but not always 60.")
  (wrong "It is 69." "The histogram does not show single values. The lowest score is somewhere from 60 to 69.")
  (hint "What does one bar tell you?"))
```

---

## A worked example

```example
(example
  (problem "Minutes 10 students read: 12, 25, 31, 8, 19, 27, 35, 22, 14, 29. Make a frequency table for intervals 0-9, 10-19, 20-29, 30-39.")
  (step "0-9: 8. Frequency 1.")
  (step "10-19: 12, 19, 14. Frequency 3.")
  (step "20-29: 25, 27, 22, 29. Frequency 4.")
  (step "30-39: 31, 35. Frequency 2.")
  (step "Check: 1 + 3 + 4 + 2 = 10 values.")
  (answer "Frequencies 1, 3, 4, 2: draw 4 touching bars of these heights."))
```

```figure
(m6p4-hist 70 40 220 150 5 1 '("0-9" "10-19" "20-29" "30-39") '(1 3 4 2))
(text 40 26 "number of students" 'small)
(text 180 228 "minutes read" 'centre 'small)
```

```check
(number
  (ask "Which interval's bar is tallest in that histogram? Type its first number.")
  (answer 20) (from "20")
  (wrong-if 30 "30-39 has 2 values. 20-29 has 4.")
  (wrong-if 10 "10-19 has 3 values. 20-29 has 4.")
  (hint "Find the greatest frequency."))
```

---

## Practice

```check
(number
  (ask "In the test-score histogram, what percent of the 20 students scored 90-99?")
  (answer 20) (unit "%") (from "4 / 20 * 100")
  (wrong-if 4 "4 is the number of students. As a percent of 20: 4 ÷ 20 = 0.2 = 20%.")
  (hint "4 out of 20 = ? out of 100"))
```

```check
(choice
  (ask "Which question can a histogram of heights answer exactly?")
  (right "How many people have heights in each interval")
  (wrong "What the median height is" "A histogram hides the single values, so the median can only be placed in an interval.")
  (wrong "Who is the tallest person" "A histogram shows counts, not names or single heights.")
  (hint "What do the bar heights show?"))
```

A histogram shows the frequency of each equal interval with touching bars; it shows the shape but hides the single values.
