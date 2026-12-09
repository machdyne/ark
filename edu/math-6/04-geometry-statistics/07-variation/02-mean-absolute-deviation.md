# Mean absolute deviation

```lesson
(objective "Find the mean absolute deviation as the mean of the distances of the values from the mean, and explain what a greater one says about the data.")
(standards "6.SP.B.5c")
(minutes 30)
(keywords "mean absolute deviation")
```

You can measure variation by asking how far, on average, the values are from the mean.

The **mean absolute deviation** (MAD) of a data set is the mean of the distances of its values from the mean. Each distance is an absolute value, so it is never negative.

Take 2, 3, 3, 6, 11. Their mean is 5.

```figure
(number-line 30 290 170 0 12 1 1)
(m6p4-dots '(2 3 3 6 11) 'ink)
(line (nl-x 5) 100 (nl-x 5) 166 'cool 2)
(text (nl-x 5) 92 "mean 5" 'centre 'small)
(text 160 222 "distances: 3, 2, 2, 1, 6" 'centre 'small)
```

The distances from 5 are 3, 2, 2, 1 and 6.

```check
(number
  (ask "What is the sum of the 5 distances?")
  (answer 14) (from "3 + 2 + 2 + 1 + 6")
  (wrong-if 0 "Distances are absolute values, never negative. They do not cancel: add 3 + 2 + 2 + 1 + 6.")
  (wrong-if 25 "25 is the sum of the values. Add the distances from the mean instead.")
  (hint "3 + 2 + 2 + 1 + 6 = ?"))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.SP.B.5c: give quantitative measures of variability (interquartile range and/or mean absolute deviation)")
```

---

## The mean of the distances

There are 5 distances, with a sum of 14. Their mean is the MAD:

$$ 14 ÷ 5 = 2.8 $$

So the values are 2.8 away from the mean of 5, on average.

```check
(text
  (ask "Data: 4, 6, 7, 9, 9. The mean is 7. What is the MAD? Write a decimal.")
  (accept "1.6") (accept "1.60")
  (true "(3 + 1 + 0 + 2 + 2) / 5 = 1.6")
  (wrong-if "8" "8 is the sum of the distances. Divide by the 5 values.")
  (wrong-if "0" "The distances below and above the mean balance, but distances are never negative. Add them all: 3 + 1 + 0 + 2 + 2.")
  (hint "Distances from 7: 3, 1, 0, 2, 2.")
  (hint "8 ÷ 5 = ?"))
```

---

## The steps

1. Find the mean.
2. Find each value's distance from the mean.
3. Find the mean of those distances.

```check
(choice
  (ask "Why do you not simply add the differences, with values below the mean counted as negative?")
  (right "They always add to 0, because the mean is the balance point.")
  (wrong "It would take too long." "Time is not the reason. The differences below and above cancel exactly, so they always sum to 0.")
  (wrong "Negative numbers are not allowed in data." "Data can include negative numbers. The problem is that the differences cancel each other.")
  (hint "Think of the balance point."))
```

---

## What a greater MAD says

Group A has 5, 6, 6, 6, 7 pencils, and Group B has 2, 4, 6, 8, 10. Both means are 6.

- Group A: distances 1, 0, 0, 0, 1. MAD: $2 ÷ 5 = 0.4$.
- Group B: distances 4, 2, 0, 2, 4. MAD: $12 ÷ 5 = 2.4$.

A greater MAD says the values are farther from the mean, on average: more variation.

```check
(choice
  (ask "Two runners' lap times have the same mean. Runner P's MAD is 0.5 seconds; runner Q's is 3 seconds. What does that tell you?")
  (right "Q's lap times vary more; P's are more steady.")
  (wrong "Q is faster." "The MAD says how much the times vary, not how fast they are. Both means are the same.")
  (wrong "P ran more laps." "The MAD does not count laps. It measures how far the times are from the mean.")
  (hint "A greater MAD: farther from the mean."))
```

---

## A worked example

```example
(example
  (problem "Find the MAD of 10, 12, 12, 14, 16, 18, 20, 26.")
  (step "Sum: 128. Mean: 128 ÷ 8 = 16.")
  (step "Distances from 16: 6, 4, 4, 2, 0, 2, 4, 10.")
  (step "Sum of distances: 32.")
  (step "MAD: 32 ÷ 8 = 4.")
  (answer "The MAD is 4."))
```

```check
(text
  (ask "Find the MAD of 1, 5, 6, 8. (Their mean is 5.) Write a decimal.")
  (accept "2") (accept "2.0") (accept "2.00")
  (true "(4 + 0 + 1 + 3) / 4 = 2")
  (wrong-if "8" "8 is the sum of the distances. Divide by the 4 values.")
  (hint "Distances from 5: 4, 0, 1, 3."))
```

---

## Practice

```check
(text
  (ask "Data: 3, 5, 5, 7, 10. The mean is 6. What is the MAD? Write a decimal.")
  (accept "2") (accept "2.0") (accept "2.00")
  (true "(3 + 1 + 1 + 1 + 4) / 5 = 2")
  (wrong-if "10" "10 is the sum of the distances. Divide by 5.")
  (wrong-if "1.6" "Check the distances from 6: 3, 1, 1, 1 and 4. Their sum is 10.")
  (hint "Distances: 3, 1, 1, 1, 4."))
```

```check
(choice
  (ask "Data set X has a MAD of 0. What must be true?")
  (right "Every value is the same.")
  (wrong "The mean is 0." "A MAD of 0 says no value is any distance from the mean. The mean can be any number.")
  (wrong "There are no values." "A MAD of 0 comes from values that are all 0 away from the mean: all equal.")
  (hint "When is every distance 0?"))
```

The mean absolute deviation is the mean distance of the values from their mean; a greater MAD shows more variation.
