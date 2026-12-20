# Specific heat capacity

```lesson
(objective "Compute the heat needed to change an object's temperature with Q = m c Delta T.")
(standards "HS-PS3-4" "HSA-CED.A.4")
(minutes 25)
(keywords "heat (in physics)" "specific heat capacity")
```

You learn to compute how much energy it takes to warm something up by
a given number of degrees.

Put a cold spoon into hot soup. Energy passes from the soup to the
spoon, because the soup is hotter. Energy that passes from one object
to another because of a difference in temperature is **heat**. Heat
always flows by itself from the hotter object to the colder one.

Heat is energy on the move, measured in joules. An object does not
contain heat: it has thermal energy, and heat is what flows in or out.

```sources
(source "OpenStax, College Physics 2e (2022), section 14.1, Heat, and section 14.2, Temperature Change and Heat Capacity")
```

```check
(choice
  (ask "Which sentence uses the word heat as physics does?")
  (right "Heat flowed from the warm tea into the cold cup")
  (wrong "The warm tea contains a lot of heat"
    "In physics, heat is energy moving because of a temperature difference. The tea has thermal energy; heat is what flows out of it.")
  (wrong "Heat flowed from the cold cup into the warm tea"
    "Heat flows by itself from hotter to colder, never the other way. The tea warms the cup.")
  (hint "Heat is energy moving, and it moves from hot to cold."))
```

---

## Warming by some degrees

The heat $Q$ needed to change the temperature of an object by
$Delta T$ is

$$ Q = m c Delta T $$

Here $c$ is the material's **specific heat capacity**: the energy
needed to warm 1 kg of it by 1 K. A change of 1 K is the same as a
change of 1 °C. Water's is large, about 4,200 J/(kg K):

| Material | c in J/(kg K) |
|---|---|
| water | 4,186 |
| aluminum | 900 |
| iron or steel | 452 |
| copper | 387 |

Move the slider to add heat to 1 kg of each, all starting at 20 °C.

```figure
(define q (slider 'q 0 100 40 "Heat (kJ)" 5))
(graph 60 30 220 160 0 100 0 120)
(graph-axes 20 20 "Q (kJ)" "T (°C)")
(plot (lambda (x) (+ 20 (/ (* 1000 x) 4186))) 'cool 2)
(plot (lambda (x) (+ 20 (/ (* 1000 x) 900))) 'warm 2)
(plot (lambda (x) (+ 20 (/ (* 1000 x) 387))) 'ink 1.5)
(plot-point q (+ 20 (/ (* 1000 q) 4186)) 'cool)
(if (<= (+ 20 (/ (* 1000 q) 900)) 120) (plot-point q (+ 20 (/ (* 1000 q) 900)) 'warm))
(if (<= (+ 20 (/ (* 1000 q) 387)) 120) (plot-point q (+ 20 (/ (* 1000 q) 387)) 'ink))
(text (gx 85) (gy 30) "water" 'centre 'small)
(text (gx 72) (gy 80) "aluminum" 'small)
(text (gx 40) (gy 100) "copper" 'small)
(caption "1 kg of each, from 20 °C. Solid only below its melting point.")
```

```sources
(source "OpenStax, College Physics 2e (2022), section 14.2, table 14.1, Specific Heats of Various Substances")
```

```check
(number
  (ask "How much heat does it take to warm 2.0 kg of water from 20 °C to 70 °C? Use c = 4,186 J/(kg K).")
  (answer 418600) (unit "J") (from "2.0 * 4186 * (70 - 20)")
  (wrong-if 586040 "That uses 70 degrees as the change. Delta T is the change: 70 - 20 = 50 K.")
  (wrong-if 209300 "That leaves out the mass, or uses 1 kg. Multiply by 2.0 kg too.")
  (hint "Delta T = 70 - 20 = 50 K.")
  (hint "Q = 2.0 * 4,186 * 50."))
```

---

## Why water warms slowly

The same heat warms water far less than metal, because water's $c$ is
large. Warming 1 kg of water by 1 K takes about 11 times the heat that
1 kg of copper needs.

To find a temperature change, rearrange the formula:

$$ Delta T = Q / (m c) $$

```check
(number
  (ask "50,000 J of heat flow into 1.0 kg of copper (c = 387 J/(kg K)). By how many degrees does it warm, to the nearest degree?")
  (answer 129) (within 0.5) (unit "K") (from "50000 / (1.0 * 387)")
  (wrong-if 12 "That uses water's c, 4,186. Copper's c is much smaller, so it warms much more.")
  (hint "Delta T = Q / (m c).")
  (hint "50,000 / 387."))
```

---

## Worked example

```example
(example
  (problem "A 0.50 kg aluminum pan warms from 20 °C to 180 °C. How much heat did it take in?")
  (step "Delta T = 180 - 20 = 160 K, and c = 900 J/(kg K).")
  (step "Q = m c Delta T = 0.50 * 900 * 160 = 72,000 J.")
  (answer "72,000 J, or 72 kJ"))
```

