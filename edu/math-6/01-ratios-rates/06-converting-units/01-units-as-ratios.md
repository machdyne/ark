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

# Lecture

## A foot and its inches

Look at a ruler that is 1 foot long. It is marked into 12 inches.

So 1 foot is 12 inches. That is a ratio: 1 foot for every 12 inches,
or 1 : 12.

Every length works this way. For each foot, there are 12 inches.

```figure
(still
  (frame 30 80 260 30 'ink 2)
  (for-range 1 12 (lambda (i) (line (+ 30 (* i (/ 260 12))) 80 (+ 30 (* i (/ 260 12))) 95 'ink 1))))
(text 160 60 "1 foot" 'centre 'body 'bold)
(if (>= (said) 0)
  (for-range 0 12 (lambda (i) (text (+ 30 (* (+ i 0.5) (/ 260 12))) 130 (fmt (+ i 1) 0) 'centre 'tiny))))
(if (>= (said) 1) (text 160 170 "1 foot : 12 inches" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 210 "12 inches for every foot" 'centre 'small))
```

---

## A table of feet

Since it is a ratio, you can make a ratio table. Feet go on top, inches
below.

1 foot is 12 inches. 2 feet are 24 inches. 3 feet are 36.

So 4 feet are 4 times 12 inches. That is 48 inches.

```figure
(m6p1-table 20 80 70 42
  (cond ((>= (said) 2) '(("feet" "1" "2" "3" "4" "5") ("inches" "12" "24" "36" "48" "60")))
        ((>= (said) 1) '(("feet" "1" "2" "3") ("inches" "12" "24" "36")))
        (else '(("feet" "1") ("inches" "12")))))
(if (>= (said) 2) (m6p1-hop 20 132 70 42 0 3 1 "x 4"))
```

---

## The other way

Now go back. How many feet are 72 inches?

72 inches is 6 groups of 12 inches. So it is 6 feet.

To go from inches to feet, you divide by 12.

```figure
(m6p1-tapes 60 70 40 '(("72 in" 6 "12")))
(if (>= (said) 1)
  (begin
    (for-range 0 6 (lambda (i) (text (+ 80 (* 40 i)) 120 (fmt (+ i 1) 0) 'centre 'small 'bold)))
    (text 160 150 "6 groups of 12 inches = 6 feet" 'centre 'small)))
(if (>= (said) 2) (text 160 195 "inches to feet: divide by 12" 'centre 'body 'bold))
```

---

## Does it make sense?

Here is a common slip. Someone multiplies 72 by 12 and says 864
feet. That is far too many.

A foot is longer than an inch. So a length has fewer feet than inches.

So ask yourself: should the number get bigger or smaller? Bigger unit,
smaller number.

```figure
(still
  (rect 30 60 260 14 'grey)
  (text 160 52 "72 inches" 'centre 'small))
(if (>= (said) 0) (text 160 110 "72 x 12 = 864 feet?" 'centre 'body))
(if (>= (said) 1)
  (begin
    (for-range 0 6 (lambda (i) (frame (+ 30 (* i (/ 260 6))) 80 (/ 260 6) 14 'ink 1.5)))
    (text 160 140 "a foot is longer: fewer feet" 'centre 'small)))
(if (>= (said) 2) (text 160 190 "bigger unit, smaller number" 'centre 'body 'bold))
```

---

## On a double number line

You can also use a double number line. Here, yards are on top and feet
are below. 1 yard is 3 feet.

Every step of 1 yard on top is a step of 3 feet below. The ticks line
up.

How many yards are 12 feet? Find 12 on the feet line, and read above
it: 4 yards.

```figure
(define t (modulo (seconds) 7))
(define k (min 4 (/ t 1.2)))
(m6p1-dnl 80 290 80 5 "yards" "feet" '("0" "1" "2" "3" "4" "5") '("0" "3" "6" "9" "12" "15"))
(if (>= (said) 1)
  (begin
    (circle (lerp 80 290 (/ k 5)) 80 5 'warm)
    (circle (lerp 80 290 (/ k 5)) 130 5 'warm)))
(if (>= (said) 2)
  (begin
    (ring (lerp 80 290 0.8) 130 10 'ink 2)
    (ring (lerp 80 290 0.8) 80 10 'ink 2)
    (text 160 222 "12 feet = 4 yards" 'centre 'body 'bold)))
```

---

## Every conversion is a ratio

Every conversion fact is a ratio. 1 pound is 16 ounces. 1 gallon is 4
quarts.

1 kilogram is 1,000 grams. And 1 hour is 60 minutes.

Write the ratio with the units in the order you need. Then use a table
or a double number line, just as you did with feet.

```figure
(text 160 50 "1 pound : 16 ounces" 'centre 'body)
(text 160 78 "1 gallon : 4 quarts" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 160 106 "1 kilogram : 1,000 grams" 'centre 'body)
    (text 160 134 "1 hour : 60 minutes" 'centre 'body)))
(if (>= (said) 2) (text 160 190 "a table or a double number line" 'centre 'small 'bold))
```

---

## An example, slowly

How many ounces are in 3 pounds?

First, write the ratio: 1 pound to 16 ounces.

3 pounds is 3 times 1 pound. So multiply both by 3.

16 times 3 is 48. So 3 pounds are 48 ounces.

Check: a pound is bigger than an ounce, so there should be more
ounces. 48 is more than 3. Good.

```figure
(text 20 34 "3 pounds = ? ounces" 'body 'bold)
(if (>= (said) 1) (m6p1-table 40 60 90 70 (if (>= (said) 3) '(("pounds" "1" "3") ("ounces" "16" "48")) '(("pounds" "1" "3") ("ounces" "16" "?")))))
(if (>= (said) 2)
  (begin
    (m6p1-hop 40 60 90 70 0 1 -1 "x 3")
    (m6p1-hop 40 112 90 70 0 1 1 "x 3")))
(if (>= (said) 4) (text 160 200 "smaller unit, bigger number: 48" 'centre 'small))
```

---

## One more: minutes

How many hours are 180 minutes?

The ratio is 1 hour to 60 minutes. 180 is 60 times 3.

So 180 minutes is 3 hours.

An hour is longer than a minute, so the number of hours is smaller.
That checks out.

```figure
(text 160 40 "180 minutes = ? hours" 'centre 'body 'bold)
(if (>= (said) 1) (m6p1-tapes 60 80 70 '(("min" 3 "60"))))
(if (>= (said) 2) (text 160 150 "3 hours" 'centre 'big 'bold))
(if (>= (said) 3) (text 160 190 "bigger unit, smaller number" 'centre 'small))
```

---

## In short

A conversion fact is a ratio, like 1 foot to 12 inches.

So you can convert with a ratio table or a double number line.

And always check: a bigger unit means a smaller number of them.

```figure
(text 160 60 "1 foot : 12 inches" 'centre 'big 'bold)
(if (>= (said) 1) (text 160 110 "ratio table, double number line" 'centre 'body))
(if (>= (said) 2) (text 160 160 "bigger unit, smaller number" 'centre 'body 'bold))
```

```sources
(source "NIST Handbook 44, Appendix C: General Tables of Units of Measurement, units of length, liquid volume, weight and mass")
```
