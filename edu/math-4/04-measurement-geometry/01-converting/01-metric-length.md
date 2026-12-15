# Kilometers, meters and centimeters

```lesson
(objective "Know that 1 kilometer = 1,000 meters and 1 meter = 100 centimeters, convert kilometers and meters to smaller units, and record them in a two-column table.")
(standards "4.MD.A.1")
(minutes 20)
(keywords "kilometer")
```

You can write a long length in a smaller unit by multiplying.

A meter is about the width of a door. A centimeter is about the width of your little finger.

1 meter = 100 centimeters. So 2 meters = 2 × 100 = 200 centimeters.

```figure
(number-line 30 290 80 0 100 10 10)
(text 160 40 "1 meter" 'centre 'body 'bold)
(caption "1 meter: a mark every 10 centimeters")
```

```check
(number
  (ask "How many centimeters are in 3 meters?")
  (answer 300) (unit "cm") (from "3 * 100")
  (wrong-if 103 "That adds 3 + 100. Each of the 3 meters is 100 cm, so multiply: 3 × 100.")
  (wrong-if 30 "That uses 10 cm in a meter. A meter is 100 cm.")
  (hint "1 meter = 100 centimeters.")
  (hint "3 × 100 = ?"))
```

```sources
(source "BIPM, The International System of Units (SI), 9th edition (2019): the meter; the prefix centi means one hundredth")
```

---

## A kilometer

A **kilometer** is 1,000 meters. It is a unit for long distances, like a walk to the next town.

1 kilometer = 1,000 meters. The abbreviation is km.

```check
(number
  (ask "How many meters are in 4 kilometers?")
  (answer 4000) (unit "m") (from "4 * 1000")
  (wrong-if 400 "That uses 100 meters in a kilometer. A kilometer is 1,000 meters.")
  (wrong-if 1004 "That adds. Each kilometer is 1,000 meters, so multiply: 4 × 1,000.")
  (hint "1 km = 1,000 m.")
  (hint "4 × 1,000 = ?"))
```

```sources
(source "BIPM, The International System of Units (SI), 9th edition (2019): the prefix kilo means 1000")
```

---

## Bigger unit, more of the smaller unit

A kilometer is longer than a meter. So the same length takes more meters than kilometers.

When you change a big unit to a smaller one, the number gets bigger.

```check
(choice
  (ask "A trail is 5 km long. How long is it in meters?")
  (right "5,000 m" (true "5 * 1000 = 5000"))
  (wrong "5 m" "A meter is much shorter than a kilometer. It takes 1,000 meters to make each kilometer.")
  (wrong "500 m" (false "5 * 1000 = 500") "That uses 100 m in a kilometer. There are 1,000 m in 1 km.")
  (hint "Smaller unit, bigger number."))
```

---

## A table

A two-column table keeps equal lengths side by side. Each row is one length, written two ways.

```figure
(m4p4-table 70 30 180 '(("km" "m") ("1" "1,000") ("2" "2,000") ("3" "3,000") ("4" "?")))
(caption "Each row: the same length")
```

```check
(number
  (ask "What number goes in place of the ? in the table?")
  (answer 4000) (unit "m") (from "4 * 1000")
  (wrong-if 3001 "Each row adds 1,000 m, not 1. The next row after 3,000 is 4,000.")
  (hint "Each row goes up by 1,000."))
```

---

## A worked example

```example
(example
  (problem "Make a table for 1 to 3 meters in centimeters.")
  (step "1 meter = 100 centimeters.")
  (step "2 meters = 2 × 100 = 200 centimeters.")
  (step (number (ask "3 meters = ? centimeters") (answer 300) (from "3 * 100")
          (wrong-if 103 "Multiply, do not add: 3 × 100.")))
  (answer "1 m = 100 cm, 2 m = 200 cm, 3 m = 300 cm."))
```

---

## Practice

