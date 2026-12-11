# Ratio tables

```lesson
(objective "Make a table of equivalent ratios by multiplying both quantities by the same number and by adding columns.")
(standards "6.RP.A.3a")
(minutes 25)
(keywords "ratio table")
```

You can list many equivalent ratios at once in a table.

A green paint is 2 cups of yellow for every 3 cups of blue. Multiply
both numbers by 2, 3 and 4 to get 4 : 6, 6 : 9 and 8 : 12.

A **ratio table** is a table of equivalent ratios. Each column is one
pair, and every column describes the same mixture.

```figure
(m6p1-table 30 80 84 44 '(("yellow" "2" "4" "6" "8") ("blue" "3" "6" "9" "12")))
(m6p1-hop 30 80 84 44 0 1 -1 "× 2")
(m6p1-hop 30 132 84 44 0 2 1 "× 3")
(caption "Cups of yellow and blue paint")
```

```check
(number
  (ask "Add a column to the table: 10 cups of yellow go with how many cups of blue?")
  (answer 15) (from "3 * 5")
  (true "2 * 5 = 10")
  (wrong-if 11 "11 adds 8 to 3, as 2 + 8 = 10. But 10 is 5 times 2, so multiply 3 by 5.")
  (wrong-if 14 "14 continues 12 by adding 2. The blue grows by 3 for each 2 yellow: 12 + 3 = 15.")
  (hint "10 = 2 × 5"))
```

---

## Adding columns

You can also add two columns. 2 : 3 is 1 batch and 4 : 6 is 2 batches.
Pour them together and you have 3 batches: 2 + 4 = 6 cups of yellow and
3 + 6 = 9 cups of blue. So 6 : 9 is in the table too.

This works because both columns are batches of the same mixture.
Adding the same number to both quantities does not work: 2 : 3 is not
equivalent to 4 : 5.

```check
(choice
  (ask "A table has the columns 3 : 5 and 6 : 10. Which column can you get by adding them?")
  (right "9 : 15" (true "3 + 6 = 9") (true "5 + 10 = 15"))
  (wrong "9 : 10" "Add both rows: the top gives 3 + 6 = 9 and the bottom 5 + 10 = 15.")
  (wrong "8 : 10" (true "3 + 5 = 8") "8 adds the 3 and the 5 of one column. Add the two columns, top with top and bottom with bottom.")
  (hint "Add the top numbers, then the bottom numbers."))
```

---

## Adding the first column again

Adding the first column again and again gives the multiples: 2 : 3,
4 : 6, 6 : 9, 8 : 12. The top row counts by 2 and the bottom row by 3.
Each row goes up by its own number, never both by the same number.

```check
(number
  (ask "A ratio table starts 5 : 2, 10 : 4, 15 : 6. What goes with 20 in the next column?")
  (answer 8) (from "2 * 4")
  (true "5 * 4 = 20")
  (wrong-if 7 "The top row goes up by 5 each time, the bottom by 2. 6 + 2 = 8.")
  (wrong-if 11 "11 adds 5, the step of the top row. The bottom row goes up by 2.")
  (hint "The bottom row counts by 2."))
```

---

## Worked example

```example
(example
  (problem "A recipe uses 3 eggs for every 4 cups of flour. Make a ratio table with 4 columns.")
  (step "First column: 3 eggs, 4 cups.")
  (step "Times 2: 6 eggs, 8 cups. Times 3: 9 eggs, 12 cups.")
  (step "Add the first and third columns: 3 + 9 = 12 eggs, 4 + 12 = 16 cups.")
  (answer "3 : 4, 6 : 8, 9 : 12, 12 : 16"))
```

Now one to finish: the same recipe with 30 eggs.

```check
(number
  (ask "How many cups of flour go with 30 eggs?")
  (answer 40) (from "4 * 10") (unit "cups")
  (true "3 * 10 = 30")
  (wrong-if 31 "31 adds 27 to 4, as 3 + 27 = 30. Multiply instead: 30 = 3 × 10.")
  (hint "30 = 3 × ?"))
```

