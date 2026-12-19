# Fractions, decimals and percentages

```lesson
(objective "Change between fractions, decimals and percentages.")
(minutes 20)
```

A half, 0.5 and 50% are three ways to write the same amount, and you
can move between them in one or two steps.

**Percentage to decimal:** a percentage is out of 100, so divide by
100. 35% is $35/100$, which is 0.35. Dividing by 100 moves every digit
two places to the right.

**Decimal to percentage:** multiply by 100. 0.6 is 60%, and 0.075 is
7.5%.

$$ 0.35 = 35/100 = 35% $$

```check
(number
  (ask "Write 8% as a decimal.")
  (answer 0.08) (from "8 / 100")
  (wrong-if 0.8 "0.8 is 80%. 8% is 8 hundredths, so the 8 goes in the second place after the point: 0.08.")
  (wrong-if 8 "8 would be 800%. Divide by 100: 8% is 0.08.")
  (hint "Divide by 100: 8 hundredths."))
```

---

## Fraction to percentage

Divide the top by the bottom to get a decimal, then multiply by 100.
$3/8$ is 3 ÷ 8 = 0.375, which is 37.5%.

When the bottom goes into 100, you can also make it out of 100
directly: $3/20 = 15/100 = 15%$.

```check
(number
  (ask "Write" (math "2/5") "as a percentage.")
  (answer 40) (unit "%") (from "2 / 5 * 100")
  (wrong-if 25 "2/5 is not 2 and 5 put together. Divide 2 by 5 to get 0.4, then multiply by 100: 40%.")
  (wrong-if 0.4 "0.4 is the decimal. As a percentage, multiply by 100: 40%.")
  (hint "2 ÷ 5 = 0.4."))
```

---

## Percentage to fraction

Write the percentage over 100 and simplify. 75% is $75/100$; divide
top and bottom by 25 and it is $3/4$.

```example
(example
  (problem "Write 20% as a fraction in simplest form.")
  (step "20% = 20/100.")
  (step "Divide top and bottom by 20.")
  (answer "1/5"))
```

```example
(example
  (problem "Write 60% as a fraction in simplest form.")
  (step "60% = 60/100.")
  (step (fraction (ask "Simplify it.") (answer 3 5) (simplest)
    (wrong-if (6 10) "6/10 is right but can be simplified: both are even. Divide by 2 again.")))
  (answer "3/5"))
```

---

## The ones to know

| fraction | decimal | percentage |
|---|---|---|
| 1/2 | 0.5 | 50% |
| 1/4 | 0.25 | 25% |
| 3/4 | 0.75 | 75% |
| 1/5 | 0.2 | 20% |
| 1/10 | 0.1 | 10% |
| 1/3 | about 0.33 | about 33% |

```check
(choice
  (ask "Which is the largest?")
  (right "3/4" (true "3/4 > 0.7"))
  (wrong "0.7" (false "0.7 > 3/4") "0.7 is 70%. 3/4 is 75%, a little more.")
  (wrong "65%" "65% is less than 70% (0.7) and less than 75% (3/4).")
  (hint "Write all three as percentages."))
```

---

## Practice

```check
(number
  (ask "Write 0.4 as a percentage.")
  (answer 40) (unit "%") (from "0.4 * 100")
  (wrong-if 4 "4% would be 0.04. 0.4 is 4 tenths, which is 40 hundredths: 40%.")
  (wrong-if 0.4 "Multiply the decimal by 100 to make it a percentage.")
  (hint "Multiply by 100."))
```

```check
(fraction
  (ask "Write 25% as a fraction in simplest form.")
  (answer 1 4) (simplest)
  (wrong-if (25 100) "25/100 is right but can be simplified: divide top and bottom by 25.")
  (wrong-if (1 25) "25% is 25 out of 100, not 1 out of 25. 25/100 simplifies to 1/4.")
  (hint "Start with 25/100."))
```

