# A fraction of a fraction

```lesson
(objective "Find a fraction of a fraction with an area model, such as (1/2) x (1/3) = 1/6 and (2/3) x (4/5) = 8/15.")
(standards "5.NF.B.4a")
(minutes 25)
```

You can take a fraction of a fraction. What is $1/2$ of $1/3$?

Start with a square: 1 whole. Cut it into 3 equal rows, and shade 1
row: that is $1/3$. Now cut the square into 2 equal columns. Half of
the shaded row is 1 small part.

The square now has $2 * 3 = 6$ equal parts. So

$$ (1/2) * (1/3) = 1/6 $$

```figure
(m5p3-area 85 50 150 150 1 2 1 3)
(math 55 75 "1/3" 18)
(math 122 30 "1/2" 18)
(text 160 222 "half of the top row: 1 of 6 parts" 'centre 'small)
```

```check
(fraction
  (ask "Find" (math "(1/2) * (1/4)") ", which is" (math "1/2") "of" (math "1/4") ".")
  (answer 1 8) (equivalent) (true "(1/2) * (1/4) = 1/8")
  (wrong-if (2 4) "Half of 1/4 is smaller than 1/4. Cut the square into 4 rows and 2 columns: 8 parts.")
  (wrong-if (1 6) "That adds the denominators. 4 rows and 2 columns make 4 x 2 = 8 parts.")
  (hint "4 rows, 2 columns: how many parts?"))
```

---

## Reading the area model

In the square:

- the rows show the second fraction ($1/3$: 1 of 3 rows);
- the columns show the first fraction ($1/2$: 1 of 2 columns);
- where they cross is the product.

The whole square has (columns) x (rows) equal parts. That is the
denominator of the product.

```check
(choice
  (ask "A square is cut into 4 columns and 5 rows. How many equal parts does it have?")
  (right "20" (true "4 * 5 = 20"))
  (wrong "9"
    "That adds 4 and 5. Each of the 5 rows is cut into 4 parts: 5 x 4 = 20.")
  (wrong "5"
    "5 is the number of rows. Each row has 4 parts.")
  (hint "Each row has 4 parts. There are 5 rows."))
```

---

## More than one part

$(2/3) * (4/5)$ is $2/3$ of $4/5$.

- Cut the square into 5 rows. Shade 4 of them: $4/5$.
- Cut it into 3 columns. Take 2 of them.
- They cross in $2 * 4 = 8$ parts, of $3 * 5 = 15$.

$$ (2/3) * (4/5) = 8/15 $$

```figure
(define a (slider 'a 0 3 2 "Columns taken" 1))
(m5p3-area 85 40 150 150 a 3 4 5)
(math 55 110 "4/5" 18)
(text 160 28 (string-append (m5p3-s a 3) " of the columns taken") 'centre 'small)
(text 160 215 (string-append (fmt (* a 4) 0) " of 15 parts where they cross") 'centre 'small)
```

```check
(fraction
  (ask "Move the slider to 1. What is" (math "(1/3) * (4/5)") "?")
  (answer 4 15) (equivalent) (true "(1/3) * (4/5) = 4/15")
  (wrong-if (5 8) "Do not add. The square has 3 x 5 = 15 parts, and 1 column crosses 4 shaded rows.")
  (wrong-if (4 5) "1/3 of 4/5 is smaller than 4/5. Count the parts where they cross: 4 of 15.")
  (hint "Count the parts where the column crosses the shaded rows."))
```

---

## Worked example

```example
(example
  (problem "Find (3/4) x (1/2) with an area model.")
  (step "Cut a square into 2 rows. Shade 1 row: 1/2.")
  (step "Cut it into 4 columns. Take 3 of them.")
  (step "They cross in 3 x 1 = 3 parts, of 4 x 2 = 8.")
  (answer "(3/4) x (1/2) = 3/8."))
```

```example
(example
  (problem "Find (2/5) x (2/3) with an area model.")
  (step "3 rows, 2 shaded: 2/3. 5 columns, 2 taken: 2/5.")
  (step (fraction (ask "They cross in 2 x 2 parts, of 5 x 3. What is the product?") (answer 4 15) (equivalent) (true "(2/5) * (2/3) = 4/15")
    (wrong-if (4 8) "The square has 5 x 3 = 15 parts, not 5 + 3.")))
  (answer "(2/5) x (2/3) = 4/15."))
```

---

## Practice

