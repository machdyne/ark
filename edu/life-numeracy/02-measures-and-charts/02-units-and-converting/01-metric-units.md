# Metric units

```lesson
(objective "Name the metric units of length, mass and volume and what their prefixes stand for.")
(minutes 20)
(keywords "metric system" "meter" "gram" "liter" "prefix (of a unit)")
```

You can tell what a metric unit measures and how big it is from its name.

You met units with hours and minutes. The **metric system** is the set of units used in most of the world and in science. It has one main unit for each kind of measure:

| Measures | Unit | Short |
|---|---|---|
| length | **meter** | m |
| mass (weight, in daily life) | **gram** | g |
| volume (how much a container holds) | **liter** | L |

A gram is small: about the mass of a paper clip. A liter of water has a mass of about 1000 grams.

```sources
(source "BIPM, The International System of Units (SI), 9th edition (2019), chapter 3 (prefixes) and table 8 (the liter)")
(source "NIST Special Publication 811, Guide for the Use of the International System of Units (SI) (2008)")
```

```check
(choice
  (ask "A bottle of cooking oil is labeled 750. Which unit makes sense?")
  (right "mL (milliliters): it is a volume")
  (wrong "m (meters)"
    "Meters measure length. Oil in a bottle is measured by how much space it fills: a volume.")
  (wrong "kg (kilograms)"
    "750 kilograms would be as heavy as a small car. Liquids on labels are measured by volume.")
  (hint "Is the label about how long, how heavy, or how much it holds?"))
```

---

## Prefixes

Bigger and smaller units are made by putting a **prefix** in front of the main unit. The prefix says how many times bigger or smaller:

| Prefix | Stands for | Example |
|---|---|---|
| kilo- (k) | 1000 times | 1 km = 1000 m |
| centi- (c) | a hundredth | 100 cm = 1 m |
| milli- (m) | a thousandth | 1000 mL = 1 L |

The same prefix does the same thing for every unit: a kilogram is 1000 grams, just as a kilometer is 1000 meters.

```check
(number
  (ask "How many grams are in 1 kilogram?")
  (answer 1000) (unit "grams")
  (wrong-if 100 "100 goes with centi-: 100 cm in a meter. Kilo- always stands for 1000.")
  (hint "What does kilo- stand for?"))
```

---

## Millimeters and centimeters

On a ruler, the long numbered marks are centimeters and the small marks between them are millimeters. There are 10 millimeters in a centimeter, so 1000 in a meter.

```figure
(ruler 20 80 10 28)
(for-range 0 100 (lambda (i) (line (+ 20 (* i 2.8)) 80 (+ 20 (* i 2.8)) 84 'ink 1)))
(text 160 140 "a ruler in centimeters (cm)" 'centre 'small)
(text 160 160 "each small mark is 1 millimeter (mm)" 'centre 'small)
```

```check
(number
  (ask "A screw is 3 cm 5 mm long. How many millimeters is that?")
  (answer 35) (unit "mm") (from "3 * 10 + 5")
  (wrong-if 305 "That is 300 + 5. A centimeter is 10 mm, so 3 cm is 30 mm.")
  (wrong-if 8 "That adds 3 + 5. Change the centimeters to millimeters first: 3 cm = 30 mm.")
  (hint "There are 10 mm in each centimeter."))
```

---

## Which unit?

Pick a unit that fits the size of the thing:

- kilometers for a trip, meters for a room, centimeters for a shelf, millimeters for a screw;
- kilograms for a person or a bag of potatoes, grams for a slice of cheese;
- liters for a bucket or a car's fuel, milliliters for a spoon of medicine.

```check
(choice
  (ask "Which is the best unit for the distance from one town to the next?")
  (right "kilometers")
  (wrong "centimeters"
    "Centimeters are for small things, like a book. A distance between towns would be millions of centimeters.")
  (wrong "millimeters"
    "Millimeters are for tiny lengths, like the width of a wire. Kilometers suit long distances.")
  (hint "Use the biggest unit of length."))
```

---

## Practice

```check
(number
  (ask "How many millimeters are in 1 meter?")
  (answer 1000) (unit "mm")
  (wrong-if 100 "100 is centimeters in a meter. Milli- stands for a thousandth, so there are 1000 mm.")
  (hint "Milli- stands for a thousandth."))
```

```check
(choice
  (ask "A recipe needs 250 g of flour. How much of a kilogram is that?")
  (right "A quarter of a kilogram" (true "250 * 4 = 1000"))
  (wrong "Two and a half kilograms"
    "A kilogram is 1000 g, not 100 g. 250 g is less than 1 kg: 4 lots of 250 g make 1000 g.")
  (wrong "Half a kilogram"
    "Half a kilogram is 500 g. 250 g is half of that: a quarter of a kilogram.")
  (hint "How many grams are in a kilogram?"))
```