---

## Practice

```check
(number
  (ask "A ratio table for 4 : 7 has a column 12 : ?. What is the missing number?")
  (answer 21) (from "7 * 3")
  (true "4 * 3 = 12")
  (wrong-if 15 "15 adds 8 to 7, as 4 + 8 = 12. Multiply both by 3.")
  (hint "12 = 4 × 3"))
```

```check
(choice
  (ask "Which list could be one row of a ratio table whose other row is 2, 4, 6, 8?")
  (right "5, 10, 15, 20")
  (wrong "5, 7, 9, 11" "This row adds 2 each time, the same as the other row. Then 2 : 5 and 4 : 7 would not be equivalent.")
  (wrong "5, 6, 7, 8" "This row adds 1 each time. 2 : 5 times 2 is 4 : 10, not 4 : 6.")
  (hint "The first column is 2 : 5. Multiply both by 2, 3, 4."))
```

---

```check
(number
  (ask "A ratio table has the columns 6 : 1 and 18 : 3. Add them. What is the top number of the new column?")
  (answer 24) (from "6 + 18")
  (true "1 + 3 = 4")
  (wrong-if 19 "19 is 18 + 1, a top and a bottom number. Add top with top: 6 + 18.")
  (hint "Add the top numbers."))
```

So: a ratio table lists equivalent ratios; make columns by multiplying both quantities by the same number, or by adding two columns.

# Lecture

## Mixing green

You mix green paint from 2 cups of yellow and 3 cups of blue. That is
one batch.

But one batch will not paint a whole wall. You need more paint, and it
must be the same green.

How much yellow and blue do you need? A ratio table keeps track.

```figure
(still (text 160 30 "one batch of green" 'centre 'body 'bold))
(m6p1-tapes 110 60 40 '(("yellow" 2 "1") ("blue" 3 "1")))
(if (>= (said) 1) (text 160 160 "more paint, the same green" 'centre 'small))
(if (>= (said) 2) (text 160 200 "how much of each?" 'centre 'body 'bold))
```

---

## Multiply both

Two batches take twice as much of each: 4 cups of yellow and 6 cups of
blue.

Three batches take 6 and 9. Four batches take 8 and 12.

Write each pair in a column. That is a ratio table. Every column is the
same green.

```figure
(define cols
  (cond ((>= (said) 2) '(("yellow" "2" "4" "6" "8") ("blue" "3" "6" "9" "12")))
        ((>= (said) 1) '(("yellow" "2" "4" "6") ("blue" "3" "6" "9")))
        (else '(("yellow" "2" "4") ("blue" "3" "6")))))
(m6p1-table 30 80 84 44 cols)
(m6p1-hop 30 80 84 44 0 1 -1 "x 2")
(if (>= (said) 1) (m6p1-hop 30 132 84 44 0 2 1 "x 3"))
(if (>= (said) 2) (text 160 205 "every column: the same green" 'centre 'small 'bold))
```

---

## Why it stays the same

Each column is a whole number of batches. Pour two batches into one
can, and each batch still has 2 yellow for every 3 blue.

So the share of yellow never changes. In every column, yellow is 2 of
every 5 cups.

That is what equivalent ratios mean: the same mix, in a bigger or
smaller amount.

```figure
(define k (+ 1 (modulo (floor (seconds)) 3)))
(m6p1-tapes 90 50 (/ 60 k) (list (list "yellow" (* 2 k) "") (list "blue" (* 3 k) "")))
(text 160 150 (string-append (fmt k 0) " batch" (if (> k 1) "es: " ": ") (fmt (* 2 k) 0) " : " (fmt (* 3 k) 0)) 'centre 'body 'bold)
(if (>= (said) 1) (text 160 185 "yellow: 2 of every 5 cups" 'centre 'small))
(if (>= (said) 2) (text 160 215 "the same mix, a different amount" 'centre 'small 'bold))
```

---

## Adding columns

There is another way to make a column. You can add two columns
together.

2 : 3 is one batch. 4 : 6 is two batches. Pour them together, and you
have three batches.

