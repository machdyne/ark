# The mean

```lesson
(objective "Find the mean as the sum of the values divided by their number, as sharing equally, and find the median of a data set with an even number of values.")
(standards "6.SP.A.3" "6.SP.B.5c")
(minutes 30)
(keywords "mean (of data)")
```

Another measure of center shares the total out equally among the values.

5 friends have 4, 7, 3, 8 and 8 stickers. They put them all together and share them out equally.

```figure
(define s (toggle 'share "Share equally"))
(define vals (if s '(6 6 6 6 6) '(4 7 3 8 8)))
(let loop ((l vals) (i 0))
  (if (pair? l)
      (begin
        (for-range 0 (car l) (lambda (k)
          (rect (+ 50 (* i 50)) (- 190 (* (+ k 1) 18)) 30 16 'cool)
          (frame (+ 50 (* i 50)) (- 190 (* (+ k 1) 18)) 30 16 'ink 1)))
        (text (+ 65 (* i 50)) 208 (car l) 'centre 'small)
        (loop (cdr l) (+ i 1)))))
(caption "Each square is 1 sticker. Tick the box to share.")
```

There are $4 + 7 + 3 + 8 + 8 = 30$ stickers. Shared among 5 friends, each gets $30 ÷ 5 = 6$.

```check
(number
  (ask "4 friends have 2, 5, 6 and 7 marbles. They share them equally. How many does each get?")
  (answer 5) (unit "marbles") (from "(2 + 5 + 6 + 7) / 4")
  (wrong-if 20 "20 is the total. Share it among the 4 friends: 20 ÷ 4.")
  (wrong-if 5.5 "5.5 is halfway between 5 and 6, the 2 middle values. Sharing uses the total: 20 ÷ 4.")
  (hint "Total: 2 + 5 + 6 + 7 = 20.")
  (hint "20 ÷ 4 = ?"))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.SP.A.3 and 6.SP.B.5c: a measure of center summarizes all values with a single number; give quantitative measures of center (median and/or mean)")
```

---

## The mean

The **mean** of a data set is the sum of the values divided by the number of values.

mean = (sum of the values) ÷ (number of values)

The mean is one kind of average. People often say "average" loosely for other measures too, so this course says "mean".

```check
(number
  (ask "Find the mean of 12, 15, 9, 20, 14, 8.")
  (answer 13) (from "(12 + 15 + 9 + 20 + 14 + 8) / 6")
  (wrong-if 78 "78 is the sum. Divide it by the number of values, 6.")
  (wrong-if 14.5 "That is halfway between 9 and 20. The mean uses every value: the sum divided by 6.")
  (hint "Sum: 12 + 15 + 9 + 20 + 14 + 8 = 78.")
  (hint "78 ÷ 6 = ?"))
```

---

## Decimal means

The mean need not be one of the values, or a whole number.

```check
(text
  (ask "Rain on 5 days, in inches: 3.5, 4, 2.5, 5, 6. What is the mean? Write a decimal.")
  (accept "4.2") (accept "4.20") (accept "4.2 in") (accept "4.2 inches")
  (true "(3.5 + 4 + 2.5 + 5 + 6) / 5 = 4.2")
  (wrong-if "21" "21 is the total rain. Divide by the 5 days.")
  (wrong-if "4" "4 is the median, the middle value in order. The mean is 21 ÷ 5.")
  (hint "Sum: 21 inches.")
  (hint "21 ÷ 5 = ?"))
```

```check
(text
  (ask "Find the mean of 7, 8 and 10, rounded to the nearest hundredth.")
  (accept "8.33")
  (true "(7 + 8 + 10) / 3 > 8.33")
  (true "(7 + 8 + 10) / 3 < 8.335")
  (wrong-if "8.3" "Round to the nearest hundredth: 2 digits after the decimal point.")
  (wrong-if "8" "8 is the median. The mean is 25 ÷ 3.")
  (hint "25 ÷ 3 = 8.333...")
  (hint "To the nearest hundredth: 8.33."))
```

---

## The median of an even number of values

With an even number of values, there are 2 middle values. The median is the mean of those 2.

6 values in order: 2, 4, 5, 7, 9, 10. The middle values are 5 and 7. The median is $(5 + 7) ÷ 2 = 6$.

```check
(text
  (ask "Find the median of 15, 11, 20, 18, 13, 16, 12, 19. Write a decimal if needed.")
  (accept "15.5") (accept "15.50") (accept "15 1/2")
  (true "(15 + 16) / 2 = 15.5")
  (wrong-if "18" "18 is one of the 2 middle values of the list as written. Put the values in order first.")
  (wrong-if "15" "15 is one of the 2 middle values. The median is halfway between 15 and 16.")
  (hint "In order: 11, 12, 13, 15, 16, 18, 19, 20.")
  (hint "The middle values are 15 and 16."))
```

---

## A worked example

