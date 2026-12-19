# US units

```lesson
(objective "Use the US units of length, weight and volume and convert between them.")
(minutes 25)
(keywords "US customary units" "inch" "foot" "yard" "mile" "ounce" "pound" "cup" "pint" "quart" "gallon")
```

You can use the units of length, weight and volume that are used every day in the US, and change one into another.

The **US customary units** are the units in daily use in the United States. Unlike metric units, the numbers between them are not 10s and 100s, so you need to know them.

Length:

| Unit | Short | Equals |
|---|---|---|
| **inch** | in | |
| **foot** | ft | 12 inches |
| **yard** | yd | 3 feet |
| **mile** | mi | 5280 feet |

```sources
(source "NIST Handbook 44, Appendix C: General Tables of Units of Measurement")
```

```check
(number
  (ask "How many inches are in 2 feet?")
  (answer 24) (unit "inches") (from "2 * 12")
  (wrong-if 20 "That treats a foot as 10 inches. A foot is 12 inches: 2 * 12.")
  (hint "1 foot is 12 inches."))
```

---

## Feet and inches

Heights and room sizes are often given in feet and inches: 5 ft 8 in. To change it to inches, change the feet and add.

$$ 5 * 12 + 8 = 68 $$

```figure
(ruler 20 90 12 23)
(text 160 150 "1 foot = 12 inches" 'centre 'body)
```

```check
(number
  (ask "A door is 6 ft 8 in tall. How many inches is that?")
  (answer 80) (unit "inches") (from "6 * 12 + 8")
  (wrong-if 68 "That reads 6 ft as 60 inches. A foot is 12 inches, so 6 ft is 72 inches, plus 8.")
  (wrong-if 14 "That adds 6 + 8. Change the feet to inches first: 6 * 12 = 72.")
  (hint "6 feet is 6 * 12 inches.")
  (hint "Then add the 8 inches."))
```

---

## Weight

Weight in US units is in **ounces** (oz) and **pounds** (lb). 16 ounces make 1 pound. A heavier load is given in tons (2000 pounds).

```check
(number
  (ask "A pack of meat weighs 2 lb 4 oz. How many ounces is that?")
  (answer 36) (unit "oz") (from "2 * 16 + 4")
  (wrong-if 24 "That uses 10 ounces to a pound. There are 16: 2 * 16 = 32, plus 4.")
  (hint "1 pound is 16 ounces."))
```

---

## Volume

For liquids, US units step up in 2s and 4s, from 8 fluid ounces (fl oz):

| Unit | Equals |
|---|---|
| **cup** | 8 fl oz |
| **pint** (pt) | 2 cups |
| **quart** (qt) | 2 pints |
| **gallon** (gal) | 4 quarts |

A fluid ounce is a volume, not a weight: it is not the same as the ounce you weigh food in. And a British (imperial) pint and gallon are bigger than US ones, so a recipe from the UK may not match.

```sources
(source "NIST Handbook 44, Appendix C: General Tables of Units of Measurement")
```

```check
(number
  (ask "How many cups are in 1 quart?")
  (answer 4) (unit "cups") (from "2 * 2")
  (wrong-if 2 "2 cups make a pint. A quart is 2 pints, so 2 * 2 = 4 cups.")
  (hint "A quart is 2 pints, and a pint is 2 cups."))
```

---

## A worked example

```example
(example
  (problem "How many quarts are in 3 gallons?")
  (step "Gallons to quarts is big to small, so multiply.")
  (step "There are 4 quarts in a gallon.")
  (step "3 * 4 = 12.")
  (answer "3 gallons is 12 quarts."))
```

```check
(number
  (ask "Now you: a fence is 45 feet long. How many yards is that?")
  (answer 15) (unit "yards") (from "45 / 3")
  (wrong-if 135 "You multiplied. Feet to yards is small to big, so divide by 3.")
  (hint "Small unit to big unit: divide.")
  (hint "There are 3 feet in a yard."))
```

---

## Practice

```check
(number
  (ask "A child is 52 inches tall. How many feet is that, as a decimal to the nearest tenth?")
  (answer 4.3) (within 0.05) (unit "feet") (from "52 / 12")
  (wrong-if 5.2 "That divides by 10. There are 12 inches in a foot: 52 / 12 is about 4.3.")
  (hint "Divide by 12."))
```

