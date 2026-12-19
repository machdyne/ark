# Which average?

```lesson
(objective "Choose between mean and median when one number is far from the rest.")
(minutes 25)
(keywords "outlier")
```

You can tell when the mean gives a wrong picture, and use the median instead.

An **outlier** is a value far away from the rest of the data. Here are the yearly pay of 5 people in a small firm (made up), in thousands of dollars:

| 30 | 32 | 35 | 38 | 200 |
|---|---|---|---|---|

The 200 is the owner's pay: an outlier.

```figure
(number-line 30 290 120 0 200 10 50)
(nl-mark 30 'ink)
(nl-mark 32 'ink)
(nl-mark 35 'warm "median")
(nl-mark 38 'ink)
(nl-mark 200 'ink "outlier")
(nl-mark 67 'cool)
(arrow (nl-x 67) 158 (nl-x 67) 128 'ink 1)
(text (nl-x 67) 172 "mean" 'centre 'small)
(caption "Pay in thousands of dollars")
```

```check
(number
  (ask "What is the mean pay, in thousands of dollars?")
  (answer 67) (unit "thousand") (from "(30 + 32 + 35 + 38 + 200) / 5")
  (wrong-if 35 "35 is the median, the middle value. The mean adds all 5 and divides by 5.")
  (hint "The total is 335."))
```

---

## The outlier pulls the mean

The mean, 67, is more than any of the 4 workers earn. One big number pulled it up. The median, 35, is in the middle of what most people earn, and it barely moves when the 200 changes.

```check
(choice
  (ask "The owner's pay rises from 200 to 400. What happens?")
  (right "The mean goes up a lot; the median stays 35" (true "(30 + 32 + 35 + 38 + 400) / 5 = 107"))
  (wrong "Both go up by the same amount"
    "The median is the middle value: 35 is still in the middle. Only the mean takes in the size of the 400.")
  (wrong "Neither changes"
    "The mean adds up every value, so a bigger 400 raises the total and the mean: to 107.")
  (hint "Is 35 still the middle value?"))
```

---

## When to use which

- Use the **median** when there are outliers or the data lean one way, as with pay, house prices and incomes. Official reports of household income, such as the US Census Bureau's, give the median as their main figure.
- Use the **mean** when the values are fairly even and you want to share a total, as with splitting a bill or a monthly budget.

```sources
(source "US Census Bureau, Income in the United States, Current Population Reports series P60 (annual): median household income")
```

```check
(choice
  (ask "A news story wants to show what a typical house costs in a town where a few mansions sell for millions. Which average fits best?")
  (right "The median price")
  (wrong "The mean price"
    "The few mansions are outliers: they pull the mean far above what a typical house costs. The median is not pulled.")
  (wrong "The range of prices"
    "The range shows spread, not a typical price.")
  (hint "Which average is not pulled by a few very big values?"))
```

---

## A worked example

```example
(example
  (problem "Five commutes: 22, 25, 24, 23 and 90 minutes (a day with a breakdown). Which average describes a usual day?")
  (step "90 is an outlier.")
  (step "Mean: (22 + 25 + 24 + 23 + 90) / 5 = 36.8 minutes.")
  (step "Median: in order 22, 23, 24, 25, 90, so 24 minutes.")
  (answer "The median, 24 minutes, describes a usual day."))
```

```check
(number
  (ask "Now you: what is the median of 4, 5, 5, 6, 30?")
  (answer 5)
  (wrong-if 10 "10 is the mean, pulled up by the outlier 30. The median is the middle value.")
  (hint "The numbers are already in order. Take the middle one."))
```

---

## Practice

```check
(choice
  (ask "Which value is an outlier: 48, 51, 50, 3, 49?")
  (right "3")
  (wrong "51"
    "51 is the biggest, but it is close to the others. 3 is far below all of them.")
  (wrong "There is none"
    "3 is far from 48 to 51, where all the rest are.")
  (hint "Which one is far from all the rest?"))
```

```check
(number
  (ask "Find the mean of 48, 51, 50, 3, 49.")
  (answer 40.2) (from "(48 + 51 + 50 + 3 + 49) / 5")
  (wrong-if 49 "49 is the median. The mean adds all 5 and divides by 5.")
  (hint "The total is 201."))
```

An outlier pulls the mean toward it; when there are outliers, the median gives a better idea of a typical value.

# Lecture

