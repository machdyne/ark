# Totals and differences on a line plot

```lesson
(objective "Find a total and the difference between the greatest and least measurements on a line plot, adding and subtracting fractions with unlike denominators.")
(standards "5.MD.B.2")
(minutes 25)
```

You can add and subtract the measurements on a line plot, even with unlike denominators.

Mia measures 8 leaves, to the nearest eighth inch.

```figure
(m5p4-plot 40 280 160 0 8 8 '(0 0 2 1 3 0 1 1 0))
(caption "Leaf lengths (inches)")
```

The longest leaf is 7/8 inch. The shortest is 1/4 inch.

```check
(number
  (ask "How much longer is the longest leaf than the shortest? (inches)")
  (answer 0.625) (unit "in") (from "7/8 - 1/4")
  (wrong-if 1.5 "That is 6/4: it takes 7 - 1 and 8 - 4. Write 1/4 as 2/8 first: 7/8 - 2/8.")
  (wrong-if 0.75 "That is 6/8: 7 - 1, as if 1/4 were 1/8. 1/4 = 2/8, so 7/8 - 2/8 = 5/8.")
  (hint "Write 1/4 in eighths.")
  (hint "7/8 - 2/8 = ?"))
```

---

## The leaves at one mark

3 leaves are 1/2 inch long. Laid end to end, they make $1/2 + 1/2 + 1/2$.

```check
(number
  (ask "How long are the three 1/2-inch leaves together? (inches)")
  (answer 1.5) (unit "in") (from "1/2 + 1/2 + 1/2")
  (wrong-if 0.5 "Each leaf is 1/2 inch. 3 of them are 3 halves, not 1.")
  (wrong-if 0.375 "That is 3/8. The leaves are 1/2 inch, not 1/8: 3 halves = 1 1/2.")
  (hint "3 halves = 3/2.")
  (hint "3/2 = 1 1/2"))
```

---

## A worked example: the total

```example
(example
  (problem "Find the total length of all 8 leaves.")
  (step "Read the plot: 1/4, 1/4, 3/8, 1/2, 1/2, 1/2, 3/4, 7/8.")
  (step "Write all in eighths: 2/8 + 2/8 + 3/8 + 4/8 + 4/8 + 4/8 + 6/8 + 7/8.")
  (step (number (ask "Add them. How many inches long are the 8 leaves in all?") (answer 4) (from "2/8 + 2/8 + 3/8 + 4/8 + 4/8 + 4/8 + 6/8 + 7/8")
          (wrong-if 32 "32 eighths is right, but the question asks for inches. 32/8 = 4.")))
  (answer "The leaves are 32/8 = 4 inches long in all."))
```

---

## Another plot

Leo measures how much each of 6 plants grew in a week.

```figure
(m5p4-plot 40 280 160 0 8 8 '(0 1 0 2 0 0 2 0 1))
(caption "Growth in a week (inches)")
```

```check
(number
  (ask "How much more did the plant that grew most grow than the one that grew least? (inches)")
  (answer 0.875) (unit "in") (from "1 - 1/8")
  (wrong-if 1 "The least is 1/8 inch, not 0. Take 1 - 1/8.")
  (hint "The most is 1 inch. The least is 1/8 inch.")
  (hint "1 = 8/8. 8/8 - 1/8 = ?"))
```

---

## Practice

```check
(number
  (ask "On Leo's plot, what is the total growth of the two plants at 3/8? (inches)")
  (answer 0.75) (unit "in") (from "3/8 + 3/8")
  (wrong-if 0.375 "That is one plant. Two plants are at 3/8: add 3/8 + 3/8.")
  (hint "3/8 + 3/8 = 6/8."))
```

```check
(number
  (ask "What is the total growth of all 6 plants on Leo's plot? (inches)")
  (answer 3.375) (unit "in") (from "1/8 + 3/8 + 3/8 + 3/4 + 3/4 + 1")
  (wrong-if 6 "6 is the number of plants. Add their growth: 1/8 + 3/8 + 3/8 + 3/4 + 3/4 + 1.")
  (wrong-if 27 "27 eighths is right, but the question asks for inches. 27/8 = 3 3/8.")
  (hint "Write each in eighths: 1, 3, 3, 6, 6 and 8 eighths.")
  (hint "27 eighths = 27/8 = 3 3/8"))
```