Add the tops: 2 plus 4 is 6. Add the bottoms: 3 plus 6 is 9. So 6 : 9
is in the table too.

```figure
(m6p1-table 50 70 84 50 (if (>= (said) 2) '(("yellow" "2" "4" "6") ("blue" "3" "6" "9")) '(("yellow" "2" "4") ("blue" "3" "6"))))
(if (>= (said) 1)
  (begin
    (text 159 160 "1 batch" 'centre 'small)
    (text 209 160 "2 batches" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 259 60 "2 + 4" 'centre 'small)
    (text 259 140 "3 + 6" 'centre 'small)
    (text 160 200 "1 batch + 2 batches = 3 batches" 'centre 'small 'bold)))
```

---

## Counting up the rows

Add the first column again and again. You get 2 : 3, then 4 : 6, then
6 : 9, then 8 : 12.

Look along each row. The yellow row counts by 2. The blue row counts by
3.

Each row goes up by its own number. That is the pattern to look for.

```figure
(define n (+ 2 (modulo (floor (seconds)) 4)))
(define (up s k)
  (let loop ((i k) (acc '()))
    (if (> i 0) (loop (- i 1) (cons (fmt (* s i) 0) acc)) acc)))
(m6p1-table 20 80 70 42 (list (cons "yellow" (up 2 n)) (cons "blue" (up 3 n))))
(if (>= (said) 1)
  (begin
    (text 160 60 "yellow: + 2 each time" 'centre 'small)
    (text 160 160 "blue: + 3 each time" 'centre 'small)))
(if (>= (said) 2) (text 160 205 "each row has its own step" 'centre 'small 'bold))
```

---

## The trap

Here is a trap. Some people add the same number to both. From 2 : 3,
they add 2 and get 4 : 5.

But 4 : 5 is not the same green. Look at the bars. 4 : 6 has the same
share of yellow as 2 : 3. But 4 : 5 has more.

So never add the same number to both. Multiply both by the same number,
or add whole columns.

```figure
(define (bar y lab parts sh)
  (text 80 (+ y 18) lab 'right 'small 'bold)
  (frac-bar-at 90 y 180 26 parts sh 'accent))
(bar 50 "2 : 3" 5 2)
(text 290 68 "+ 2" 'centre 'small)
(if (>= (said) 1)
  (begin
    (bar 100 "4 : 6" 10 4)
    (bar 150 "4 : 5" 9 4)
    (text 290 118 "same" 'centre 'small)
    (text 290 168 "more" 'centre 'small)))
(if (>= (said) 2) (text 160 215 "multiply both, or add columns" 'centre 'small 'bold))
```

---

## An example, slowly

A recipe uses 3 eggs for every 4 cups of flour. How much flour goes
with 30 eggs?

Start the table: 3 eggs, 4 cups.

30 is 3 times 10. So multiply both by 10.

4 times 10 is 40. So 30 eggs go with 40 cups of flour.

A common slip is to add 27 to both, which gives 31 cups. That changes
the recipe.

```figure
(m6p1-table 50 80 84 60 (if (>= (said) 3) '(("eggs" "3" "30") ("flour" "4" "40")) '(("eggs" "3" "30") ("flour" "4" "?"))))
(if (>= (said) 2)
  (begin
    (m6p1-hop 50 80 84 60 0 1 -1 "x 10")
    (m6p1-hop 50 132 84 60 0 1 1 "x 10")))
(if (>= (said) 4) (text 160 205 "not 4 + 27 = 31" 'centre 'small))
```

---

## In short

A ratio table lists equivalent ratios. Each column is the same mix.

Make a column by multiplying both numbers by the same number. Or add two
columns.

Each row grows by its own step. Never add the same number to both rows.

```figure
(m6p1-table 30 50 84 44 '(("yellow" "2" "4" "6" "8") ("blue" "3" "6" "9" "12")))
(if (>= (said) 1) (text 160 140 "multiply both, or add columns" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 180 "never the same number to both" 'centre 'small))
```