```example
(example
  (problem "Scores: 8, 6, 9, 7, 10, 8. Find the mean and the median.")
  (step "Sum: 8 + 6 + 9 + 7 + 10 + 8 = 48.")
  (step "Mean: 48 ÷ 6 = 8.")
  (step "In order: 6, 7, 8, 8, 9, 10. The middle values are 8 and 8.")
  (step "Median: (8 + 8) ÷ 2 = 8.")
  (answer "The mean is 8 and the median is 8."))
```

```check
(number
  (ask "Hours of practice in 4 weeks: 3, 5, 4, 8. What is the mean?")
  (answer 5) (unit "hours") (from "(3 + 5 + 4 + 8) / 4")
  (wrong-if 4.5 "4.5 is the median, halfway between 4 and 5. The mean is the sum divided by 4.")
  (wrong-if 20 "20 is the sum. Divide by the 4 weeks.")
  (hint "Sum: 20 hours."))
```

---

## Practice

```check
(number
  (ask "Hours of practice in 4 weeks: 3, 5, 4, 8. What is the median?")
  (answer 4.5) (unit "hours") (from "(4 + 5) / 2")
  (wrong-if 5 "5 is the mean. The median is halfway between the 2 middle values in order, 4 and 5.")
  (wrong-if 9 "9 is 4 + 5. Divide by 2 to get halfway.")
  (hint "In order: 3, 4, 5, 8."))
```

```check
(number
  (ask "The mean of 4 test scores is 85. What is their sum?")
  (answer 340) (from "85 * 4")
  (wrong-if 89 "That adds 85 + 4. Mean = sum ÷ 4, so sum = 85 · 4.")
  (hint "Sum ÷ 4 = 85.")
  (hint "Sum = 85 · 4"))
```

The mean is the sum divided by the number of values, the share each would get if shared equally; with an even count, the median is the mean of the 2 middle values.

# Lecture

## Sharing stickers

Last time, you found the median: the middle value. Now you meet another
measure of center.

5 friends have 4, 7, 3, 8 and 8 stickers. Each square is one sticker.

They put all the stickers together, and share them out equally. How
many does each friend get?

```figure
(define (stacks vals)
  (let loop ((l vals) (i 0))
    (if (pair? l)
        (begin
          (for-range 0 (car l) (lambda (k)
            (rect (+ 50 (* i 50)) (- 190 (* (+ k 1) 16)) 30 14 'cool)
            (frame (+ 50 (* i 50)) (- 190 (* (+ k 1) 16)) 30 14 'ink 1)))
          (text (+ 65 (* i 50)) 208 (car l) 'centre 'small)
          (loop (cdr l) (+ i 1))))))
(if (= (said) 0) (text 160 100 "median: the middle value" 'centre 'body))
(if (>= (said) 1) (stacks '(4 7 3 8 8)))
(if (>= (said) 2) (text 160 40 "share equally?" 'centre 'body 'bold))
```

---

## Share it out

Watch. Stickers move from the tall stacks to the short ones, until
every stack is the same height.

Each friend ends up with 6. Check: 4 plus 7 plus 3 plus 8 plus 8 makes
30 stickers in all.

And 30 shared among 5 friends is 30 divided by 5, which is 6.

```figure
(define f (if (>= (said) 1) 1 (clamp (/ (- (seconds) 1) 3) 0 1)))
(define start '(4 7 3 8 8))
(for-range 0 5 (lambda (i)
  (let* ((h (lerp (list-ref start i) 6 f)) (x (+ 50 (* i 50))))
    (rect x (- 190 (* 16 h)) 30 (* 16 h) 'cool)
    (frame x (- 190 (* 16 h)) 30 (* 16 h) 'ink 1.5)
    (for-range 1 (+ 1 (floor h)) (lambda (k) (line x (- 190 (* 16 k)) (+ x 30) (- 190 (* 16 k)) 'ink 1)))
    (text (+ x 15) 208 (fmt h 0) 'centre 'small))))
(if (>= (said) 1) (text 160 40 "4 + 7 + 3 + 8 + 8 = 30" 'centre 'body))
(if (>= (said) 2) (math 160 68 "30 ÷ 5 = 6"))
```

---

## The mean

The number each would get by sharing equally is called the mean.

To find the mean, add up all the values. Then divide the sum by the
number of values.

The mean is one kind of average. People say "average" loosely for
other things too, so here we say "mean".

```figure
(still (text 160 50 "the mean" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 100 "sum of the values" 'centre 'body)
    (line 80 110 240 110 'ink 2)
    (text 160 132 "number of values" 'centre 'body)))
(if (>= (said) 2) (text 160 190 "one kind of average" 'centre 'small 'bold))
```

---

## Not always one of the values

The mean does not have to be one of the values. None of the friends
had 6 stickers at the start.

It does not have to be a whole number either. Rain on 5 days was 3.5,
4, 2.5, 5 and 6 inches. That is 21 inches in all.

