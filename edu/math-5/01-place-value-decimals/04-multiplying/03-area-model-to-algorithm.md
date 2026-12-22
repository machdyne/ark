# From area model to algorithm

```lesson
(objective "Match each row of the standard algorithm for a two-digit by two-digit product to the parts of an area model.")
(standards "5.NBT.B.5")
(minutes 25)
```

You can see how each row of the standard algorithm matches an area
model.

Find 34 × 26 with an area model. Split 34 into 30 + 4 and 26 into
20 + 6. The four parts are partial products:

**600 + 80 + 180 + 24 = 884**

```figure
(define c (choice 'c '("area model" "algorithm") "Show"))
(if (= c 0)
  (m5p1-area 80 40 200 140 '(30 4) '(20 6) 4)
  (m5p1-mult 220 40 34 26 '() '(204 680) '("34 × 6" "34 × 20") 2))
```

```check
(number
  (ask "In the area model for 34 × 26, what is the part 4 × 20?")
  (answer 80) (from "4 * 20")
  (wrong-if 8 "The 2 in 26 is 2 tens, so the side is 20. 4 × 20 = 80.")
  (wrong-if 24 "24 is 4 × 6, the part in the bottom row.")
  (hint "Find the column for 4 and the row for 20."))
```

---

## The first row: times the ones

The standard algorithm multiplies 34 by the ones digit of 26 first.

$$ 34 * 6 = 204 $$

In the area model, that is the bottom row: $180 + 24 = 204$.

```check
(choice
  (ask "Which parts of the area model make the first row of the algorithm, 34 × 6 = 204?")
  (right "180 and 24" (true "180 + 24 = 204"))
  (wrong "600 and 80" (false "600 + 80 = 204")
    "600 and 80 are 30 × 20 and 4 × 20: the row for 20, not 6.")
  (wrong "600 and 180" (false "600 + 180 = 204")
    "Those are the parts in the column for 30. The first row multiplies all of 34 by 6.")
  (hint "Which row of the area model is for 6?"))
```

---

## The second row: times the tens

Next, the algorithm multiplies 34 by the 2 tens of 26: $34 * 20 = 680$.
Many people write a 0 in the ones place first, since 20 has no ones.

In the area model, that is the top row: $600 + 80 = 680$.

Then add the rows: $204 + 680 = 884$.

```check
(number
  (ask "In 34 × 26, the second row of the standard algorithm is 34 × 20. What is it?")
  (answer 680) (from "34 * 20")
  (wrong-if 68 "The 2 in 26 is 2 tens. 34 × 20 = 680, not 34 × 2.")
  (wrong-if 204 "204 is the first row, 34 × 6.")
  (hint "Find 34 × 2, then write a 0."))
```

---

## Worked example

```example
(example
  (problem "Find 52 × 47 with the standard algorithm, and match each row to an area model.")
  (step "First row: 52 × 7 = 364. In the area model, 350 + 14.")
  (step "Second row: 52 × 40 = 2,080. In the area model, 2,000 + 80.")
  (step "Add the rows: 364 + 2,080 = 2,444.")
  (answer "52 × 47 = 2,444"))
```

```example
(example
  (problem "Find 63 × 18.")
  (step "First row: 63 × 8 = 504.")
  (step "Second row: 63 × 10 = 630.")
  (step (number (ask "Add the rows: 504 + 630 = ?") (answer 1134) (from "63 * 18")
    (wrong-if 567 "The second row is 63 × 10 = 630, not 63 × 1 = 63.")))
  (answer "63 × 18 = 1,134"))
```

---

## Practice

```check
(number
  (ask "For 45 × 23, what is the first row of the standard algorithm, 45 × 3?")
  (answer 135) (from "45 * 3")
  (wrong-if 125 "Add the regrouped 1. 5 × 3 = 15: write 5, regroup 1. 4 × 3 + 1 = 13. So 135.")
  (hint "5 × 3 = 15. Write 5, regroup 1."))
```

