# The median

```lesson
(objective "Find the median of a set of numbers, odd or even in count.")
(minutes 20)
(keywords "median")
```

You can find the median: the middle value of a set of numbers.

The **median** is the middle number when the numbers are put in order from smallest to biggest. Half the numbers are at or below it, half at or above it.

Rents of 5 apartments: \$900, \$1200, \$850, \$1000, \$950. In order:

\$850, \$900, **\$950**, \$1000, \$1200

The middle one, the 3rd of 5, is \$950. That is the median.

```figure
(number-line 30 290 120 800 1250 50 100)
(nl-mark 850 'ink)
(nl-mark 900 'ink)
(nl-mark 950 'warm "median")
(nl-mark 1000 'ink)
(nl-mark 1200 'ink)
(caption "5 rents in order: 2 below the median, 2 above")
```

```check
(number
  (ask "Find the median of 7, 2, 9, 4, 5.")
  (answer 5)
  (wrong-if 9 "9 is in the middle of the list as written, but the numbers must be put in order first: 2, 4, 5, 7, 9.")
  (wrong-if 5.4 "5.4 is the mean. The median is the middle number once they are in order.")
  (hint "Put them in order first.")
  (hint "2, 4, 5, 7, 9: which is in the middle?"))
```

---

## Always order first

The most common mistake is to take the middle of the list as it was given. Always put the numbers in order first.

```check
(choice
  (ask "Daily sales: \$40, \$90, \$60. What is the median?")
  (right "\$60" (true "40 < 60 < 90"))
  (wrong "\$90"
    "\$90 is the middle of the list as written. In order -- 40, 60, 90 -- the middle is \$60.")
  (wrong "\$190"
    "That is the total. The median is the middle value in order.")
  (hint "Put the three amounts in order."))
```

---

## An even number of values

With an even count there are 2 middle numbers. The median is halfway between them: add the 2 and divide by 2.

4 prices in order: \$3, \$5, \$8, \$10. The middle two are 5 and 8, so the median is (5 + 8) / 2 = \$6.50.

```check
(number
  (ask "Find the median of 2, 6, 10, 12.")
  (answer 8) (from "(6 + 10) / 2")
  (wrong-if 6 "With 4 numbers there are 2 in the middle: 6 and 10. The median is halfway between them.")
  (wrong-if 7.5 "7.5 is the mean. The median is halfway between the 2 middle numbers: (6 + 10) / 2.")
  (hint "The 2 middle numbers are 6 and 10."))
```

---

## A worked example

```example
(example
  (problem "Ages of 6 people at a meeting: 34, 51, 28, 45, 39, 60. What is the median age?")
  (step "In order: 28, 34, 39, 45, 51, 60.")
  (step "6 values: the middle two are the 3rd and 4th, 39 and 45.")
  (step "(39 + 45) / 2 = 42.")
  (answer "The median age is 42."))
```

```check
(number
  (ask "Now you: travel times of 15, 40, 25, 20, 35, 30 minutes. What is the median, in minutes?")
  (answer 27.5) (unit "minutes") (from "(25 + 30) / 2")
  (wrong-if 22.5 "That takes the middle two as written (25 and 20). Order first: 15, 20, 25, 30, 35, 40.")
  (hint "Put them in order.")
  (hint "The middle two are 25 and 30."))
```

---

## Practice

```check
(number
  (ask "Find the median of 11, 3, 8, 15, 6, 9, 4.")
  (answer 8)
  (wrong-if 15 "15 is in the middle as written. In order: 3, 4, 6, 8, 9, 11, 15. The middle (4th) is 8.")
  (hint "Order the 7 numbers; the 4th is the middle."))
```

```check
(number
  (ask "Find the median of \$1.20, \$0.80, \$2.00, \$1.50.")
  (answer 1.35) (unit "dollars") (from "(1.2 + 1.5) / 2")
  (wrong-if 1.375 "That is the mean. The median is halfway between the 2 middle values: 1.20 and 1.50.")
  (hint "In order: 0.80, 1.20, 1.50, 2.00."))
```

The median is the middle value once the numbers are in order; with 2 middle values, it is halfway between them.

# Lecture

## The middle value

The mean is one kind of average. The median is another: the middle
value, once the numbers are put in order from smallest to biggest.