Write the measurements with a common denominator, then add or subtract.

# Lecture

## Questions for a plot

Last time, you made line plots. Now you use one to answer questions.

Noor measured seven bean seeds, to the nearest eighth inch. Here is the
line plot.

There are two questions. How long are the seeds all together? And how
much longer is the longest seed than the shortest?

```figure
(still
  (text 160 36 "Seed lengths (inches)" 'centre 'small)
  (m5p4-plot 40 280 160 0 8 8 '(0 0 0 2 2 1 2 0 0)))
(if (>= (said) 2)
  (begin
    (text 160 70 "all together?" 'centre 'body)
    (text 160 96 "longest - shortest?" 'centre 'body)))
```

---

## Read every X

First, read the plot. Each X is one seed.

Two Xs at three eighths means two seeds of three eighths. Then there
are two of one half, one of five eighths, and two of three fourths.

That is seven Xs for seven seeds.

```figure
(still (m5p4-plot 40 280 160 0 8 8 '(0 0 0 2 2 1 2 0 0)))
(if (>= (said) 1) (text 160 44 "3/8, 3/8, 1/2, 1/2, 5/8, 3/4, 3/4" 'centre 'small))
(if (>= (said) 2) (text 160 80 "7 Xs: 7 seeds" 'centre 'body 'bold))
```

---

## All in eighths

To add these, the parts must be the same size. Halves, fourths and
eighths are unlike denominators.

Eight works as a common denominator. Both two and four divide eight.

One half is four eighths. Three fourths is six eighths.

Now the list is three, three, four, four, five, six and six eighths.

```figure
(define (row l y)
  (for-range 0 7
    (lambda (i) (text (+ 40 (* 40 i)) y (list-ref l i) 'centre 'body))))
(still (row '("3/8" "3/8" "1/2" "1/2" "5/8" "3/4" "3/4") 60))
(if (= (said) 1) (text 160 110 "common denominator: 8" 'centre 'body))
(if (>= (said) 2) (text 160 110 "1/2 = 4/8      3/4 = 6/8" 'centre 'body))
(if (>= (said) 3)
  (begin
    (row '("3/8" "3/8" "4/8" "4/8" "5/8" "6/8" "6/8") 160)
    (text 160 205 "all in eighths" 'centre 'small 'bold)))
```

---

## The total

Now lay the seeds end to end, one after another.

In eighths, add the numerators: three, three, four, four, five, six and
six. That makes thirty-one.

So the total is thirty-one eighths of an inch.

Thirty-one divided by eight is three, with seven left over. That is
three and seven eighths inches.

```figure
(define lens '(3 3 4 4 5 6 6))
(still
  (text 160 36 "the seeds end to end" 'centre 'small)
  (number-line 30 270 150 0 4 1 1))
(define n (if (>= (said) 1) 7 (min 7 (+ 1 (floor (/ (seconds) 0.8))))))
(let loop ((l lens) (i 0) (x 30))
  (if (and (pair? l) (< i n))
    (begin
      (rect x 100 (* 7.5 (car l)) 22 (if (even? i) 'cool 'warm))
      (frame x 100 (* 7.5 (car l)) 22 'ink 1)
      (loop (cdr l) (+ i 1) (+ x (* 7.5 (car l)))))))
(if (>= (said) 1) (text 160 70 "3+3+4+4+5+6+6 = 31" 'centre 'body))
(if (>= (said) 2) (math 160 205 (if (>= (said) 3) "31/8 = 3 7/8" "31/8") 22))
(if (>= (said) 3) (line 262.5 92 262.5 150 'bad 1.5))
```

---

## A stack is a shortcut

A stack of Xs is a shortcut. Two seeds are three fourths of an inch
each.

Together they are three fourths plus three fourths. That is six
fourths.

Six fourths is one and two fourths, or one and a half inches. You could
also say two times three fourths.

