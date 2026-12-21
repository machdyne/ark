# Line plots with fractions

```lesson
(objective "Make and read a line plot of measurements in halves, quarters and eighths of a unit.")
(standards "4.MD.B.4")
(minutes 25)
```

You can show measurements in parts of an inch on a line plot.

A class measures 10 shells to the nearest quarter inch. Each X is 1 shell.

```figure
(m4p4-plot 40 280 160 0 8 4 '(0 0 1 2 3 2 1 1 0))
(caption "Shell lengths (inches)")
```

```check
(number
  (ask "How many shells are 1 inch long?")
  (answer 3) (unit "shells") (from "3")
  (wrong-if 1 "Look above the 1, not at the first X. There are 3 X marks above 1.")
  (hint "Count the X marks above the 1."))
```

---

## Reading the plot

The number line is marked in quarters: 0, 1/4, 1/2, 3/4, 1 and on to 2. 1/2 is the same as 2/4.

```check
(number
  (ask "How many shells are longer than 1 inch?")
  (answer 4) (unit "shells") (from "2 + 1 + 1")
  (wrong-if 7 "That counts 1 inch too. Longer than 1 inch means the X marks to the right of 1.")
  (hint "Count the X marks right of 1."))
```

---

## Making a line plot

To make a line plot:

1. Draw a number line with marks for every eighth, quarter or half, as the data needs.
2. For each measurement, put an X above its mark.
3. Give the plot a title with the unit.

```check
(choice
  (ask "Lengths are 1/8, 3/8, 3/8 and 5/8 inch. Which marks does the number line need?")
  (right "every eighth from 0 to 1")
  (wrong "only 0 and 1" "With only 0 and 1 you cannot show where 3/8 goes. Mark every eighth.")
  (wrong "every quarter from 0 to 1" "3/8 is between 1/4 and 1/2, with no quarter mark. Mark every eighth.")
  (hint "The lengths are in eighths."))
```

---

## A worked example

Move the slider to put the Xs on the plot one by one.

```figure
(define n (slider 'n 0 6 0 "Xs placed" 1))
(define data '(1 3 3 5 3 6))
(define counts (map (lambda (k) (let loop ((l data) (i 0) (c 0)) (if (or (null? l) (= i n)) c (loop (cdr l) (+ i 1) (if (= (car l) k) (+ c 1) c))))) '(0 1 2 3 4 5 6 7 8)))
(m4p4-plot 40 280 160 0 8 8 counts)
(caption "Bead lengths (inches): 1/8, 3/8, 3/8, 5/8, 3/8, 6/8")
```

```example
(example
  (problem "Plot 6 beads: 1/8, 3/8, 3/8, 5/8, 3/8 and 6/8 inch.")
  (step "Draw a number line from 0 to 1 in eighths.")
  (step "Put an X for each bead above its mark. 6/8 is the same mark as 3/4.")
  (step (number (ask "How many Xs are above 3/8?") (answer 3) (from "3")
          (wrong-if 1 "3/8 is in the list 3 times.")))
  (answer "1 X at 1/8, 3 at 3/8, 1 at 5/8, 1 at 3/4."))
```

---

## Practice

```figure
(m4p4-plot 40 280 160 0 4 2 '(0 2 4 1 1))
(caption "Plant heights (feet)")
```

```check
(number
  (ask "How many plants are on the plot?")
  (answer 8) (unit "plants") (from "2 + 4 + 1 + 1")
  (wrong-if 4 "4 is the most above one mark. Count every X.")
  (hint "Add the X marks above each mark."))
```

```check
(choice
  (ask "Which height do the most plants have?")
  (right "1 foot")
  (wrong "2 feet" "2 is the biggest height, but only 1 plant has it. The most Xs are above 1.")
  (wrong "1/2 foot" "There are 2 Xs above 1/2. There are 4 above 1.")
  (hint "Find the tallest stack of Xs."))
```

A line plot puts an X above the mark of each measurement, so you can see them all at once.

# Lecture

## A pile of numbers

A class measures 10 shells. Each one is measured to the nearest
quarter inch.

Here are the lengths in a list. It is hard to see much in a list.

A line plot shows them all at once. Each X stands for 1 shell.

```figure
(if (>= (said) 1)
  (begin
    (text 160 40 "1, 3/4, 1 1/4, 1/2, 1," 'centre 'small)
    (text 160 58 "1 3/4, 3/4, 1, 1 1/2, 1 1/4" 'centre 'small)))
(if (>= (said) 2) (m4p4-plot 40 280 170 0 8 4 '(0 0 1 2 3 2 1 1 0)))
(if (= (said) 0) (text 160 120 "10 shells" 'centre 'big 'bold))
```

---

## Marks that fit

First, draw a number line. Choose marks that fit the data.

These lengths are in quarters. So mark every quarter inch, from 0 to 2.

Some marks get simpler names. 2 quarters is 1 half. 4 quarters is 1
whole.

Then give the plot a title, with the unit: shell lengths, in inches.

