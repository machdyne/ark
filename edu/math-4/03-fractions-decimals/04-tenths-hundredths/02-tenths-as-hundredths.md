# Tenths as hundredths

```lesson
(objective "Write a fraction in tenths as an equivalent fraction in hundredths, such as 3/10 = 30/100, and show it with a 10 by 10 square.")
(standards "4.NF.C.5")
(minutes 20)
```

You can write tenths as hundredths.

In a 10 by 10 square, each column is $1/10$ of the square. Each column
also has 10 hundredths. So:

$$ 1/10 = 10/100 $$

```figure
(define t (slider 't 0 10 3 "Tenths" 1))
(m4p3-hund 20 20 14 (* 10 t) 'warm)
(math 250 70 (m4p3-s t 10) 24)
(text 250 117 "=" 'centre 'big)
(math 250 150 (m4p3-s (* 10 t) 100) 24)
```

```check
(fraction
  (ask "Write" (math "3/10") "in hundredths.")
  (answer 30 100) (true "3/10 = 30/100")
  (wrong-if (3 100) "3/100 is only 3 small squares. 3 tenths are 3 full columns: 30 small squares.")
  (wrong-if (13 100) "Do not add 10. Each tenth is 10 hundredths: 3 × 10 = 30.")
  (hint "Each column is 10 hundredths."))
```

---

## Multiply by 10

$3/10$ and $30/100$ are equivalent fractions. You multiply the
numerator and the denominator by 10:

$$ 3/10 = (3 * 10)/(10 * 10) = 30/100 $$

```check
(number
  (ask "7/10 = ?/100")
  (answer 70) (from "7 * 10") (true "7/10 = 70/100")
  (wrong-if 7 "The denominator was multiplied by 10. Multiply the numerator by 10 too.")
  (wrong-if 17 "Adding 10 does not keep the amount. Multiply: 7 × 10.")
  (hint "10 × 10 = 100. So 7 × 10 = ?"))
```

---

## And back

You can also go back. $60/100$ is 6 full columns, so
$60/100 = 6/10$. Divide the numerator and the denominator by 10.

```check
(fraction
  (ask "Write" (math "40/100") "in tenths.")
  (answer 4 10) (true "40/100 = 4/10")
  (wrong-if (40 10) "40/10 is 4 wholes. Divide both 40 and 100 by 10.")
  (hint "40 hundredths fill how many columns?"))
```

---

## Worked example

```example
(example
  (problem "Write 9/10 in hundredths.")
  (step "Multiply the denominator by 10: 10 × 10 = 100.")
  (step "Multiply the numerator by 10: 9 × 10 = 90.")
  (answer "9/10 = 90/100."))
```

```example
(example
  (problem "Write 5/10 in hundredths.")
  (step "5 tenths are 5 columns.")
  (step (number (ask "5/10 = ?/100")
    (answer 50) (from "5 * 10") (true "5/10 = 50/100")
    (wrong-if 5 "5/100 is 5 small squares, not 5 columns.")))
  (answer "5/10 = 50/100."))
```

---

## Practice

```check
(number
  (ask "2/10 = ?/100")
  (answer 20) (from "2 * 10") (true "2/10 = 20/100")
  (wrong-if 2 "Multiply the numerator by 10 too.")
  (hint "2 columns."))
```

```check
(number
  (ask "10/10 = ?/100")
  (answer 100) (from "10 * 10") (true "10/10 = 100/100")
  (wrong-if 10 "10 tenths is the whole square: 100 hundredths.")
  (hint "All 10 columns."))
```

---

```check
(choice
  (ask "Which is equal to" (math "8/10") "?")
  (right "80/100" (true "8/10 = 80/100"))
  (wrong "8/100" (false "8/10 = 8/100")
    "8/100 is 8 small squares. 8 tenths are 8 full columns: 80 squares.")
  (wrong "18/100" (false "8/10 = 18/100")
    "Adding 10 to the top does not keep the amount. Multiply by 10.")
  (hint "Multiply the top and the bottom by 10."))
```

```check
(fraction
  (ask "Write" (math "90/100") "in tenths.")
  (answer 9 10) (true "90/100 = 9/10")
  (wrong-if (90 10) "90/10 is 9 wholes. Divide both numbers by 10.")
  (hint "90 ÷ 10 and 100 ÷ 10."))
```

So: a tenth is 10 hundredths, so multiply the numerator and the
denominator by 10 to write tenths as hundredths.

# Lecture

## Two names for one amount

Here is the square of 100 again. This time, 3 full columns are shaded.

Each column is 1 tenth of the square. So 3 columns are 3 tenths.

Now count the small squares. Each column has 10, so that is 30
hundredths.

It is the same shading with two names. So $3/10 = 30/100$.

```say
(say "It is the same shading with two names. So 3 tenths equals 30 hundredths.")
```

```figure
(still (m4p3-hund 30 40 14 30 'warm))
(if (>= (said) 1) (math 250 75 "3/10" 22))
(if (>= (said) 2) (math 250 150 "30/100" 22))
(if (>= (said) 3)
  (begin
    (text 250 113 "=" 'centre 'big)
    (text 160 215 "3 tenths = 30 hundredths" 'centre 'small 'bold)))
```

---

## Watch them grow

Watch the columns fill, one tenth at a time.

Each new tenth adds 10 hundredths. 1 tenth is 10 hundredths. 2 tenths
are 20, and 3 tenths are 30.

The hundredths are always 10 times the tenths. When all 10 tenths are
shaded, that is 100 hundredths: the whole square.