```figure
(still (number-line 30 290 150 0 2 0.25 1))
(rect 30 100 97.5 22 'cool)
(frame 30 100 97.5 22 'ink 1)
(text 78.75 92 "3/4" 'centre 'small)
(if (>= (said) 1)
  (begin
    (rect 127.5 100 97.5 22 'warm)
    (frame 127.5 100 97.5 22 'ink 1)
    (text 176.25 92 "3/4" 'centre 'small)
    (text 160 50 "3/4 + 3/4 = 6/4" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (dot 225 150 'warm)
    (text 160 205 "6/4 = 1 1/2 = 2 x (3/4)" 'centre 'body 'bold)))
```

---

## Longest minus shortest

Now the second question. How much longer is the longest seed than the
shortest?

The longest is three fourths of an inch. The shortest is three eighths.

Write three fourths as six eighths. Six eighths minus three eighths is
three eighths.

So the longest seed is three eighths of an inch longer. On the plot,
that is three marks apart.

```figure
(still (m5p4-plot 40 280 160 0 8 8 '(0 0 0 2 2 1 2 0 0)))
(if (>= (said) 1)
  (begin
    (text 130 60 "shortest" 'centre 'small)
    (arrow 130 66 130 120 'ink 1)
    (text 220 60 "longest" 'centre 'small)
    (arrow 220 66 220 120 'ink 1)))
(if (>= (said) 2) (text 160 36 "6/8 - 3/8 = 3/8" 'centre 'body 'bold))
(if (>= (said) 3)
  (begin
    (line 130 108 220 108 'ink 1.5)
    (line 130 103 130 113 'ink 1.5)
    (line 220 103 220 113 'ink 1.5)
    (text 175 100 "3 marks" 'centre 'small)))
```

---

## The long seeds

A plot can answer other questions too. Which seeds are longer than one
half inch?

Look to the right of the half mark. There are three Xs: one at five
eighths, and two at three fourths.

Together they are five eighths plus six eighths plus six eighths. That
is seventeen eighths, or two and one eighth inches.

```figure
(still (m5p4-plot 40 280 160 0 8 8 '(0 0 0 2 2 1 2 0 0)))
(text 160 40 "longer than 1/2 inch?" 'centre 'body)
(if (>= (said) 1) (frame 176 118 58 40 'ink 2))
(if (>= (said) 1) (text 205 108 "3 seeds" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 212 "5/8 + 6/8 + 6/8 = 17/8 = 2 1/8" 'centre 'small 'bold))
```

---

## Two slips

Watch for two slips.

Thirty-one is not the answer. The total is thirty-one eighths of an
inch, which is three and seven eighths.

And add every X, not every mark. Two Xs at one mark means two seeds, so
add that length twice.

```figure
(still (text 160 40 "two slips" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 90 "31 inches?" 'centre 'body)
    (line 110 85 210 85 'bad 2)
    (text 160 116 "31/8 = 3 7/8 inches" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 166 "every X counts:" 'centre 'body)
    (text 160 192 "2 Xs = add it twice" 'centre 'body 'bold)))
```

---

## Does it make sense?

Always check a total with a quick estimate.

There are seven seeds, each about half an inch. Seven halves is three
and a half inches.

Our total, three and seven eighths inches, is close to that. It makes
sense.

```figure
(still (text 160 50 "estimate" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 100 "7 seeds, about 1/2 inch each" 'centre 'body)
    (text 160 126 "7 halves = 3 1/2 inches" 'centre 'body)))
(if (>= (said) 2) (text 160 180 "3 7/8 is close: good" 'centre 'body 'bold))
```

---

## In short

A line plot holds the measurements. Each X is one of them.

To find a total or a difference, write the lengths with a common
denominator. Then add or subtract.

Give the answer in the unit, and check it with an estimate. Next, you
will try some yourself.

```figure
(still (m5p4-plot 40 280 120 0 8 8 '(0 0 0 2 2 1 2 0 0)))
(if (>= (said) 1) (text 160 175 "common denominator first" 'centre 'body))
(if (>= (said) 2) (text 160 205 "the unit, and an estimate" 'centre 'body 'bold))
```
