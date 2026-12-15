# Hundredths

```lesson
(objective "Show hundredths with a 10 by 10 square and write fractions with the denominator 100.")
(standards "4.NF.C.5")
(minutes 20)
(keywords "hundredth (of a whole)")
```

You can show hundredths with a square cut into 100 equal parts.

Cut a square into 10 rows and 10 columns. You get 100 small squares,
all the same size. Each small square is a **hundredth** of the whole:
$1/100$.

```figure
(m4p3-hund 90 20 14 1 'warm)
(math 270 90 "1/100" 20)
(caption "1 of 100 equal parts is shaded.")
```

```check
(number
  (ask "How many hundredths make 1 whole?")
  (answer 100) (true "100 * (1/100) = 1")
  (wrong-if 10 "10 hundredths fill only 1 column. The whole square has 10 columns of 10.")
  (hint "10 rows of 10 small squares."))
```

---

## Counting hundredths

Shade some small squares. The number shaded is the numerator, and 100
is the denominator. Move the slider.

```figure
(define n (slider 'n 0 100 37 "Hundredths" 1))
(m4p3-hund 20 20 14 n 'warm)
(math 250 90 (m4p3-s n 100) 24)
```

```check
(fraction
  (ask "A square has 100 equal parts. 45 are shaded. What fraction is shaded? Write it in hundredths.")
  (answer 45 100) (true "45/100 = 45/100")
  (wrong-if (45 10) "The square has 100 parts, so the denominator is 100.")
  (wrong-if (55 100) "55 parts are not shaded. Count the shaded ones.")
  (hint "Shaded parts over all the parts."))
```

---

## Full columns

Each column has 10 small squares. So 3 full columns are 30 hundredths.
With 6 more small squares, that is 36 hundredths: $36/100$.

```figure
(m4p3-hund 90 20 14 36 'warm)
(caption "3 full columns and 6 more: 36/100")
```

```check
(fraction
  (ask "7 full columns are shaded, and 2 more small squares. What fraction is shaded? Write it in hundredths.")
  (answer 72 100) (true "70/100 + 2/100 = 72/100")
  (wrong-if (9 100) "Each full column is 10 hundredths, not 1. 7 columns = 70.")
  (wrong-if (27 100) "That swaps the digits. 7 columns of 10 is 70, then 2 more: 72.")
  (hint "7 columns × 10 = 70."))
```

---

## Worked example

```example
(example
  (problem "A square of 100 equal parts has 5 full columns and 8 more squares shaded. Write the fraction.")
  (step "5 columns × 10 = 50 hundredths.")
  (step "50 + 8 = 58.")
  (answer "58/100."))
```

```example
(example
  (problem "How many hundredths are not shaded in that square?")
  (step "The whole is 100/100.")
  (step (number (ask "100 - 58 = ?")
    (answer 42) (from "100 - 58")
    (wrong-if 52 "Check the subtraction: 58 + 42 = 100.")))
  (answer "42/100 are not shaded."))
```

---

## Practice

```check
(fraction
  (ask "Write 9 hundredths as a fraction. Use the denominator 100.")
  (answer 9 100) (true "9/100 = 9/100")
  (wrong-if (9 10) "9/10 is 9 tenths. Hundredths have the denominator 100.")
  (hint "Numerator 9, denominator 100."))
```

```check
(number
  (ask "All 10 columns are shaded. How many hundredths is that?")
  (answer 100) (from "10 * 10")
  (wrong-if 10 "10 columns of 10 squares each is 100.")
  (hint "10 × 10."))
```

---

```check
(choice
  (ask "Which is greater:" (math "1/10") "or" (math "1/100") "?")
  (right "1/10" (true "1/10 > 1/100"))
  (wrong "1/100" (false "1/100 > 1/10")
    "100 is bigger than 10, but cutting into 100 parts makes each part smaller. A hundredth is a tiny square; a tenth is a whole column.")
  (wrong "They are equal" (false "1/10 = 1/100")
    "A tenth is 1 column of 10 squares. A hundredth is 1 square.")
  (hint "Picture 1 column and 1 small square."))
```

So: a hundredth is 1 of 100 equal parts, and you write it with the
denominator 100.

# Lecture

## A square of 100

Take a square. Cut it into 10 rows and 10 columns.

Now you have 100 small squares, all the same size.

Each small square is 1 of 100 equal parts. We call it 1 hundredth.

You write it with a 1 on top and 100 below.

```figure
(define n (if (>= (said) 2) 1 0))
(m4p3-hund 30 40 14 n 'warm)
(if (>= (said) 1) (text 250 70 "100 small" 'centre 'small))
(if (>= (said) 1) (text 250 86 "squares" 'centre 'small))
(if (>= (said) 2) (text 250 130 "1 hundredth" 'centre 'small 'bold))
(if (>= (said) 3) (math 250 175 "1/100" 22))
```

