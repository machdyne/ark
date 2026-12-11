# SI units

```lesson
(objective "Name the SI units of length, mass and time, and use the prefixes mega-, kilo-, centi-, milli- and micro-.")
(standards "HSN-Q.A.1")
(minutes 20)
(keywords "SI" "mass (of an object)" "kilogram" "second (of time)" "prefix (of a unit)")
```

Every measurement in physics is a number and a unit, and scientists everywhere use the same units.

That shared set is **SI**, from its French name, *Système international d'unités*. It gives each kind of quantity one main unit. Length is measured in **meters** (m). A meter is a little more than 3 feet.

"5" alone means nothing: 5 meters, 5 feet and 5 miles are very different lengths.

```sources
(source "BIPM, The International System of Units (SI), 9th edition (2019), section 2: the base units")
```

```check
(choice
  (ask "A lab report says a table is \"2 long\". What is wrong with it?")
  (right "It has no unit, so you cannot tell how long the table is")
  (wrong "Nothing: 2 is a number, so it is a measurement"
    "A measurement needs a unit as well as a number. 2 meters and 2 inches are very different tables.")
  (wrong "It should use a bigger number"
    "The size of the number is not the problem. Without a unit, any number is meaningless as a length.")
  (hint "Could the table be 2 inches long? 2 meters?"))
```

---

## Mass and the kilogram

The **mass** of an object is how much matter it has. A bowling ball has more mass than a beach ball of the same size.

The SI unit of mass is the **kilogram** (kg). A liter of water has a mass of about 1 kg. Smaller masses are often given in grams (g): 1 kg = 1,000 g.

Mass is not the same as size. A balloon can be bigger than a rock and still have far less mass.

```sources
(source "BIPM, The International System of Units (SI), 9th edition (2019), section 2.3.1: the kilogram")
```

```check
(choice
  (ask "Which unit measures the mass of a bag of rice?")
  (right "Kilograms")
  (wrong "Liters"
    "Liters measure volume, the space something takes up. A bag of feathers and a bag of rice can fill the same liters but have very different masses.")
  (wrong "Meters"
    "Meters measure length. The bag's mass is how much matter is in it, in kilograms or grams.")
  (hint "Which unit measures how much matter, not how much space or how long?"))
```

---

## Time and the second

The SI unit of time is the **second** (s). There are 60 s in a minute and 60 minutes in an hour.

Since 1967 the second has been defined by a steady property of cesium atoms, so atomic clocks anywhere agree on it.

```sources
(source "BIPM, The International System of Units (SI), 9th edition (2019), section 2.3.1: the second")
```

```check
(number
  (ask "How many seconds are there in 1 hour?")
  (answer 3600) (unit "s") (from "60 * 60")
  (wrong-if 60 "60 is the number of seconds in a minute. An hour has 60 minutes, each of 60 seconds.")
  (wrong-if 120 "That adds 60 and 60. Each of the 60 minutes holds 60 seconds, so multiply.")
  (hint "1 hour = 60 minutes.")
  (hint "Each minute is 60 s, so multiply 60 by 60."))
```

---

## Prefixes

A **prefix** is a word part in front of a unit that multiplies it by a fixed factor. The same prefixes go with every SI unit.

| Prefix | Symbol | Means |
|---|---|---|
| mega- | M | 1,000,000 |
| kilo- | k | 1,000 |
| centi- | c | 1/100 |
| milli- | m | 1/1,000 |
| micro- | µ | 1/1,000,000 |

So 1 km = 1,000 m, 1 cm = 1/100 m and 1 mm = 1/1,000 m. The ruler shows 10 cm; each small mark is 1 mm.

```figure
(rect 20 70 280 50 'paper)
(frame 20 70 280 50 'ink 1.5)
(for-range 0 101
  (lambda (i)
    (let ((x (+ 20 (* 2.8 i))))
      (line x 70 x (+ 70 (if (= 0 (modulo i 10)) 16 (if (= 0 (modulo i 5)) 11 6))) 'ink 1))))
(for-range 0 11 (lambda (c) (text (+ 20 (* 28 c)) 102 c 'centre 'small)))
(arrow 48 140 76 140 'ink 1.5)
(arrow 76 140 48 140 'ink 1.5)
(label 62 156 "1 cm = 10 mm")
(caption "A 10 cm ruler, drawn larger than life")
```

