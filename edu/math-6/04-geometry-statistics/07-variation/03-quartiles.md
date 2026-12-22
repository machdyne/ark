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

# Lecture

## Cut it again

Last time, you measured variation with the MAD. It is built on the
mean.

Now you build a measure on the median instead. The median cuts the
ordered data into 2 halves.

Cut each half in its middle too. Now the data are in 4 parts, with
about the same number of values in each.

```figure
(still
  (text 160 40 "2, 4, 5, 7, 8, 10, 11, 13, 14, 15, 18" 'centre 'small)
  (number-line 30 290 180 0 20 1 5)
  (m6p4-dots '(2 4 5 7 8 10 11 13 14 15 18) 'ink))
(if (= (said) 0) (text 160 70 "the MAD: built on the mean" 'centre 'small))
(if (>= (said) 1)
  (begin
    (line 160 110 160 176 'ink 2.5)
    (text 160 100 "median" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (line 95 130 95 176 'cool 2)
    (line 212 130 212 176 'cool 2)
    (text 160 70 "4 parts" 'centre 'body 'bold)))
```

---

## Quartiles

The values that cut the ordered data into 4 parts are called the
quartiles.

The lower quartile, Q1 for short, is the median of the lower half. The
upper quartile, Q3, is the median of the upper half.

The median itself is in the middle. About a quarter of the data lies
below Q1, and about a quarter lies above Q3.

```figure
(still
  (text 160 45 "the quartiles" 'centre 'body 'bold)
  (frame 40 110 240 40 'ink 2))
(if (>= (said) 1)
  (begin
    (line 100 104 100 156 'cool 2)
    (line 220 104 220 156 'cool 2)
    (text 100 96 "Q1" 'centre 'body 'bold)
    (text 220 96 "Q3" 'centre 'body 'bold)
    (text 100 176 "lower half's median" 'centre 'small)
    (text 220 194 "upper half's median" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (line 160 104 160 156 'ink 3)
    (text 160 80 "median" 'centre 'small 'bold)
    (for-range 0 4 (lambda (i) (text (+ 70 (* 60 i)) 135 "1/4" 'centre 'small)))))
```

---

## An odd count

Here are 11 values in order: 2, 4, 5, 7, 8, 10, 11, 13, 14, 15 and 18.

The median is the 6th value, 10. This course leaves the median out when
it makes the halves.

So the lower half is 2, 4, 5, 7 and 8. Its median is 5, so Q1 is 5.

The upper half is 11, 13, 14, 15 and 18. Its median is 14, so Q3 is 14.

Some books and calculators use other methods. They can give slightly
different quartiles, so say which method you use.

```figure
(still
  (for-range 0 11 (lambda (i)
    (frame (+ 28 (* 24 i)) 60 24 24 'ink 1)
    (text (+ 40 (* 24 i)) 77 (list-ref '("2" "4" "5" "7" "8" "10" "11" "13" "14" "15" "18") i) 'centre 'small)))
  (number-line 30 290 190 0 20 1 5)
  (m6p4-dots '(2 4 5 7 8 10 11 13 14 15 18) 'ink))
(if (>= (said) 1)
  (begin
    (frame 148 60 24 24 'warm 3)
    (text 160 102 "median 10" 'centre 'small 'bold)
    (line 160 145 160 186 'ink 2.5)))
(if (>= (said) 2)
  (begin
    (frame 76 60 24 24 'cool 3)
    (text 88 102 "Q1 = 5" 'centre 'small 'bold)
    (line 95 145 95 186 'cool 2)))
(if (>= (said) 3)
  (begin
    (frame 220 60 24 24 'cool 3)
    (text 232 102 "Q3 = 14" 'centre 'small 'bold)
    (line 212 145 212 186 'cool 2)))
(if (>= (said) 4) (text 160 130 "other methods: slightly different" 'centre 'small))
```

---

## The interquartile range

Now subtract: the upper quartile minus the lower quartile. This is
called the interquartile range, or IQR.

Here, 14 minus 5 is 9. So the IQR is 9.

The IQR is the width of the middle half of the data. About half of
the values lie between Q1 and Q3.

```figure
(still
  (number-line 30 290 180 0 20 1 5)
  (m6p4-dots '(2 4 5 7 8 10 11 13 14 15 18) 'ink)
  (line 95 140 95 176 'cool 2)
  (line 212 140 212 176 'cool 2)
  (text 160 50 "IQR = Q3 - Q1" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (path '(95 136 95 126 212 126 212 136) 'ink 1.5)
    (text 153 118 "14 - 5 = 9" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 80 "the middle half" 'centre 'body))
```

---

## An even count

With an even count, nothing is left out. Take 10 values: 3, 5, 6, 8,
9, 11, 12, 14, 15 and 20.

The median is halfway between the 5th and 6th values, 9 and 11. That
is 10, which is not one of the values.