---

## A hundred make a whole

Now shade the small squares, one after another. Watch the count.

It takes 100 of them to fill the whole square.

So 100 hundredths make 1 whole. On top and on the bottom, the number
is 100.

```figure
(define n (min 100 (floor (* 12 (modulo (seconds) 12)))))
(m4p3-hund 30 40 14 n 'warm)
(text 250 100 (fmt n 0) 'centre 'big 'bold)
(text 250 120 "hundredths" 'centre 'small)
(if (>= (said) 2) (math 250 175 "100/100 = 1" 18))
```

---

## A column is a tenth

Look at one column. It has 10 small squares. So it is 10 hundredths.

There are 10 columns in the whole square. So one column is also 1
tenth of the whole.

So 1 tenth and 10 hundredths are the same amount. You will use this a
lot.

```figure
(still (m4p3-hund 30 40 14 10 'warm))
(if (>= (said) 0) (text 250 80 "1 column" 'centre 'small))
(if (>= (said) 0) (math 250 110 "10/100" 18))
(if (>= (said) 1) (math 250 150 "= 1/10" 18))
(if (>= (said) 2) (text 160 220 "1 tenth = 10 hundredths" 'centre 'body 'bold))
```

---

## Counting hundredths

Shade some squares. To write the fraction, count the shaded squares.
That count goes on top.

The bottom is always 100, because the whole has 100 parts.

Here, 37 are shaded. So it shows 37 hundredths.

```figure
(still (m4p3-hund 30 40 14 37 'warm))
(if (>= (said) 1) (text 250 80 "100 parts" 'centre 'small))
(if (>= (said) 2) (math 250 130 "37/100" 24))
```

---

## Full columns first

You do not need to count one by one. Count whole columns first.

Here 3 columns are full. Each has 10, so that is 30 hundredths.

Then 6 more small squares. 30 and 6 make 36 hundredths.

```figure
(define n (if (>= (said) 2) 36 (if (>= (said) 1) 30 0)))
(m4p3-hund 30 40 14 n 'warm)
(if (>= (said) 1) (text 250 80 "3 columns: 30" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 250 100 "6 more" 'centre 'small)
    (math 250 150 "36/100" 24)))
```

---

## A mistake to watch for

Which is bigger, 1 tenth or 1 hundredth?

Many people say 1 hundredth, because 100 is bigger than 10.

But cutting into more parts makes each part smaller. A tenth is a
whole column. A hundredth is just one small square.

So 1 tenth is bigger. In fact, it is 10 times as big.

```figure
(still (m4p3-hund 90 40 14 0 'warm))
(if (>= (said) 2)
  (begin
    (rect 90 40 14 140 'cool)
    (frame 90 40 14 140 'ink 2)
    (rect 202 40 14 14 'warm)
    (frame 202 40 14 14 'ink 2)
    (text 40 110 "1/10" 'centre 'small 'bold)
    (text 280 50 "1/100" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 220 "1 tenth = 10 hundredths" 'centre 'small 'bold))
```

---

## An example, slowly

A square of 100 parts has 5 full columns shaded, and 8 more squares.
What fraction is shaded?

5 columns of 10 is 50 hundredths.

50 and 8 more is 58. So 58 hundredths are shaded.

How many are not shaded? The whole is 100. 100 take away 58 is 42.
So 42 hundredths are not shaded.

```figure
(still (m4p3-hund 30 40 14 58 'warm))
(if (>= (said) 1) (text 250 70 "5 x 10 = 50" 'centre 'small))
(if (>= (said) 2) (math 250 115 "58/100" 22))
(if (>= (said) 3)
  (begin
    (text 250 160 "not shaded:" 'centre 'small)
    (math 250 192 "42/100" 22)))
```

---

## Cents

You use hundredths when you pay. A dollar is 100 cents.

So 1 cent is 1 hundredth of a dollar.

A quarter is 25 cents. That is 25 hundredths of a dollar.

```figure
(define n (if (>= (said) 2) 25 (if (>= (said) 1) 1 0)))
(m4p3-hund 30 40 14 n 'warm)
(text 250 70 "1 dollar" 'centre 'small)
(text 250 86 "100 cents" 'centre 'small)
(if (>= (said) 1) (text 250 125 "1 cent: 1/100" 'centre 'small))
(if (>= (said) 2) (math 250 175 "25/100" 22))
```

---

## In short

A hundredth is 1 of 100 equal parts. You write it with 100 on the
bottom.

The number of parts you have goes on top.

Count full columns first: each column is 10 hundredths, or 1 tenth.

```figure
(still (math 160 60 "1/100" 30))
(if (>= (said) 1) (math 160 130 "36/100" 26))
(if (>= (said) 2) (text 160 195 "1 column = 10/100 = 1/10" 'centre 'body))
```