21 divided by 5 is 4.2. So the mean is 4.2 inches a day.

Sometimes the division does not end. The mean of 7, 8 and 10 is 25
divided by 3, which is 8.333 and so on. Rounded to the nearest
hundredth, it is 8.33.

```figure
(still (text 160 50 "4, 7, 3, 8, 8: mean 6" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 95 "rain: 3.5, 4, 2.5, 5, 6" 'centre 'body)
    (text 160 118 "sum: 21 inches" 'centre 'small)))
(if (>= (said) 2) (math 160 148 "21 ÷ 5 = 4.2"))
(if (>= (said) 3) (text 160 195 "7, 8, 10: about 8.33" 'centre 'body 'bold))
```

---

## Back to the team

Now find the mean of the team's points from last time: 12, 8, 15, 10,
21, 9 and 14.

The sum is 89. There are 7 games, so the mean is 89 divided by 7.

That is about 12.71 points. The median was 12. The two measures are
close here, but they are not the same.

```figure
(number-line 30 290 150 5 25 1 5)
(m6p4-dots '(8 9 10 12 14 15 21) 'ink)
(text 160 195 "points scored" 'centre 'small)
(if (>= (said) 1) (text 160 50 "sum 89, 7 games" 'centre 'body))
(if (>= (said) 2)
  (begin
    (line (nl-x 12) 100 (nl-x 12) 146 'cool 1.5)
    (line (nl-x 12.71) 100 (nl-x 12.71) 146 'warm 2)
    (text (- (nl-x 12) 4) 92 "median 12" 'right 'small)
    (text (+ (nl-x 12.71) 4) 92 "mean 12.71" 'left 'small 'bold)
    (text 160 213 "close, but not the same" 'centre 'small)))
```

---

## An even number of values

The median needs one more step when the count is even. Take 6 values
in order: 2, 4, 5, 7, 9 and 10.

There is no single middle value. There are 2 of them: 5 and 7.

The median is the mean of those 2. 5 plus 7 is 12, and 12 divided by
2 is 6.

```figure
(define vals '("2" "4" "5" "7" "9" "10"))
(for-range 0 6 (lambda (i) (text (+ 60 (* 40 i)) 80 (list-ref vals i) 'centre 'body 'bold)))
(if (>= (said) 1)
  (begin
    (ring 140 75 15 'ink 2)
    (ring 180 75 15 'ink 2)))
(if (>= (said) 2)
  (begin
    (math 160 140 "(5 + 7) ÷ 2 = 6")
    (text 160 190 "median: 6" 'centre 'big 'bold)))
```

---

## Three slips

Watch for three slips. The first is to stop at the sum. 30 is the
total number of stickers, not each friend's share.

The second is to divide by the wrong count. Count every value,
repeats too.

And for the median, order the values first. The middle of a messy list
can be any value.

```figure
(text 160 60 "30: the total, not the mean" 'centre 'body)
(if (>= (said) 1) (text 160 110 "divide by how many values" 'centre 'body))
(if (>= (said) 2) (text 160 160 "median: order first" 'centre 'body 'bold))
```

---

## An example, slowly

Six quiz scores are 8, 6, 9, 7, 10 and 8. Find the mean and the
median.

The sum is 48. There are 6 scores, so the mean is 48 divided by 6,
which is 8.

In order: 6, 7, 8, 8, 9, 10. The 2 middle values are 8 and 8.

Their mean is 8. So here the mean and the median are both 8.

```figure
(still (text 160 40 "8, 6, 9, 7, 10, 8" 'centre 'body))
(if (>= (said) 1) (math 160 80 "48 ÷ 6 = 8"))
(if (>= (said) 2) (text 160 125 "6, 7, 8, 8, 9, 10" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 175 "mean 8, median 8" 'centre 'big 'bold))
```

---

## Working backwards

You can also work backwards. Say the mean of 4 test scores is 85.

The mean is the sum divided by 4. So the sum is 85 times 4, which is
340 points.

Sharing equally shows why. 4 scores of 85 each add up to the same
total as the real scores.

```figure
(still
  (for-range 0 4 (lambda (i)
    (frame (+ 60 (* 55 i)) 70 40 100 'ink 1.5)
    (text (+ 80 (* 55 i)) 125 "85" 'centre 'small))))
(if (>= (said) 1) (math 160 195 "85 * 4 = 340"))
(if (>= (said) 2) (text 160 50 "the same total" 'centre 'small 'bold))
```

---

## In short

The mean is the sum of the values divided by the number of values.

It is the share each would get if the total were shared equally. It
need not be one of the values.

And with an even number of values, the median is the mean of the 2
middle values.

```figure
(still (text 160 50 "mean = sum / number of values" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 100 "the equal share" 'centre 'body))
(if (>= (said) 2) (text 160 160 "even count: median of the 2 middle" 'centre 'small))
```
