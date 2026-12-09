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
