# Fractions, decimals and percents

```lesson
(objective "Write a percent as a fraction and a decimal and back, such as 35% = 35/100 = 0.35 and 1/4 = 25/100 = 25%.")
(standards "6.RP.A.3c")
(minutes 25)
```

You can write the same amount as a percent, a fraction or a decimal.

35% is 35 per 100. As a fraction with denominator 100, it is $35/100$.
35 hundredths as a decimal is 0.35.

$$ 35% = 35/100 = 0.35 $$

```check
(text
  (ask "Write 42% as a decimal.")
  (accept "0.42") (accept ".42")
  (true "42% = 0.42")
  (wrong-if "42" "42 is 42 wholes. 42% is 42 hundredths: 0.42.")
  (wrong-if "4.2" "4.2 is 420 hundredths. 42% is 42 hundredths: 0.42.")
  (hint "42% = 42/100, 42 hundredths."))
```

---

## Small and round percents

Watch the places. 7% is 7 hundredths: 0.07, not 0.7. And 40% is 40
hundredths, which is 0.40 or 0.4.

$$ 7% = 7/100 = 0.07 $$

$$ 40% = 40/100 = 0.4 $$

```check
(text
  (ask "Write 5% as a decimal.")
  (accept "0.05") (accept ".05")
  (true "5% = 0.05")
  (wrong-if "0.5" "0.5 is 5 tenths, which is 50 hundredths: 50%. 5% is 5 hundredths: 0.05.")
  (wrong-if ".5" ".5 is 5 tenths, which is 50%. 5% is 5 hundredths: 0.05.")
  (hint "5% = 5/100."))
```

---

## From a fraction to a percent

Make an equivalent fraction with denominator 100:

$$ 1/4 = 25/100 = 25% $$

$$ 3/5 = 60/100 = 60% $$

Multiply the numerator and the denominator by the same number, here 25
and 20.

```check
(number
  (ask "Write 7/20 as a percent.")
  (answer 35) (from "7 * 5") (unit "%")
  (true "7/20 = 35/100")
  (wrong-if 7 "7 out of 20 is not 7 out of 100. Multiply top and bottom by 5: 35/100.")
  (wrong-if 20 "Write 7/20 with denominator 100: 20 × 5 = 100, so 7 × 5 = 35.")
  (hint "20 × 5 = 100. Multiply 7 by 5 too."))
```

---

## From a percent to a fraction

Write the percent over 100, then simplify if you can:

$$ 80% = 80/100 = 4/5 $$

```check
(fraction
  (ask "Write 75% as a fraction in simplest form.")
  (answer 3 4) (simplest)
  (true "75/100 = 3/4")
  (wrong-if (75 100) "75/100 is right but not in simplest form. Divide both by 25.")
  (wrong-if (7 5) "7/5 is more than 1, but 75% is less than the whole. 75% = 75/100.")
  (hint "75/100: the greatest common factor of 75 and 100 is 25."))
```

---

## Worked example

```example
(example
  (problem "Write 0.6 as a fraction and a percent.")
  (step "0.6 is 6 tenths, which is 60 hundredths.")
  (step "As a fraction: 60/100, or 3/5 in simplest form.")
  (step "60 hundredths is 60 per 100.")
  (answer "0.6 = 3/5 = 60%"))
```

Now one to finish: write 0.08 as a percent.

```check
(number
  (ask "Write 0.08 as a percent.")
  (answer 8) (from "0.08 * 100") (unit "%")
  (wrong-if 80 "0.80 is 80%. 0.08 is 8 hundredths: 8%.")
  (wrong-if 0.08 "0.08 is the decimal. As a percent, it is 8 per 100.")
  (hint "0.08 is 8 hundredths."))
```

---

## Practice

```check
(number
  (ask "Write 9/10 as a percent.")
  (answer 90) (from "9 * 10") (unit "%")
  (true "9/10 = 90/100")
  (wrong-if 9 "9/10 is 9 tenths = 90 hundredths: 90%.")
  (hint "Multiply top and bottom by 10."))
```

```check
(text
  (ask "Write 3/4 as a decimal.")
  (accept "0.75") (accept ".75") (accept "0.750")
  (true "3/4 = 0.75")
  (wrong-if "0.34" "3/4 is not 3 and 4 as digits. 3/4 = 75/100 = 0.75.")
  (wrong-if "3.4" "3/4 is less than 1. 3/4 = 75/100 = 0.75.")
  (hint "3/4 = 75/100."))
```