```check
(number
  (ask "A pool is 25 m long. How long is it in centimeters?")
  (answer 2500) (unit "cm") (from "25 * 100")
  (wrong-if 250 "That uses 10 cm in a meter. A meter is 100 cm: 25 × 100.")
  (wrong-if 125 "That adds. Multiply: 25 × 100.")
  (hint "25 × 100 = ?"))
```

```check
(number
  (ask "A race is 10 km. How many meters is that?")
  (answer 10000) (unit "m") (from "10 * 1000")
  (wrong-if 1000 "1,000 m is only 1 km. The race is 10 of those.")
  (hint "10 × 1,000 = ?"))
```

---

```check
(choice
  (ask "Which length is the same as 7 m?")
  (right "700 cm" (true "7 * 100 = 700"))
  (wrong "70 cm" (false "7 * 100 = 70") "70 cm is less than 1 meter. Each meter is 100 cm.")
  (wrong "7,000 cm" (false "7 * 100 = 7000") "That uses 1,000, the number for kilometers to meters. A meter is 100 cm.")
  (hint "1 m = 100 cm."))
```

To write kilometers in meters, multiply by 1,000; to write meters in centimeters, multiply by 100.

# Lecture

## Big and small units

We measure length with units. Some units are small, and some are big.

A centimeter is small. It is about as wide as your little finger.

A meter is bigger. It is about as wide as a door.

Today you will change a length from a big unit to a smaller one.

```figure
(still (text 160 30 "units of length" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (frame 60 70 14 50 'ink 1.5)
    (text 67 140 "1 cm" 'centre 'small)
    (text 67 156 "a finger" 'centre 'tiny)))
(if (>= (said) 2)
  (begin
    (frame 150 50 110 150 'ink 2)
    (circle 245 125 4 'ink)
    (text 205 220 "1 m: a door" 'centre 'small)))
```

---

## A meter is 100 centimeters

Here is a meter stick. Watch the bar grow along it.

Count the centimeters as it grows. When it reaches the end, it is 100
centimeters long.

So 1 meter is 100 centimeters. The word centi means one hundredth.
A centimeter is 1 hundredth of a meter.

```figure
(define c (min 100 (floor (* 15 (modulo (seconds) 10)))))
(m4p3-meter 30 290 110 c 10 'warm)
(text 160 40 (string-append (fmt c 0) " cm") 'centre 'big 'bold)
(if (>= (said) 2) (text 160 180 "1 m = 100 cm" 'centre 'body 'bold))
```

---

## Two meters

Now take 2 meters. Each meter is 100 centimeters.

So you have 100, and another 100. That is 2 times 100, which is 200
centimeters.

To change meters to centimeters, multiply by 100.

```figure
(still
  (rect 30 60 130 30 'warm) (frame 30 60 130 30 'ink 1.5)
  (rect 160 60 130 30 'cool) (frame 160 60 130 30 'ink 1.5)
  (text 95 50 "1 m" 'centre 'small)
  (text 225 50 "1 m" 'centre 'small))
(text 95 115 "100 cm" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 225 115 "100 cm" 'centre 'small)
    (text 160 160 "2 x 100 = 200 cm" 'centre 'big 'bold)))
(if (>= (said) 2) (text 160 205 "meters to cm: times 100" 'centre 'body))
```

---

## A kilometer

For long trips, we use a bigger unit: the kilometer. Its short name is
km.

1 kilometer is 1,000 meters. Kilo means a thousand.

Picture 1,000 meter sticks laid end to end. That is how long 1
kilometer is. It is a long walk!

So to change kilometers to meters, multiply by 1,000.

```figure
(still (number-line 30 290 110 0 1000 100 500)
  (text 160 50 "1 km" 'centre 'big 'bold))
(set! %nl (list 30 290 110 0 1000))
(define w (* 100 (modulo (seconds) 10)))
(if (>= (said) 2) (nl-mark w 'warm))
(if (>= (said) 2) (text 160 170 (string-append (fmt w 0) " meter sticks") 'centre 'small))
(if (>= (said) 3) (text 160 210 "km to m: times 1,000" 'centre 'body 'bold))
```