```check
(number
  (ask "For 45 × 23, the second row is 45 × 20 = 900. What is 45 × 23?")
  (answer 1035) (from "45 * 23") (true "135 + 900 = 1035")
  (wrong-if 225 "The second row is 900, not 90. Add 135 + 900.")
  (hint "Add the rows: 135 + 900."))
```

---

```check
(choice
  (ask "In 71 × 36, the second row is 2,130. Which parts of an area model add to 2,130?")
  (right "2,100 and 30" (true "70 * 30 + 1 * 30 = 2130"))
  (wrong "420 and 6" (false "420 + 6 = 2130")
    "Those are 70 × 6 and 1 × 6, the first row. The second row is for the 3 tens.")
  (wrong "2,100 and 420" (false "2100 + 420 = 2130")
    "Those are both in the column for 70. The second row is 71 × 30: 70 × 30 and 1 × 30.")
  (hint "The second row multiplies by the 30 in 36."))
```

```check
(number
  (ask "Find 29 × 54.")
  (answer 1566) (from "29 * 54") (true "29 * 4 + 29 * 50 = 1566")
  (wrong-if 261 "The second row is 29 × 50 = 1,450, not 29 × 5. Add 116 + 1,450.")
  (hint "First row: 29 × 4 = 116.")
  (hint "Second row: 29 × 50 = 1,450."))
```

So: each row of the standard algorithm is one row of the area model,
added up.

# Lecture

## Seats in a hall

A school hall has 26 rows of seats, with 34 seats in each row. How many
seats are there?

That is 34 times 26. You know one way to find it: an area model.

You also know the standard algorithm, from multiplying by one digit. In
this lesson, you will see that the two are the same work, written two
ways.

```figure
(still
  (frame 60 55 200 100 'ink 2)
  (text 160 47 "34 seats in a row" 'centre 'small)
  (text 70 110 "26 rows" 'left 'small))
(if (>= (said) 1) (text 160 190 "34 × 26 = ?" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 212 "area model, or algorithm?" 'centre 'small))
```

---

## Four parts

Split each factor by place. 34 is 30 and 4. 26 is 20 and 6.

That cuts the rectangle into four parts. Each part is a partial
product.

The top row: 30 times 20 is 600, and 4 times 20 is 80.

The bottom row: 30 times 6 is 180, and 4 times 6 is 24.

Add all four parts: 600, 80, 180 and 24 make 884.

```figure
(still
  (frame 60 50 160 90 'ink 1.5)
  (frame 220 50 50 90 'ink 1.5)
  (frame 60 140 160 40 'ink 1.5)
  (frame 220 140 50 40 'ink 1.5)
  (text 140 42 "30" 'centre 'body 'bold)
  (text 245 42 "4" 'centre 'body 'bold)
  (text 54 100 "20" 'right 'body 'bold)
  (text 54 165 "6" 'right 'body 'bold)
  (text 160 197 "not to scale" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 140 100 "600" 'centre 'body)
    (text 245 100 "80" 'centre 'body)))
(if (>= (said) 3)
  (begin
    (text 140 165 "180" 'centre 'body)
    (text 245 165 "24" 'centre 'body)))
(if (>= (said) 4) (text 160 215 "600 + 80 + 180 + 24 = 884" 'centre 'body 'bold))
```

---

## Add a row at a time

Now add the parts one row at a time. The bottom row is 180 plus 24,
which is 204.

The top row is 600 plus 80, which is 680.

The bottom row is all of 34 times 6. The top row is all of 34 times 20.
And 204 plus 680 is 884, the same answer.

