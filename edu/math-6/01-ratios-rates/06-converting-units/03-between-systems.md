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

# Lecture

## Two families of units

In the last two lessons, you converted inside one family of units:
feet to inches, pounds to ounces, milliliters to liters.

But inches and feet belong to the US family of units. Centimeters and
meters belong to the metric family. The two families were built
separately.

To cross from one family to the other, you need a bridge. For length,
the bridge is one exact ratio: 1 inch is 2.54 centimeters.

```figure
(still
  (text 80 40 "US" 'centre 'body 'bold)
  (text 240 40 "metric" 'centre 'body 'bold)
  (text 80 74 "inch, foot, yard" 'centre 'small)
  (text 240 74 "cm, meter, km" 'centre 'small))
(if (>= (said) 1)
  (begin
    (frame 20 52 120 34 'grey 1)
    (frame 180 52 120 34 'grey 1)))
(if (>= (said) 2)
  (begin
    (arrow 140 120 180 120 'ink 2)
    (arrow 180 120 140 120 'ink 2)
    (text 160 160 "1 inch = 2.54 cm" 'centre 'big 'bold)))
```

---

## Exactly 2.54

Look closely at one inch beside a centimeter ruler. The inch covers 2
whole centimeters, and a bit more than half of the next one.

That is 2.54 centimeters. It is not rounded. The inch is defined to be
exactly 2.54 centimeters.

So the ratio 1 inch to 2.54 centimeters holds for every length, from a
bug to a bridge.

```figure
(still
  (frame 50 60 203.2 30 'ink 1.5)
  (for-range 0 3 (lambda (i)
    (line (+ 50 (* 101.6 i)) 60 (+ 50 (* 101.6 i)) 78 'ink 1.5)
    (text (+ 50 (* 101.6 i)) 52 i 'centre 'small)))
  (text 42 80 "in" 'right 'small 'bold)
  (frame 50 120 200 30 'ink 1.5)
  (for-range 0 11 (lambda (j)
    (line (+ 50 (* 20 j)) 150 (+ 50 (* 20 j)) (if (even? j) 132 140) 'ink 1)))
  (for-range 0 6 (lambda (j) (text (+ 50 (* 40 j)) 168 j 'centre 'small)))
  (text 42 140 "cm" 'right 'small 'bold))
(line 151.6 60 151.6 150 'warm 2)
(if (>= (said) 1) (text 160 196 "1 inch = 2.54 cm, exactly" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 214 "the same ratio for every length" 'centre 'small))
```

---

## On a double number line

Put inches on top and centimeters below. 0 lines up with 0, and 1
inch lines up with 2.54 centimeters.

Each step of 1 inch adds 2.54 centimeters. So 2 inches are 5.08
centimeters, 3 inches are 7.62, and 4 inches are 10.16.

```figure
(m6p1-dnl 90 280 80 4 "inches" "cm" '("0" "1" "2" "3" "4")
  (if (>= (said) 1) '("0" "2.54" "5.08" "7.62" "10.16") '("0" "2.54" "" "" "")))
(if (>= (said) 1) (text 160 196 "each inch: 2.54 cm more" 'centre 'small 'bold))
```

---

## Inches to centimeters

The ratio gives a unit rate: 2.54 centimeters per inch.

A centimeter is smaller than an inch. So the same length has more
centimeters than inches, and you multiply.

Take 10 inches. 10 times 2.54 is 25.4, so 10 inches are 25.4
centimeters. Multiplying by 10 moves each digit one place to the
left.

```figure
(still (text 160 34 "2.54 cm per inch" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 64 "smaller unit, greater number: multiply" 'centre 'small))
(if (>= (said) 2)
  (begin
    (m6p1-table 50 90 90 70 '(("inches" "1" "10") ("cm" "2.54" "25.4")))
    (m6p1-hop 50 90 90 70 0 1 -1 "x 10")
    (m6p1-hop 50 142 90 70 0 1 1 "x 10")))
```

---

## Break 2.54 apart

Most numbers are not as easy as 10. Here is a way to multiply in your
head. A phone is 6 inches tall. How many centimeters is that?

Break 2.54 into 2, and 0.5, and 0.04. 6 times 2 is 12. 6 times 0.5
is 3. 6 times 0.04 is 0.24.

