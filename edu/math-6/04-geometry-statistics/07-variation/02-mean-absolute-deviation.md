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

# Lecture

## More than the ends

Last time, the range showed that Group B's pencils vary more than
Group A's. Group B's range is 8, and Group A's is 2.

But the range uses only the two end values. The values in between do
not count at all.

Now you meet a measure of variation that uses every value. It asks:
how far are the values from the mean, on average?

```figure
(number-line 40 280 95 0 12 1 2)
(m6p4-dots '(5 6 6 6 7) 'ink)
(number-line 40 280 185 0 12 1 2)
(m6p4-dots '(2 4 6 8 10) 'ink)
(text 20 40 "Group A" 'small 'bold)
(text 20 130 "Group B" 'small 'bold)
(text 300 40 "range 2" 'right 'small)
(text 300 130 "range 8" 'right 'small)
(if (>= (said) 1)
  (begin
    (ring (nl-x 5) 85 8 'warm 2)
    (ring (nl-x 7) 85 8 'warm 2)
    (ring (nl-x 2) 175 8 'warm 2)
    (ring (nl-x 10) 175 8 'warm 2)))
(if (>= (said) 2) (text 160 40 "how far from the mean?" 'centre 'small 'bold))
```

---

## Distances from the mean

Take a small data set: 2, 3, 3, 6 and 11. The sum is 25, so the mean
is 25 divided by 5, which is 5.

Now find how far each value is from 5. 2 is 3 away. Each 3 is 2 away.
6 is 1 away. And 11 is 6 away.

So the distances are 3, 2, 2, 1 and 6.

```figure
(number-line 30 290 170 0 12 1 1)
(m6p4-dots '(2 3 3 6 11) 'ink)
(line (nl-x 5) 68 (nl-x 5) 166 'cool 2)
(text (nl-x 5) 60 "mean 5" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (line (nl-x 2) 132 (nl-x 5) 132 'warm 2)
    (text (- (nl-x 2) 6) 136 "3" 'right 'small)
    (line (nl-x 3) 122 (nl-x 5) 122 'warm 2)
    (text (- (nl-x 3) 6) 126 "2" 'right 'small)
    (line (nl-x 3) 112 (nl-x 5) 112 'warm 2)
    (text (- (nl-x 3) 6) 116 "2" 'right 'small)
    (line (nl-x 5) 102 (nl-x 6) 102 'warm 2)
    (text (+ (nl-x 6) 6) 106 "1" 'left 'small)
    (line (nl-x 5) 92 (nl-x 11) 92 'warm 2)
    (text (+ (nl-x 11) 6) 96 "6" 'left 'small)))
(if (>= (said) 2) (text 160 40 "distances: 3, 2, 2, 1, 6" 'centre 'body 'bold))
```

---

## Why distances?

Why distances, and not just differences? Count the values below the
mean as negative: negative 3, negative 2, negative 2, then 1 and 6.

Those add up to 0. They always do, because the mean is the balance
point: the amounts below it match the amounts above it.

So use distances instead. A distance is an absolute value, so it is
never negative. Nothing cancels.

```figure
(number-line 30 290 170 0 12 1 1)
(m6p4-dots '(2 3 3 6 11) 'ink)
(line (nl-x 5) 84 (nl-x 5) 166 'ink 2)
(line (nl-x 2) 132 (nl-x 5) 132 'cool 2)
(line (nl-x 3) 122 (nl-x 5) 122 'cool 2)
(line (nl-x 3) 112 (nl-x 5) 112 'cool 2)
(line (nl-x 5) 102 (nl-x 6) 102 'warm 2)
(line (nl-x 5) 92 (nl-x 11) 92 'warm 2)
(text 90 50 "below: 7" 'centre 'body)
(text 230 50 "above: 7" 'centre 'body)
(if (>= (said) 1) (text 160 75 "-7 + 7 = 0" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 212 "distances: never negative" 'centre 'small 'bold))
```

---

## The MAD

Add the distances: 3 plus 2 plus 2 plus 1 plus 6 is 14.

Then find their mean. There are 5 distances, so divide by 5. 14
divided by 5 is 2.8.

This number is called the mean absolute deviation, or MAD for short.
It is the mean of the distances of the values from the mean.

So, on average, these values are 2.8 away from their mean of 5.

