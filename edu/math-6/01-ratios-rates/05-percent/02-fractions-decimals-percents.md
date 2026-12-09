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