```sources
(source "BIPM, The International System of Units (SI), 9th edition (2019), section 3: decimal multiples and submultiples of SI units")
```

```check
(number
  (ask "How many millimeters are in 1 centimeter?")
  (answer 10) (unit "mm") (from "(1/100) / (1/1000)")
  (wrong-if 100 "100 is the number of centimeters in a meter. A centimeter is 1/100 m and a millimeter is 1/1,000 m, so 1 cm holds 10 mm.")
  (wrong-if 1000 "1,000 mm make a whole meter, not a centimeter.")
  (hint "Count the small marks between 0 and 1 on the ruler."))
```

---

## Using a prefix

To change a prefixed unit into the plain unit, multiply by what the prefix means.

- 3 km = 3 x 1,000 m = 3,000 m
- 45 cm = 45 x 1/100 m = 0.45 m
- 2 Mm = 2 x 1,000,000 m = 2,000,000 m

```check
(number
  (ask "A runner covers 5 km. How many meters is that?")
  (answer 5000) (unit "m") (from "5 * 1000")
  (wrong-if 500 "Kilo- means 1,000, not 100. 5 km is 5 x 1,000 m.")
  (wrong-if 0.005 "That divides by 1,000. A kilometer is bigger than a meter, so there are more meters than kilometers.")
  (hint "Kilo- means 1,000."))
```

```check
(number
  (ask "A pencil is 18 cm long. How long is it in meters?")
  (answer 0.18) (unit "m") (from "18 / 100")
  (wrong-if 1800 "That multiplies by 100. A centimeter is smaller than a meter, so the number of meters is smaller.")
  (wrong-if 1.8 "Centi- means 1/100, so divide by 100, not by 10.")
  (hint "Centi- means 1/100."))
```

---

## A worked example

```example
(example
  (problem "A pill has a mass of 250 mg. What is its mass in grams?")
  (step "Milli- means 1/1,000, so 1 mg = 1/1,000 g.")
  (step "250 mg = 250 x 1/1,000 g.")
  (step "250 / 1,000 = 0.25.")
  (answer "0.25 g"))
```

Now you finish one.

```check
(number
  (ask "A drop of water has a mass of 50 mg. What is its mass in grams?")
  (answer 0.05) (unit "g") (from "50 / 1000")
  (wrong-if 0.5 "That divides by 100. Milli- means 1/1,000, so divide by 1,000.")
  (wrong-if 50000 "That multiplies. A milligram is much smaller than a gram, so the drop is a small part of a gram.")
  (hint "1 mg = 1/1,000 g.")
  (hint "Divide 50 by 1,000."))
```

---

## Practice

```check
(number
  (ask "Earth's radius is about 6,370 km. How many megameters (Mm) is that?")
  (answer 6.37) (unit "Mm") (from "6370 * 1000 / 1000000")
  (wrong-if 6370000 "That is the radius in meters. A megameter is 1,000,000 m, so divide the meters by 1,000,000.")
  (hint "First change 6,370 km to meters.")
  (hint "6,370,000 m, and 1 Mm = 1,000,000 m."))
```

```check
(number
  (ask "A speck of dust is 40 micrometers across. How many millimeters is that?")
  (answer 0.04) (unit "mm") (from "40 * (1/1000000) / (1/1000)")
  (wrong-if 40000 "A micrometer is smaller than a millimeter, so the answer in millimeters is smaller than 40.")
  (wrong-if 0.4 "1 mm = 1,000 micrometers, so divide 40 by 1,000.")
  (hint "1 mm = 1/1,000 m and 1 micrometer = 1/1,000,000 m.")
  (hint "So 1 mm is 1,000 micrometers."))
```

```check
(choice
  (ask "Which of these is a unit of mass?")
  (right "Milligram")
  (wrong "Millisecond"
    "A millisecond is 1/1,000 of a second: a unit of time. The prefix changes the size, not the kind of quantity.")
  (wrong "Kilometer"
    "A kilometer is 1,000 m: a length. The mass units in this lesson end in -gram.")
  (hint "Look past the prefix to the unit itself."))
```

---

So SI measures length in meters, mass in kilograms and time in seconds, and a prefix such as kilo- or milli- scales any of them by a fixed factor.