```figure
(define t (floor (modulo (seconds) 11)))
(m4p3-hund 30 40 14 (* 10 t) 'warm)
(math 250 75 (m4p3-s t 10) 22)
(text 250 113 "=" 'centre 'big)
(math 250 150 (m4p3-s (* 10 t) 100) 22)
(if (>= (said) 2) (text 160 215 "hundredths = 10 x tenths" 'centre 'small 'bold))
```

---

## Multiply by 10

You do not need the square every time. Multiply the top and the bottom
by 10.

For 3 tenths, 3 times 10 is 30. And 10 times 10 is 100. That gives 30
hundredths.

Why does the amount stay the same? Cut each tenth into 10 thin pieces.

Now there are 10 times as many parts. But each part is only 1 tenth
as big. So the amount does not change.

```figure
(still (math 160 50 "3/10 = (3 * 10)/(10 * 10) = 30/100" 18))
(if (>= (said) 1)
  (begin
    (text 160 94 "3 tenths" 'centre 'small)
    (m4p3-tenths 30 100 260 28 3 'warm)))
(if (>= (said) 2)
  (begin
    (text 160 152 "30 hundredths" 'centre 'small)
    (frac-bar-at 30 158 260 28 100 30 'warm)))
(if (>= (said) 3) (text 160 215 "more parts, each one smaller" 'centre 'small 'bold))
```

---

## And back again

You can go the other way too. Take 60 hundredths.

That fills 6 full columns. So it is also 6 tenths.

To write it, divide the top and the bottom by 10. 60 divided by 10 is
6, and 100 divided by 10 is 10.

So 60 hundredths is 6 tenths.

```figure
(still (m4p3-hund 30 40 14 60 'warm))
(math 250 85 "60/100" 22)
(if (>= (said) 1) (text 250 115 "6 columns" 'centre 'small))
(if (>= (said) 2) (text 250 140 "divide by 10" 'centre 'small))
(if (>= (said) 3) (math 250 185 "= 6/10" 22))
```

---

## Only full columns

Can every number of hundredths go back to tenths? Look at 36
hundredths.

That is 3 full columns and 6 more small squares. The last column is not
full.

So 36 hundredths is not a whole number of tenths. It is between 3
tenths and 4 tenths.

Hundredths go back to tenths only when the columns are full. Then the
top number ends in a 0.

```figure
(still (m4p3-hund 30 40 14 36 'warm))
(math 250 85 "36/100" 22)
(if (>= (said) 1) (text 250 115 "3 columns + 6" 'centre 'small))
(if (>= (said) 2) (text 250 150 "between 3/10" 'centre 'small))
(if (>= (said) 2) (text 250 166 "and 4/10" 'centre 'small))
(if (>= (said) 3) (text 160 215 "full columns: the top ends in 0" 'centre 'small 'bold))
```

---

## Slips to watch for

The first slip is writing 3 tenths as 3 hundredths. But 3 hundredths is
just 3 small squares.

3 tenths is 3 whole columns. That is 30 small squares.

Another slip is adding 10 to the top, to get 13 hundredths. That is
only 1 column and 3 squares. Multiply instead: 3 times 10 is 30.

When you go back, watch out too. 40 hundredths is 4 tenths, not 40
tenths. 40 tenths would be 4 whole squares!

```figure
(m4p3-hund 20 40 8 3 'bad)
(math 60 150 "3/100" 16)
(if (>= (said) 1)
  (begin
    (m4p3-hund 220 40 8 30 'good)
    (math 260 150 "30/100" 16)))
(if (>= (said) 2)
  (begin
    (m4p3-hund 120 40 8 13 'bad)
    (math 160 150 "13/100" 16)))
(if (>= (said) 3) (text 160 205 "40/100 = 4/10, not 40/10" 'centre 'body 'bold))
```

---

## An example, slowly

Let's write 7 tenths in hundredths, slowly.

In the square, 7 tenths is 7 full columns.

Each column holds 10 hundredths. 7 times 10 is 70.

The bottom becomes 10 times 10, which is 100.

So 7 tenths is 70 hundredths. Count to check: 7 columns of 10 make 70.

```figure
(m4p3-hund 30 40 14 (if (>= (said) 1) 70 0) 'warm)
(math 250 70 "7/10" 22)
(if (>= (said) 2) (text 250 105 "7 x 10 = 70" 'centre 'small))
(if (>= (said) 3) (text 250 130 "10 x 10 = 100" 'centre 'small))
(if (>= (said) 4) (math 250 180 "= 70/100" 22))
```

---

## On a meter stick

A meter is 100 centimeters. So 1 centimeter is 1 hundredth of a meter.

That makes 1 tenth of a meter 10 centimeters.

A ribbon is 3 tenths of a meter long. How many centimeters is that? 3
times 10 is 30.

So 3 tenths of a meter is 30 hundredths of a meter. That is 30
centimeters.

```figure
(define c (if (>= (said) 2) 30 (if (>= (said) 1) 10 1)))
(m4p3-meter 30 290 120 c 10 'warm)
(text 160 175 "centimeters" 'centre 'small)
(text 160 205
  (if (>= (said) 2) "3/10 m = 30/100 m = 30 cm"
    (if (>= (said) 1) "1/10 m = 10 cm" "1 cm = 1/100 m"))
  'centre 'body 'bold)
```

---

## In short

A tenth is 10 hundredths.

To write tenths as hundredths, multiply the top and the bottom by 10.

To go back, divide both by 10. That works when the columns are full.

```figure
(still (math 160 68 "1/10 = 10/100" 28))
(if (>= (said) 1) (math 160 130 "3/10 = 30/100" 24))
(if (>= (said) 2) (math 160 195 "60/100 = 6/10" 24))
```