---

```check
(choice
  (ask "Which is NOT equal to the others?")
  (right "0.2%" (true "0.2% < 20%"))
  (explain "0.2% is only 2 tenths of 1 per 100, much less than 20%.")
  (wrong "1/5" (true "1/5 = 20%") "1/5 = 20/100 = 20%, the same as the others.")
  (wrong "0.2" (true "0.2 = 20%") "0.2 = 20 hundredths = 20%.")
  (wrong "20%" "20% is equal to 1/5 and 0.2.")
  (hint "Write each one as hundredths."))
```

So: a percent is a number of hundredths, so n% = n/100, and you change between fractions, decimals and percents through hundredths.

# Lecture

## Three names for one amount

Last time, you shaded small squares on a 10 by 10 square. Here 35 of
the 100 squares are shaded. That is 35%.

35 out of 100 is also a fraction: $35/100$.

```say
(say "35 out of 100 is also a fraction: thirty-five hundredths.")
```

And 35 hundredths is a decimal: 0.35. So there are three ways to write
the same amount.

```figure
(still (m6p1-hund 30 40 12 35 'cool))
(text 230 76 "35%" 'centre 'big 'bold)
(if (>= (said) 1) (text 230 116 "35/100" 'centre 'big 'bold))
(if (>= (said) 2)
  (begin
    (text 230 156 "0.35" 'centre 'big 'bold)
    (text 160 200 "three ways, one amount" 'centre 'body)))
```

---

## Hundredths are the key

Why does this work? Percent means per 100. And the second place after
the decimal point is the hundredths place.

So 35% is 35 hundredths. As a decimal, that is 3 tenths and 5
hundredths: 0.35.

You can see it on the square. Each column is a tenth. 35 squares are 3
full columns and 5 more squares.

```figure
(still
  (text 160 34 "per 100 = hundredths" 'centre 'body 'bold)
  (m6p1-hund 30 56 10 35 'cool))
(text 225 92 "0.35" 'centre 'big 'bold)
(if (>= (said) 1)
  (begin
    (text 225 124 "3 tenths" 'centre 'small)
    (text 225 144 "5 hundredths" 'centre 'small)))
(if (>= (said) 2) (text 80 182 "3 columns + 5" 'centre 'small 'bold))
```

---

## Small percents

Watch the places with small percents. 7% is 7 hundredths. As a
decimal, that is 0.07.

Some people write 0.7. But 0.7 is 7 tenths, which is 70 hundredths.
That is 70%, ten times too much.

So a percent under 10 needs a zero in the tenths place. 3% is 0.03,
and 9% is 0.09.

```figure
(still
  (text 160 34 "small percents" 'centre 'body 'bold)
  (m6p1-hund 40 50 10 7 'cool)
  (text 90 175 "7% = 0.07" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (m6p1-hund 180 50 10 70 'cool)
    (text 230 175 "0.7 = 70%" 'centre 'body)))
(if (>= (said) 2) (text 160 208 "under 10%: a 0 in the tenths" 'centre 'small 'bold))
```

---

## Round percents

Round percents work the same way. 40% is 40 hundredths, which is 0.40.

The last zero can go. 0.40 and 0.4 are equal, because 4 tenths is 40
hundredths.

And the whole is 100%. That is 100 hundredths, which is 1 whole.

```figure
(still (text 160 34 "round percents" 'centre 'body 'bold))
(define n (if (>= (said) 2) 100 40))
(m6p1-hund 30 50 12 n 'cool)
(text 235 90 "40% = 0.40" 'centre 'body 'bold)
(if (>= (said) 1) (text 235 124 "0.40 = 0.4" 'centre 'body))
(if (>= (said) 2) (text 235 164 "100% = 1" 'centre 'body 'bold))
```

---

## From a fraction to a percent

Now go the other way. To turn a fraction into a percent, make its
denominator 100.

For $1/4$: 4 times 25 is 100. So multiply the top and the bottom
by 25. $1/4$ is $25/100$, which is 25%.

```say
(say "For one fourth: 4 times 25 is 100. So multiply the top and the bottom by 25. One fourth is twenty-five hundredths, which is 25 percent.")
```