```check
(number
  (ask "A recipe needs 3 cups of milk. How many fluid ounces is that?")
  (answer 24) (unit "fl oz") (from "3 * 8")
  (wrong-if 48 "That uses 16, the ounces in a pound. A cup is 8 fluid ounces.")
  (hint "1 cup is 8 fl oz."))
```

```check
(choice
  (ask "Which is longer: 2 yards or 70 inches?")
  (right "2 yards" (true "2 * 36 > 70"))
  (wrong "70 inches"
    "A yard is 3 feet, which is 36 inches. So 2 yards is 72 inches, a little more than 70.")
  (hint "Change 2 yards to inches: 1 yard is 36 inches."))
```

US units step by 12, 3, 16, 2 and 4, not by 10: multiply going to a smaller unit and divide going to a bigger one.

# Lecture

## Units you have to know

In the United States, everyday life runs on the US customary units:
inches and feet, pounds and ounces, cups and gallons.

Unlike metric units, the numbers between them are not tens and
hundreds. A foot is 12 inches. A pound is 16 ounces.

So there is no shortcut from the names. You need to know the numbers,
or keep a table of them close by. The rule for using them is the same
as in metric.

```figure
(still (text 160 50 "US customary units" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 100 "1 ft = 12 in" 'centre 'body)
    (text 160 126 "1 lb = 16 oz" 'centre 'body)))
(if (>= (said) 2) (text 160 186 "not tens: know the numbers" 'centre 'small 'bold))
```

---

## Length

The smallest everyday length is the inch. Twelve inches make a foot.

Three feet make a yard. And for long distances, a mile is 5280 feet.

The ruler here is one foot long, marked in inches.

```figure
(still
  (ruler 28 80 12 22)
  (text 160 150 "1 foot = 12 inches" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 178 "1 yard = 3 feet" 'centre 'small)
    (text 160 200 "1 mile = 5280 feet" 'centre 'small)))
```

---

## Feet and inches

Heights and room sizes are often given in feet and inches. Someone may
be 5 feet 8 inches tall.

To change that to inches, change the feet first, then add. Five feet is
5 times 12: 60 inches. Add the 8: 68 inches.

The slip is to treat a foot as 10 inches, and get 58. A foot is 12.

```figure
(still (text 160 50 "5 ft 8 in" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 96 "5 x 12 = 60 in" 'centre 'body)
    (text 160 124 "60 + 8 = 68 in" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 176 "not 58: a foot is 12, not 10" 'centre 'small))
```

---

## The same rule as metric

The rule for converting is the same as in metric. From a big unit to a
small one, multiply. From a small unit to a big one, divide.

A 60-inch shelf, in feet, is 60 divided by 12: 5 feet.

A 27-foot hallway, in yards, is 27 divided by 3: 9 yards.

```figure
(still
  (text 160 50 "big to small: multiply" 'centre 'body 'bold)
  (text 160 76 "small to big: divide" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 126 "60 in / 12 = 5 ft" 'centre 'body))
(if (>= (said) 2) (text 160 166 "27 ft / 3 = 9 yd" 'centre 'body))
```

---

## When it is not whole

Not every answer comes out whole. A rug is 30 inches wide. How many
feet is that?

Divide by 12. Twelve goes into 30 twice, making 24, with 6 inches left.
So the rug is 2 feet 6 inches.

Six inches is half a foot, so as a decimal it is 2.5 feet. Do not
read 2.5 feet as 2 feet 5 inches: the point here is not in tens of
inches.

```figure
(still
  (rect 40 60 240 30 'grey) (frame 40 60 240 30 'ink 1.5)
  (text 160 50 "30 in" 'centre 'small))
(if (>= (said) 1)
  (begin
    (line 136 60 136 90 'paper 3) (line 136 60 136 90 'ink 1)
    (line 232 60 232 90 'paper 3) (line 232 60 232 90 'ink 1)
    (text 88 112 "1 ft" 'centre 'small)
    (text 184 112 "1 ft" 'centre 'small)
    (text 256 112 "6 in" 'centre 'small)
    (text 160 150 "2 ft 6 in" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 190 "= 2.5 ft, not 2 ft 5 in" 'centre 'small))
```