```example
(example
  (problem "A 2.0 kg block of an unknown metal warms by 10 K when it takes in 9,040 J. What is its specific heat capacity?")
  (step "Rearrange: c = Q / (m Delta T).")
  (step (number (ask "c, in J/(kg K)?") (answer 452) (unit "J/(kg K)") (from "9040 / (2.0 * 10)")
    (wrong-if 904 "That divides by 10 only. Divide by the mass too: 2.0 * 10 = 20.")
    (hint "9,040 / 20.")))
  (answer "452 J/(kg K): the table suggests iron or steel"))
```

---

## Practice

```check
(number
  (ask "A swimming pool holds 50,000 kg of water. How much heat warms it by 2.0 K? Give the answer in megajoules (MJ), to the nearest MJ. Use c = 4,186 J/(kg K).")
  (answer 419) (within 0.5) (unit "MJ") (from "50000 * 4186 * 2.0 / 1000000")
  (wrong-if 418600000 "That is right in joules. The question asks for megajoules: divide by 1,000,000.")
  (wrong-if 209 "That forgets the 2.0 K. Q = m c Delta T, with Delta T = 2.0.")
  (hint "Q = 50,000 * 4,186 * 2.0 joules.")
  (hint "1 MJ = 1,000,000 J."))
```

```check
(choice
  (ask "1 kg of water and 1 kg of iron each take in 10,000 J of heat. Which warms more?")
  (right "The iron" (true "10000 / 452 > 10000 / 4186"))
  (wrong "The water"
    "Water has the larger specific heat capacity, so each degree takes more energy. The same heat warms it less.")
  (wrong "They warm the same, since the heat and the mass are the same"
    "The materials differ. Delta T = Q / (m c), and c is about 9 times larger for water.")
  (hint "Delta T = Q / (m c). Which has the smaller c?"))
```

So: heat is energy flowing from hot to cold, and warming a mass $m$ by
$Delta T$ takes $Q = m c Delta T$.

# Lecture

## Heat flows

Put a cold spoon into hot soup. Energy passes from the soup into the
spoon.

Energy that passes because of a difference in temperature is called
heat. It always flows by itself from the hotter object to the colder
one.

It stops when the two reach the same temperature. An object does not
contain heat. It has thermal energy, and heat is the energy that flows.

```figure
(define t (seconds))
(define f (- 1 (exp (/ t -3))))
(define ts (+ 20 (* 45 f)))
(define tp (- 70 (* 5 f)))
(still
  (arc 160 110 70 180 360 'ink 2)
  (line 90 110 230 110 'ink 1.5)
  (line 196 130 256 50 'ink 4))
(text 60 60 (string-append "soup " (fmt tp 0) " °C") 'small)
(text 300 40 (string-append "spoon " (fmt ts 0) " °C") 'right 'small)
(if (>= (said) 1)
  (begin
    (arrow 150 140 196 124 'warm 2.5)
    (text 160 196 "heat: hotter to colder" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 214 "it stops when they are equal" 'centre 'small))
```

---

## More water, more heat

A cup of water and a bathtub of water can be at the same temperature:
40 degrees Celsius.

But warming the tub by 10 degrees takes far more heat than warming the
cup by 10 degrees. There is far more water to warm.

The heat needed grows in step with the mass. Twice the water, twice the
heat.

```figure
(still
  (frame 50 130 30 40 'ink 1.5)
  (rect 52 140 26 28 'cool)
  (frame 140 110 150 60 'ink 2)
  (rect 142 120 146 48 'cool))
(text 65 190 "0.25 kg" 'centre 'small)
(text 215 190 "150 kg" 'centre 'small)
(text 160 50 "both at 40 °C" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 65 210 "a little heat" 'centre 'small)
    (text 215 210 "600 times as much" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 80 "Q grows with m" 'centre 'small))
```

---

## The formula

So the heat Q needed to warm a mass m by delta T is: $Q = m c Delta T$.

```say
(say "So the heat Q needed to warm a mass m by delta T is: Q equals m c delta T.")
```

c is the specific heat capacity: the energy needed to warm 1 kilogram
of the material by 1 kelvin. Its unit is joules per kilogram per
kelvin.

A kelvin is the same size as a Celsius degree. So for a change in
temperature, the two numbers are the same.

```figure
(math 160 60 "Q = m c Delta T" 28)
(if (>= (said) 1)
  (begin
    (text 160 120 "c: J to warm 1 kg by 1 K" 'centre 'body)
    (text 160 144 "unit: J/(kg K)" 'centre 'small)))
(if (>= (said) 2) (text 160 196 "a change of 1 K = a change of 1 °C" 'centre 'small 'bold))
```

---

## Materials differ

The same heat warms different materials by different amounts.

Water's c is about 4,186 joules per kilogram per kelvin. Aluminum's is
900, iron's 452, and copper's only 387.

So warming water by a degree takes about 11 times the heat that the
same mass of copper needs. Water is slow to warm, and slow to cool.

