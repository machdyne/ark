# Metric and US units

```lesson
(objective "Convert between metric and US units with a calculator, and check by estimating.")
(minutes 25)
(keywords "conversion factor")
```

You can change inches to centimeters, pounds to kilograms and more, and check that the answer is about right.

A **conversion factor** is the number you multiply by to change one unit into another. Some useful ones:

| From | To | Times |
|---|---|---|
| in | cm | 2.54 exactly |
| mi | km | about 1.61 |
| lb | kg | about 0.454 |
| kg | lb | about 2.2 |
| US gal | L | about 3.79 |

Only the inch is exact here; the others are rounded. The exact values are 1 mi = 1.609344 km, 1 lb = 0.45359237 kg and 1 US gal = 3.785411784 L.

```sources
(source "NIST Special Publication 811, Guide for the Use of the International System of Units (2008), Appendix B.8")
(source "NIST Handbook 44, Appendix C: General Tables of Units of Measurement")
```

```figure
(nu2-gauge 20 80 280 0 10 1 1 #f)
(text 160 70 "centimeters" 'centre 'small)
(for-range 0 4 (lambda (i) (line (+ 20 (* i 71.12)) 140 (+ 20 (* i 71.12)) 154 'ink 1)))
(line 20 140 300 140 'ink 1.5)
(for-range 0 4 (lambda (i) (text (+ 20 (* i 71.12)) 170 i 'centre 'small)))
(text 160 195 "inches: 1 inch is 2.54 cm" 'centre 'small)
```

```check
(number
  (ask "A screen is 15 inches wide. How many centimeters is that?")
  (answer 38.1) (unit "cm") (from "15 * 2.54")
  (wrong-if 5.9 "You divided. Each inch is 2.54 cm, so there are more centimeters than inches: multiply.")
  (hint "Multiply by 2.54."))
```

---

## Which way?

Going the other way, divide by the same factor. Check the direction: a centimeter is smaller than an inch, so there are always more centimeters than inches for the same length.

```check
(number
  (ask "A bag is 50 cm long. How many inches is that, to the nearest whole inch?")
  (answer 20) (within 0.5) (unit "inches") (from "50 / 2.54")
  (wrong-if 127 "You multiplied. Centimeters to inches gives fewer, bigger units, so divide: 50 / 2.54.")
  (hint "Inches are bigger than centimeters, so the number gets smaller.")
  (hint "Divide by 2.54."))
```

---

## Estimate to check

Round the factor to estimate. A kilogram is about 2 pounds; a mile is about 1.5 km; a gallon is about 4 liters. If your calculator answer is far from the estimate, check what you typed.

```check
(choice
  (ask "A runner does a 10 km race. About how many miles is that?")
  (right "About 6 miles" (true "10 / 1.61 > 6"))
  (wrong "About 16 miles"
    "That multiplies by 1.61. A mile is longer than a kilometer, so there are fewer miles than km: 10 / 1.61 is about 6.2.")
  (wrong "About 10 miles"
    "Miles and kilometers are not the same. A mile is about 1.6 km, so 10 km is about 6 miles.")
  (hint "Is a mile longer or shorter than a kilometer?"))
```

---

## A worked example

```example
(example
  (problem "A suitcase may weigh at most 23 kg. How many pounds is that?")
  (step "Estimate: 1 kg is about 2 pounds, so about 46 pounds.")
  (step "Calculate: 23 * 2.2 = 50.6.")
  (step "50.6 is close to 46 and a bit more, since 2.2 is a bit more than 2.")
  (answer "About 51 pounds."))
```

```check
(number
  (ask "Now you: a dog weighs 30 kg. About how many pounds is that? Use 2.2.")
  (answer 66) (unit "pounds") (from "30 * 2.2")
  (wrong-if 13.6 "You divided. A kilogram is about 2.2 pounds, so there are more pounds than kilograms.")
  (hint "Estimate first: about 2 pounds for each kilogram.")
  (hint "Then 30 * 2.2."))
```

---

## Practice

```try
(try (app "calc") (task "Change 12 US gallons into liters with the calculator, using 3.79. Then come back to learn.")
  (check (number (ask "About how many liters is it?") (answer 45.48) (within 0.1) (from "12 * 3.79"))))
```

```check
(number
  (ask "A road sign says 40 miles. About how many km is that? Use 1.61.")
  (answer 64.4) (within 0.1) (unit "km") (from "40 * 1.61")
  (wrong-if 24.8 "You divided. A mile is longer than a km, so there are more km than miles.")
  (hint "Multiply by 1.61."))
```