---

## Weight

For weight, US units use ounces and pounds. Sixteen ounces make one
pound.

A bag of potatoes weighs 3 pounds 2 ounces. In ounces, that is 3 times
16, which is 48, and 2 more: 50 ounces.

A heavy load is given in tons. A US ton is 2000 pounds.

```figure
(still (text 160 50 "1 lb = 16 oz" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 100 "3 lb 2 oz" 'centre 'body)
    (text 160 126 "3 x 16 + 2 = 50 oz" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 180 "1 US ton = 2000 lb" 'centre 'body))
```

---

## Volume

For liquids, US units step up in twos and fours. A cup is 8 fluid
ounces. A pint is 2 cups. A quart is 2 pints. And a gallon is 4
quarts.

So one gallon holds 4 quarts, or 8 pints, or 16 cups.

```figure
(still
  (rect 32 40 256 26 'cool) (frame 32 40 256 26 'ink 1.5)
  (text 160 58 "1 gallon" 'centre 'small 'bold)
  (for-range 0 4 (lambda (i) (frame (+ 32 (* 64 i)) 80 64 26 'ink 1)))
  (text 64 98 "qt" 'centre 'small)
  (for-range 0 8 (lambda (i) (frame (+ 32 (* 32 i)) 120 32 26 'ink 1)))
  (text 48 138 "pt" 'centre 'small)
  (for-range 0 16 (lambda (i) (frame (+ 32 (* 16 i)) 160 16 26 'ink 1)))
  (text 40 178 "c" 'centre 'small))
(if (>= (said) 1) (text 160 210 "4 qt = 8 pt = 16 cups" 'centre 'small 'bold))
```

---

## Two kinds of ounce

Take care with the word ounce. A fluid ounce is a volume: how much
space a liquid takes. The ounce on a scale is a weight. They are not
the same.

And a British, or imperial, pint and gallon are bigger than the US
ones. A recipe from the United Kingdom may not match.

```figure
(still
  (text 160 50 "fl oz: a volume" 'centre 'body 'bold)
  (text 160 80 "oz: a weight" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (rect 60 120 120 26 'grey) (frame 60 120 120 26 'ink 1)
    (text 188 138 "US pint" 'left 'small)
    (rect 60 160 144 26 'warm) (frame 60 160 144 26 'ink 1)
    (text 212 178 "UK pint" 'left 'small)))
```

---

## A gallon of punch, slowly

Here is one slowly. A party punch makes 1 gallon. How many 1-cup
glasses will it fill?

Step down one unit at a time. One gallon is 4 quarts.

Each quart is 2 pints, so 4 quarts is 8 pints.

Each pint is 2 cups, so 8 pints is 16 cups. The punch fills 16 glasses.

```figure
(still (text 160 46 "1 gallon" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 88 "1 x 4 = 4 quarts" 'centre 'body))
(if (>= (said) 2) (text 160 124 "4 x 2 = 8 pints" 'centre 'body))
(if (>= (said) 3)
  (begin
    (text 160 160 "8 x 2 = 16 cups" 'centre 'body 'bold)
    (for-range 0 16 (lambda (i) (frame (+ 40 (* 15 i)) 180 11 16 'ink 1)))))
```

---

## In short

US units do not go in tens. Know the numbers: 12 inches to a foot, 3
feet to a yard, 16 ounces to a pound, and for liquids 8, 2, 2 and 4.

Multiply going to a smaller unit, and divide going to a bigger one.
Change the big part first when there are two.

Next, the practice: a child's height, a cup of milk, and two lengths.

```figure
(still
  (text 160 50 "12 in = 1 ft   3 ft = 1 yd" 'centre 'small)
  (text 160 74 "16 oz = 1 lb" 'centre 'small)
  (text 160 98 "8 fl oz, 2 cups, 2 pints, 4 quarts" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 146 "to smaller: multiply" 'centre 'body 'bold)
    (text 160 172 "to bigger: divide" 'centre 'body 'bold)))
```

```sources
(source "NIST Handbook 44, Appendix C: General Tables of Units of Measurement")
```