The metric system has meters, grams and liters, kilo- makes a unit 1000 times bigger, and centi- and milli- make it 100 and 1000 times smaller.

# Lecture

## One unit for each measure

Most of the world, and science everywhere, measures with the metric
system. Its idea is simple: one main unit for each kind of measure.

Length is measured in meters, written with a small m.

Mass, which in daily life we call weight, is measured in grams, with
a small g.

Volume, how much a container holds, is measured in liters, with a
capital L.

```figure
(still (text 160 40 "the metric system" 'centre 'body 'bold))
(define (col x a b c)
  (begin
    (text x 76 a 'centre 'small)
    (text x 110 b 'centre 'body)
    (text x 150 c 'centre 'big 'bold)))
(if (>= (said) 1) (col 70 "length" "meter" "m"))
(if (>= (said) 2) (col 160 "mass" "gram" "g"))
(if (>= (said) 3) (col 250 "volume" "liter" "L"))
```

---

## How big is a gram?

A gram is small. A paper clip has a mass of about one gram.

A liter is a good size to picture: a big bottle of water. That much
water has a mass of about 1000 grams.

```figure
(still
  (path '(90 70 90 130 110 130 110 80 98 80 98 122 104 122 104 92) 'ink 2)
  (text 100 160 "a paper clip:" 'centre 'small)
  (text 100 178 "about 1 g" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (frame 217 56 16 16 'ink 1.5)
    (frame 205 72 40 88 'ink 2)
    (rect 208 90 34 67 'cool)
    (text 225 180 "1 L of water:" 'centre 'small)
    (text 225 198 "about 1000 g" 'centre 'small 'bold)))
```

---

## Which measure is it?

To find the right kind of unit, ask: is this about how long, how
heavy, or how much it holds?

A bottle of cooking oil is labeled 750. Oil fills a bottle, so this is
a volume: 750 milliliters.

It cannot be 750 kilograms. That would be as heavy as a small car. And
it is not meters: nobody measures oil by its length.

```figure
(still
  (text 160 44 "how long? length" 'centre 'small)
  (text 160 62 "how heavy? mass" 'centre 'small)
  (text 160 80 "how much it holds? volume" 'centre 'small))
(if (>= (said) 1)
  (begin
    (frame 112 104 16 14 'ink 1.5)
    (frame 100 118 40 74 'ink 2)
    (text 120 160 "750" 'centre 'small)
    (text 230 156 "750 mL" 'centre 'body 'bold)))
(if (>= (said) 2) (text 230 182 "not kg, not m" 'centre 'small))
```

---

## Prefixes

Bigger and smaller units are made by putting a prefix in front of the
main unit. The prefix says how many times bigger or smaller.

Kilo means a thousand times. A kilometer is 1000 meters.

Centi means a hundredth. There are 100 centimeters in a meter.

Milli means a thousandth. There are 1000 milliliters in a liter.

```figure
(define (row y p m ex)
  (begin
    (text 60 y p 'left 'body 'bold)
    (text 260 y m 'right 'small)
    (text 160 (+ y 18) ex 'centre 'tiny)))
(still (text 160 40 "prefix + unit" 'centre 'small))
(if (>= (said) 1) (row 76 "kilo- (k)" "1000 times" "1 km = 1000 m"))
(if (>= (said) 2) (row 128 "centi- (c)" "a hundredth" "100 cm = 1 m"))
(if (>= (said) 3) (row 180 "milli- (m)" "a thousandth" "1000 mL = 1 L"))
```

---

## The same for every unit

The beauty is that a prefix does the same thing to every unit. A
kilogram is 1000 grams, just as a kilometer is 1000 meters.

A milliliter is a thousandth of a liter. A millimeter is a thousandth
of a meter. And a milligram, used for medicines, is a thousandth of a
gram.

A common slip is to think a kilogram is 100 grams. But 100 goes with
centi. Kilo is always 1000.

```figure
(still
  (text 50 80 "kilo" 'left 'small)
  (text 140 80 "km" 'centre 'body)
  (text 200 80 "kg" 'centre 'body)
  (text 140 120 "m" 'centre 'body)
  (text 200 120 "g" 'centre 'body)
  (text 260 120 "L" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 50 160 "milli" 'left 'small)
    (text 140 160 "mm" 'centre 'body)
    (text 200 160 "mg" 'centre 'body)
    (text 260 160 "mL" 'centre 'body)))
(if (>= (said) 2) (text 160 204 "kilo: 1000, not 100" 'centre 'small 'bold))
```

