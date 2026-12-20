# Multiply or divide?

```lesson
(objective "Convert by multiplying or dividing by a unit rate, such as 12 inches per foot, and check that a smaller unit gives a greater number.")
(standards "6.RP.A.3d")
(minutes 25)
```

You can convert with one step: multiply or divide by a unit rate.

1 foot : 12 inches gives the unit rate **12 inches per foot**.

- Feet to inches: multiply. 5 feet × 12 inches per foot = 60 inches.
- Inches to feet: divide. 90 inches ÷ 12 inches per foot = 7.5 feet.

In a table, the units show it: feet times "inches per foot" leaves
inches.

| feet | × 12 inches per foot | = inches |
|---|---|---|
| 5 | 5 × 12 | 60 |

```check
(number
  (ask "How many inches are in 7 feet?")
  (answer 84) (from "7 * 12") (unit "inches")
  (wrong-if 19 "19 is 7 + 12. Each foot is 12 inches: multiply.")
  (hint "7 × 12 = ?"))
```

```sources
(source "NIST Handbook 44, Appendix C: General Tables of Units of Measurement, units of length (US customary)")
```

---

## Smaller unit, greater number

An inch is smaller than a foot, so a length takes more inches than feet.
A length in a smaller unit has a greater number. Use this to check:

- 5 feet = 60 inches: 60 is greater, inches are smaller. Good.
- If you get less than 1 inch for 5 feet, you divided when you should
  have multiplied.

```check
(choice
  (ask "Ty converts 3 meters to centimeters and gets 0.03. What is wrong?")
  (right "A centimeter is smaller than a meter, so the number should be greater: 300." (true "3 * 100 = 300"))
  (wrong "Nothing is wrong." (true "3 ÷ 100 = 0.03") "0.03 is 3 ÷ 100. Centimeters are smaller, so 3 meters is many centimeters: 3 × 100.")
  (wrong "It should be 103." "103 is 3 + 100. Each meter is 100 centimeters: multiply.")
  (hint "Is a centimeter smaller or bigger than a meter?"))
```

```sources
(source "NIST Handbook 44, Appendix C: General Tables of Units of Measurement, units of length (metric)")
```

---

## Dividing

To go to a bigger unit, divide by the unit rate. 3,500 milliliters ÷
1,000 milliliters per liter = 3.5 liters.

```check
(text
  (ask "Write 2,750 grams in kilograms, as a decimal.")
  (accept "2.75") (accept "2.750")
  (true "2750 ÷ 1000 = 2.75")
  (wrong-if "2750000" "That multiplies. A kilogram is bigger than a gram, so the number gets smaller: divide by 1,000.")
  (wrong-if "27.5" "27.5 is 2,750 ÷ 100. A kilogram is 1,000 grams.")
  (hint "1,000 grams per kilogram. Divide."))
```

```sources
(source "NIST Handbook 44, Appendix C: General Tables of Units of Measurement, units of mass (metric)")
```

---

## Worked example

```example
(example
  (problem "A rope is 15 feet long. How long is it in yards?")
  (step "The unit rate is 3 feet per yard.")
  (step "A yard is bigger than a foot, so the number gets smaller: divide.")
  (step "15 ÷ 3 = 5.")
  (answer "5 yards"))
```

Now one to finish: a trip of 4.5 hours, in minutes.

```check
(number
  (ask "How many minutes are 4.5 hours?")
  (answer 270) (from "4.5 * 60") (unit "minutes")
  (wrong-if 0.075 "0.075 is 4.5 ÷ 60. Minutes are smaller than hours, so the number gets greater: multiply.")
  (wrong-if 64.5 "64.5 is 60 + 4.5. Each hour is 60 minutes: 4.5 × 60.")
  (hint "4 hours is 240 minutes, and half an hour is 30."))
```

---

## Practice

```check
(number
  (ask "How many ounces are in 2.5 pounds?")
  (answer 40) (from "2.5 * 16") (unit "ounces")
  (wrong-if 18.5 "18.5 is 16 + 2.5. Each pound is 16 ounces: 2.5 × 16.")
  (hint "16 ounces per pound. 2 pounds is 32 ounces."))
```

