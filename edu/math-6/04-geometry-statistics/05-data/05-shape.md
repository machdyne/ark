# The shape of a distribution

```lesson
(objective "Describe a distribution's shape with clusters, gaps, peaks and outliers, and tell symmetric from skewed distributions.")
(standards "6.SP.A.2" "6.SP.B.5c")
(minutes 30)
(keywords "cluster (in data)" "outlier" "symmetric (distribution)" "skewed")
```

A few words describe the shape of a distribution: where values group, where none are, and which side is longer.

11 students timed their trip to school, in minutes:

```figure
(number-line 20 300 190 0 30 1 5)
(m6p4-dots '(5 6 6 7 7 8 8 8 9 10 25) 'ink)
(text 160 222 "minutes to get to school" 'centre 'small)
```

A **cluster** is a group of values close together. Most of these times form a cluster from 5 to 10 minutes.

A **gap** is a part of the number line with no values between other values. There is a gap from 10 to 25.

```check
(choice
  (ask "Where is the gap in this dot plot?")
  (right "Between 10 and 25 minutes")
  (wrong "Between 0 and 5 minutes" "No one took less than 5 minutes, but a gap lies between values. Nothing is to the left of 5.")
  (wrong "Between 5 and 10 minutes" "That is the cluster, where most values are.")
  (hint "Look for an empty stretch with dots on both sides."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.SP.A.2 and 6.SP.B.5c: describe a distribution by its overall shape; describe any overall pattern and any striking deviations from the overall pattern")
```

---

## Outliers

An **outlier** is a value far from the rest of the data. 25 minutes is an outlier: it is far from the cluster.

An outlier may be a mistake, or something real: maybe that student walked a long way round. Check it before you use it.

```check
(choice
  (ask "Which value in the trip data is an outlier?")
  (right "25")
  (wrong "8" "8 has the most dots, in the middle of the cluster. An outlier is far from the rest.")
  (wrong "5" "5 is the least value, but it is right next to the others, at 6 and 7.")
  (hint "Which dot stands alone?"))
```

---

## Peaks

A **peak** is a value with more dots than the values around it, the top of a hill in the dot plot.

```check
(number
  (ask "Which value is the peak of the trip data?")
  (answer 8) (unit "minutes") (from "8")
  (wrong-if 3 "3 is how many dots are at the peak. The peak is the value under them.")
  (wrong-if 25 "25 is the outlier, with only 1 dot. The peak has the tallest stack.")
  (hint "Find the tallest stack of dots."))
```

---

## Symmetric

A distribution is **symmetric** when its left half and its right half are about mirror images.

```figure
(number-line 40 280 190 0 6 1 1)
(m6p4-dots '(1 2 2 3 3 3 4 4 5) 'ink)
(caption "A symmetric distribution: 1, 2, 3, 2, 1 dots")
```

The stacks are 1, 2, 3, 2 and 1 tall. Fold the plot at 3, and the two halves match.

```check
(choice
  (ask "Is a dot plot with stacks of 2, 4, 2 dots over 6, 7, 8 symmetric?")
  (right "Yes: fold it at 7, and the 2 sides match.")
  (wrong "No: the middle stack is taller." "A tall middle is fine. Symmetric says the left side mirrors the right side.")
  (hint "Compare the stacks at 6 and at 8."))
```

---

## Skewed

A distribution is **skewed** when its values pile up on one side and stretch out in a long tail on the other side. If the tail is on the right, it is skewed right; on the left, skewed left.

```figure
(number-line 40 280 190 0 8 1 1)
(m6p4-dots '(1 1 1 1 2 2 2 3 3 4 5 7) 'ink)
(caption "Pets in 12 homes: skewed right")
```

Most of these 12 homes have 1 to 3 pets, and a few stretch out to 4, 5 and 7: a tail on the right.

```check
(choice
  (ask "Test scores pile up near 90 and 100, with a few scores stretching down to 40. How is this distribution skewed?")
  (right "Skewed left: the long tail is toward the low scores, on the left.")
  (wrong "Skewed right: most scores are on the right." "The name comes from the tail, not the pile. The tail stretches left, toward 40.")
  (wrong "It is symmetric." "One side has a long tail and the other does not, so the halves do not match.")
  (hint "Which side has the long tail?"))
```

---

## A worked example

```example
(example
  (problem "Describe the shape of the trip-to-school data.")
  (step "Cluster: most values are from 5 to 10 minutes.")
  (step "Peak: 8 minutes.")
  (step "Gap: nothing between 10 and 25.")
  (step "Outlier: 25 minutes, far from the rest.")
  (answer "Most trips cluster from 5 to 10 minutes with a peak at 8, and one outlier at 25 after a gap."))
```

```check
(choice
  (ask "Suppose the student who wrote 25 minutes really took 9 minutes. Would the data still have an outlier?")
  (right "No: every value would be in the cluster from 5 to 10.")
  (wrong "Yes: 10 would be the new outlier." "10 sits right next to 9. An outlier is far from the rest, not just the greatest value.")
  (wrong "Yes: 5 would be the outlier." "5 is next to 6 and 7. It belongs to the cluster.")
  (hint "Picture the plot with the lonely dot moved to 9."))
```

---

## Practice

```check
(choice
  (several)
  (ask "Ages at a family party: 4, 5, 6, 6, 7, 34, 35, 36, 38, 40. Which are true? Choose all that are right.")
  (right "There are 2 clusters: children and adults.")
  (right "There is a gap from 7 to 34.")
  (wrong "34 is an outlier." "34 is next to 35, 36, 38 and 40. It is part of the adult cluster, not alone.")
  (hint "Plot the values, or look for groups of close values."))
```

A distribution's shape is described by its clusters, gaps, peaks and outliers, and by whether it is symmetric or skewed.