# Lecture

## A spacecraft lost to units

In 1999, NASA lost a spacecraft at Mars. It was called the Mars Climate
Orbiter, and it had flown for about nine months to get there.

One team's software gave its numbers in English units, based on the
pound. The software that used them expected SI units, based on the
newton. Nobody changed one into the other.

So the spacecraft was steered wrong. It came in far too low over Mars,
and it was lost.

The numbers were not the problem. The units were. That is what this
lesson is about.

```figure
(still
  (text 160 24 "Mars Climate Orbiter, 1999" 'centre 'body 'bold)
  (circle 230 150 46 'grey)
  (ring 230 150 46 'ink 1.5)
  (text 230 155 "Mars" 'centre 'small 'bold)
  (line 20 60 220 80 'cool 1)
  (text 40 54 "planned" 'tiny))
(define f (/ (mc-mod (seconds) 6) 6))
(define x (+ 20 (* 200 f)))
(define y (if (>= (said) 2) (+ 60 (* 40 f)) (+ 60 (* 20 f))))
(rect (- x 4) (- y 3) 8 6 'ink)
(if (>= (said) 1)
  (begin
    (text 20 200 "sent: pound units" 'small)
    (text 20 216 "expected: newton units" 'small)))
(if (>= (said) 2)
  (begin
    (line 20 60 220 100 'ink 1)
    (text 110 98 "too low" 'small 'bold)))
(if (>= (said) 3) (text 160 232 "right numbers, wrong units" 'centre 'small 'bold))
```

---

## A number and a unit

Every measurement is a number and a unit. Say a lab report gives a
table as "2 long". 2 what?

2 inches is a toy table. 2 feet is a small one. 2 meters is a long
dining table.

The number alone tells you nothing. The unit tells you what you are
counting. A measurement says how many, and of what.

```figure
(still (text 160 34 "2 long? 2 what?" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (rect 40 70 6 10 'grey) (frame 40 70 6 10 'ink 1)
    (text 56 80 "2 inches" 'small)
    (rect 40 110 73 10 'grey) (frame 40 110 73 10 'ink 1)
    (text 123 120 "2 feet" 'small)
    (rect 40 150 240 10 'grey) (frame 40 150 240 10 'ink 1)
    (text 160 178 "2 meters" 'centre 'small)))
(if (>= (said) 2) (text 160 218 "the unit says: how many of what" 'centre 'small 'bold))
```

---

## One set for everyone

To share results, scientists everywhere agree on one set of units. It
is called SI, short for its French name, the International System of
Units.

SI gives each kind of quantity one main unit. Length is measured in
meters. A meter is a little more than 3 feet, about one long stride.

Mass is measured in kilograms. Time is measured in seconds.

There are a few more, for things like electric current and
temperature. But these three come first.

```figure
(still (text 160 28 "SI: one main unit each" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 40 70 "length" 'body)
    (text 150 70 "meter" 'body 'bold)
    (text 260 70 "m" 'body)
    (text 160 180 "1 m: a little more than 3 feet" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 40 100 "mass" 'body)
    (text 150 100 "kilogram" 'body 'bold)
    (text 260 100 "kg" 'body)
    (text 40 130 "time" 'body)
    (text 150 130 "second" 'body 'bold)
    (text 260 130 "s" 'body)))
(if (>= (said) 3) (text 160 212 "and a few more, like current" 'centre 'small))
```

---

## Mass is not size

Mass is how much matter an object has. A bowling ball and a beach ball
can be the same size. The bowling ball has far more mass.

A balloon can be bigger than a rock and still have much less mass. Size
is how much space something takes up. Mass is how much stuff is in it.

For a feel for a kilogram: a liter of water, a big bottle, has a mass
of about 1 kilogram. Smaller masses are given in grams. 1 kilogram is
1,000 grams.

From 1889 to 2019, the kilogram was a metal cylinder kept near Paris.
Now it is set by a constant of nature, so it no longer depends on one
object.