```check
(choice
  (ask "A shop sells a 2 lb bag and a 1 kg bag. Which holds more?")
  (right "The 1 kg bag: 1 kg is about 2.2 lb" (true "2.2 > 2"))
  (wrong "The 2 lb bag"
    "2 is the bigger number, but the units differ. 1 kg is about 2.2 lb, which is more than 2 lb.")
  (wrong "They are the same"
    "1 kg is about 2.2 lb, not 2 lb. The kilogram bag holds a little more.")
  (hint "Change 1 kg to pounds."))
```

Multiply by the conversion factor to change units, divide to go back, and estimate with a rounded factor to check.

# Lecture

## Two ways to measure

Most countries measure in centimeters, kilograms and liters: the metric
system. In the United States, many everyday things come in inches,
pounds and gallons.

So you meet both: a recipe from abroad, a suitcase limit at the
airport, a road sign on holiday, a tape measure with two edges.

You do not need to learn the other system by heart. You need one
number for each change, and a quick check.

```figure
(still
  (text 90 50 "metric" 'centre 'body 'bold)
  (text 230 50 "US" 'centre 'body 'bold)
  (text 90 85 "centimeter" 'centre 'small)
  (text 90 110 "kilogram" 'centre 'small)
  (text 90 135 "liter" 'centre 'small)
  (text 230 85 "inch" 'centre 'small)
  (text 230 110 "pound" 'centre 'small)
  (text 230 135 "gallon" 'centre 'small))
(if (>= (said) 1)
  (begin
    (arrow 140 81 196 81 'ink 1)
    (arrow 140 106 196 106 'ink 1)
    (arrow 140 131 196 131 'ink 1)))
(if (>= (said) 2) (text 160 185 "one number, and a check" 'centre 'body 'bold))
```

---

## The conversion factor

A conversion factor is the number you multiply by to change one unit
into another.

An inch is 2.54 centimeters. A mile is about 1.61 kilometers. A pound
is about 0.454 kilograms, and a kilogram is about 2.2 pounds. A US
gallon is about 3.79 liters.

Multiply by the factor, and the old unit becomes the new one.

```figure
(still (text 160 40 "conversion factors" 'centre 'body 'bold))
(if (= (said) 0) (text 160 120 "the number you multiply by" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 60 75 "inches to cm" 'left 'small)
    (text 260 75 "x 2.54" 'right 'small 'bold)
    (text 60 98 "miles to km" 'left 'small)
    (text 260 98 "x 1.61" 'right 'small 'bold)
    (text 60 121 "pounds to kg" 'left 'small)
    (text 260 121 "x 0.454" 'right 'small 'bold)
    (text 60 144 "kg to pounds" 'left 'small)
    (text 260 144 "x 2.2" 'right 'small 'bold)
    (text 60 167 "US gallons to liters" 'left 'small)
    (text 260 167 "x 3.79" 'right 'small 'bold)))
(if (>= (said) 2) (text 160 205 "old unit x factor = new unit" 'centre 'small 'bold))
```

---

## Exact, or about

Only one of these is exact. The inch is defined as exactly 2.54
centimeters.

The others are rounded. A mile is really 1.609344 kilometers, but the
rounded 1.61 is close enough for a road sign or a run.

Here are both scales side by side. Every inch on the lower edge lines
up with 2.54 centimeters on the upper one.

```figure
(still
  (nu2-gauge 40 80 230 0 10 1 1 #f)
  (text 155 60 "centimeters" 'centre 'small)
  (line 40 140 270 140 'ink 1.5)
  (for-range 0 4 (lambda (i) (line (+ 40 (* i 58.42)) 140 (+ 40 (* i 58.42)) 154 'ink 1)))
  (for-range 0 4 (lambda (i) (text (+ 40 (* i 58.42)) 170 i 'centre 'small)))
  (text 155 190 "inches" 'centre 'small)
  (text 160 210 "1 inch = 2.54 cm, exactly" 'centre 'small 'bold))
(if (= (said) 1) (text 160 36 "1 mile = 1.609344 km" 'centre 'small))
(if (>= (said) 2)
  (for-range 1 4 (lambda (i) (line (+ 40 (* i 58.42)) 112 (+ 40 (* i 58.42)) 138 'warm 2))))
```

---

## Inches to centimeters

Take a shelf 30 inches wide. Will it fit in a space 80 centimeters
wide?

First, estimate. Each inch is about two and a half centimeters, so 30
inches is about 75 centimeters.

Then calculate: 30 times 2.54 is 76.2 centimeters. That is close to
the estimate, so you can trust it. And yes, the shelf fits, with 3.8
centimeters to spare.

```figure
(still
  (text 160 36 "shelf 30 inches, space 80 cm" 'centre 'small)
  (frame 40 130 240 32 'ink 1.5)
  (text 160 185 "the space: 80 cm" 'centre 'small))
(if (>= (said) 1) (text 160 70 "estimate: 30 x 2.5 = about 75" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 98 "30 x 2.54 = 76.2 cm" 'centre 'body 'bold)
    (rect 44 134 228.6 24 'cool)
    (frame 44 134 228.6 24 'ink 1)
    (text 160 208 "3.8 cm to spare" 'centre 'small)))
```

