# The mean as a balance point

```lesson
(objective "Explain the mean as the balance point of a dot plot, where the distances of the values below it add up to the distances above it.")
(standards "6.SP.B.5c")
(minutes 25)
```

The mean is the point where a dot plot would balance, like a seesaw.

The data 2, 3, 3, 6, 11 have a sum of 25 and 5 values. So their mean is $25 ÷ 5 = 5$.

Move the slider. The figure adds up how far the values below the line are from it, and how far the values above it are.

```figure
(define p (slider 'p 0 12 3 "Balance point" 1))
(define d '(2 3 3 6 11))
(define (sumd f) (let loop ((l d) (s 0)) (if (pair? l) (loop (cdr l) (+ s (f (car l)))) s)))
(define L (sumd (lambda (v) (if (< v p) (- p v) 0))))
(define R (sumd (lambda (v) (if (> v p) (- v p) 0))))
(number-line 30 290 180 0 12 1 1)
(m6p4-dots d 'ink)
(line (nl-x p) 110 (nl-x p) 176 'cool 2)
(text 40 60 (string-append "distances below: " (fmt L 0)) 'small)
(text 40 84 (string-append "distances above: " (fmt R 0)) 'small)
```

```check
(number
  (ask "Move the line until the distances below and above are equal. Where is the line?")
  (answer 5) (from "(2 + 3 + 3 + 6 + 11) / 5")
  (wrong-if 3 "At 3, the distances below add to 1 and above to 11. Move right until they match.")
  (wrong-if 6.5 "6.5 is halfway between 2 and 11. The balance point weighs every dot: it is at 5.")
  (hint "Try the mean, 25 ÷ 5."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.SP.B.5c: give quantitative measures of center (median and/or mean)")
```

---

## Distances balance

At the mean, 5:

- below: 2 is 3 away, and each 3 is 2 away: $3 + 2 + 2 = 7$;
- above: 6 is 1 away, and 11 is 6 away: $1 + 6 = 7$.

The distances below the mean always add up to the distances above it. That is why the mean is the balance point.

```check
(number
  (ask "The mean of 1, 4, 4, 7 is 4. What do the distances of the values above 4 add up to?")
  (answer 3) (from "7 - 4")
  (wrong-if 0 "The two 4s are 0 away, but 7 is above the mean. It is 7 - 4 = 3 away.")
  (wrong-if 7 "7 is the value. Its distance from the mean is 7 - 4.")
  (hint "Only 7 is above 4."))
```

---

## Testing a mean

If the distances do not balance, the number is not the mean. The mean moves toward the side with more distance.

```check
(choice
  (ask "Is 6 the mean of 2, 5, 8, 9?")
  (right "Yes: below, 4 + 1 = 5; above, 2 + 3 = 5." (true "(2 + 5 + 8 + 9) / 4 = 6"))
  (wrong "No: 6 is not one of the values." "The mean need not be a value. The distances balance at 6, and 24 ÷ 4 = 6.")
  (wrong "No: the median is 6.5, so the mean is too." "The median is the middle of the order; the mean balances the distances. Here they differ.")
  (hint "Add the distances below 6 and above 6."))
```

---

## A worked example

```example
(example
  (problem "Show that 14 is the mean of 10, 12, 15, 19.")
  (step "Below 14: 10 is 4 away and 12 is 2 away. 4 + 2 = 6.")
  (step "Above 14: 15 is 1 away and 19 is 5 away. 1 + 5 = 6.")
  (step "The distances balance, so 14 is the balance point.")
  (step "Check: (10 + 12 + 15 + 19) ÷ 4 = 56 ÷ 4 = 14.")
  (answer "14 is the mean."))
```

```check
(number
  (ask "The mean of 5, 7, 8, 12 is 8. What do the distances of the values below 8 add up to?")
  (answer 4) (from "(8 - 5) + (8 - 7)")
  (wrong-if 12 "12 is 5 + 7, the values. Find how far each is from 8: 3 and 1.")
  (hint "5 is 3 away; 7 is 1 away."))
```

---

## Practice

```check
(choice
  (ask "At 3, the distances below add to 2 and the distances above add to 10. Where is the mean?")
  (right "Above 3: the side with more distance pulls it that way.")
  (wrong "Below 3" "More distance is above 3, so the balance point is to the right of 3.")
  (wrong "At 3" "At the mean, the two sums are equal. 2 and 10 are not.")
  (hint "A seesaw tips toward the heavier side."))
```

```check
(number
  (ask "The values below the mean of a data set are 2 and 3 units from it. Only one value is above the mean. How far above the mean is it?")
  (answer 5) (unit "units") (from "2 + 3")
  (wrong-if 3 "The distances above must add to the distances below: 2 + 3 = 5.")
  (hint "The distances balance."))
```

The mean is the balance point of the data: the distances below it add up to the distances above it.