```figure
(still
  (frame 60 50 130 80 'ink 1.5)
  (frame 190 50 44 80 'ink 1.5)
  (frame 60 130 130 40 'ink 1.5)
  (frame 190 130 44 40 'ink 1.5)
  (text 125 42 "30" 'centre 'body 'bold)
  (text 212 42 "4" 'centre 'body 'bold)
  (text 54 95 "20" 'right 'body 'bold)
  (text 54 155 "6" 'right 'body 'bold)
  (text 125 95 "600" 'centre 'body)
  (text 212 95 "80" 'centre 'body)
  (text 125 155 "180" 'centre 'body)
  (text 212 155 "24" 'centre 'body))
(if (= (said) 0) (frame 60 130 174 40 'ink 3.5))
(if (= (said) 1) (frame 60 50 174 80 'ink 3.5))
(text 244 152 "= 204" 'left 'body 'bold)
(if (>= (said) 1) (text 244 92 "= 680" 'left 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 244 168 "34 × 6" 'left 'small)
    (text 244 110 "34 × 20" 'left 'small)
    (text 160 205 "204 + 680 = 884" 'centre 'big 'bold)))
```

---

## The first row

Now use the standard algorithm. Write 34 on top and 26 under it, lined
up by place.

First, multiply 34 by the ones digit, 6. 4 times 6 is 24: write 4, and
regroup 2. Then 3 times 6 is 18, plus 2 is 20.

So the first row is 204. That is the bottom row of the area model, 180
plus 24.

```figure
(m5p1-mult 220 50 34 26 (if (>= (said) 1) '("2" "") '()) '(204) '("34 × 6") (if (>= (said) 1) 1 0))
(if (>= (said) 1) (text 160 180 "4 × 6 = 24, 3 × 6 + 2 = 20" 'centre 'small))
(if (>= (said) 2) (text 160 205 "the bottom row: 180 + 24 = 204" 'centre 'small 'bold))
```

---

## The second row

Next, multiply 34 by the 2 in 26. That 2 is in the tens place, so it
means 20.

Many people write a 0 in the ones first, since 20 has no ones. Then 34
times 2 is 68. So the row is 680.

That is the top row of the area model, 600 plus 80.

Add the two rows: 204 plus 680 is 884.

```figure
(if (>= (said) 3)
  (m5p1-mult 220 50 34 26 '("2" "") '(204 680) '("34 × 6" "34 × 20") 2)
  (begin
    (m5p1-mult 220 50 34 26 '("2" "") '(204) '("34 × 6") 1)
    (if (>= (said) 1)
      (begin
        (m5p1-digits "680" 220 122 16 'body 'ink)
        (text 240 122 "34 × 20" 'left 'small)))))
(if (= (said) 0) (frame 196 56 16 22 'ink 2))
(if (>= (said) 2) (text 160 190 "the top row: 600 + 80 = 680" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 212 "204 + 680 = 884" 'centre 'body 'bold))
```

---

## Row for row

Now put the two side by side.

The first row, 204, is the bottom row of the area model: 34 times 6.

The second row, 680, is the top row: 34 times 20.

And the sum, 884, is the whole rectangle. The algorithm just adds each
row of the area model before you see it.

```figure
(still
  (frame 50 60 80 70 'ink 1.5)
  (frame 130 60 34 70 'ink 1.5)
  (frame 50 130 80 34 'ink 1.5)
  (frame 130 130 34 34 'ink 1.5)
  (text 90 52 "30" 'centre 'small 'bold)
  (text 147 52 "4" 'centre 'small 'bold)
  (text 44 100 "20" 'right 'small 'bold)
  (text 44 152 "6" 'right 'small 'bold)
  (text 90 100 "600" 'centre 'small)
  (text 147 100 "80" 'centre 'small)
  (text 90 152 "180" 'centre 'small)
  (text 147 152 "24" 'centre 'small)
  (m5p1-mult 280 60 34 26 '("2" "") '(204 680) '("" "") 2))
(if (= (said) 1)
  (begin
    (frame 47 127 120 40 'ink 3)
    (frame 238 94 52 22 'ink 3)))
(if (= (said) 2)
  (begin
    (frame 47 57 120 76 'ink 3)
    (frame 238 116 52 22 'ink 3)))
(if (>= (said) 3)
  (begin
    (frame 47 57 120 110 'ink 3)
    (frame 238 144 52 22 'ink 3)
    (text 160 205 "the whole rectangle: 884" 'centre 'body 'bold)))
```