---

## Which way?

To go back the other way, divide by the same factor.

To know which to do, ask which unit is bigger. An inch is bigger than
a centimeter. So the same length is always more centimeters than
inches.

A meter stick is 100 centimeters long. Divide 100 by 2.54, and you get
about 39.4 inches. Multiply by mistake, and you get 254 inches: far
longer than the stick. Fewer, bigger units: divide.

```figure
(still
  (text 160 40 "inches to cm: multiply" 'centre 'small)
  (text 160 60 "cm to inches: divide" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (rect 40 85 76.2 18 'cool)
    (frame 40 85 76.2 18 'ink 1)
    (text 128 99 "1 inch" 'left 'small)
    (rect 40 115 30 18 'cool)
    (frame 40 115 30 18 'ink 1)
    (text 82 129 "1 cm" 'left 'small)
    (text 280 115 "bigger unit," 'right 'small)
    (text 280 132 "fewer of them" 'right 'small)))
(if (>= (said) 2)
  (begin
    (text 160 170 "100 / 2.54 = about 39.4 inches" 'centre 'small 'bold)
    (text 160 195 "not 100 x 2.54 = 254" 'centre 'small)))
```

---

## Round numbers for checking

A calculator answer is only as good as what you typed. So keep a few
rough factors in your head.

A kilogram is about 2 pounds. A mile is about one and a half
kilometers. A gallon is about 4 liters.

These are not for the final answer. They tell you roughly what the
answer should be, so a wrong key, or a multiply that should have been
a divide, stands out.

```figure
(still (text 160 40 "rough factors, for checking" 'centre 'body 'bold))
(if (= (said) 0) (text 160 120 "what did you type?" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 85 "1 kg: about 2 pounds" 'centre 'body)
    (text 160 115 "1 mile: about 1.5 km" 'centre 'body)
    (text 160 145 "1 gallon: about 4 liters" 'centre 'body)))
(if (>= (said) 2) (text 160 195 "not for the final answer" 'centre 'small))
```

---

## An example, slowly

An airline allows a suitcase of up to 20 kilograms. Your scale at home
shows pounds. What is the limit in pounds?

Estimate first: a kilogram is about 2 pounds, so about 40 pounds.

Now calculate with 2.2: 20 times 2.2 is 44 pounds.

That is a little more than 40, and it should be, because 2.2 is a
little more than 2. The answer passes the check.

```figure
(still
  (text 160 40 "limit: 20 kg. In pounds?" 'centre 'small 'bold)
  (nu2-gauge 40 175 220 0 50 10 5 #f)
  (text 40 160 "pounds" 'left 'small))
(if (>= (said) 1)
  (begin
    (text 160 70 "estimate: 20 x 2 = about 40" 'centre 'small)
    (arrow 216 135 216 172 'grey 2)))
(if (>= (said) 2)
  (begin
    (text 160 95 "20 x 2.2 = 44 pounds" 'centre 'body 'bold)
    (arrow 233.6 135 233.6 172 'ink 2)))
(if (>= (said) 3) (text 160 120 "a bit more than 40: good" 'centre 'small))
```

---

## Distance and fuel

The same method works for every pair of units.

A 5 kilometer run, in miles: a mile is longer, so divide. Five divided
by 1.61 is about 3.1 miles. The rough check, 5 divided by one and a
half, gives about 3.3: close enough.

A 10 gallon tank, in liters: a liter is smaller, so multiply. Ten
times 3.79 is 37.9 liters, near the rough 40.

```figure
(still (text 160 40 "the same method" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 80 "5 km to miles: divide" 'centre 'small)
    (text 160 102 "5 / 1.61 = about 3.1 miles" 'centre 'small 'bold)
    (text 160 124 "check: 5 / 1.5 = about 3.3" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 160 "10 gallons to liters: multiply" 'centre 'small)
    (text 160 182 "10 x 3.79 = 37.9 liters" 'centre 'small 'bold)
    (text 160 204 "check: 10 x 4 = 40" 'centre 'small)))
```

---

## In short

To change units, multiply by the conversion factor. To go back, divide
by it.

A bigger unit means fewer of them. And a rough factor in your head
tells you whether the calculator answer is about right.

Next, the practice: you will make some conversions yourself.

```figure
(still
  (text 160 60 "multiply by the factor" 'centre 'body 'bold)
  (text 160 85 "divide to go back" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 130 "bigger unit: fewer of them" 'centre 'small)
    (text 160 152 "a rough factor checks the answer" 'centre 'small)))
```