Half the numbers are at or below the median, and half are at or above
it. It sits in the middle of the line-up.

```figure
(still
  (text 160 50 "in order, smallest first" 'centre 'small)
  (let ((box (lambda (x v) (frame (- x 20) 90 40 30 'ink 1.5) (text x 110 v 'centre 'small))))
    (box 60 3) (box 110 5) (box 160 7) (box 210 8) (box 260 12))
  (frame 138 88 44 34 'warm 3)
  (text 160 150 "the median" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 85 185 "2 below" 'centre 'small)
    (text 235 185 "2 above" 'centre 'small)))
```

---

## Order first

Here are the monthly rents of five flats, as someone listed them: 950,
700, 1100, 800 and 750.

Put them in order: 700, 750, 800, 950, 1100. The middle one, the third
of five, is 800. That is the median rent.

The most common mistake is to take the middle of the list as it was
given. That would be 1100, the highest rent of all. Always put the
numbers in order first.

```figure
(still
  (text 160 50 "as given" 'centre 'small)
  (let ((box (lambda (x y v) (frame (- x 20) y 40 30 'ink 1.5) (text x (+ y 20) v 'centre 'small))))
    (box 60 60 950) (box 110 60 700) (box 160 60 1100) (box 210 60 800) (box 260 60 750)))
(define (box x y v)
  (begin (frame (- x 20) y 40 30 'ink 1.5) (text x (+ y 20) v 'centre 'small)))
(if (>= (said) 1)
  (begin
    (text 160 130 "in order" 'centre 'small)
    (box 60 140 700) (box 110 140 750) (box 160 140 800) (box 210 140 950) (box 260 140 1100)
    (frame 138 138 44 34 'warm 3)
    (text 160 200 "median: 800" 'centre 'body 'bold)))
(if (>= (said) 2) (frame 138 58 44 34 'bad 3))
```

---

## Finding the middle

With 5 values, the middle is the third. With 7 values, it is the
fourth.

A sure way to find it: cross off one number from each end, again and
again, until only the middle is left.

With a long list, there is a shortcut: add one to the count, then
halve it. For 7 values, 8 halved is 4: the fourth value.

```figure
(still
  (let ((box (lambda (i v) (frame (+ 40 (* 35 i)) 90 30 30 'ink 1.5) (text (+ 55 (* 35 i)) 110 v 'centre 'small))))
    (box 0 2) (box 1 5) (box 2 6) (box 3 9) (box 4 12) (box 5 14) (box 6 20))
  (text 160 60 "7 values, in order" 'centre 'small))
(define k (if (>= (said) 1) (modulo (floor (/ (seconds) 1.2)) 5) 0))
(for-range 0 (if (> k 3) 3 k)
  (lambda (j)
    (begin
      (line (+ 40 (* 35 j)) 120 (+ 70 (* 35 j)) 90 'bad 2)
      (line (+ 40 (* 35 (- 6 j))) 120 (+ 70 (* 35 (- 6 j))) 90 'bad 2))))
(if (>= k 3) (frame 143 88 34 34 'warm 3))
(if (>= (said) 2) (text 160 175 "(7 + 1) / 2 = 4th" 'centre 'body 'bold))
```

---

## An even count

With an even count, no single number is in the middle. Cross off from
each end, and two are left.

Take four prices: 2, 4, 7 and 9. The middle two are 4 and 7. The
median is halfway between them: add them and halve. 4 plus 7 is 11,
and half of 11 is 5.5.

None of the prices is 5.5. Like the mean, the median need not be one
of the numbers.

```figure
(still
  (let ((box (lambda (x v) (frame (- x 20) 90 40 30 'ink 1.5) (text x 110 v 'centre 'small))))
    (box 70 2) (box 130 4) (box 190 7) (box 250 9))
  (line 50 120 90 90 'bad 2)
  (line 230 120 270 90 'bad 2))
(if (>= (said) 1)
  (begin
    (frame 108 88 44 34 'warm 3)
    (frame 168 88 44 34 'warm 3)
    (text 160 165 "(4 + 7) / 2 = 5.5" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 195 "not one of the prices" 'centre 'small))
```

---

## An example, slowly