For $3/5$: 5 times 20 is 100. So $3/5$ is $60/100$, which is 60%.

```say
(say "For three fifths: 5 times 20 is 100. So three fifths is sixty hundredths, which is 60 percent.")
```

```figure
(still (text 160 34 "make the bottom 100" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (m6p1-hund 40 50 10 25 'cool)
    (text 90 172 "1/4 = 25/100" 'centre 'small 'bold)
    (text 90 192 "= 25%" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (m6p1-hund 180 50 10 60 'cool)
    (text 230 172 "3/5 = 60/100" 'centre 'small 'bold)
    (text 230 192 "= 60%" 'centre 'small 'bold)))
```

---

## From a percent to a fraction

To turn a percent into a fraction, write it over 100. 80% is $80/100$.

```say
(say "To turn a percent into a fraction, write it over 100. 80 percent is eighty hundredths.")
```

Then simplify. The greatest common factor of 80 and 100 is 20. Divide
both by 20, and you get $4/5$.

```say
(say "Then simplify. The greatest common factor of 80 and 100 is 20. Divide both by 20, and you get four fifths.")
```

Check on the square. 80 squares are 8 of the 10 columns. That is 4 out
of every 5.

```figure
(still
  (text 160 34 "over 100, then simplify" 'centre 'body 'bold)
  (m6p1-hund 30 56 10 80 'cool))
(text 225 92 "80% = 80/100" 'centre 'body)
(if (>= (said) 1) (text 225 124 "÷ 20: 4/5" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 225 160 "8 of 10 columns" 'centre 'small)
    (text 225 180 "4 of every 5" 'centre 'small)))
```

---

## From a decimal to a percent

Decimals turn into percents through hundredths too. 0.3 is 3 tenths,
which is the same as 30 hundredths.

30 hundredths is 30 per 100, so 0.3 is 30%. As a fraction, it is
$30/100$, or $3/10$.

```say
(say "30 hundredths is 30 per 100, so 0.3 is 30 percent. As a fraction, it is thirty hundredths, or three tenths.")
```

A common slip is to read 0.3 as 3%. But 3% is 0.03, which is ten times
smaller.

```figure
(still (m6p1-hund 30 50 12 30 'cool))
(text 235 84 "0.3 = 0.30" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 235 114 "= 30%" 'centre 'body 'bold)
    (text 235 142 "= 3/10" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 200 "not 3%: that is 0.03" 'centre 'body))
```

---

## An example, slowly

Here is one slowly. Write $9/25$ as a percent and as a decimal.

```say
(say "Here is one slowly. Write nine twenty-fifths as a percent and as a decimal.")
```

First, make the denominator 100. 25 times 4 is 100, so multiply the 9
by 4 too. You get $36/100$.

```say
(say "First, make the denominator 100. 25 times 4 is 100, so multiply the 9 by 4 too. You get thirty-six hundredths.")
```

36 per 100 is 36%.

And 36 hundredths, as a decimal, is 0.36. All three are the same
amount.

```figure
(text 20 34 "9/25 as a percent?" 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 20 70 "25 x 4 = 100" 'body)
    (text 20 94 "9/25 = 36/100" 'body 'bold)))
(if (>= (said) 2) (text 20 130 "36 per 100 = 36%" 'body 'bold))
(if (>= (said) 3)
  (begin
    (text 20 166 "36 hundredths = 0.36" 'body 'bold)
    (m6p1-hund 210 60 8 36 'cool)))
```

---

## In short

A percent is a number of hundredths. So 35% is $35/100$, which is 0.35.

```say
(say "A percent is a number of hundredths. So 35 percent is thirty-five hundredths, which is 0.35.")
```

To change a fraction to a percent, make the denominator 100. To change
a percent to a fraction, write it over 100 and simplify.

And mind the places: 7% is 0.07, but 70% is 0.7.

```figure
(still (text 160 44 "through hundredths" 'centre 'big 'bold))
(text 160 84 "35% = 35/100 = 0.35" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 160 124 "fraction: make the bottom 100" 'centre 'small)
    (text 160 146 "percent: over 100, simplify" 'centre 'small)))
(if (>= (said) 2) (text 160 190 "7% = 0.07     70% = 0.7" 'centre 'body 'bold))
```
