# The range and the mode

```lesson
(objective "Find the range and the mode, and say what each tells you.")
(minutes 20)
(keywords "range (of data)" "mode")
```

You can find how spread out a set of numbers is, and which value comes up most often.

An average gives a typical value, but not how much the numbers vary. The **range** is the biggest number minus the smallest. A big range means the numbers are spread out; a small range means they are close together.

Two buses, 5 trips each, times in minutes:

| Bus | Trip times | Range |
|---|---|---|
| Route 1 | 20, 21, 22, 21, 21 | 22 - 20 = 2 |
| Route 2 | 12, 30, 18, 25, 20 | 30 - 12 = 18 |

Both have a mean of 21 minutes, but Route 1 is far more reliable.

```check
(number
  (ask "Daily high temperatures: 18, 24, 21, 15, 22 °C. What is the range, in degrees?")
  (answer 9) (unit "°C") (from "24 - 15")
  (wrong-if 4 "That is the last number minus the first as written (22 - 18). Use the biggest and the smallest: 24 - 15.")
  (wrong-if 24 "24 is the biggest value. The range is the biggest minus the smallest.")
  (hint "Find the biggest and the smallest.")
  (hint "Take the smallest from the biggest."))
```

---

## What the range tells you

```check
(choice
  (ask "Two plumbers quote for jobs. A's prices have a range of \$40; B's have a range of \$300. What does that tell you?")
  (right "B's prices vary much more from job to job")
  (wrong "B is more expensive"
    "The range says how spread out the prices are, not how high. B's prices could be low on average but vary a lot.")
  (wrong "A does fewer jobs"
    "The range says nothing about how many jobs. It is the gap between the highest and lowest price.")
  (hint "The range measures spread, not size."))
```

---

## The mode

The **mode** is the value that comes up most often. It is the only average that works for things that are not numbers, like the most popular color or T-shirt size (S, M, L). It works for numbers too.

Shoe sizes sold: 8, 9, 9, 10, 9, 7, 8. Size 9 comes up 3 times, more than any other, so the mode is 9.

```check
(number
  (ask "Number of people in each car passing: 1, 2, 1, 1, 3, 2, 1, 4. What is the mode?")
  (answer 1)
  (wrong-if 4 "4 is the biggest number. The mode is the one that comes up most often.")
  (wrong-if 2 "2 comes up twice; 1 comes up 4 times.")
  (hint "Count how many times each number appears."))
```

---

## No mode, or two

If every value comes up once, there is no mode. If two values tie for most often, both are modes.

```example
(example
  (problem "Scores: 6, 8, 7, 8, 6, 9. Find the mode and the range.")
  (step "6 comes up twice, 8 comes up twice, 7 and 9 once.")
  (step "6 and 8 tie, so both are modes.")
  (step "Range: 9 - 6 = 3.")
  (answer "Modes 6 and 8; range 3."))
```

```check
(number
  (ask "Now you: prices of a loaf in 6 shops: \$3, \$4, \$3, \$5, \$3, \$6. What is the range, in dollars?")
  (answer 3) (unit "dollars") (from "6 - 3")
  (wrong-if 6 "6 is the highest price. Take the lowest away from it.")
  (hint "Highest minus lowest."))
```

---

## Practice

```check
(choice
  (ask "A store wants to know which T-shirt size to order most of. Which should it look at?")
  (right "The mode of the sizes sold")
  (wrong "The mean of the sizes sold"
    "Sizes like S, M, L cannot be added up, and a mean size might not exist. The mode tells you the size bought most.")
  (wrong "The range of the sizes sold"
    "The range tells you the spread of sizes, not which one sells most.")
  (hint "Which average tells you the most common value?"))
```

```check
(number
  (ask "Find the range of 105, 98, 112, 101, 99.")
  (answer 14) (from "112 - 98")
  (wrong-if 6 "That is 105 - 99, the first and last. Use the biggest and the smallest: 112 - 98.")
  (hint "Biggest minus smallest."))
```

The range (biggest minus smallest) shows how spread out data are; the mode is the value that comes up most often.

# Lecture

## Same average, different story