Add the three parts: 12 plus 3 plus 0.24 is 15.24. So the phone
is 15.24 centimeters tall.

```figure
(still (text 20 34 "6 x 2.54 = ?" 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 20 70 "6 x 2 = 12" 'body)
    (text 20 96 "6 x 0.5 = 3" 'body)
    (text 20 122 "6 x 0.04 = 0.24" 'body)))
(if (>= (said) 2)
  (begin
    (text 20 158 "12 + 3 + 0.24 = 15.24" 'body 'bold)
    (text 20 186 "6 inches = 15.24 cm" 'body 'bold)))
```

---

## Centimeters to inches

Now go the other way. A desk is 76.2 centimeters tall. How many inches
is that?

An inch is bigger, so the number should get smaller. Divide by 2.54.

Dividing by 2.54 is hard. So multiply both numbers by 100 first. That
gives an equivalent ratio, so the answer stays the same: 7,620 divided
by 254.

254 times 30 is 7,620. So the desk is 30 inches tall.

```figure
(still (text 160 34 "76.2 cm = ? inches" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 66 "bigger unit, smaller number: divide" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 104 "76.2 ÷ 2.54" 'centre 'body)
    (text 160 128 "both x 100: 7,620 ÷ 254" 'centre 'body)))
(if (>= (said) 3)
  (begin
    (text 160 166 "254 x 30 = 7,620" 'centre 'body)
    (text 160 196 "the desk is 30 inches tall" 'centre 'body 'bold)))
```

---

## A quick estimate

A quick estimate helps you check. 2.54 is a little more than 2 and a
half. So the centimeters are about 2 and a half times the inches, and
a bit more.

The desk: 30 times 2 and a half is 75. And 76.2 is a bit more. It
fits.

It also catches slips. Someone turns 8 inches into 10.54
centimeters: they added 2.54 instead of multiplying. 8 times 2 and a
half is 20, so expect a bit more than 20.

```figure
(still (text 160 34 "cm: about 2.5 times the inches" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 76 "30 x 2.5 = 75" 'centre 'body)
    (text 160 100 "76.2 is a bit more: it fits" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 144 "8 + 2.54 = 10.54?" 'centre 'body)
    (text 160 168 "8 x 2.5 = 20: expect a bit more" 'centre 'small 'bold)
    (text 160 196 "8 x 2.54 = 20.32" 'centre 'body 'bold)))
```

---

## One more, slowly

A pizza is 14 inches across. How many centimeters is that?

A centimeter is smaller, so the number should grow. Multiply by 2.54.

Break 14 into 10 and 4. 10 times 2.54 is 25.4. And 4 times 2.54
is 10.16.

Add them: 25.4 plus 10.16 is 35.56 centimeters.

Check with the estimate. 14 times 2 and a half is 35, and the answer
is a bit more than that. It fits.

```figure
(text 20 34 "14 inches = ? cm" 'body 'bold)
(if (>= (said) 1) (text 20 64 "smaller unit: multiply" 'body))
(if (>= (said) 2)
  (begin
    (text 20 98 "10 x 2.54 = 25.4" 'body)
    (text 20 122 "4 x 2.54 = 10.16" 'body)))
(if (>= (said) 3) (text 20 158 "25.4 + 10.16 = 35.56 cm" 'body 'bold))
(if (>= (said) 4) (text 20 194 "14 x 2.5 = 35: a bit more" 'body))
```

---

## In short

1 inch is exactly 2.54 centimeters. That one ratio is the bridge
between the two families.

To go from inches to centimeters, multiply by 2.54. To go from
centimeters to inches, divide by 2.54.

Then check with the estimate: about 2 and a half centimeters for each
inch.

```figure
(still (text 160 50 "1 inch = 2.54 cm" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 100 "inches to cm: x 2.54" 'centre 'body)
    (text 160 128 "cm to inches: ÷ 2.54" 'centre 'body)))
(if (>= (said) 2) (text 160 178 "check: about 2.5 cm per inch" 'centre 'small 'bold))
```

```sources
(source "NIST Handbook 44, Appendix C: General Tables of Units of Measurement, units of length: 1 inch = 2.54 centimeters (exactly)")
```