```figure
(if (< (said) 2)
  (begin
    (circle 80 65 22 'grey)
    (ring 80 65 22 'ink 1.5)
    (circle 74 56 3 'paper) (circle 84 56 3 'paper) (circle 79 66 3 'paper)
    (ring 230 65 22 'ink 1.5)
    (line 230 43 230 87 'ink 1)
    (arc 230 65 12 90 270 'ink 1)
    (text 80 104 "more mass" 'centre 'small 'bold)
    (text 230 104 "less mass" 'centre 'small)
    (if (>= (said) 1)
      (begin
        (ring 80 160 30 'ink 1.5)
        (line 80 190 80 218 'ink 1)
        (text 80 234 "big, little mass" 'centre 'tiny)
        (poly '(214 190 220 172 236 166 250 176 248 190) 'grey)
        (text 232 210 "small, more mass" 'centre 'tiny))))
  (begin
    (frame 50 70 36 100 'ink 1.5)
    (rect 60 56 16 14 'grey)
    (rect 52 100 32 68 'grey)
    (text 68 190 "1 L" 'centre 'small)
    (text 120 90 "1 L of water: about 1 kg" 'small)
    (text 120 114 "1 kg = 1,000 g" 'small 'bold)
    (if (>= (said) 3)
      (begin
        (rect 200 140 30 30 'grey)
        (frame 200 140 30 30 'ink 1.5)
        (text 215 194 "the kilogram, 1889 to 2019" 'centre 'tiny)
        (text 215 212 "since 2019: a constant of nature" 'centre 'tiny)))))
```

---

## The second

Time is measured in seconds. There are 60 seconds in a minute, and 60
minutes in an hour.

So an hour is 60 times 60 seconds: 3,600 seconds. Multiply, do not
add. 60 plus 60 seconds is only two minutes.

Since 1967, the second has been set by cesium atoms. Cesium gives off
radiation with a very steady rhythm, a little over 9 billion cycles
each second. Atomic clocks count those cycles, so clocks anywhere
agree.

```figure
(still (clock-dial 90 120 70))
(clock-ticking 90 120 70 3 0)
(text 180 70 "60 s = 1 min" 'small)
(text 180 90 "60 min = 1 h" 'small)
(if (>= (said) 1)
  (begin
    (text 180 120 "60 x 60 = 3,600 s" 'small 'bold)
    (text 180 140 "not 60 + 60" 'small)))
(if (>= (said) 2)
  (begin
    (text 180 178 "cesium:" 'small)
    (text 180 195 "9,192,631,770" 'small 'bold)
    (text 180 212 "cycles in 1 s" 'small)))
```

---

## Prefixes

Meters suit a room. But a road trip is many thousands of meters, and a
grain of sand is a tiny part of one.

So SI uses prefixes. A prefix goes in front of a unit and multiplies it
by a fixed amount. Kilo means a thousand. Centi means a hundredth.
Milli means a thousandth.

Look at a ruler. Each numbered mark is a centimeter. Between them are
ten small marks, each a millimeter. So one centimeter is ten
millimeters.

The same prefixes go with every SI unit. A kilogram is a thousand
grams. A millisecond is a thousandth of a second.

```figure
(still
  (rect 20 70 280 50 'paper)
  (frame 20 70 280 50 'ink 1.5)
  (for-range 0 101
    (lambda (i)
      (let ((x (+ 20 (* 2.8 i))))
        (line x 70 x (+ 70 (if (= 0 (modulo i 10)) 16 (if (= 0 (modulo i 5)) 11 6))) 'ink 1))))
  (for-range 0 11 (lambda (c) (text (+ 20 (* 28 c)) 102 c 'centre 'small))))
(if (>= (said) 1)
  (begin
    (text 55 34 "kilo: 1,000" 'centre 'small)
    (text 155 34 "centi: 1/100" 'centre 'small)
    (text 255 34 "milli: 1/1,000" 'centre 'small)))
(if (>= (said) 2)
  (let ((k (floor (mc-mod (* 3 (seconds)) 11))))
    (arrow (+ 20 (* 2.8 k)) 140 (+ 20 (* 2.8 k)) 124 'warm 1.5)
    (text 160 160 (string-append (fmt k 0) " mm") 'centre 'small)
    (text 160 180 "1 cm = 10 mm" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 218 "1 kg = 1,000 g    1 ms = 1/1,000 s" 'centre 'small))
```

---

## From mega to micro

Here are the five prefixes of this lesson, from big to small.

Mega means a million. Kilo means a thousand. Then the plain unit.