---

## A common slip

Here is a common slip. In the second row, some people multiply 34 by 2
and write 68.

Then they add 204 and 68, and get 272. That is far too small.

The area model shows why. The top row is 20 rows of seats, not 2. So
the second row must be 680.

An estimate helps too. Both 34 and 26 are about 30, and 30 times 30
is 900. So 884 makes sense, and 272 does not.

```figure
(text 160 40 "second row: 34 × 2 = 68 ?" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 160 75 "204 + 68 = 272" 'centre 'big)
    (text 160 97 "far too small" 'centre 'small)))
(if (>= (said) 2) (text 160 135 "the 2 means 20: 34 × 20 = 680" 'centre 'body 'bold))
(if (>= (said) 3)
  (begin
    (text 160 175 "about 30 × 30 = 900" 'centre 'body)
    (text 160 200 "884 makes sense, 272 does not" 'centre 'small 'bold)))
```

---

## An example, slowly

Let us find 52 times 47, and match each row.

First row: 52 times 7. 2 times 7 is 14: write 4, and regroup 1. Then 5
times 7 is 35, plus 1 is 36. So the row is 364.

In the area model, that row is 350 plus 14.

Second row: 52 times 40 is 2,080. In the area model, that is
2,000 plus 80.

Add the rows: 364 plus 2,080 is 2,444.

```figure
(define s (said))
(define parts (cond ((>= s 4) '(364 2080)) ((>= s 1) '(364)) (else '())))
(m5p1-mult 200 50 52 47 (if (>= s 1) '("1" "") '()) parts '("" "") (length parts))
(if (and (>= s 3) (< s 4)) (m5p1-digits "2080" 200 122 16 'body 'ink))
(if (= s 1) (text 160 185 "2 × 7 = 14, 5 × 7 + 1 = 36" 'centre 'small))
(if (>= s 2) (text 220 100 "350 + 14" 'left 'small))
(if (>= s 3) (text 220 122 "2,000 + 80" 'left 'small))
(if (>= s 4) (text 160 200 "52 × 47 = 2,444" 'centre 'big 'bold))
```

---

## In short

The area model and the standard algorithm do the same work.

The first row multiplies by the ones digit. It is one row of the area
model.

The second row multiplies by the tens. It is the other row. Add the two
rows, and you have the whole product. Next, you will try it yourself.

```figure
(still
  (frame 50 60 80 70 'ink 1.5)
  (frame 130 60 34 70 'ink 1.5)
  (frame 50 130 80 34 'ink 1.5)
  (frame 130 130 34 34 'ink 1.5)
  (text 90 52 "30" 'centre 'small 'bold)
  (text 147 52 "4" 'centre 'small 'bold)
  (text 44 100 "20" 'right 'small 'bold)
  (text 44 152 "6" 'right 'small 'bold)
  (text 90 100 "600" 'centre 'small)
  (text 147 100 "80" 'centre 'small)
  (text 90 152 "180" 'centre 'small)
  (text 147 152 "24" 'centre 'small)
  (m5p1-mult 280 60 34 26 '("2" "") '(204 680) '("" "") 2)
  (text 160 205 "the same work, two ways" 'centre 'body 'bold))
(if (= (said) 1)
  (begin
    (frame 47 127 120 40 'ink 3)
    (frame 238 94 52 22 'ink 3)))
(if (= (said) 2)
  (begin
    (frame 47 57 120 76 'ink 3)
    (frame 238 116 52 22 'ink 3)))
```
