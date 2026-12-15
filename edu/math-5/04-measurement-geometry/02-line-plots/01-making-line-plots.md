# Making a line plot in eighths

```lesson
(objective "Make a line plot of a set of measurements in halves, quarters and eighths of a unit, writing every mark in eighths.")
(standards "5.MD.B.2")
(minutes 25)
```

You can put measurements in halves, quarters and eighths on one line plot by writing them all in eighths.

A class measures 10 bugs, to the nearest eighth inch. Some lengths are in halves or quarters:

1/4, 3/8, 1/2, 1/2, 5/8, 3/4, 1/2, 3/8, 7/8, 1/4

Halves and quarters can be written in eighths: $1/2 = 4/8$ and $1/4 = 2/8$.

```check
(number
  (ask "Write 3/4 in eighths. 3/4 = ?/8")
  (answer 6) (from "(3/4) * 8")
  (wrong-if 3 "3/8 is less than 3/4. Each quarter is 2 eighths, so 3 quarters are 6 eighths.")
  (wrong-if 4 "4/8 is 1/2. Each quarter is 2 eighths: 3 × 2 = 6.")
  (hint "Multiply the numerator and the denominator by 2.")
  (hint "3 × 2 = ?"))
```

---

## The number line

Draw a number line from 0 to 1 with a mark for every eighth. Write each mark in eighths.

```figure
(m5p4-plot 40 280 140 0 8 -8 '())
(caption "From 0 to 1, a mark every eighth inch")
```

```check
(choice
  (ask "Which mark is the same as 1/2?")
  (right "4/8" (true "4/8 = 1/2"))
  (wrong "2/8" (false "2/8 = 1/2") "2/8 is 1/4. Half of 8 eighths is 4 eighths.")
  (wrong "1/8" "1/8 is the first mark after 0, much less than a half.")
  (wrong "5/8" (false "5/8 = 1/2") "5/8 is just past the middle. The middle of 8 eighths is 4/8.")
  (hint "The mark halfway from 0 to 1."))
```

---

## Put an X for each bug

Move the slider to put the Xs on one by one, in the order of the list.

```figure
(define n (slider 'n 0 10 0 "Xs placed" 1))
(define data '(2 3 4 4 5 6 4 3 7 2))
(define counts (map (lambda (k) (let loop ((l data) (i 0) (c 0)) (if (or (null? l) (= i n)) c (loop (cdr l) (+ i 1) (if (= (car l) k) (+ c 1) c))))) '(0 1 2 3 4 5 6 7 8)))
(m5p4-plot 40 280 170 0 8 -8 counts)
(caption "Bug lengths (inches)")
```

All 10 placed: 2 at 2/8, 2 at 3/8, 3 at 4/8, 1 at 5/8, 1 at 6/8 and 1 at 7/8.

```check
(number
  (ask "How many Xs go above 4/8?")
  (answer 3) (unit "Xs") (from "3")
  (wrong-if 0 "4/8 is not in the list as written, but 1/2 is. 1/2 = 4/8, and 1/2 is there 3 times.")
  (hint "Write 1/2 in eighths.")
  (hint "How many times is 1/2 in the list?"))
```

---

## A worked example

```example
(example
  (problem "Plot 5 seeds: 1/2, 5/8, 1/4, 1/2 and 7/8 inch.")
  (step "Write each in eighths: 4/8, 5/8, 2/8, 4/8, 7/8.")
  (step "Draw a line from 0 to 1 with a mark every eighth.")
  (step (number (ask "How many Xs are above 4/8?") (answer 2) (from "2")
          (wrong-if 1 "1/2 is in the list 2 times, and 1/2 = 4/8.")))
  (answer "1 X at 2/8, 2 at 4/8, 1 at 5/8, 1 at 7/8."))
```

---

## Practice

```figure
(m5p4-plot 40 280 170 0 8 -8 '(0 1 0 2 4 1 0 2 0))
(caption "Shell lengths (inches)")
```

```check
(number
  (ask "How many shells are on this plot?")
  (answer 10) (unit "shells") (from "1 + 2 + 4 + 1 + 2")
  (wrong-if 5 "That counts the marks with Xs. Count every X: each is 1 shell.")
  (hint "Add the Xs above each mark."))
```