An average gives a typical value. It does not say how much the numbers
vary.

Here are five trips on each of two buses, in minutes. Both buses
average 30 minutes.

But Bus A is always within a minute of that, and Bus B takes anything
from 22 to 40. If you have a train to catch, that difference matters.

```figure
(still
  (text 50 45 "Bus A" 'left 'small 'bold)
  (line 50 85 270 85 'ink 1.5)
  (text 50 130 "Bus B" 'left 'small 'bold)
  (line 50 165 270 165 'ink 1.5)
  (for-range 0 3
    (lambda (i)
      (let ((x (+ 50 (* 110 i))))
        (line x 85 x 90 'ink 1) (text x 101 (+ 20 (* 10 i)) 'centre 'small)
        (line x 165 x 170 'ink 1) (text x 181 (+ 20 (* 10 i)) 'centre 'small))))
  (circle 149 78 4 'ink) (circle 160 78 4 'ink) (circle 160 68 4 'ink)
  (circle 160 58 4 'ink) (circle 171 78 4 'ink)
  (circle 72 158 4 'ink) (circle 116 158 4 'ink) (circle 127 158 4 'ink)
  (circle 215 158 4 'ink) (circle 270 158 4 'ink))
(if (>= (said) 1) (text 160 208 "both: mean 30 minutes" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (line 149 85 171 85 'warm 5)
    (line 72 165 270 165 'warm 5)))
```

---

## The range

The range measures that spread. It is the biggest number take away the
smallest.

For Bus A, 31 take away 29 is 2 minutes. For Bus B, 40 take away 22 is
18 minutes. A small range means the numbers are close together; a big
range means they are spread out.

```figure
(still
  (text 50 45 "Bus A" 'left 'small 'bold)
  (line 50 85 270 85 'ink 1.5)
  (text 50 130 "Bus B" 'left 'small 'bold)
  (line 50 165 270 165 'ink 1.5)
  (for-range 0 3
    (lambda (i)
      (let ((x (+ 50 (* 110 i))))
        (line x 85 x 90 'ink 1) (text x 101 (+ 20 (* 10 i)) 'centre 'small)
        (line x 165 x 170 'ink 1) (text x 181 (+ 20 (* 10 i)) 'centre 'small))))
  (circle 149 78 4 'ink) (circle 160 78 4 'ink) (circle 160 68 4 'ink)
  (circle 160 58 4 'ink) (circle 171 78 4 'ink)
  (circle 72 158 4 'ink) (circle 116 158 4 'ink) (circle 127 158 4 'ink)
  (circle 215 158 4 'ink) (circle 270 158 4 'ink)
  (line 149 85 171 85 'warm 5)
  (line 72 165 270 165 'warm 5)
  (text 160 208 "range = biggest - smallest" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 270 45 "31 - 29 = 2" 'right 'small)
    (text 270 130 "40 - 22 = 18" 'right 'small)))
```

---

## Biggest and smallest, wherever they are

To find the range, look for the biggest and the smallest numbers,
wherever they are in the list.

A week's spending: 60, 45, 80, 55 and 70. The biggest is 80, the
smallest is 45, and the range is 80 take away 45: 35.

A common slip is to take the last number from the first, 70 take away
60, and get 10. The order of the list does not matter; only the two
ends of the spread do.

```figure
(still
  (let ((box (lambda (x v) (frame (- x 20) 80 40 30 'ink 1.5) (text x 100 v 'centre 'small))))
    (box 60 60) (box 110 45) (box 160 80) (box 210 55) (box 260 70)))
(if (>= (said) 1)
  (begin
    (frame 138 78 44 34 'warm 3)
    (frame 88 78 44 34 'warm 3)
    (text 160 150 "80 - 45 = 35" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 190 "not 70 - 60 = 10" 'centre 'small))
```

---

## Spread, not size

The range tells you how much numbers vary, not how big they are. Two
cleaners quote for jobs. A's quotes run from 100 to 120: a range
of 20. B's run from 60 to 210: a range of 150.

B's prices vary far more. That does not make B dearer: some of B's
quotes are the cheapest of all.