---

## Smaller unit, bigger number

Look at one length, written two ways. It is 1 kilometer, or 1,000
meters.

The meter is the smaller unit. It takes many of them to cover the same
length.

So when you change to a smaller unit, the number gets bigger. That is
why you multiply.

```figure
(still (rect 30 70 260 24 'cool) (frame 30 70 260 24 'ink 1.5))
(text 160 60 "the same length" 'centre 'small)
(text 70 130 "1 km" 'centre 'big 'bold)
(if (>= (said) 0) (text 230 130 "1,000 m" 'centre 'big 'bold))
(if (>= (said) 1)
  (for-range 0 21 (lambda (i) (line (+ 30 (* 13 i)) 94 (+ 30 (* 13 i)) 102 'ink 1))))
(if (>= (said) 2) (text 160 190 "smaller unit: bigger number" 'centre 'body 'bold))
```

---

## A mistake to watch for

How many centimeters are in 3 meters? Some people write 103. They add
3 and 100.

But each of the 3 meters is 100 centimeters. That is 100, 100 and 100.
So you multiply: 3 times 100 is 300.

Another slip is to mix up the numbers. Use 100 for meters to
centimeters. Use 1,000 for kilometers to meters.

```figure
(still (text 160 36 "3 m = ? cm" 'centre 'big 'bold))
(if (>= (said) 0)
  (begin
    (text 160 80 "3 + 100 = 103" 'centre 'body)
    (if (>= (said) 1) (line 100 76 220 76 'bad 2))))
(if (>= (said) 1) (text 160 120 "3 x 100 = 300" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 160 170 "m to cm: x 100" 'centre 'body)
    (text 160 200 "km to m: x 1,000" 'centre 'body)))
```

---

## A table

A table with two columns helps. Each row is one length, written two
ways.

1 kilometer is 1,000 meters. 2 kilometers are 2,000 meters. And 3
kilometers are 3,000 meters.

Each row goes up by 1,000 meters. So 4 kilometers are 4,000 meters.

```figure
(m4p4-table 70 30 180
  (list (list "km" "m")
        (list "1" (if (>= (said) 1) "1,000" ""))
        (list "2" (if (>= (said) 1) "2,000" ""))
        (list "3" (if (>= (said) 1) "3,000" ""))
        (list "4" (if (>= (said) 2) "4,000" "?"))))
(if (>= (said) 2) (text 256 116 "+1,000" 'small))
(caption "each row: the same length")
```

---

## An example, slowly

A pool is 25 meters long. How long is it in centimeters?

Centimeters are the smaller unit, so the number gets bigger. Multiply
by 100.

25 times 100 is 2,500. The pool is 2,500 centimeters long.

```figure
(still
  (rect 30 50 260 70 'sky)
  (frame 30 50 260 70 'ink 2)
  (text 160 140 "25 m" 'centre 'body 'bold))
(define s (+ 40 (* 230 (/ (modulo (seconds) 8) 8))))
(circle s 85 6 'ink)
(if (>= (said) 1) (text 160 175 "m to cm: x 100" 'centre 'body))
(if (>= (said) 2) (text 160 210 "25 x 100 = 2,500 cm" 'centre 'big 'bold))
```

---

## In short

A meter is 100 centimeters. A kilometer is 1,000 meters.

To change to a smaller unit, multiply. The number gets bigger.

A table keeps each length and its new name side by side.

```figure
(still
  (text 160 50 "1 m = 100 cm" 'centre 'big 'bold)
  (text 160 85 "1 km = 1,000 m" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 140 "smaller unit: multiply" 'centre 'body))
(if (>= (said) 2) (m4p4-table 90 165 140 (list (list "m" "cm") (list "2" "200"))))
```

```sources
(source "BIPM, The International System of Units (SI), 9th edition (2019): the prefixes centi (one hundredth) and kilo (1000)")
```
