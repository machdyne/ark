# Number lines that stand up

```lesson
(objective "Place and read numbers on a vertical number line, such as a thermometer or elevations above and below sea level.")
(standards "6.NS.C.6c" "6.NS.C.5")
(minutes 20)
```

A number line can also stand up: then positive numbers are above 0 and negative numbers are below it.

A thermometer is a vertical number line. Higher on the scale is warmer. Each tick on this one is 5 degrees Fahrenheit.

```figure
(m6p2-vline 150 20 210 -20 20 5 5 "0 °F")
(m6p2-vmark -15 'warm "A")
(m6p2-vmark 10 'cool "B")
(caption "a thermometer in degrees Fahrenheit")
```

```check
(text
  (ask "What temperature does point A show, in degrees Fahrenheit?")
  (accept "-15") (accept "- 15") (accept "-15 °F") (accept "-15°F")
  (wrong-if "15" "A is below 0, so the temperature is below zero: -15.")
  (wrong-if "-3" "A is 3 ticks below 0, but each tick is 5 degrees. 3 x 5 = 15 below zero.")
  (hint "Each tick is 5 degrees.")
  (hint "A is 3 ticks below 0."))
```

---

## Up is greater

On a vertical number line, a number higher up is greater. 10 is above -15, so 10 °F is warmer than -15 °F.

The same is true below 0: -5 is above -15, so -5 °F is warmer than -15 °F.

```check
(choice
  (ask "On the thermometer, which is higher up?")
  (right "-5 °F")
  (wrong "-15 °F" "-15 is 15 degrees below zero; -5 is only 5 below. -5 is closer to 0, so it is higher.")
  (hint "Which is closer to 0 from below?"))
```

---

## Celsius

On a Celsius thermometer, 0 °C is where water freezes. This one has a tick every 1 degree and a number every 2.

```figure
(m6p2-vline 150 20 210 -10 10 1 2 "0 °C, water freezes")
(m6p2-vmark -7 'warm "C")
```

```check
(text
  (ask "What temperature does point C show, in degrees Celsius?")
  (accept "-7") (accept "- 7") (accept "-7 °C") (accept "-7°C")
  (wrong-if "-6" "C is one tick below -6. Below is less: -7.")
  (wrong-if "7" "C is below 0, so it is negative.")
  (hint "C is between -8 and -6."))
```

---

## Elevations

Elevations are measured from sea level, 0 feet. Above sea level is positive; below is negative. A bird flies 20 feet above the sea, and a diver swims 30 feet below it.

```figure
(m6p2-vline 130 20 210 -40 40 5 10 "sea level")
(m6p2-vmark 20 'cool "bird")
(m6p2-vmark -30 'warm "diver")
(caption "elevations in feet")
```

```check
(text
  (ask "What is the diver's elevation, in feet?")
  (accept "-30") (accept "- 30")
  (wrong-if "30" "30 feet would be above sea level. The diver is below it: -30.")
  (hint "Below sea level is negative."))
```

---

## Worked example

```example
(example
  (problem "A fish swims 25 feet below sea level. Where is it on the elevation line above?")
  (step "Below sea level is negative: -25 feet.")
  (step "The ticks are 5 feet apart. 25 ÷ 5 = 5.")
  (step "So the fish is 5 ticks below sea level, halfway between -20 and -30.")
  (answer "At -25, 5 ticks below sea level"))
```

```check
(choice
  (ask "Now you: a gull flies 35 feet above sea level. Where is it on the elevation line?")
  (right "7 ticks above sea level, halfway between 30 and 40" (true "35 ÷ 5 = 7"))
  (wrong "7 ticks below sea level" (false "35 < 0")
    "Above sea level is positive, so the gull is above 0.")
  (wrong "35 ticks above sea level" (false "35 ÷ 5 = 35")
    "Each tick is 5 feet, not 1. 35 ÷ 5 = 7 ticks.")
  (hint "Each tick is 5 feet."))
```

---

## Practice

```figure
(m6p2-vline 150 20 210 -20 20 5 5 "0 °F")
(m6p2-vmark -10 'warm "D")
(m6p2-vmark 5 'cool "E")
```

```check
(text
  (ask "What temperature does point D show, in degrees Fahrenheit?")
  (accept "-10") (accept "- 10") (accept "-10 °F") (accept "-10°F")
  (wrong-if "10" "D is below 0, so it is negative.")
  (hint "D is 2 ticks below 0, 5 degrees a tick."))
```

```check
(choice
  (ask "The temperature goes from point E down to point D. Which is true?")
  (right "It got colder, from 5 °F to -10 °F")
  (wrong "It got warmer, since 10 is more than 5" "D is -10, not 10. Lower on a thermometer is colder.")
  (wrong "It stayed the same" "D and E are at different heights: 5 °F and -10 °F.")
  (hint "Lower on a thermometer is colder."))
```

---

```check
(text
  (ask "A mine shaft goes 120 feet below the ground, and the ground is 0. Write the bottom of the shaft as a number of feet.")
  (accept "-120") (accept "- 120")
  (wrong-if "120" "120 feet would be above the ground. Below is negative.")
  (hint "Below 0 is negative."))
```

```check
(choice
  (ask "On a vertical number line, where is -2?")
  (right "2 steps below 0")
  (wrong "2 steps above 0" "Above 0 are the positive numbers. -2 is below.")
  (wrong "2 steps to the left of 0" "On a vertical line there is no left and right of 0: up is positive, down is negative.")
  (hint "Negative numbers are below 0."))
```

On a vertical number line, positive numbers are above 0, negative numbers below it, and higher numbers are greater.