```check
(fraction
  (ask "Find" (math "(1/3) * (1/4)") ".")
  (answer 1 12) (equivalent) (true "(1/3) * (1/4) = 1/12")
  (wrong-if (2 7) "Do not add. A square with 3 columns and 4 rows has 12 parts, and they cross in 1.")
  (hint "3 columns, 4 rows."))
```

```check
(fraction
  (ask "Find" (math "(3/4) * (2/3) ") ".")
  (answer 6 12) (equivalent) (true "(3/4) * (2/3) = 6/12")
  (wrong-if (5 7) "Do not add. 4 columns and 3 rows make 12 parts. 3 columns cross 2 rows in 6 parts.")
  (hint "4 columns, 3 rows: 12 parts.")
  (hint "3 columns cross 2 rows in 3 x 2 parts."))
```

---

```check
(choice
  (ask "Which is greater:" (math "1/2") "of" (math "3/4") ", or" (math "3/4") "?")
  (right "3/4: half of it is less" (true "(1/2) * (3/4) < 3/4"))
  (wrong "1/2 of 3/4"
    "Taking half of something gives less than the whole of it. (1/2) x (3/4) = 3/8, which is less than 3/4.")
  (wrong "They are equal"
    "Half of 3/4 is 3/8. That is only half as much as 3/4.")
  (hint "Is half of a thing more or less than the thing?"))
```

```check
(fraction
  (ask "Lea has" (math "2/3") "of a cake. She gives" (math "1/2") "of it to Max. What part of the whole cake does Max get?")
  (answer 2 6) (equivalent) (true "(1/2) * (2/3) = 2/6")
  (wrong-if (1 2) "Max gets half of Lea's piece, not half of the whole cake. 1/2 of 2/3 is 2/6, which is 1/3.")
  (wrong-if (3 5) "Do not add. Find 1/2 of 2/3 with an area model: 2 parts of 6.")
  (hint "Find (1/2) x (2/3)."))
```

To find a fraction of a fraction, cut a square both ways: the product
is the parts where they cross, out of all the parts.

# Lecture

## Half of a third

Last time, you found a fraction of a whole number, like three fourths
of ten. Now the number you start with is a fraction too.

A square pan of cornbread is cut into three equal rows. One row is
left. That is one third of the pan.

You eat half of that row. What part of the whole pan do you eat?

```figure
(still
  (m5p3-area 70 40 140 140 0 1 1 3)
  (math 45 70 "1/3" 18))
(if (>= (said) 1) (text 258 68 "1 row left" 'centre 'small))
(if (>= (said) 2) (text 160 210 "half of 1/3 of the pan?" 'centre 'body 'bold))
```

---

## Cut the other way

Cut the pan into two equal columns. Now the row of one third is split in
half.

Half of the row is one small part. It is where the shaded column and
the shaded row cross.

Count all the small parts in the pan. Two columns times three rows
makes six parts.

So half of one third is one sixth of the pan.

```figure
(still
  (m5p3-area 70 40 140 140 1 2 1 3)
  (math 45 70 "1/3" 18)
  (math 105 32 "1/2" 18))
(if (>= (said) 1) (text 265 68 "1 part" 'centre 'small 'bold))
(if (>= (said) 2) (text 265 120 "2 x 3 = 6" 'centre 'small))
(if (>= (said) 3) (math 160 210 "(1/2) * (1/3) = 1/6" 18))
```

---

## "Of" still means times

You know that "of" with a fraction means times. That stays true here.

So half of one third is one half times one third. It equals one sixth.

Look at the answer. One sixth is smaller than one third. Half of a
piece is always less than the piece.

```figure
(still (math 160 60 "(1/2) * (1/3) = 1/6" 24))
(if (>= (said) 2)
  (begin
    (frac-bar-at 80 110 200 22 3 1 'cool)
    (math 50 126 "1/3" 18)
    (frac-bar-at 80 150 200 22 6 1 'warm)
    (math 50 166 "1/6" 18)
    (text 160 210 "half of a piece is less" 'centre 'body 'bold)))
```

---

## More than one part

Now find two thirds of four fifths. Start with the second fraction. Cut
the square into five rows, and shade four of them.

Now take two thirds of that. Cut the square into three columns, and
take two of them.

The columns and the rows cross in two times four parts. That is eight
parts.

The whole square has three times five parts. That is fifteen.

So two thirds of four fifths is eight fifteenths.

```figure
(define a (if (>= (said) 1) 2 0))
(define b (if (>= (said) 1) 3 1))
(m5p3-area 70 40 140 140 a b 4 5)
(math 45 100 "4/5" 18)
(if (>= (said) 1) (math 117 32 "2/3" 18))
(if (>= (said) 2) (text 258 90 "2 x 4 = 8" 'centre 'small))
(if (>= (said) 3) (text 258 120 "3 x 5 = 15" 'centre 'small))
(if (>= (said) 4) (math 160 210 "(2/3) * (4/5) = 8/15" 18))
```