## Two averages

You now know two averages, the mean and the median. Often they come
out close. For 4, 5 and 6, both are 5.

But sometimes they are far apart, and then you have to choose. This
lesson is about when, and which.

```figure
(still
  (text 160 60 "4, 5, 6" 'centre 'big 'bold)
  (text 160 95 "mean 5     median 5" 'centre 'body))
(if (>= (said) 1) (text 160 160 "sometimes far apart: which?" 'centre 'body 'bold))
```

---

## An outlier

Here are the prices of five houses sold on one street, in thousands:
180, 190, 200 and 210, and one large house at 720.

The 720 is far from all the rest. A value like that is called an
outlier.

```figure
(still
  (line 60 26 60 200 'ink 1.5)
  (line 60 200 290 200 'ink 1.5)
  (for-range 0 4
    (lambda (i)
      (let ((y (- 200 (* 54.4 i))))
        (line 55 y 60 y 'ink 1)
        (text 54 (+ y 4) (* 400 i) 'right 'small))))
  (let ((bar (lambda (i name v role)
               (let ((t (- 200 (* 0.136 v))) (x (+ 72 (* i 44))))
                 (rect x t 30 (- 200 t) role)
                 (frame x t 30 (- 200 t) 'ink 1)
                 (text (+ x 15) 214 name 'centre 'small)))))
    (bar 0 "A" 180 'cool) (bar 1 "B" 190 'cool) (bar 2 "C" 200 'cool)
    (bar 3 "D" 210 'cool) (bar 4 "E" 720 'cool)))
(if (>= (said) 1)
  (begin
    (frame 246 100 34 102 'warm 3)
    (text 278 90 "outlier" 'right 'small 'bold)))
```

---

## The outlier pulls the mean

The five prices add up to 1500. So the mean is 1500 divided by 5: 300.

But four of the five houses cost far less than 300. One big number has
pulled the mean up, away from the typical house.

The median is the middle price, 200. It sits right among the ordinary
houses.

```figure
(still
  (line 60 26 60 200 'ink 1.5)
  (line 60 200 290 200 'ink 1.5)
  (for-range 0 4
    (lambda (i)
      (let ((y (- 200 (* 54.4 i))))
        (line 55 y 60 y 'ink 1)
        (text 54 (+ y 4) (* 400 i) 'right 'small))))
  (let ((bar (lambda (i name v role)
               (let ((t (- 200 (* 0.136 v))) (x (+ 72 (* i 44))))
                 (rect x t 30 (- 200 t) role)
                 (frame x t 30 (- 200 t) 'ink 1)
                 (text (+ x 15) 214 name 'centre 'small)))))
    (bar 0 "A" 180 'cool) (bar 1 "B" 190 'cool) (bar 2 "C" 200 'cool)
    (bar 3 "D" 210 'cool) (bar 4 "E" 720 'cool)))
(line 60 159.2 290 159.2 'warm 2.5)
(line 150 56 170 56 'warm 3)
(text 176 60 "mean 300" 'left 'small 'bold)
(if (>= (said) 1) (text 160 125 "4 of 5 below the mean" 'centre 'small))
(if (>= (said) 2)
  (begin
    (line 60 172.8 290 172.8 'ink 2)
    (line 150 76 170 76 'ink 2)
    (text 176 80 "median 200" 'left 'small 'bold)))
```

---

## Move the outlier

Now watch what happens if the big house had sold for more, up to 1220.

The mean climbs with it, from 300 to 400, because the mean adds up
every value.

The median does not move at all. The middle house is still 200,
however big the outlier gets.