And the range uses only two numbers, the ends. One unusual value, like
a single bus trip stuck behind a crash, can make it big.

```figure
(still
  (line 40 170 280 170 'ink 1.5)
  (line 40 165 40 175 'ink 1) (text 40 190 "0" 'centre 'small)
  (line 136 165 136 175 'ink 1) (text 136 190 "100" 'centre 'small)
  (line 232 165 232 175 'ink 1) (text 232 190 "200" 'centre 'small)
  (text 30 84 "A" 'right 'small 'bold)
  (line 136 80 155.2 80 'warm 6)
  (text 146 66 "range 20" 'centre 'small)
  (text 30 134 "B" 'right 'small 'bold)
  (line 97.6 130 241.6 130 'warm 6)
  (text 170 116 "range 150" 'centre 'small))
(if (>= (said) 1) (text 160 40 "B varies more; not dearer" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 210 "only the two ends count" 'centre 'small))
```

---

## The mode

The mode is the value that comes up most often.

A shop sells shoes in sizes 7, 8, 8, 9, 8, 10 and 9. Count each size.
Size 8 comes up three times, more than any other, so the mode is 8.

That is just what the shop wants to know: which size to stock the most
of.

```figure
(still
  (text 160 40 "sizes sold: 7, 8, 8, 9, 8, 10, 9" 'centre 'small)
  (text 80 200 "7" 'centre 'small)
  (text 130 200 "8" 'centre 'small)
  (text 180 200 "9" 'centre 'small)
  (text 230 200 "10" 'centre 'small))
(define (stack x n)
  (for-range 0 n
    (lambda (j)
      (begin
        (rect (- x 15) (- 160 (* 22 j)) 30 20 'cool)
        (frame (- x 15) (- 160 (* 22 j)) 30 20 'ink 1)))))
(if (>= (said) 1)
  (begin
    (stack 80 1) (stack 130 3) (stack 180 2) (stack 230 1)
    (frame 112 113 36 70 'warm 3)
    (text 230 100 "mode: 8" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 70 "stock the most of size 8" 'centre 'small))
```

---

## Not only numbers

The mode is the only average that works for things that are not
numbers: T-shirt sizes, or the most popular color.

You cannot add up small, medium and large, so there is no mean size.
But you can count. Here, medium sold the most: the mode is M.

```figure
(still
  (nu2-axis 0 10 2)
  (let ((bar (lambda (i name v)
               (let ((t (nu2-y v 0 10)) (x (+ 62 (* i 60))))
                 (rect x t 40 (- 200 t) 'cool)
                 (frame x t 40 (- 200 t) 'ink 1)
                 (text (+ x 20) 214 name 'centre 'small)))))
    (bar 0 "S" 4) (bar 1 "M" 9) (bar 2 "L" 6) (bar 3 "XL" 2)))
(if (>= (said) 1)
  (begin
    (frame 120 45 44 157 'warm 3)
    (text 230 60 "mode: M" 'centre 'body 'bold)))
```

---

## No mode, or two

If every value comes up once, there is no mode. In 3, 5, 8 and 9, no
value repeats.

If two values tie for most often, both are modes. In 4, 6, 5, 6, 4 and
7, both 4 and 6 come up twice, so the modes are 4 and 6.

And the range of that list is 7 take away 4: 3.

```figure
(still
  (text 160 60 "3, 5, 8, 9" 'centre 'body)
  (text 160 82 "no mode" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 160 125 "4, 6, 5, 6, 4, 7" 'centre 'body)
    (text 160 147 "modes: 4 and 6" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 185 "range: 7 - 4 = 3" 'centre 'small 'bold))
```

---

## In short

The range is the biggest number take away the smallest. It shows how
spread out the numbers are, not how big.

The mode is the value that comes up most often. It works for sizes and
colors too.

Next, the practice: you will find some ranges and modes yourself.

```figure
(still
  (text 160 70 "range = biggest - smallest" 'centre 'body 'bold)
  (text 160 92 "how spread out" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 140 "mode = most often" 'centre 'body 'bold)
    (text 160 162 "numbers, sizes, colors" 'centre 'small)))
```