---

## One column at a time

Watch what happens as you take more columns. Each column crosses four
shaded parts.

One column gives four fifteenths. Two columns give eight fifteenths.
All three give twelve fifteenths.

Twelve fifteenths is just four fifths. Three thirds of something is all
of it.

```figure
(define a (cond ((= (said) 0) 1) ((= (said) 1) (+ 1 (modulo (floor (/ (seconds) 1.5)) 3))) (else 3)))
(m5p3-area 70 40 140 140 a 3 4 5)
(math 45 100 "4/5" 18)
(text 265 90 (string-append (fmt (* 4 a) 0) " of 15") 'centre 'body 'bold)
(math 160 210 (string-append "(" (m5p3-s a 3) ") * (4/5) = " (m5p3-s (* 4 a) 15)) 18)
(if (>= (said) 2) (math 258 140 "12/15 = 4/5" 16))
```

---

## Do not add

A common slip is to add the tops and the bottoms. Then half of one
fourth would be two sixths.

But two sixths is one third. That is more than one fourth! Half of a
piece cannot be bigger than the piece.

Count the parts instead. Two columns and four rows make eight parts,
and they cross in one. Half of one fourth is one eighth.

```figure
(still
  (math 160 40 "(1/2) * (1/4)" 20)
  (math 90 110 "2/6" 26)
  (line 65 80 115 125 'bad 2)
  (line 65 125 115 80 'bad 2))
(if (>= (said) 1)
  (begin
    (math 90 170 "2/6 = 1/3" 18)
    (text 90 200 "more than 1/4!" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (m5p3-area 190 60 100 100 1 2 1 4)
    (math 240 195 "1/8" 22)))
```

---

## One example, slowly

Two fifths of a garden grows vegetables. Carrots fill three fourths of
the vegetable part. What part of the whole garden is carrots?

Carrots are three fourths of two fifths. So find three fourths times
two fifths.

Cut the square into five rows, and shade two. That is the vegetable
part.

Cut it into four columns, and take three. They cross in three times
two parts: six parts.

The square has four times five parts: twenty. So carrots fill six
twentieths of the garden.

Check: carrots are only part of the vegetables. Six twentieths is less
than two fifths, which is eight twentieths.

```figure
(define c (if (>= (said) 2) 2 0))
(define d (if (>= (said) 2) 5 1))
(define a (if (>= (said) 3) 3 0))
(define b (if (>= (said) 3) 4 1))
(m5p3-area 60 30 140 140 a b c d)
(if (>= (said) 2) (math 36 62 "2/5" 18))
(if (>= (said) 3) (text 255 80 "3 x 2 = 6" 'centre 'small))
(if (>= (said) 4) (text 255 110 "4 x 5 = 20" 'centre 'small))
(if (>= (said) 5) (math 255 150 "6/20 < 8/20" 16))
(if (>= (said) 1)
  (math 160 206 (if (>= (said) 4) "(3/4) * (2/5) = 6/20" "(3/4) * (2/5)") 18))
```

---

## In the kitchen

You use this when you make less of a recipe. Say a recipe needs one
half cup of milk.

You make only half of the recipe. So you need one half of one half cup.

Two columns and two rows make four parts. They cross in one. You need
one fourth of a cup.

```figure
(still (text 160 30 "1/2 cup of milk" 'centre 'body))
(define a (if (>= (said) 1) 1 0))
(define b (if (>= (said) 1) 2 1))
(m5p3-area 100 45 120 120 a b 1 2)
(if (>= (said) 1) (text 160 185 "half of the recipe" 'centre 'small))
(if (>= (said) 2) (math 160 210 "(1/2) * (1/2) = 1/4" 18))
```

---

## In short

To find a fraction of a fraction, draw a square. Show one fraction with
rows, and the other with columns.

Count the parts where they cross. That is the numerator.

Count all the parts in the square. That is the denominator. Next, you
will try some yourself.

```figure
(still
  (m5p3-area 70 40 140 140 2 3 4 5)
  (math 45 100 "4/5" 18)
  (math 117 32 "2/3" 18))
(if (>= (said) 1) (text 265 90 "cross: 8" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (text 265 120 "all: 15" 'centre 'small)
    (math 160 210 "(2/3) * (4/5) = 8/15" 18)))
```