---

## On a ruler

Look at a ruler. The long numbered marks are centimeters. The small
marks between them are millimeters.

There are 10 millimeters in each centimeter. And there are 100
centimeters in a meter, so a meter is 1000 millimeters.

```figure
(still
  (ruler 30 80 9 28)
  (for-range 0 90 (lambda (i) (line (+ 30 (* i 2.8)) 80 (+ 30 (* i 2.8)) 84 'ink 1)))
  (text 160 140 "cm: the numbered marks" 'centre 'small)
  (text 160 158 "mm: the small marks" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 188 "10 mm = 1 cm" 'centre 'small 'bold)
    (text 160 208 "1000 mm = 1 m" 'centre 'small 'bold)))
```

---

## A screw, slowly

A screw is 3 centimeters and 5 millimeters long. How many millimeters
is that?

First change the centimeters. Each is 10 millimeters, so 3
centimeters is 30.

Then add the 5 millimeters: 30 and 5 make 35 millimeters.

Two slips are common. One gives 305, as if 3 centimeters were 300. The
other just adds 3 and 5 to get 8. Change to one unit first, then add.

```figure
(still
  (rect 30 60 8 24 'ink)
  (rect 38 66 90 12 'grey)
  (frame 38 66 90 12 'ink 1)
  (ruler 30 100 9 28)
  (for-range 0 90 (lambda (i) (line (+ 30 (* i 2.8)) 100 (+ 30 (* i 2.8)) 104 'ink 1))))
(if (>= (said) 1)
  (begin
    (line 30 146 114 146 'ink 1.5)
    (text 72 164 "30 mm" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (line 114 146 128 146 'warm 2)
    (text 126 164 "5" 'left 'small)
    (text 160 194 "30 + 5 = 35 mm" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 214 "not 305, not 8" 'centre 'small))
```

---

## Picking a unit

Pick a unit that fits the size of the thing.

For length: kilometers for a trip, meters for a room, centimeters for
a shelf, millimeters for a screw.

For mass: kilograms for a person or a bag of potatoes, grams for a
slice of cheese.

For volume: liters for a bucket or a car's fuel, milliliters for a
spoon of medicine.

```figure
(still (text 160 36 "fit the unit to the thing" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 160 60 "length" 'centre 'small)
    (text 60 80 "trip: km" 'centre 'tiny)
    (text 130 80 "room: m" 'centre 'tiny)
    (text 200 80 "shelf: cm" 'centre 'tiny)
    (text 270 80 "screw: mm" 'centre 'tiny)))
(if (>= (said) 2)
  (begin
    (text 160 116 "mass" 'centre 'small)
    (text 100 136 "person: kg" 'centre 'tiny)
    (text 220 136 "cheese: g" 'centre 'tiny)))
(if (>= (said) 3)
  (begin
    (text 160 172 "volume" 'centre 'small)
    (text 100 192 "bucket: L" 'centre 'tiny)
    (text 220 192 "medicine: mL" 'centre 'tiny)))
```

---

## A fifth of a kilogram

Here is a quick one. A recipe needs 200 grams of butter. How much of a
kilogram is that?

A kilogram is 1000 grams. Five lots of 200 grams make 1000.

So 200 grams is a fifth of a kilogram. Knowing that a kilo is 1000
grams makes kitchen sums easy.

```figure
(still (nu1-strip 40 80 240 40 1 4 'warm 'paper))
(if (>= (said) 1)
  (begin
    (text 160 60 "1 kg = 1000 g" 'centre 'body 'bold)
    (for-range 0 5 (lambda (i) (text (+ 64 (* 48 i)) 140 "200 g" 'centre 'tiny)))))
(if (>= (said) 2)
  (begin
    (math 160 184 "1/5" 26)
    (text 160 214 "of a kilogram" 'centre 'small)))
```

---

## In short

The metric system has a main unit for each measure: meters for
length, grams for mass and liters for volume.

Kilo makes a unit 1000 times bigger. Centi and milli make it a
hundredth and a thousandth.

Next, the practice: grams, millimeters and recipes.

```figure
(still (text 160 70 "m     g     L" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 116 "kilo: 1000 times" 'centre 'small)
    (text 160 138 "centi: a hundredth" 'centre 'small)
    (text 160 160 "milli: a thousandth" 'centre 'small)))
```

```sources
(source "BIPM, The International System of Units (SI), 9th edition (2019), chapter 3 (prefixes) and table 8 (the liter)")
(source "NIST Special Publication 811, Guide for the Use of the International System of Units (SI) (2008)")
```