```check
(choice
  (ask "A shell is 1/4 inch long. Above which mark does its X go?")
  (right "2/8" (true "2/8 = 1/4"))
  (wrong "4/8" "4/8 is 1/2. 1/4 is half of that: 2/8.")
  (wrong "1/8" "1/8 is half of a quarter. 1 quarter is 2 eighths.")
  (hint "1/4 = ?/8"))
```

---

```check
(number
  (ask "On the shell plot, how many shells are longer than 1/2 inch?")
  (answer 3) (unit "shells") (from "1 + 2")
  (wrong-if 7 "That counts the 4 shells at 4/8 too. 4/8 is 1/2, not longer than it.")
  (hint "Count the Xs to the right of 4/8."))
```

Write halves and quarters in eighths, then put an X above the mark of each measurement.

# Lecture

## Ten bugs

A class measured ten bugs. Here are their lengths, in inches.

It is hard to see much in a list. Which length came up most? Which bug
was the longest?

A line plot shows this at a glance. It puts an X on a number line for
each bug.

```figure
(still
  (text 160 50 "1/4, 3/8, 1/2, 1/2, 5/8," 'centre 'body)
  (text 160 76 "3/4, 1/2, 3/8, 7/8, 1/4" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 120 "Which came up most?" 'centre 'small)
    (text 160 140 "Which is longest?" 'centre 'small)))
(if (>= (said) 2) (m5p4-plot 40 280 200 0 8 -8 '(0 0 2 2 3 1 1 1 0)))
```

---

## An inch in eighths

Bugs are small. So the class measured to the nearest eighth of an inch.

On a ruler, each inch is cut in half. Then each half is cut in two, and
each of those in two again.

The longest mark is the half. The next are the quarters. The shortest
marks are the eighths.

```figure
(still
  (line 40 120 280 120 'ink 2)
  (line 40 96 40 120 'ink 2)
  (line 280 96 280 120 'ink 2)
  (text 40 140 "0" 'centre 'body)
  (text 280 140 "1 inch" 'centre 'body))
(if (>= (said) 1)
  (for-range 1 8
    (lambda (k)
      (let ((x (+ 40 (* 30 k)))
            (len (cond ((= k 4) 18) ((even? k) 12) (else 7))))
        (line x (- 120 len) x 120 'ink 1.5)))))
(if (>= (said) 2)
  (begin
    (text 160 92 "1/2" 'centre 'small 'bold)
    (text 100 98 "1/4" 'centre 'small)
    (text 220 98 "3/4" 'centre 'small)
    (text 70 104 "1/8" 'centre 'tiny)
    (text 160 190 "8 eighths in an inch" 'centre 'body)))
```

---

## One mark, two names

Some lengths are in halves, some in quarters, and some in eighths. But
they can all be written in eighths.

Half an inch is four eighths. The shaded part is the same.

Three quarters is six eighths. Each quarter is two eighths, and three
times two is six.

```figure
(if (>= (said) 1)
  (begin
    (frac-bar 0 2 1 'cool "1/2")
    (frac-bar 1 8 4 'cool "4/8")))
(if (>= (said) 2)
  (begin
    (frac-bar 2 4 3 'warm "3/4")
    (frac-bar 3 8 6 'warm "6/8")))
(if (= (said) 0) (text 160 120 "halves, quarters, eighths" 'centre 'body))
```

---

## Write the list in eighths

So write every length in eighths.

One fourth becomes two eighths. One half becomes four eighths. Three
fourths becomes six eighths.

Now the list is all eighths: two, three, four, four, five, six, four,
three, seven and two eighths.

```figure
(define old '("1/4" "3/8" "1/2" "1/2" "5/8" "3/4" "1/2" "3/8" "7/8" "1/4"))
(define new '("2/8" "3/8" "4/8" "4/8" "5/8" "6/8" "4/8" "3/8" "7/8" "2/8"))
(define (row l y)
  (for-range 0 10
    (lambda (i)
      (text (+ 60 (* 50 (modulo i 5))) (+ y (* 26 (floor (/ i 5)))) (list-ref l i) 'centre 'body))))
(still (row old 50))
(if (>= (said) 1)
  (begin
    (arrow 160 96 160 126 'ink 1.5)
    (row new 156)))
(if (>= (said) 2) (text 160 226 "all in eighths" 'centre 'small 'bold))
```

---

## Draw the line

Next, draw a number line from zero to one.

Put a mark at every eighth. Write each mark in eighths, from zero
eighths up to eight eighths.

Eight eighths is one whole inch.