```check
(choice
  (ask "A test score is 18 out of 20. What percentage is that?")
  (right "90%" (true "18/20 * 100 = 90"))
  (wrong "18%" "18 is out of 20, not out of 100. 18 ÷ 20 = 0.9, which is 90%.")
  (wrong "2%" "2 is the marks missed, and they are out of 20, not 100. The score is 18 ÷ 20 = 0.9, or 90%.")
  (hint "18 ÷ 20, then multiply by 100."))
```

To move between them: a percentage is over 100, a decimal is the top
divided by the bottom, and multiplying a decimal by 100 gives the
percentage.

# Lecture

## Three ways to say it

A half, 0.5 and 50 percent. A recipe says half, a calculator says
0.5, and a shop sign says 50 percent. They are three ways of writing
the same amount.

Percent means out of a hundred. So 50 percent is 50 out of every 100,
and that is a half.

Each form has its place. This lecture is about moving between them, in
one or two steps.

```figure
(still (nu1-hundred 40 40 14 50 'warm))
(if (>= (said) 0)
  (begin
    (text 200 70 "1/2" 'left 'body 'bold)
    (text 200 100 "0.5" 'left 'body 'bold)
    (text 200 130 "50%" 'left 'body 'bold)))
(if (>= (said) 1) (text 110 204 "50 of the 100 squares" 'centre 'small))
```

---

## Percent to decimal

A percentage is out of 100. So to turn it into a decimal, divide by
100.

Take 35 percent. That is 35 hundredths, and 35 hundredths is 0.35.

Dividing by 100 moves every digit two places to the right, past the
point. So the 35 slides from the ones and tens into the tenths and
hundredths.

```figure
(still
  (for-range 0 4 (lambda (i) (frame (+ 40 (* 60 i)) 80 60 40 'ink 1)))
  (text 70 70 "tens" 'centre 'small)
  (text 130 70 "ones" 'centre 'small)
  (text 190 70 "tenths" 'centre 'small)
  (text 250 70 "hundredths" 'centre 'small)
  (circle 160 114 3 'ink))
(if (= (said) 0) (text 160 160 "out of 100: divide by 100" 'centre 'small))
(if (= (said) 1)
  (begin
    (text 70 108 "3" 'centre 'big)
    (text 130 108 "5" 'centre 'big)
    (text 160 160 "35%" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 190 108 "3" 'centre 'big)
    (text 250 108 "5" 'centre 'big)
    (text 130 108 "0" 'centre 'big)
    (arrow 90 140 220 140 'grey 1.5)
    (text 160 176 "35% = 0.35" 'centre 'body 'bold)))
```

---

## Small percentages

Small percentages need care. What is 8 percent as a decimal?

8 percent is 8 hundredths. The 8 must go in the second place after the
point, so the tenths get a zero: 0.08.

Writing 0.8 is a common slip. But 0.8 is 8 tenths, which is 80
percent: ten times too much.

```figure
(still (text 160 50 "8%" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 96 "8 hundredths = 0.08" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 160 140 "not 0.8: 8 tenths = 80%" 'centre 'body)
    (text 160 168 "ten times too much" 'centre 'small)))
```

---

## Decimal to percent

Going the other way, multiply by 100. The digits move two places to
the left.

So 0.6 is 60 percent. 0.4 is 40 percent, not 4: four tenths is forty
hundredths.

And 0.075 is 7.5 percent. A percentage does not have to be a whole
number.

```figure
(still (text 160 50 "decimal x 100 = percent" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 100 "0.6 = 60%" 'centre 'body)
    (text 160 128 "0.4 = 40%, not 4%" 'centre 'body)))
(if (>= (said) 2) (text 160 176 "0.075 = 7.5%" 'centre 'body 'bold))
```

---

## Fraction to percent

A fraction takes two steps. First divide the top by the bottom, which
gives a decimal. Then multiply by 100.

Take three eighths. 3 divided by 8 is 0.375. Times 100, that is 37.5
percent.

And two fifths: 2 divided by 5 is 0.4, which is 40 percent. A slip
here is to write the 2 and the 5 side by side, as 25 percent. But the
fraction is a division, not two digits.

