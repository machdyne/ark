# Mean or median?

```lesson
(objective "Show how an outlier changes the mean more than the median, and choose the measure of center that fits a data set's shape and context.")
(standards "6.SP.B.5d" "6.SP.B.5c")
(minutes 25)
```

An outlier can pull the mean far from most of the data, while the median hardly moves: so choose with care.

10 students timed their trips to school, in minutes:

5, 6, 6, 7, 7, 8, 8, 8, 9, 10

The sum is 74, so the mean is $74 ÷ 10 = 7.4$. The 2 middle values are 7 and 8, so the median is 7.5.

```check
(choice
  (ask "For these 10 trips, how do the mean and the median compare?")
  (right "They are close: 7.4 and 7.5." (true "74 / 10 = 7.4") (true "(7 + 8) / 2 = 7.5"))
  (wrong "The mean is much greater." "Without an outlier, the values sit evenly around the middle, so the mean and median are close.")
  (hint "Compare 7.4 and 7.5."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.SP.B.5d: relate the choice of measures of center and variability to the shape of the data distribution and the context in which the data were gathered")
```

---

## Add an outlier

An 11th student takes 25 minutes. Now the sum is $74 + 25 = 99$ and there are 11 values.

```figure
(define o (toggle 'out "Add 25 min"))
(define d (if o '(5 6 6 7 7 8 8 8 9 10 25) '(5 6 6 7 7 8 8 8 9 10)))
(define mn (if o 9 7.4))
(define md (if o 8 7.5))
(number-line 20 300 190 0 30 1 5)
(m6p4-dots d 'ink)
(line (nl-x mn) 120 (nl-x mn) 186 'cool 2)
(text 40 50 (string-append "mean: " (fmt mn 1)) 'small)
(text 40 70 (string-append "median: " (fmt md 1)) 'small)
(text 160 222 "minutes to get to school" 'centre 'small)
```

```check
(number
  (ask "What is the mean of the 11 trips?")
  (answer 9) (unit "minutes") (from "99 / 11")
  (wrong-if 7.4 "7.4 was the mean of the first 10. Add 25 to the sum and divide by 11.")
  (wrong-if 9.9 "That divides 99 by 10. There are now 11 values.")
  (hint "99 ÷ 11 = ?"))
```

---

## The median barely moves

The 11 values in order: 5, 6, 6, 7, 7, 8, 8, 8, 9, 10, 25. The middle one, the 6th, is 8.

So the outlier moved the mean from 7.4 to 9, but the median only from 7.5 to 8.

```check
(choice
  (ask "Why does the outlier change the mean so much more than the median?")
  (right "The mean adds in the value 25 itself; the median only counts it as one more value on the high side.")
  (wrong "The median ignores the outlier completely." "The median does change a little, from 7.5 to 8, because the count changes. It just does not use the size of 25.")
  (wrong "Outliers always lower the mean." "A high outlier raises the mean; a low one lowers it.")
  (hint "Which measure uses the actual number 25?"))
```

---

## Choosing a measure of center

- The median is less affected by outliers. It usually suits skewed data or data with outliers.
- The mean uses every value. It usually suits data that are roughly symmetric, with no outliers.

Think about the context too: what do you want the number to tell?

```check
(choice
  (ask "For the 11 trips, which measure better describes a typical trip?")
  (right "The median, 8 minutes: 8 of the 11 trips take 8 minutes or less.")
  (wrong "The mean, 9 minutes, because it uses every value" "Using every value lets one outlier pull it up. 8 of the 11 students take less than 9 minutes.")
  (hint "Is the data skewed or does it have an outlier?"))
```

---

## A worked example

```example
(example
  (problem "7 students get weekly allowances of 5, 5, 6, 6, 7, 8 and 40 dollars. Which measure of center describes them best?")
  (step "Sum: 5 + 5 + 6 + 6 + 7 + 8 + 40 = 77. Mean: 77 ÷ 7 = 11 dollars.")
  (step "Median: the 4th value in order is 6 dollars.")
  (step "Only 1 student gets more than 11 dollars. The 40 is an outlier.")
  (answer "The median, 6 dollars, describes a typical allowance better than the mean, 11 dollars."))
```

```check
(choice
  (ask "Scores: 3, 4, 4, 5, 5, 5, 6, 6, 7. The plot is symmetric. The mean is 5 and the median is 5. Which can you use?")
  (right "Either: for symmetric data with no outliers they agree." (true "(3 + 4 + 4 + 5 + 5 + 5 + 6 + 6 + 7) / 9 = 5"))
  (wrong "Only the median: the mean never fits real data." "The mean suits roughly symmetric data well. Here both give 5.")
  (wrong "Only the mean: the median ignores most values." "The median is a fair center too. Here both give 5.")
  (hint "Compare the two numbers."))
```

---

## Practice

```check
(number
  (ask "Prices of 5 bikes in dollars: 120, 130, 135, 140, 975. What is the median price?")
  (answer 135) (unit "dollars") (from "135")
  (wrong-if 300 "300 is the mean, 1500 ÷ 5. The median is the middle value: 135.")
  (hint "The values are in order. Take the 3rd."))
```

```check
(choice
  (ask "Which measure describes a typical price of those bikes better?")
  (right "The median, 135 dollars" (true "(120 + 130 + 135 + 140 + 975) / 5 = 300"))
  (wrong "The mean, 300 dollars" "Four of the 5 bikes cost 140 dollars or less. The one at 975 pulls the mean up to 300.")
  (hint "Which number is near most of the prices?"))
```

An outlier pulls the mean more than the median, so the median usually fits skewed data and the mean usually fits symmetric data.