Six commute times, in minutes: 12, 30, 18, 26, 22 and 40. What is the
median?

First, order them: 12, 18, 22, 26, 30, 40.

There are six, an even count, so there are two middle values: the
third and fourth, 22 and 26.

Halfway between them: 22 plus 26 is 48, and half of 48 is 24. The
median commute is 24 minutes.

```figure
(still
  (text 160 50 "as given" 'centre 'small)
  (let ((box (lambda (i y v) (frame (+ 40 (* 41.2 i)) y 34 30 'ink 1.5) (text (+ 57 (* 41.2 i)) (+ y 20) v 'centre 'small))))
    (box 0 60 12) (box 1 60 30) (box 2 60 18) (box 3 60 26) (box 4 60 22) (box 5 60 40)))
(define (box i y v)
  (begin (frame (+ 40 (* 41.2 i)) y 34 30 'ink 1.5) (text (+ 57 (* 41.2 i)) (+ y 20) v 'centre 'small)))
(if (>= (said) 1)
  (begin
    (text 160 120 "in order" 'centre 'small)
    (box 0 130 12) (box 1 130 18) (box 2 130 22) (box 3 130 26) (box 4 130 30) (box 5 130 40)))
(if (>= (said) 2)
  (begin
    (frame 120.4 128 38 34 'warm 3)
    (frame 161.6 128 38 34 'warm 3)))
(if (>= (said) 3) (text 160 200 "(22 + 26) / 2 = 24 minutes" 'centre 'body 'bold))
```

---

## One big number

Remember the bills of 50, 50, 50 and 50, and one month of 250? Their
mean is 90, though no month was near 90.

Their median is 50. In order, the middle bill is 50: a typical month.
One big number pulls the mean a long way, but it hardly moves the
median.

That is why you often see the median for things like house prices and
pay, where a few very large values would pull the mean up.

```figure
(still
  (nu2-axis 0 250 50)
  (let ((bar (lambda (i name v)
               (let ((t (nu2-y v 0 250)) (x (+ 62 (* i 48))))
                 (rect x t 28 (- 200 t) 'cool)
                 (frame x t 28 (- 200 t) 'ink 1)
                 (text (+ x 14) 214 name 'centre 'small)))))
    (bar 0 "Jan" 50) (bar 1 "Feb" 50) (bar 2 "Mar" 50) (bar 3 "Apr" 50) (bar 4 "May" 250))
  (line 52 138.8 296 138.8 'ink 2)
  (text 160 130 "mean 90" 'centre 'small))
(if (>= (said) 1)
  (begin
    (line 52 166 296 166 'warm 3)
    (text 150 159 "median 50: a typical month" 'centre 'small 'bold)))
```

---

## Half and half

The median also tells you where the middle of the group is. The median
rent was 800.

So at least half the flats cost 800 or less, and at least half cost
800 or more. Two are cheaper, two are dearer, and one is right on it.

```figure
(still
  (line 40 140 260 140 'ink 1.5)
  (line 40 135 40 145 'ink 1) (text 40 162 "600" 'centre 'small)
  (line 113.3 135 113.3 145 'ink 1) (text 113.3 162 "800" 'centre 'small)
  (line 186.7 135 186.7 145 'ink 1) (text 186.7 162 "1000" 'centre 'small)
  (line 260 135 260 145 'ink 1) (text 260 162 "1200" 'centre 'small)
  (circle 76.7 126 5 'ink) (circle 95 126 5 'ink) (circle 113.3 126 5 'warm)
  (circle 168.3 126 5 'ink) (circle 223.3 126 5 'ink)
  (line 113.3 70 113.3 118 'warm 2)
  (text 113.3 62 "median 800" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 76 195 "2 cheaper" 'centre 'small)
    (text 200 195 "2 dearer" 'centre 'small)))
```

---

## In short

The median is the middle value, once the numbers are in order. Always
order them first.

With an even count, it is halfway between the two middle values. And
one very big or very small number hardly moves it.

Next, the practice: you will find some medians yourself.

```figure
(still
  (text 160 70 "1. order the numbers" 'centre 'body)
  (text 160 100 "2. take the middle" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 140 "two in the middle? halfway" 'centre 'small)
    (text 160 162 "one big number: hardly moves" 'centre 'small)))
```