```figure
(still (text 160 50 "top / bottom, then x 100" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 96 "3/8 = 3 / 8 = 0.375" 'centre 'body)
    (text 160 120 "= 37.5%" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 164 "2/5 = 0.4 = 40%" 'centre 'body 'bold)
    (text 160 190 "not 25%" 'centre 'small)))
```

---

## A shortcut: make it out of 100

When the bottom of a fraction goes into 100, there is a quicker way.
Make the fraction out of 100 directly.

Take three twentieths. 20 times 5 is 100, so multiply the top by 5 as
well: fifteen hundredths. That is 15 percent.

A test score of 18 out of 20 works the same way. 18 times 5 is 90, so
the score is 90 out of 100: 90 percent.

```figure
(still (text 160 50 "bottom goes into 100?" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 96 "3/20 = 15/100 = 15%" 'centre 'body)
    (text 160 118 "top and bottom x 5" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 164 "18/20 = 90/100 = 90%" 'centre 'body 'bold)
    (text 160 186 "top and bottom x 5" 'centre 'small)))
```

---

## Percent to fraction

To turn a percentage into a fraction, write it over 100, then
simplify.

75 percent is seventy-five hundredths. Divide the top and the bottom
by 25, and it is three quarters.

20 percent is twenty hundredths. Divide both by 20: one fifth. And 60
percent is sixty hundredths. Divide by 20 again: three fifths.

```figure
(still (text 160 50 "over 100, then simplify" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 100 "75% = 75/100 = 3/4" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 140 "20% = 20/100 = 1/5" 'centre 'body)
    (text 160 170 "60% = 60/100 = 3/5" 'centre 'body)))
```

---

## The ones to know

A few of these come up again and again, so they are worth knowing by
heart.

A half is 0.5, or 50 percent. A quarter is 0.25, or 25 percent. Three
quarters is 0.75, or 75 percent.

A fifth is 0.2, or 20 percent. A tenth is 0.1, or 10 percent. And a
third is about 0.33, or about 33 percent. It never comes out exactly.

```figure
(still
  (text 80 44 "fraction" 'centre 'small 'bold)
  (text 160 44 "decimal" 'centre 'small 'bold)
  (text 240 44 "percent" 'centre 'small 'bold)
  (line 40 52 280 52 'ink 1))
(define (row y a b c)
  (text 80 y a 'centre 'body)
  (text 160 y b 'centre 'body)
  (text 240 y c 'centre 'body))
(if (>= (said) 1)
  (begin
    (row 76 "1/2" "0.5" "50%")
    (row 100 "1/4" "0.25" "25%")
    (row 124 "3/4" "0.75" "75%")))
(if (>= (said) 2)
  (begin
    (row 148 "1/5" "0.2" "20%")
    (row 172 "1/10" "0.1" "10%")
    (row 196 "1/3" "0.33..." "33%...")))
```

---

## Comparing in one form

To compare amounts written in different forms, put them all in the
same form first. Percentages are often the easiest.

Which is largest: three quarters, 0.7, or 65 percent? Three quarters is
75 percent. 0.7 is 70 percent. So three quarters is the largest.

```figure
(still
  (text 60 80 "3/4" 'centre 'body)
  (text 160 80 "0.7" 'centre 'body)
  (text 260 80 "65%" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 60 120 "75%" 'centre 'body 'bold)
    (text 160 120 "70%" 'centre 'body)
    (text 260 120 "65%" 'centre 'body)
    (frame 36 100 48 28 'warm 2)
    (text 160 176 "3/4 is the largest" 'centre 'body 'bold)))
```

---

## In short

A percentage is out of 100. Divide it by 100 for a decimal, or write
it over 100 and simplify for a fraction.

Multiply a decimal by 100 for a percentage. For a fraction, divide the
top by the bottom first. Next, the practice.

```figure
(still
  (text 160 60 "% / 100 = decimal" 'centre 'body)
  (text 160 90 "% over 100 = fraction" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 140 "decimal x 100 = %" 'centre 'body)
    (text 160 170 "fraction: top / bottom, x 100" 'centre 'body)))
```
