# Tenths times tenths

```lesson
(objective "Multiply tenths by tenths with a 10 by 10 square, such as 0.3 x 0.4 = 0.12, and explain why the product is in hundredths.")
(standards "5.NBT.B.7")
(minutes 25)
```

You can multiply tenths by tenths on a 10 by 10 square, and see why
the product is in hundredths.

The square is 1 whole, 1 unit long on each side. A rectangle 0.3 wide
and 0.4 tall has area $0.3 * 0.4$, as with whole-number sides.

- Shade 3 columns: 0.3 of the width.
- Shade 4 rows: 0.4 of the height.
- Where they cross, 3 × 4 = 12 small squares are shaded both ways.

Each small square is 1 hundredth of the whole. So the product is 12
hundredths:

$$ 0.3 * 0.4 = 0.12 $$

```figure
(define a (slider 'a 1 9 3 "Columns" 1))
(define b (slider 'b 1 9 4 "Rows" 1))
(m5p2-times 20 20 15 a b)
(text 190 60 (string-append "0." (fmt a 0) " × 0." (fmt b 0)) 'left 'body 'bold)
(text 190 100 (string-append "= " (fmt (* a b) 0) " hundredths") 'left 'small)
(text 190 140 (string-append "= " (m5p2-n (/ (* a b) 100))) 'left 'big 'bold)
(caption "The part shaded both ways is the product")
```

```check
(text
  (ask "Use the square. What is 0.2 × 0.4?")
  (accept "0.08") (accept ".08")
  (true "0.2 * 0.4 = 0.08")
  (wrong-if "0.8" "2 columns and 4 rows cross in 8 small squares. Each small square is a hundredth, so 8 hundredths: 0.08.")
  (wrong-if "8" "The overlap is only 8 small squares of the whole square, far less than 1.")
  (hint "Count the small squares shaded both ways.")
  (hint "Each small square is 1 hundredth."))
```

---

## Why hundredths?

A tenth of a tenth is a hundredth. 1 column is a tenth of the square.
A tenth of that column is 1 small square, and the square holds 100 of
them.

So tenths times tenths gives hundredths: 3 tenths × 4 tenths = 12
hundredths.

```figure
(m5p2-times 80 20 15 1 1)
(caption "0.1 × 0.1 = 0.01: 1 small square of 100")
```

```check
(choice
  (ask "Why is 0.6 × 0.7 written in hundredths?")
  (right "A tenth of a tenth is a hundredth, so 6 tenths × 7 tenths = 42 hundredths" (true "0.6 * 0.7 = 0.42"))
  (wrong "Because 6 × 7 = 42 has 2 digits"
    "2 × 4 = 8 has only 1 digit, and 0.2 × 0.4 is still hundredths: 0.08. The reason is the size of each part: a tenth of a tenth.")
  (wrong "It is not: 0.6 × 0.7 = 4.2"
    "0.6 × 0.7 is part of 1 square, so it is less than 1. 4.2 is more than 4.")
  (hint "1 column is a tenth. A tenth of 1 column is how big?"))
```

---

## Less than both

0.3 × 0.4 = 0.12 is less than 0.3 and less than 0.4. The overlap is a
part of the 4 rows, and a part of the 3 columns. Multiplying by a
number less than 1 takes only part of the other number.

```check
(choice
  (ask "Without working it out, which is true of 0.5 × 0.8?")
  (right "It is less than 0.8" (true "0.5 * 0.8 < 0.8"))
  (wrong "It is more than 0.8" (false "0.5 * 0.8 > 0.8")
    "Multiplying whole numbers greater than 1 makes more. Here 0.5 is less than 1: you take half of the 8 rows.")
  (wrong "It is 1.3" (false "0.5 * 0.8 = 1.3")
    "1.3 is 0.5 + 0.8, a sum. The product is part of the square: 0.40.")
  (hint "On the square, the overlap is a part of the 8 rows."))
```

---

## Worked example

```example
(example
  (problem "Find 0.7 × 0.5 with the square.")
  (step "Shade 7 columns and 5 rows.")
  (step "They cross in 7 × 5 = 35 small squares.")
  (step "Each small square is 1 hundredth.")
  (answer "0.7 × 0.5 = 0.35"))
```

```example
(example
  (problem "Find 0.9 × 0.9.")
  (step "9 tenths × 9 tenths: the overlap is 9 × 9 = 81 small squares.")
  (step (text (ask "81 hundredths as a decimal = ?")
    (accept "0.81") (accept ".81")
    (true "0.9 * 0.9 = 0.81")
    (wrong-if "8.1" "81 hundredths are less than 1 whole square. Write 0.81.")))
  (answer "0.9 × 0.9 = 0.81"))
```

---

## Practice