```figure
(still
  (line 60 26 60 200 'ink 1.5)
  (line 60 200 290 200 'ink 1.5)
  (for-range 0 4
    (lambda (i)
      (let ((y (- 200 (* 54.4 i))))
        (line 55 y 60 y 'ink 1)
        (text 54 (+ y 4) (* 400 i) 'right 'small))))
  (let ((bar (lambda (i name v role)
               (let ((t (- 200 (* 0.136 v))) (x (+ 72 (* i 44))))
                 (rect x t 30 (- 200 t) role)
                 (frame x t 30 (- 200 t) 'ink 1)
                 (text (+ x 15) 214 name 'centre 'small)))))
    (bar 0 "A" 180 'cool) (bar 1 "B" 190 'cool) (bar 2 "C" 200 'cool)
    (bar 3 "D" 210 'cool))
  (text 263 214 "E" 'centre 'small))
(define f (clamp (/ (- (modulo (seconds) 8) 1) 4) 0 1))
(define v (+ 720 (* 500 f)))
(define m (/ (+ 780 v) 5))
(define t (- 200 (* 0.136 v)))
(rect 248 t 30 (- 200 t) 'cool)
(frame 248 t 30 (- 200 t) 'ink 1)
(line 60 (- 200 (* 0.136 m)) 290 (- 200 (* 0.136 m)) 'warm 2.5)
(line 100 56 120 56 'warm 3)
(text 126 60 (string-append "mean " (fmt m 0)) 'left 'small 'bold)
(if (>= (said) 2)
  (begin
    (line 60 172.8 290 172.8 'ink 2)
    (line 100 76 120 76 'ink 2)
    (text 126 80 "median 200" 'left 'small 'bold)))
```

---

## When to use the median

Use the median when there are outliers, or when the data lean one way,
with a few values far above the rest.

Pay, house prices and incomes are like that. A few very large values
would pull the mean up. That is why reports of household income, such
as the US Census Bureau's, give the median as their main figure.

```figure
(still (text 160 50 "use the median" 'centre 'big 'bold))
(if (= (said) 0) (text 160 110 "outliers, or data that lean" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 100 "pay" 'centre 'body)
    (text 160 125 "house prices" 'centre 'body)
    (text 160 150 "incomes" 'centre 'body)
    (text 160 190 "a typical value, not pulled" 'centre 'small)))
```

---

## When to use the mean

Use the mean when the values are fairly even, or when you want to share
out a total: splitting a bill, or planning a monthly budget.

The mean is tied to the total: the total is the mean times the count.
Five houses at a mean of 300 make 1500, the real total. The median
cannot do that: 200 times 5 is only 1000.

```figure
(still (text 160 50 "use the mean" 'centre 'big 'bold))
(if (= (said) 0)
  (begin
    (text 160 100 "fairly even values" 'centre 'body)
    (text 160 125 "sharing out a total" 'centre 'body)))
(if (>= (said) 1)
  (begin
    (text 160 100 "300 x 5 = 1500: the total" 'centre 'body 'bold)
    (text 160 130 "200 x 5 = 1000: not the total" 'centre 'body)))
```

---

## An example, slowly

Five commutes, in minutes: 24, 26, 25, 23, and one day of 77, when a
train broke down. What describes a usual day?

The 77 is an outlier. The total is 175, so the mean is 35 minutes:
longer than any usual day.

In order, the times are 23, 24, 25, 26 and 77. The median is 25
minutes. That describes a usual day.

But to plan the total time for a month of commutes, the mean is the
one to use. It counts the bad days as well.

```figure
(still
  (let ((box (lambda (x v) (frame (- x 20) 60 40 30 'ink 1.5) (text x 80 v 'centre 'small))))
    (box 60 23) (box 110 24) (box 160 25) (box 210 26) (box 260 77)))
(if (>= (said) 1)
  (begin
    (frame 238 58 44 34 'bad 3)
    (text 160 130 "mean: 175 / 5 = 35" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (frame 138 58 44 34 'warm 3)
    (text 160 158 "median: 25, a usual day" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 195 "a month's total: use the mean" 'centre 'small))
```

---

## Is it real?

Before you choose, look at the outlier itself. Is it real, or a slip?

Say four weekly grocery bills read 42, 38, 45 and 4000. That 4000 is
most likely 40.00 typed without its point. Fix a slip like that,
rather than pick an average around it.

```figure
(still (text 160 50 "is it real?" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 110 "42   38   45   4000" 'centre 'body)
    (frame 202 94 48 22 'bad 2)
    (text 160 160 "4000: probably 40.00" 'centre 'small 'bold)))
```

---

## In short

An outlier is a value far from the rest. It pulls the mean toward it,
but it hardly moves the median.

So with outliers, or data that lean one way, the median gives the
better idea of a typical value. To share out a total, use the mean.

Next, the practice: you will choose for yourself.

```figure
(still
  (text 160 60 "outlier: pulls the mean" 'centre 'body 'bold)
  (text 160 85 "the median hardly moves" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 135 "typical value: median" 'centre 'small)
    (text 160 157 "sharing a total: mean" 'centre 'small)))
```
