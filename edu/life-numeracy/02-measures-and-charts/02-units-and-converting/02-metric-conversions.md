# Converting metric units

```lesson
(objective "Convert within the metric system by multiplying or dividing by 10, 100 or 1000.")
(minutes 20)
```

You can change one metric unit into another, like grams into kilograms, by multiplying or dividing by 10, 100 or 1000.

From a big unit to a small one, there are more of the small units, so **multiply**. From a small unit to a big one, **divide**.

$$ 2.5 * 1000 = 2500 $$

So 2.5 kg is 2500 g.

```figure
(rect 30 60 260 30 'cool) (frame 30 60 260 30 'ink 1.5)
(label 160 80 "1 kg" 'body 'bold)
(for-range 0 10 (lambda (i) (frame (+ 30 (* i 26)) 130 26 30 'ink 1)))
(label 160 180 "the same mass as 1000 g: 10 blocks of 100 g" 'small)
(label 160 210 "big unit: fewer of them; small unit: more" 'small)
```

```check
(choice
  (ask "You change 3 liters into milliliters. Will the number get bigger or smaller?")
  (right "Bigger: it takes many milliliters to make 3 liters")
  (wrong "Smaller: milliliters are small, so the number is small"
    "The amount stays the same. With small units you need more of them, so the number grows: 3 L = 3000 mL.")
  (hint "Are there more milliliters or more liters in a bottle?"))
```

---

## Which number?

The prefix tells you the number:

- kilo- to the main unit: 1000;
- the main unit to centi-: 100;
- the main unit to milli-: 1000;
- centi- to milli-: 10.

```check
(number
  (ask "A shelf is 1.8 m long. How many centimeters is that?")
  (answer 180) (unit "cm") (from "1.8 * 100")
  (wrong-if 1800 "That multiplies by 1000, which is for millimeters. There are 100 cm in a meter.")
  (wrong-if 0.018 "You divided. Meters to centimeters is big to small, so multiply by 100.")
  (hint "There are 100 cm in 1 m.")
  (hint "Big unit to small unit: multiply."))
```

---

## Small to big: divide

```check
(number
  (ask "A bag of rice holds 750 g. How many kilograms is that?")
  (answer 0.75) (unit "kg") (from "750 / 1000")
  (wrong-if 750000 "You multiplied. Grams to kilograms is small to big, so divide by 1000.")
  (wrong-if 7.5 "That divides by 100. There are 1000 g in a kilogram: 750 / 1000 = 0.75.")
  (hint "Small unit to big unit: divide.")
  (hint "Divide by 1000."))
```

---

## A worked example

```example
(example
  (problem "A walk is 4500 m. How many kilometers is it?")
  (step "Meters to kilometers is small to big, so divide.")
  (step "There are 1000 m in 1 km.")
  (step "4500 ÷ 1000 = 4.5.")
  (answer "The walk is 4.5 km."))
```

```check
(number
  (ask "Now you: a medicine bottle holds 0.2 L. How many milliliters is that?")
  (answer 200) (unit "mL") (from "0.2 * 1000")
  (wrong-if 20 "That multiplies by 100. There are 1000 mL in a liter.")
  (wrong-if 0.0002 "You divided. Liters to milliliters is big to small, so multiply.")
  (hint "Big to small: multiply by 1000."))
```

---

## Practice

```check
(number
  (ask "A parcel weighs 2 kg 300 g. How many grams is that?")
  (answer 2300) (unit "g") (from "2 * 1000 + 300")
  (wrong-if 2.3 "That is the weight in kilograms. The question asks for grams.")
  (wrong-if 302 "2 kg is not 2 g. Change it first: 2 kg = 2000 g.")
  (hint "Change the 2 kg to grams first."))
```

```check
(number
  (ask "A board is 2400 mm long. How many meters is that?")
  (answer 2.4) (unit "m") (from "2400 / 1000")
  (wrong-if 24 "That divides by 100. There are 1000 mm in a meter.")
  (hint "Divide by 1000."))
```

```check
(choice
  (ask "Which is more: 1.2 kg or 900 g?")
  (right "1.2 kg" (true "1.2 * 1000 > 900"))
  (wrong "900 g"
    "900 is the bigger number, but 1.2 kg is 1200 g. Change to the same unit before you compare.")
  (hint "Change 1.2 kg to grams."))
```

Big unit to small: multiply; small unit to big: divide -- by 10, 100 or 1000, as the prefix says.

# Lecture

## Units in tens

A recipe asks for 0.5 kilograms of flour, and your scale shows grams. A
shelf is sold in meters, and your tape shows centimeters.

The metric units are built to make this easy. Each one is 10, 100 or
1000 times another.

So changing between the everyday pairs, such as kilograms and grams,
is one step: multiply or divide by 10, 100 or 1000.

```figure
(still
  (text 160 50 "kilograms   grams" 'centre 'body)
  (text 160 76 "meters   centimeters" 'centre 'body))
(if (>= (said) 1) (text 160 130 "10, 100 or 1000" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 180 "one step: multiply or divide" 'centre 'small))
```

---

## Big to small: multiply

One kilogram is the same mass as 1000 grams. Picture it as 10 blocks
of 100 grams each.

A big unit holds many small ones. So when you change from a big unit to
a small one, there are more of the small units, and the number grows.
Multiply.

Two and a half kilograms is 2.5 times 1000: 2500 grams.

```figure
(still
  (rect 30 50 260 30 'cool) (frame 30 50 260 30 'ink 1.5)
  (text 160 70 "1 kg" 'centre 'body 'bold)
  (for-range 0 10 (lambda (i) (frame (+ 30 (* i 26)) 110 26 30 'ink 1)))
  (text 160 160 "1000 g: 10 blocks of 100 g" 'centre 'small))
(if (>= (said) 1) (text 160 184 "big to small: multiply" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 208 "2.5 kg x 1000 = 2500 g" 'centre 'small))
```