```check
(text
  (ask "What is 0.6 × 0.3?")
  (accept "0.18") (accept ".18")
  (true "0.6 * 0.3 = 0.18")
  (wrong-if "1.8" "6 × 3 = 18 small squares, each a hundredth: 0.18. 1.8 is more than the whole square.")
  (wrong-if "0.9" "0.9 is 0.6 + 0.3. Multiply: 6 × 3 = 18 hundredths.")
  (hint "6 columns and 3 rows cross in 18 small squares."))
```

```check
(text
  (ask "What is 0.4 × 0.5?")
  (accept "0.2") (accept ".2") (accept "0.20") (accept ".20")
  (true "0.4 * 0.5 = 0.2")
  (wrong-if "2" "4 × 5 = 20 hundredths. 20 hundredths = 2 tenths = 0.2, not 2.")
  (wrong-if "0.02" "20 hundredths, not 2. 20 hundredths = 0.20 = 0.2.")
  (hint "4 × 5 = 20 small squares."))
```

---

```check
(text
  (ask "What is 0.8 × 0.7?")
  (accept "0.56") (accept ".56")
  (true "0.8 * 0.7 = 0.56")
  (wrong-if "5.6" "The overlap is part of 1 whole square, so the product is less than 1: 56 hundredths.")
  (hint "8 × 7 = 56 small squares."))
```

```check
(choice
  (ask "Which product is 0.24?")
  (right "0.4 × 0.6" (true "0.4 * 0.6 = 0.24"))
  (wrong "4 × 0.6" (false "4 * 0.6 = 0.24")
    "4 is 4 wholes. 4 × 6 tenths = 24 tenths = 2.4.")
  (wrong "0.2 × 0.4" (false "0.2 * 0.4 = 0.24")
    "That writes the digits side by side. 2 × 4 = 8, so 0.2 × 0.4 = 0.08.")
  (hint "Tenths × tenths = hundredths. Which pair gives 24 hundredths?"))
```

So: tenths times tenths is a count of hundredths, because a tenth of a tenth is a hundredth.

# Lecture

## A carrot patch

Pia's garden is a square, 1 meter on each side. In one corner, Pia
plants carrots in a patch 0.3 meters wide and 0.4 meters long.

What is the area of the carrot patch? For a rectangle, you multiply the
side lengths. So you need 0.3 times 0.4.

So far, one factor was always a whole number. Now both factors are
tenths.

```figure
(still
  (frame 50 40 150 150 'ink 2)
  (text 125 32 "1 m" 'centre 'small)
  (text 44 120 "1 m" 'right 'small)
  (rect 50 40 45 60 'cool)
  (frame 50 40 45 60 'ink 1.5)
  (text 215 70 "carrots:" 'left 'small)
  (text 215 90 "0.3 m wide" 'left 'small)
  (text 215 110 "0.4 m long" 'left 'small))
(if (>= (said) 1)
  (begin
    (text 215 150 "area =" 'left 'small)
    (text 215 172 "0.3 × 0.4" 'left 'body 'bold)))
(if (>= (said) 2) (text 160 212 "both factors are tenths" 'centre 'small))
```

---

## The whole square

Draw the garden as a 10 by 10 square. Each side is 1 meter, cut into 10
tenths.

So each small square is one tenth long and one tenth wide. It takes 100
of them to fill the whole square. Each one is a hundredth of the square.

```figure
(still
  (m5p2-times 30 30 15 0 0)
  (text 105 202 "1 whole: 10 by 10" 'centre 'small)
  (text 245 70 "each side:" 'centre 'small)
  (text 245 88 "10 tenths" 'centre 'body))
(if (>= (said) 1)
  (begin
    (frame 30 30 15 15 'ink 3)
    (text 245 130 "1 small square" 'centre 'small)
    (text 245 152 "= 0.01" 'centre 'big 'bold)))
```

---

## Shade both ways

Now shade 3 columns. That is 0.3 of the width.

Then shade 4 rows. That is 0.4 of the height.

Where the two shadings cross is the carrot patch. It is 3 columns wide
and 4 rows tall.

Count the small squares in it. 3 times 4 is 12 small squares.

```figure
(m5p2-times 30 30 15 3 (if (>= (said) 1) 4 0))
(text 190 60 "3 columns: 0.3" 'left 'small)
(if (>= (said) 1) (text 190 85 "4 rows: 0.4" 'left 'small))
(if (>= (said) 2)
  (begin
    (frame 30 30 45 60 'ink 3)
    (text 190 120 "the crossing" 'left 'small)))
(if (>= (said) 3)
  (begin
    (text 190 160 "3 × 4 = 12" 'left 'body 'bold)
    (text 190 180 "small squares" 'left 'small)))
```

---

## Twelve hundredths

Each small square is a hundredth of the whole square. So the patch is
12 hundredths.

As a decimal, 12 hundredths is 0.12. So 0.3 times 0.4 is 0.12.

The carrot patch covers 0.12 square meters.