```check
(number
  (ask "How many gallons are 28 quarts?")
  (answer 7) (from "28 ÷ 4") (unit "gallons")
  (wrong-if 112 "112 is 28 × 4. A gallon is bigger than a quart, so there are fewer gallons: divide.")
  (hint "4 quarts per gallon."))
```

So: to convert, multiply by the unit rate to go to a smaller unit and divide to go to a bigger one, and check that the smaller unit has the greater number.

# Lecture

## One step

Last time, you converted with ratio tables. The ratio 1 foot to 12
inches gave a table of feet and inches.

That ratio also gives a unit rate: 12 inches per foot. It is the
number of inches in exactly 1 foot.

With the unit rate, you can convert in one step. You either multiply
or divide.

```figure
(still
  (text 160 34 "1 foot : 12 inches" 'centre 'body 'bold)
  (m6p1-table 20 56 70 42 '(("feet" "1" "2" "3" "4" "5") ("inches" "12" "24" "36" "48" "60"))))
(if (>= (said) 1)
  (begin
    (text 160 146 "12 inches per foot" 'centre 'body 'bold)
    (text 160 168 "the inches in exactly 1 foot" 'centre 'small)))
(if (>= (said) 2) (text 160 206 "one step: multiply or divide" 'centre 'small 'bold))
```

---

## Feet to inches: multiply

Say a shelf is 5 feet long. How many inches is that?

Each foot holds 12 inches. So 5 feet are 5 groups of 12 inches.

So multiply: 5 times 12 is 60. The shelf is 60 inches long.

```figure
(still (text 160 34 "a 5-foot shelf" 'centre 'body 'bold))
(m6p1-tapes 60 60 42 (list (list "5 ft" 5 (if (>= (said) 1) "12" ""))))
(if (>= (said) 1) (text 160 116 "5 groups of 12 inches" 'centre 'small))
(if (>= (said) 2) (text 160 150 "5 x 12 = 60 inches" 'centre 'body 'bold))
```

---

## The units show it

The units tell you why this works. Read 12 inches per foot as 12
inches for each foot.

You have 5 feet, and 12 inches for each foot. The feet pair up with
the words "for each foot", so they drop out.

What is left is inches. So the answer comes out in inches, just as you
wanted.

```figure
(still (text 160 34 "the units show it" 'centre 'body 'bold))
(text 160 80 "5 feet" 'centre 'body)
(text 160 110 "x 12 inches per foot" 'centre 'body)
(if (>= (said) 1)
  (begin
    (line 150 75 188 75 'bad 2)
    (line 177 105 251 105 'bad 2)
    (text 160 184 "feet and per foot pair up" 'centre 'small)))
(if (>= (said) 2) (text 160 142 "= 60 inches" 'centre 'body 'bold))
```

---

## Inches to feet: divide

Now go the other way. A rope is 90 inches long. How many feet is that?

Each foot uses up 12 inches. So ask: how many 12s fit into 90? That is
90 divided by 12.

90 divided by 12 is 7.5. The rope is seven and a half feet long.

Here is why. Seven whole feet use up 84 inches. The last 6 inches are
half a foot.

```figure
(still
  (text 160 34 "a 90-inch rope" 'centre 'body 'bold)
  (frame 50 60 234 24 'ink 1.5))
(if (>= (said) 1)
  (begin
    (for-range 1 8 (lambda (i) (line (+ 50 (* 31.2 i)) 60 (+ 50 (* 31.2 i)) 84 'ink 1.5)))
    (for-range 0 7 (lambda (i) (text (+ 50 (* 31.2 (+ i 0.5))) 77 (fmt (+ i 1) 0) 'centre 'small)))
    (text 160 116 "how many 12s in 90?" 'centre 'small)))
(if (>= (said) 2) (text 160 150 "90 ÷ 12 = 7.5 feet" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 186 "84 in + 6 in = 7 1/2 feet" 'centre 'small))
```

---

## Multiply or divide?

How do you know which to do? Think about the size of the units.

An inch is small, so it takes many inches to cover a length. The same
length has a greater number of inches than of feet.