---

## Small to big: divide

Going the other way, from a small unit to a big one, divide. It takes
fewer of the big units to make the same amount.

A bag of flour holds 1500 grams. Divided by 1000, that is 1.5
kilograms.

A walk of 3200 meters is 3200 divided by 1000: 3.2 kilometers.

```figure
(still (text 160 50 "small to big: divide" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 100 "1500 g / 1000 = 1.5 kg" 'centre 'body))
(if (>= (said) 2) (text 160 150 "3200 m / 1000 = 3.2 km" 'centre 'body))
```

---

## Which number?

The front part of the unit's name, its prefix, tells you the number.

Kilo means a thousand. A kilometer is 1000 meters, and a kilogram is
1000 grams.

Centi means a hundredth. There are 100 centimeters in a meter.

Milli means a thousandth. There are 1000 millimeters in a meter, and
1000 milliliters in a liter. And between centi and milli, the number
is 10: 1 centimeter is 10 millimeters.

```figure
(still
  (text 60 56 "kilo" 'left 'body 'bold)
  (text 260 56 "1000 of the unit" 'right 'small))
(if (>= (said) 2)
  (begin
    (text 60 96 "centi" 'left 'body 'bold)
    (text 260 96 "100 in the unit" 'right 'small)))
(if (>= (said) 3)
  (begin
    (text 60 136 "milli" 'left 'body 'bold)
    (text 260 136 "1000 in the unit" 'right 'small)
    (text 160 190 "1 cm = 10 mm" 'centre 'body 'bold)))
(if (= (said) 1) (text 160 190 "1 km = 1000 m   1 kg = 1000 g" 'centre 'small))
```

---

## One length, three ways

Take a door frame 2.5 meters tall.

In centimeters, multiply by 100: 250 centimeters.

In millimeters, multiply by 1000: 2500 millimeters.

All three describe the same door. The smaller the unit, the bigger the
number.

```figure
(still
  (rect 40 40 30 160 'grey) (frame 40 40 30 160 'ink 1.5)
  (text 100 80 "2.5 m" 'left 'body 'bold))
(if (>= (said) 1) (text 100 120 "x 100 = 250 cm" 'left 'body))
(if (>= (said) 2) (text 100 160 "x 1000 = 2500 mm" 'left 'body))
(if (>= (said) 3) (text 180 204 "smaller unit, bigger number" 'centre 'small 'bold))
```

---

## Moving the point

Multiplying by 10, 100 or 1000 moves the decimal point 1, 2 or 3
places to the right. Dividing moves it to the left.

So 2.5 times 1000: move the point three places right, filling with
zeros. That gives 2500.

And 350 grams in kilograms: 350 divided by 1000. Move the point three
places left: 0.35 kilograms.

```figure
(still
  (text 160 50 "x 1000: 3 places right" 'centre 'body 'bold)
  (text 160 76 "/ 1000: 3 places left" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 130 "2.5  ->  2500" 'centre 'big))
(if (>= (said) 2) (text 160 180 "350  ->  0.35" 'centre 'big))
```

---

## Two checks

Two slips are common: the wrong number, and the wrong direction.

Change 3 liters to milliliters. Milli means a thousandth, so the number
is 1000, not 100: 3000 milliliters, not 300.

And the direction: liters to milliliters is big to small, so the number
must grow. An answer of 0.003 went the wrong way.

Before you work it out, ask: should the number get bigger or smaller?

```figure
(still (text 160 50 "3 L to mL" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 92 "3 x 1000 = 3000 mL" 'centre 'body 'bold)
    (text 160 116 "not 300" 'centre 'small)))
(if (>= (said) 2) (text 160 152 "not 0.003: wrong way" 'centre 'small))
(if (>= (said) 3) (text 160 196 "bigger or smaller?" 'centre 'body 'bold))
```

---

## Mixed units, slowly

Here is one slowly. A curtain rail is 3 meters 45 centimeters long.
How many centimeters is that?

First, change the meters. Three meters is 3 times 100: 300
centimeters.

Then add the 45 centimeters: 345 centimeters.

In meters alone, 345 divided by 100 is 3.45 meters. All three are the
same length.

```figure
(still (text 160 46 "3 m 45 cm" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 92 "3 m = 300 cm" 'centre 'body))
(if (>= (said) 2) (text 160 128 "300 + 45 = 345 cm" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 178 "345 / 100 = 3.45 m" 'centre 'body))
```

---

## Compare in one unit

Which is more: 0.8 liters or 750 milliliters? The bigger number, 750,
is not the answer.

Change both to the same unit first. 0.8 liters is 0.8 times 1000: 800
milliliters.

Now compare like with like. 800 milliliters is more than 750.

```figure
(still (text 160 50 "0.8 L or 750 mL?" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 100 "0.8 L = 800 mL" 'centre 'body))
(if (>= (said) 2)
  (begin
    (rect 60 130 160 20 'warm) (frame 60 130 160 20 'ink 1) (text 228 145 "800" 'left 'small)
    (rect 60 160 150 20 'grey) (frame 60 160 150 20 'ink 1) (text 218 175 "750" 'left 'small)))
```

---

## In short

Metric units go in tens. From a big unit to a small one, multiply. From
a small unit to a big one, divide.

The prefix gives the number: kilo is 1000, centi is 100 to the unit,
and milli is 1000 to the unit.

Next, the practice: a parcel, a board, and which of two weights is
more.

```figure
(still
  (text 160 60 "big to small: multiply" 'centre 'body 'bold)
  (text 160 86 "small to big: divide" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 140 "kilo 1000   centi 100   milli 1000" 'centre 'small))
```
