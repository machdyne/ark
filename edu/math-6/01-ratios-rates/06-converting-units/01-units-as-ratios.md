# Conversions as ratios

```lesson
(objective "Write a conversion as a ratio, such as 1 foot : 12 inches, and convert with a ratio table or a double number line.")
(standards "6.RP.A.3d")
(minutes 25)
```

You can treat a unit conversion as a ratio and convert with ratio
tools.

1 foot is 12 inches. So the ratio of feet to inches is 1 : 12. Every
length has 12 inches for every 1 foot.

```figure
(m6p1-table 20 80 70 42 '(("feet" "1" "2" "3" "4" "5") ("inches" "12" "24" "36" "48" "60")))
(caption "1 foot for every 12 inches")
```

```check
(number
  (ask "Use the ratio 1 foot : 12 inches. How many inches are in 4 feet?")
  (answer 48) (from "12 * 4") (unit "inches")
  (wrong-if 16 "16 is 12 + 4. Each foot is 12 inches, so 4 feet are 4 × 12.")
  (wrong-if 3 "3 is 12 ÷ 4. There are more inches than feet in a length: multiply.")
  (hint "4 feet is 4 × 1 foot."))
```

```sources
(source "NIST Handbook 44, Appendix C: General Tables of Units of Measurement, units of length (US customary)")
```

---

## On a double number line

The conversion 1 yard : 3 feet on a double number line: yards on top,
feet below. Each step of 1 yard is a step of 3 feet.

```figure
(m6p1-dnl 80 290 80 5 "yards" "feet" '("0" "1" "2" "3" "4" "5") '("0" "3" "6" "9" "12" "15"))
(caption "1 yard for every 3 feet")
```

```check
(number
  (ask "How many yards are 12 feet?")
  (answer 4) (from "12 ÷ 3") (unit "yards")
  (wrong-if 36 "36 is 12 × 3. A yard is longer than a foot, so there are fewer yards than feet.")
  (wrong-if 9 "9 is 12 - 3. Read the tick for 12 feet on the double number line.")
  (hint "Find 12 on the feet line and read above it."))
```

```sources
(source "NIST Handbook 44, Appendix C: General Tables of Units of Measurement, units of length (US customary)")
```

---

## Any conversion

Every conversion fact is a ratio:

- 1 pound : 16 ounces
- 1 gallon : 4 quarts
- 1 kilogram : 1,000 grams
- 1 hour : 60 minutes

Write the ratio with the quantities in the order you need.

```check
(number
  (ask "Use the ratio 1 gallon : 4 quarts. How many quarts are in 6 gallons?")
  (answer 24) (from "4 * 6") (unit "quarts")
  (wrong-if 10 "10 is 4 + 6. Each gallon is 4 quarts, so 6 gallons are 6 × 4.")
  (hint "6 gallons is 6 times 1 gallon."))
```

```sources
(source "NIST Handbook 44, Appendix C: General Tables of Units of Measurement, units of liquid volume, weight and mass")
```

---

## Worked example

```example
(example
  (problem "How many ounces are in 3 pounds?")
  (step "Write the ratio: 1 pound : 16 ounces.")
  (step "Ratio table: 1 : 16, 2 : 32, 3 : 48.")
  (step "Multiply both by 3: 3 pounds : 48 ounces.")
  (answer "48 ounces"))
```

Now one to finish: how many hours are 180 minutes?

```check
(number
  (ask "Use the ratio 1 hour : 60 minutes. How many hours are 180 minutes?")
  (answer 3) (from "180 ÷ 60") (unit "hours")
  (wrong-if 10800 "10,800 is 180 × 60. Hours are longer than minutes, so there are fewer of them: 180 ÷ 60.")
  (wrong-if 120 "120 is 180 - 60. 180 is 60 × 3, so it is 1 hour × 3.")
  (hint "180 = 60 × ?"))
```

---

## Practice

```check
(number
  (ask "How many grams are in 5 kilograms?")
  (answer 5000) (from "1000 * 5") (unit "grams")
  (wrong-if 1005 "1,005 is 1,000 + 5. Each kilogram is 1,000 grams: 5 × 1,000.")
  (wrong-if 500 "500 is 5 × 100. A kilogram is 1,000 grams.")
  (hint "1 kilogram : 1,000 grams."))
```

```check
(number
  (ask "How many feet are 72 inches?")
  (answer 6) (from "72 ÷ 12") (unit "feet")
  (wrong-if 864 "864 is 72 × 12. Feet are longer than inches, so there are fewer feet: divide.")
  (wrong-if 60 "60 is 72 - 12. 72 inches is 6 groups of 12 inches.")
  (hint "72 = 12 × ?"))
```

So: a conversion fact is a ratio, so you can convert with a ratio table or a double number line.