```figure
(still (math 160 50 "3 + 2 + 2 + 1 + 6 = 14"))
(if (>= (said) 1) (math 160 95 "14 ÷ 5 = 2.8"))
(if (>= (said) 2)
  (begin
    (text 160 140 "mean absolute deviation" 'centre 'body 'bold)
    (text 160 162 "MAD" 'centre 'small)))
(if (>= (said) 3) (text 160 200 "2.8 away, on average" 'centre 'body))
```

---

## Three steps

So the MAD takes three steps. First, find the mean.

Second, find each value's distance from the mean.

Third, find the mean of those distances: add them, and divide by how
many there are.

```figure
(still (text 160 60 "first: the mean" 'centre 'body))
(if (>= (said) 1) (text 160 105 "second: each distance" 'centre 'body))
(if (>= (said) 2) (text 160 150 "third: the mean of the distances" 'centre 'body 'bold))
```

---

## Groups A and B

Now back to the pencils. Both groups have a mean of 6.

In Group A, the distances from 6 are 1, 0, 0, 0 and 1. Their sum is
2, so the MAD is 2 divided by 5, which is 0.4.

In Group B, the distances are 4, 2, 0, 2 and 4. Their sum is 12, so the
MAD is 12 divided by 5, which is 2.4.

Group B has the greater MAD. Its values are farther from the mean, on
average. A greater MAD shows more variation.

```figure
(number-line 40 280 90 0 12 1 2)
(m6p4-dots '(5 6 6 6 7) 'ink)
(number-line 40 280 170 0 12 1 2)
(m6p4-dots '(2 4 6 8 10) 'ink)
(line (nl-x 6) 45 (nl-x 6) 176 'cool 1.5)
(text 20 40 "Group A" 'small 'bold)
(text 20 120 "Group B" 'small 'bold)
(if (>= (said) 1) (text 300 40 "MAD 0.4" 'right 'small 'bold))
(if (>= (said) 2) (text 300 120 "MAD 2.4" 'right 'small 'bold))
(if (>= (said) 3) (text 160 213 "greater MAD: more variation" 'centre 'small 'bold))
```

---

## Three slips

Watch for three slips. Do not stop at the sum of the distances. 14 is
a total, not the MAD.

Do not use the values themselves. 25 is the sum of the values, and it
says nothing about spread.

And do not let negatives cancel. If you get 0 for data that are spread
out, you forgot to use distances.

```figure
(text 160 60 "14: now divide by 5" 'centre 'body)
(if (>= (said) 1) (text 160 110 "25: values, not distances" 'centre 'body))
(if (>= (said) 2) (text 160 160 "0? use distances" 'centre 'body 'bold))
```

---

## An example, slowly

Find the MAD of 10, 12, 12, 14, 16, 18, 20 and 26.

The sum is 128, and there are 8 values. So the mean is 128 divided by
8, which is 16.

The distances from 16 are 6, 4, 4, 2, 0, 2, 4 and 10. They add up
to 32.

So the MAD is 32 divided by 8, which is 4. On average, the values are
4 away from the mean.

```figure
(still (text 160 40 "10, 12, 12, 14, 16, 18, 20, 26" 'centre 'small 'bold))
(if (>= (said) 1) (math 160 80 "128 ÷ 8 = 16"))
(if (>= (said) 2)
  (begin
    (text 160 122 "6, 4, 4, 2, 0, 2, 4, 10" 'centre 'body)
    (text 160 145 "sum: 32" 'centre 'small)))
(if (>= (said) 3) (math 160 185 "32 ÷ 8 = 4" 24))
```

---

## What it tells you

Two runners have the same mean lap time. Runner P has a MAD of half a
second. Runner Q has a MAD of 3 seconds.

So Q's lap times vary more, and P's are steadier. The MAD does not say
who is faster: their means are the same.

And a MAD of 0? Then every distance is 0, so every value is the same.

```figure
(still (text 160 50 "the same mean lap time" 'centre 'body 'bold))
(text 160 90 "P: MAD 0.5 seconds" 'centre 'body)
(text 160 115 "Q: MAD 3 seconds" 'centre 'body)
(if (>= (said) 1) (text 160 150 "Q varies more; P is steadier" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 195 "MAD 0: every value the same" 'centre 'body))
```

---

## In short

The mean absolute deviation is the mean of the distances of the values
from their mean.

Find the mean, find each distance, then find the mean of the
distances.

A greater MAD shows that the values are farther from the mean, on
average: more variation.

```figure
(still (text 160 50 "MAD: the mean distance" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 100 "mean, distances, their mean" 'centre 'body))
(if (>= (said) 2) (text 160 160 "greater MAD: more variation" 'centre 'body 'bold))
```