Centi means a hundredth. Milli means a thousandth. Micro means a
millionth. Its symbol is the Greek letter mu, which looks like a u
with a tail.

The steps on this ladder are not all the same size. From kilo up to
mega is a thousand times. From centi down to milli is only ten.

```figure
(define (row y p s v)
  (text 40 y p 'body)
  (text 120 y s 'body 'bold)
  (text 160 y v 'small))
(if (>= (said) 1)
  (begin
    (row 44 "mega" "M" "1,000,000")
    (row 70 "kilo" "k" "1,000")
    (row 96 "(none)" "" "1")))
(if (>= (said) 2)
  (begin
    (row 122 "centi" "c" "1/100")
    (row 148 "milli" "m" "1/1,000")
    (row 174 "micro" "mu" "1/1,000,000")))
(if (>= (said) 3)
  (begin
    (arrow 240 66 240 46 'ink 1.5)
    (text 248 60 "1,000 times" 'tiny)
    (arrow 240 126 240 144 'ink 1.5)
    (text 248 138 "10 times" 'tiny)))
(if (= (said) 0) (text 160 120 "big to small" 'centre 'body 'bold))
```

---

## Changing units

To change a prefixed unit into the plain unit, multiply by what the
prefix means.

3 kilometers is 3 times 1,000 meters: 3,000 meters. 45 centimeters is
45 hundredths of a meter: 0.45 meters.

Here is a quick check that catches the common mistake. A big unit
takes a small number. A small unit takes a big number.

A kilometer is a big unit, so there are more meters than kilometers.
If your number of meters came out smaller, you divided when you should
have multiplied.

```figure
(still (text 160 30 "multiply by what the prefix means" 'centre 'small 'bold))
(if (>= (said) 1)
  (let ((w (min 240 (* 60 (seconds)))))
    (text 160 62 "3 km = 3 x 1,000 m = 3,000 m" 'centre 'small)
    (text 160 82 "45 cm = 45 x 1/100 m = 0.45 m" 'centre 'small)
    (rect 40 100 w 12 'grey)
    (frame 40 100 80 12 'ink 1) (frame 120 100 80 12 'ink 1) (frame 200 100 80 12 'ink 1)
    (text 160 132 (string-append (fmt (floor (* 3000 (/ w 240))) 0) " m") 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 164 "big unit: small number" 'centre 'small)
    (text 160 182 "small unit: big number" 'centre 'small)))
(if (>= (said) 3) (text 160 216 "more meters than kilometers" 'centre 'body 'bold))
```

---

## An example, slowly

A pill has a mass of 250 milligrams. What is that in grams?

Milli means a thousandth. So one milligram is a thousandth of a gram.

250 milligrams is 250 thousandths of a gram. 250 divided by 1,000
is 0.25.

So the pill is 0.25 grams, a quarter of a gram.

Check it. A milligram is a small unit, so the number of milligrams,
250, is bigger than the number of grams. It fits.

```figure
(text 20 30 "250 mg = ? g" 'body)
(if (>= (said) 1) (text 20 60 "1 mg = 1/1,000 g" 'body))
(if (>= (said) 2) (text 20 90 "250 / 1,000 = 0.25" 'body))
(if (>= (said) 3) (text 20 124 "250 mg = 0.25 g" 'body 'bold))
(if (>= (said) 4)
  (begin
    (text 20 170 "small unit, big number: 250" 'small)
    (text 20 190 "big unit, small number: 0.25" 'small)))
```

---

## In short

A measurement is a number and a unit. Without the unit, the number
means nothing.

SI measures length in meters, mass in kilograms, and time in seconds.

A prefix, like kilo or milli, scales any unit by a fixed amount. Next,
you practice.

```figure
(still (text 160 40 "a number and a unit" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 90 "length: meter (m)" 'centre 'body)
    (text 160 112 "mass: kilogram (kg)" 'centre 'body)
    (text 160 134 "time: second (s)" 'centre 'body)))
(if (>= (said) 2) (text 160 180 "kilo x 1,000    milli x 1/1,000" 'centre 'small 'bold))
```

```sources
(source "NASA, Mars Climate Orbiter Mishap Investigation Board, Phase I Report (1999)")
(source "BIPM, The International System of Units (SI), 9th edition (2019)")
```