So when you go to a smaller unit, the number grows: multiply. When you
go to a bigger unit, the number shrinks: divide.

```figure
(still
  (rect 40 60 240 20 'grey)
  (for-range 1 5 (lambda (i) (line (+ 40 (* 48 i)) 60 (+ 40 (* 48 i)) 80 'paper 2)))
  (frame 40 60 240 20 'ink 1.5)
  (text 160 52 "5 feet" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (frame 40 120 240 20 'ink 1.5)
    (for-range 1 60 (lambda (i) (line (+ 40 (* 4 i)) 120 (+ 40 (* 4 i)) (if (= 0 (modulo i 12)) 140 128) 'ink 1)))
    (text 160 112 "60 inches" 'centre 'small 'bold)
    (text 160 164 "the same length, more inches" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 190 "to a smaller unit: multiply" 'centre 'small 'bold)
    (text 160 210 "to a bigger unit: divide" 'centre 'small 'bold)))
```

---

## Catch the slip

Here is a slip to catch. Someone turns 8 meters into centimeters and
gets 0.08.

Does that make sense? A centimeter is much smaller than a meter. So 8
meters should be a lot of centimeters, not less than 1.

They divided by 100 when they should have multiplied. 8 times 100 is
800 centimeters.

```figure
(still (text 160 34 "8 meters in centimeters" 'centre 'body 'bold))
(text 160 76 "8 m = 0.08 cm?" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 160 116 "a centimeter is much smaller" 'centre 'small)
    (text 160 136 "so expect a bigger number" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (line 96 71 224 71 'bad 2)
    (text 160 180 "8 x 100 = 800 cm" 'centre 'body 'bold)))
```

---

## Going to a bigger unit

Going to a bigger unit, you divide. A big bottle holds 1,500
milliliters of water. How many liters is that?

There are 1,000 milliliters per liter. A liter is bigger, so the
number should get smaller: divide.

So 1,500 divided by 1,000 is 1.5. The bottle holds one and a half
liters.

```figure
(still (text 160 34 "1,500 milliliters" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (rect 70 60 60 100 'cool)
    (frame 70 60 60 100 'ink 1.5)
    (rect 190 110 60 50 'cool)
    (frame 190 60 60 100 'ink 1.5)
    (text 100 180 "1,000 mL" 'centre 'small)
    (text 220 180 "500 mL" 'centre 'small)))
(if (>= (said) 2) (text 160 208 "1,500 ÷ 1,000 = 1.5 liters" 'centre 'small 'bold))
```

---

## An example, slowly

Here is one slowly. A baby weighs 7.5 pounds. How many ounces is that?

The unit rate is 16 ounces per pound.

An ounce is smaller than a pound, so the number should grow. Multiply.

7 pounds are 7 times 16, which is 112 ounces. Half a pound is 8 more
ounces. So 7.5 pounds are 120 ounces.

Check: 120 is more than 7.5, just as it should be.

```figure
(text 20 34 "7.5 pounds = ? ounces" 'body 'bold)
(if (>= (said) 1) (text 20 66 "16 ounces per pound" 'body))
(if (>= (said) 2) (text 20 96 "smaller unit: multiply" 'body))
(if (>= (said) 3)
  (begin
    (text 20 128 "7 x 16 = 112" 'body)
    (text 20 152 "half a pound = 8" 'body)
    (text 20 180 "7.5 pounds = 120 ounces" 'body 'bold)))
(if (>= (said) 4) (text 20 208 "120 is more than 7.5: good" 'small))
```

---

## In short

A conversion fact gives a unit rate, such as 12 inches per foot.

To go to a smaller unit, multiply by it. To go to a bigger unit,
divide by it.

Then check: the smaller unit always has the greater number.

```figure
(still (text 160 50 "12 inches per foot" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 100 "to a smaller unit: multiply" 'centre 'body)
    (text 160 128 "to a bigger unit: divide" 'centre 'body)))
(if (>= (said) 2) (text 160 180 "smaller unit, greater number" 'centre 'body 'bold))
```

```sources
(source "NIST Handbook 44, Appendix C: General Tables of Units of Measurement, units of length, liquid volume, weight and mass")
```
