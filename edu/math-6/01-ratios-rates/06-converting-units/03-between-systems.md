# Inches and centimeters

```lesson
(objective "Convert between inches and centimeters with the exact ratio 1 inch = 2.54 centimeters, both ways.")
(standards "6.RP.A.3d")
(minutes 25)
```

You can convert between US and metric lengths with one exact ratio.

1 inch is exactly 2.54 centimeters. This is the definition of the inch,
so the ratio 1 inch : 2.54 centimeters holds for every length.

```figure
(m6p1-dnl 90 290 80 4 "inches" "cm" '("0" "1" "2" "3" "4") '("0" "2.54" "5.08" "7.62" "10.16"))
(caption "1 inch for every 2.54 centimeters")
```

```check
(text
  (ask "How many centimeters are 2 inches? Give a decimal.")
  (accept "5.08") (accept "5.080")
  (true "2 * 2.54 = 5.08")
  (wrong-if "4.54" "4.54 is 2 + 2.54. Each inch is 2.54 cm: multiply.")
  (wrong-if "1.27" "1.27 is 2.54 ÷ 2. A centimeter is smaller, so there are more centimeters than inches.")
  (hint "2 × 2.54 = ?"))
```

```sources
(source "NIST Handbook 44, Appendix C: General Tables of Units of Measurement, units of length: 1 inch = 2.54 centimeters (exactly)")
```

---

## Inches to centimeters

Multiply by the unit rate 2.54 centimeters per inch. A centimeter is
smaller than an inch, so the number gets greater.

$$ 10 * 2.54 = 25.4 $$

10 inches = 25.4 centimeters.

```check
(text
  (ask "A book is 12 inches tall. How tall is it in centimeters? Give a decimal.")
  (accept "30.48")
  (true "12 * 2.54 = 30.48")
  (wrong-if "14.54" "14.54 is 12 + 2.54. Multiply: 12 × 2.54.")
  (wrong-if "4.72" "That divides. Centimeters are smaller than inches, so the number gets greater: multiply.")
  (hint "10 × 2.54 = 25.4 and 2 × 2.54 = 5.08."))
```

```sources
(source "NIST Handbook 44, Appendix C: General Tables of Units of Measurement, units of length: 1 inch = 2.54 centimeters (exactly)")
```

---

## Centimeters to inches

Divide by 2.54 centimeters per inch. The number gets smaller.

$$ 50.8 ÷ 2.54 = 20 $$

50.8 centimeters = 20 inches. To divide by 2.54, multiply both numbers
by 100 first: 5,080 ÷ 254 = 20.

```check
(number
  (ask "How many inches are 7.62 centimeters?")
  (answer 3) (from "7.62 ÷ 2.54") (unit "inches")
  (wrong-if 19.3548 "That multiplies. An inch is bigger than a centimeter, so the number gets smaller: divide.")
  (wrong-if 5.08 "5.08 is 7.62 - 2.54. Divide: how many 2.54s fit in 7.62?")
  (hint "762 ÷ 254 = ?"))
```

---

## Worked example

```example
(example
  (problem "A ribbon is 127 centimeters long. How long is it in inches?")
  (step "Inches are bigger, so divide by 2.54.")
  (step "Multiply both by 100: 12,700 ÷ 254.")
  (step "254 × 50 = 12,700.")
  (answer "50 inches"))
```

Now one to finish: a pencil 7 inches long.

```check
(text
  (ask "How long is a 7-inch pencil in centimeters? Give a decimal.")
  (accept "17.78")
  (true "7 * 2.54 = 17.78")
  (wrong-if "9.54" "9.54 is 7 + 2.54. Multiply: 7 × 2.54.")
  (hint "7 × 2.54 = ?"))
```

---

## Practice

```check
(text
  (ask "A screen is 15 inches wide. How wide is it in centimeters? Give a decimal.")
  (accept "38.1") (accept "38.10")
  (true "15 * 2.54 = 38.1")
  (wrong-if "17.54" "17.54 is 15 + 2.54. Multiply.")
  (hint "15 × 2.54 = 10 × 2.54 + 5 × 2.54."))
```

```check
(number
  (ask "How many inches are 254 centimeters?")
  (answer 100) (from "254 ÷ 2.54") (unit "inches")
  (wrong-if 645.16 "That multiplies. Inches are bigger, so the number gets smaller: 254 ÷ 2.54.")
  (hint "25,400 ÷ 254 = ?"))
```

So: 1 inch is exactly 2.54 centimeters; multiply by 2.54 to get centimeters and divide by 2.54 to get inches.