```figure
(still (m5p2-times 30 30 15 3 4))
(text 190 70 "12 hundredths" 'left 'small)
(if (>= (said) 1)
  (begin
    (text 190 110 "= 0.12" 'left 'big 'bold)
    (text 160 212 "0.3 × 0.4 = 0.12" 'centre 'big 'bold)))
(if (>= (said) 2)
  (begin
    (text 190 145 "0.12 square" 'left 'small)
    (text 190 161 "meters" 'left 'small)))
```

---

## A tenth of a tenth

Why does the answer come out in hundredths? Look at one column. It is a
tenth of the square.

Now take a tenth of that column. That is just one small square.

And one small square is a hundredth. So a tenth of a tenth is a
hundredth. That is why tenths times tenths gives hundredths.

```figure
(m5p2-times 30 30 15 1 0)
(text 190 70 "1 column:" 'left 'small)
(text 190 90 "a tenth" 'left 'body)
(if (>= (said) 1)
  (begin
    (rect 31 31 13 13 'warm)
    (frame 30 30 15 15 'ink 2)
    (text 190 125 "a tenth of it:" 'left 'small)
    (text 190 145 "1 small square" 'left 'small)))
(if (>= (said) 2) (text 160 212 "0.1 × 0.1 = 0.01" 'centre 'big 'bold))
```

---

## Smaller than both

Here is something surprising. The product, 0.12, is less than 0.3. It
is also less than 0.4.

With whole numbers greater than 1, multiplying makes more. But here you
take only part of a part.

The patch is only part of the 4 shaded rows. It is also only part of
the 3 shaded columns. So it is smaller than both.

```figure
(still (m5p2-times 30 30 12 3 4))
(text 235 60 "0.12 < 0.3" 'centre 'body 'bold)
(text 235 85 "0.12 < 0.4" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 200 "part of a part" 'centre 'body))
(if (>= (said) 2)
  (begin
    (frame 30 30 120 48 'ink 3)
    (frame 30 30 36 120 'ink 3)
    (text 235 130 "part of the rows" 'centre 'small)
    (text 235 148 "and of the columns" 'centre 'small)))
```

---

## A common slip

Here is a slip to watch for. Someone finds 0.2 times 0.4 and
writes 0.8.

They multiplied 2 by 4 and got 8. But 8 of what? On the square, 2
columns and 4 rows cross in 8 small squares.

Those are hundredths, not tenths. So the answer is 8 hundredths, which
is 0.08.

```figure
(still (m5p2-times 30 30 12 2 4))
(text 235 60 "0.2 × 0.4 = 0.8 ?" 'centre 'small)
(if (>= (said) 1) (text 235 95 "8 small squares" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 235 130 "8 hundredths" 'centre 'body 'bold)
    (text 235 160 "= 0.08" 'centre 'big 'bold)))
```

---

## An example, slowly

Let us find 0.7 times 0.5 on the square.

Shade 7 columns for 0.7, and 5 rows for 0.5.

They cross in 7 times 5, or 35, small squares. That is 35 hundredths,
so the product is 0.35.

Does it make sense? Taking 0.5 of something is taking one half. And
half of 0.7 is 0.35, so it fits.

```figure
(define a (if (>= (said) 1) 7 0))
(define b (if (>= (said) 1) 5 0))
(m5p2-times 30 30 12 a b)
(text 235 50 "0.7 × 0.5" 'centre 'body 'bold)
(if (>= (said) 1) (text 235 80 "7 columns, 5 rows" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 235 110 "7 × 5 = 35" 'centre 'body)
    (text 235 130 "35 hundredths" 'centre 'small)
    (text 235 160 "= 0.35" 'centre 'big 'bold)))
(if (>= (said) 3) (text 160 200 "half of 0.7 is 0.35" 'centre 'body 'bold))
```

---

## Full columns

Sometimes the hundredths make whole tenths. Try 0.4 times 0.5.

4 times 5 is 20, so the crossing is 20 small squares.

But 20 hundredths fill exactly 2 columns. So 20 hundredths is 2 tenths,
and 0.4 times 0.5 is 0.2.

```figure
(m5p2-times 20 30 12 4 5)
(if (< (said) 2) (text 230 90 "0.4 × 0.5" 'centre 'big 'bold))
(if (>= (said) 1) (text 80 172 "4 × 5 = 20" 'centre 'small))
(if (>= (said) 2)
  (begin
    (m5p2-hund 170 30 12 20 'warm)
    (text 230 172 "2 columns: 0.2" 'centre 'small)
    (text 160 205 "0.4 × 0.5 = 0.2" 'centre 'big 'bold)))
```

---

## In short

To multiply tenths by tenths, shade columns for one factor and rows for
the other.

Count the small squares where they cross. Each one is a hundredth.

A tenth of a tenth is a hundredth, so the product is in hundredths.
Next, you will try it yourself.

```figure
(still (m5p2-times 30 30 12 3 4))
(text 235 60 "columns and rows:" 'centre 'small)
(text 235 78 "the two factors" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 235 110 "count the overlap:" 'centre 'small)
    (text 235 128 "hundredths" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "a tenth of a tenth is a hundredth" 'centre 'small 'bold))
```