```figure
(if (>= (said) 1)
  (m5p4-plot 40 280 140 0 8 -8 '())
  (begin
    (line 32 140 288 140 'ink 1.5)
    (line 40 135 40 145 'ink 1)
    (line 280 135 280 145 'ink 1)
    (text 40 164 "0" 'centre 'small)
    (text 280 164 "1" 'centre 'small)))
(if (>= (said) 2) (text 160 210 "8/8 = 1 inch" 'centre 'body 'bold))
```

---

## An X for each bug

Now put an X above the mark for each bug, one at a time.

Watch the Xs stack up. When two bugs are the same length, their Xs go
one above the other.

Ten bugs, ten Xs.

```figure
(define data '(2 3 4 4 5 6 4 3 7 2))
(define n (if (>= (said) 2) 10 (min 10 (floor (/ (seconds) 0.9)))))
(define counts
  (map (lambda (k)
         (let loop ((l data) (i 0) (c 0))
           (if (or (null? l) (= i n)) c
               (loop (cdr l) (+ i 1) (if (= (car l) k) (+ c 1) c)))))
       '(0 1 2 3 4 5 6 7 8)))
(m5p4-plot 40 280 170 0 8 -8 counts)
(text 160 40 (string-append "Xs placed: " (fmt n 0)) 'centre 'body)
(caption "Bug lengths (inches)")
```

---

## Read the plot

Now read the plot. The tallest stack is at four eighths. Three bugs were
half an inch long.

The shortest bugs were two eighths of an inch. The longest was seven
eighths.

No bug was zero, one eighth, or a whole inch long. Those marks have no
Xs.

```figure
(still
  (m5p4-plot 40 280 170 0 8 -8 '(0 0 2 2 3 1 1 1 0))
  (caption "Bug lengths (inches)"))
(if (>= (said) 0)
  (begin
    (frame 150 114 20 50 'ink 1.5)
    (text 160 100 "most: 4/8" 'centre 'small 'bold)))
(if (>= (said) 1)
  (begin
    (text 100 66 "shortest" 'centre 'small)
    (arrow 100 72 100 132 'ink 1)
    (text 250 66 "longest" 'centre 'small)
    (arrow 250 72 250 145 'ink 1)))
(if (>= (said) 2) (text 160 40 "0, 1/8 and 1: no Xs" 'centre 'small))
```

---

## Do not lose a bug

Watch for one trap. A half and four eighths are the same mark.

You will not find four eighths in the first list. But you will find a
half three times. Each half gets an X above four eighths.

At the end, count the Xs. Ten bugs need ten Xs.

```figure
(still (m5p4-plot 40 280 170 0 8 -8 '(0 0 2 2 3 1 1 1 0)))
(text 160 50 "1/2 = 4/8: the same mark" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 80 "1/2 three times: 3 Xs" 'centre 'small))
(if (>= (said) 2) (text 160 104 "count: 10 Xs for 10 bugs" 'centre 'small 'bold))
```

---

## One more, slowly

One more, slowly. Five seeds measure one half, five eighths, one
fourth, one half, and seven eighths of an inch.

Write each in eighths: four, five, two, four, and seven eighths.

Draw the line from zero to one, with a mark every eighth.

Put the Xs. Two go above four eighths, because two seeds were half an
inch.

Count them: five Xs for five seeds.

```figure
(text 160 30 "1/2, 5/8, 1/4, 1/2, 7/8" 'centre 'body)
(if (>= (said) 1) (text 160 56 "4/8, 5/8, 2/8, 4/8, 7/8" 'centre 'body 'bold))
(if (>= (said) 2)
  (m5p4-plot 40 280 180 0 8 -8 (if (>= (said) 3) '(0 0 1 0 2 1 0 1 0) '())))
(if (>= (said) 4) (text 160 228 "5 Xs, 5 seeds" 'centre 'small 'bold))
```

---

## In short

A line plot puts an X above a number line for each measurement.

When the lengths are in halves, quarters and eighths, write them all in
eighths first.

Then put one X for each measurement, and count them at the end. Next,
you will make some yourself.

```figure
(still (m5p4-plot 40 280 170 0 8 -8 '(0 0 2 2 3 1 1 1 0)))
(text 160 40 "an X for each measurement" 'centre 'body)
(if (>= (said) 1) (text 160 66 "1/2 = 4/8, 1/4 = 2/8" 'centre 'body))
(if (>= (said) 2) (text 160 92 "count the Xs" 'centre 'body 'bold))
```