```figure
(still (text 160 36 "c, in J/(kg K)" 'centre 'small 'bold))
(if (>= (said) 1)
  (wv-bars 86 190 130 4186 '(("water" 4186 cool) ("Al" 900 grey) ("iron" 452 grey) ("Cu" 387 warm))))
(if (>= (said) 2) (text 300 100 "about 11 x copper" 'right 'small 'bold))
```

---

## An example, slowly

How much heat brings 1.5 kilograms of water for tea from 20 degrees up
to 100?

The change in temperature is 100 minus 20: 80 kelvins.

Q is m c delta T: 1.5 times 4,186 times 80. That is about 502,000
joules, or 502 kilojoules.

A common slip is to use 100 as delta T. Delta T is a change: the end
minus the start.

A kettle that delivers 2,000 joules every second would take about 250
seconds: just over 4 minutes, if none of the heat escaped.

```figure
(text 24 36 "m = 1.5 kg, 20 °C to 100 °C" 'body)
(if (>= (said) 1) (text 24 64 "Delta T = 100 - 20 = 80 K" 'body))
(if (>= (said) 2) (text 24 94 "1.5 x 4,186 x 80 = 502,000 J" 'body 'bold))
(if (>= (said) 3) (text 24 124 "not 100: Delta T is a change" 'small))
(if (>= (said) 4)
  (let ((q (min 502 (* 50 (seconds)))))
    (frame 24 160 250 16 'ink 1)
    (rect 24 160 (* 250 (/ q 502)) 16 'warm)
    (text 24 200 (string-append "after " (fmt (/ q 2) 0) " s: " (fmt q 0) " kJ") 'small)))
```

---

## Turned around

Turn it around to find a temperature change: $Delta T = Q / (m c)$.

```say
(say "Turn it around to find a temperature change: delta T equals Q over m c.")
```

Give 9,000 joules to 1 kilogram of aluminum. It warms by 9,000 over
900: 10 kelvins.

Give the same 9,000 joules to 1 kilogram of water. It warms by only
about 2 kelvins.

That is why a metal pan gets hot fast on a stove, while the water in it
takes much longer.

```figure
(define q (min 9000 (* 2000 (seconds))))
(still
  (frame 90 60 20 120 'ink 1.5)
  (frame 210 60 20 120 'ink 1.5)
  (text 100 200 "1 kg Al" 'centre 'small)
  (text 220 200 "1 kg water" 'centre 'small))
(math 160 40 "Delta T = Q / (m c)" 18)
(if (>= (said) 1)
  (begin
    (rect 92 (- 178 (* 10 (/ q 900))) 16 (* 10 (/ q 900)) 'warm)
    (text 130 100 (string-append "+" (fmt (/ q 900) 1) " K") 'small)))
(if (>= (said) 2)
  (begin
    (rect 212 (- 178 (* 10 (/ q 4186))) 16 (* 10 (/ q 4186)) 'cool)
    (text 240 160 (string-append "+" (fmt (/ q 4186) 1) " K") 'small)))
```

---

## Water and the weather

Water's large c shapes the weather. On a sunny day, the land warms up
faster than the sea.

Warm air rises over the land, and cooler air from the sea flows in to
take its place. That is a sea breeze.

Towns by the sea have milder seasons too, because the water warms and
cools so slowly.

Engines use it as well. Water carries heat away from a car's engine to
its radiator.

```figure
(define s (mc-mod (* 0.25 (seconds)) 1))
(define (loop-pt u)
  (cond ((< u 0.25) (list (- 250 (* 4 u 160)) 170))
        ((< u 0.5) (list 90 (- 170 (* 4 (- u 0.25) 100))))
        ((< u 0.75) (list (+ 90 (* 4 (- u 0.5) 160)) 70))
        (else (list 250 (+ 70 (* 4 (- u 0.75) 100))))))
(still
  (rect 20 190 140 20 'earth)
  (rect 160 190 140 20 'cool)
  (text 90 206 "land" 'centre 'small 'bold)
  (text 230 206 "sea" 'centre 'small 'bold)
  (circle 40 50 12 'accent)
  (ring 40 50 12 'ink 1))
(if (>= (said) 1)
  (let ((p (loop-pt s)))
    (arrow 220 170 140 170 'ink 1.5)
    (arrow 90 150 90 90 'ink 1.5)
    (circle (car p) (cadr p) 4 'warm)
    (text 170 130 "sea breeze" 'centre 'small)))
(if (>= (said) 2) (text 300 40 "milder by the sea" 'right 'small))
```

---

## In short

Heat is energy that flows from hotter to colder.

Warming a mass m by delta T takes Q equal to m c delta T. Here c, the
specific heat capacity, depends on the material.

Water's c is large, so water warms and cools slowly. Now you practice.

```figure
(still (text 160 40 "heat: hotter to colder" 'centre 'body))
(if (>= (said) 1) (math 160 100 "Q = m c Delta T" 26))
(if (>= (said) 2) (text 160 170 "water: large c, slow to change" 'centre 'small 'bold))
```