So the halves are simply the first 5 and the last 5. Q1 is 6, the
middle of 3, 5, 6, 8 and 9. Q3 is 14, the middle of 11, 12, 14, 15
and 20.

The IQR is 14 minus 6, which is 8.

```figure
(still
  (for-range 0 10 (lambda (i)
    (frame (+ 30 (* 26 i)) 60 26 24 'ink 1)
    (text (+ 43 (* 26 i)) 77 (list-ref '("3" "5" "6" "8" "9" "11" "12" "14" "15" "20") i) 'centre 'small))))
(if (>= (said) 1)
  (begin
    (line 160 52 160 92 'warm 3)
    (text 160 110 "median 10" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (frame 82 60 26 24 'cool 3)
    (frame 212 60 26 24 'cool 3)
    (text 95 135 "Q1 = 6" 'centre 'small 'bold)
    (text 225 135 "Q3 = 14" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 180 "IQR = 14 - 6 = 8" 'centre 'body 'bold))
```

---

## One far-off value

Remember the trips to school? They took 5, 6, 6, 7, 7, 8, 8, 8, 9 and
10 minutes. Then one trip took 25.

Without the 25, Q1 is 6 and Q3 is 8. The IQR is 2.

With the 25, there are 11 values. Q1 is still 6, and Q3 is 9. The IQR
is 3.

The range jumped from 5 to 20. The IQR only went from 2 to 3. It uses
the middle half, so one far-off value hardly moves it.

```figure
(still (text 160 205 "minutes to school" 'centre 'small))
(number-line 30 290 170 0 26 1 5)
(m6p4-dots (if (>= (said) 2) '(5 6 6 7 7 8 8 8 9 10 25) '(5 6 6 7 7 8 8 8 9 10)) 'ink)
(if (= (said) 1)
  (begin
    (line 90 120 90 166 'cool 2)
    (line 110 120 110 166 'cool 2)
    (text 100 108 "IQR 2" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (line 90 120 90 166 'cool 2)
    (line 120 120 120 166 'cool 2)
    (text 105 108 "IQR 3" 'centre 'small 'bold)))
(if (>= (said) 3)
  (begin
    (text 160 45 "range: 5, then 20" 'centre 'small)
    (text 160 65 "IQR: 2, then 3" 'centre 'small 'bold)))
```

---

## An example, slowly

Here is one to do slowly. Find the quartiles and the IQR of 21, 25,
18, 30, 27, 22, 35, 24 and 28.

First, put them in order: 18, 21, 22, 24, 25, 27, 28, 30 and 35.

There are 9 values, so the median is the 5th, 25. Leave it out.

The lower half is 18, 21, 22 and 24. It has an even count, so Q1 is
halfway between 21 and 22: 21.5.

The upper half is 27, 28, 30 and 35. Q3 is halfway between 28 and
30, which is 29. So the IQR is 29 minus 21.5, which is 7.5.

```figure
(still (text 160 40 "21, 25, 18, 30, 27, 22, 35, 24, 28" 'centre 'small))
(define vals '("18" "21" "22" "24" "25" "27" "28" "30" "35"))
(if (>= (said) 1)
  (for-range 0 9 (lambda (i)
    (frame (+ 34 (* 28 i)) 70 28 24 'ink 1)
    (text (+ 48 (* 28 i)) 87 (list-ref vals i) 'centre 'small))))
(if (>= (said) 2)
  (begin
    (frame 146 70 28 24 'warm 3)
    (text 160 115 "median 25" 'centre 'small 'bold)))
(if (>= (said) 3)
  (begin
    (line 90 62 90 102 'cool 2.5)
    (text 90 140 "Q1 = 21.5" 'centre 'small 'bold)))
(if (>= (said) 4)
  (begin
    (line 230 62 230 102 'cool 2.5)
    (text 230 140 "Q3 = 29" 'centre 'small 'bold)
    (text 160 190 "IQR = 29 - 21.5 = 7.5" 'centre 'body 'bold)))
```

---

## In short

The quartiles cut the ordered data into 4 parts. Q1 is the median of
the lower half, and Q3 is the median of the upper half.

With an odd count, this course leaves the median out of both halves.

The IQR is Q3 minus Q1: the width of the middle half. One far-off
value hardly changes it.

```figure
(still
  (frame 40 110 240 40 'ink 2)
  (line 100 104 100 156 'cool 2)
  (line 160 104 160 156 'ink 3)
  (line 220 104 220 156 'cool 2)
  (text 100 96 "Q1" 'centre 'body 'bold)
  (text 160 96 "median" 'centre 'small 'bold)
  (text 220 96 "Q3" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 50 "odd count: leave the median out" 'centre 'small))
(if (>= (said) 2)
  (begin
    (path '(100 164 100 172 220 172 220 164) 'ink 1.5)
    (text 160 192 "IQR = Q3 - Q1" 'centre 'body 'bold)))
```