```figure
(if (>= (said) 1) (m4p4-plot 40 280 170 0 8 4 '()))
(if (= (said) 0) (line 32 170 288 170 'ink 1.5))
(if (>= (said) 2)
  (begin
    (arrow 100 130 100 158 'warm 1.5)
    (text 100 122 "2/4" 'centre 'small)
    (arrow 160 130 160 158 'warm 1.5)
    (text 160 122 "4/4" 'centre 'small)))
(if (>= (said) 3) (text 160 60 "Shell lengths (inches)" 'centre 'body 'bold))
```

---

## One X at a time

Now place the shells, one by one. Find each length on the line.

Put an X above its mark. If a mark has an X already, stack the new one
on top.

When all 10 shells are placed, the plot is done. Count the Xs to
check: 10.

```figure
(define data '(4 3 5 2 4 7 3 4 6 5))
(define names '("1" "3/4" "1 1/4" "1/2" "1" "1 3/4" "3/4" "1" "1 1/2" "1 1/4"))
(define (cnt k n l) (if (or (= n 0) (null? l)) 0 (+ (if (= (car l) k) 1 0) (cnt k (- n 1) (cdr l)))))
(define n (if (>= (said) 2) 10 (min 10 (floor (* 0.8 (modulo (seconds) 15))))))
(m4p4-plot 40 280 170 0 8 4 (map (lambda (k) (cnt k n data)) '(0 1 2 3 4 5 6 7 8)))
(if (and (> n 0) (< n 10)) (text 160 50 (string-append "last placed: " (list-ref names (- n 1))) 'centre 'small))
(text 160 80 (string-append (fmt n 0) " of 10 placed") 'centre 'small 'bold)
```

---

## Reading the plot

Now the plot answers questions fast. Which length is most common? Find
the tallest stack.

The tallest stack is above 1. So 3 shells are 1 inch long.

How many shells are longer than 1 inch? Count the Xs to the right of
1: 2, plus 1, plus 1. That is 4.

The shortest shell is the X farthest left, at 1 half inch.

```figure
(still (m4p4-plot 40 280 170 0 8 4 '(0 0 1 2 3 2 1 1 0)))
(if (>= (said) 1)
  (begin
    (frame 148 110 24 52 'warm 2)
    (text 160 96 "3 shells" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (frame 176 124 104 40 'cool 2)
    (text 228 110 "4 longer" 'centre 'small)))
(if (>= (said) 3) (arrow 100 120 100 146 'good 2))
(if (>= (said) 3) (text 90 112 "shortest" 'centre 'small))
```

---

## In eighths

Some data is in eighths. Six beetles are measured: 3 eighths, 5
eighths, 1 half, 5 eighths, 7 eighths and 5 eighths of an inch.

So the line needs a mark for every eighth, from 0 to 1.

1 half goes on the 4 eighths mark. They are the same length.

The tallest stack is at 5 eighths. 3 of the beetles have that length.

```figure
(text 160 40 "3/8, 5/8, 1/2, 5/8, 7/8, 5/8" 'centre 'small)
(m4p4-plot 40 280 170 0 8 8 (if (>= (said) 2) '(0 0 0 1 1 3 0 1 0) '()))
(if (>= (said) 2) (text 160 70 "1/2 = 4/8: the same mark" 'centre 'small))
(if (>= (said) 3) (frame 178 110 24 52 'warm 2))
```

---

## Slips to watch for

Here is a slip. Some people read the height of a stack as a length.

But the length is the number under the stack. The Xs only tell how many
things have that length.

Another slip is to leave out a mark with no Xs. Keep every mark on the
line, even with none above it. That keeps the spacing even.

```figure
(still (m4p4-plot 40 280 170 0 8 8 '(0 0 0 1 1 3 0 1 0)))
(text 190 60 "3 Xs: not 3 inches" 'centre 'small)
(arrow 190 68 190 118 'warm 1.5)
(if (>= (said) 1) (text 190 215 "the length: 5/8 inch" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (circle 220 170 6 'cool)
    (text 245 140 "no Xs: keep it" 'centre 'small)))
```

---

## An example, slowly

Let's make one slowly. Four friends hop as far as they can. They hop 2
and a half, 3, 2 and a half, and 3 and a half feet.

The lengths are in halves. So draw a line from 2 to 4, with a mark
every half foot.

Place the Xs. Two go above 2 and a half. One goes above 3, and one
above 3 and a half.

Last, add the title: hop lengths, in feet.

```figure
(m4p4-plot 40 280 170 4 8 2 (if (>= (said) 2) '(0 2 1 1 0) '()))
(if (= (said) 0) (text 160 60 "2 1/2, 3, 2 1/2, 3 1/2" 'centre 'body))
(if (>= (said) 3) (text 160 60 "Hop lengths (feet)" 'centre 'body 'bold))
```

---

## In short

A line plot shows many measurements at once.

Mark the line in halves, quarters or eighths, to fit the data. Then
put one X above the mark for each measurement.

The stacks show how many have each length. The number under a stack
is the length.

```figure
(still (m4p4-plot 40 280 170 0 8 4 '(0 0 1 2 3 2 1 1 0)))
(if (>= (said) 1) (text 160 60 "one X for each measurement" 'centre 'small))
(if (>= (said) 2) (text 160 85 "number under the stack: the length" 'centre 'small 'bold))
```
