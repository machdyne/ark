# Evaluating formulas

```lesson
(objective "Evaluate real-world formulas with the order of operations, such as V = s^3 for s = 1/2, P = 4s and d = 65t.")
(standards "6.EE.A.2c")
(minutes 25)
```

You can use a formula to find a measure: substitute the values you
know, then evaluate.

A formula is an equation that gives one quantity from others. The
perimeter of a square with side length $s$ is

$$ P = 4s $$

For $s = 3.5$ inches: $P = 4 * 3.5 = 14$ inches.

```check
(number
  (ask "Use P = 4s. What is the perimeter of a square with side length 9 centimeters?")
  (answer 36) (from "4 * 9") (unit "centimeters")
  (wrong-if 13 "13 is 4 + 9. 4s is 4 times s: the 4 sides of the square.")
  (wrong-if 81 "81 is 9 squared, the area. The perimeter adds the 4 sides: 4 · 9.")
  (hint "4 sides of 9."))
```

---

## A cube with fraction edges

The volume of a cube with edge length $s$ is $V = s^3$. For
$s = 1/2$ foot:

$$ V = (1/2)^3 = (1/2) * (1/2) * (1/2) = 1/8 $$

So the cube has a volume of $1/8$ cubic foot. Eight such cubes fill a
cube 1 foot on each edge.

```figure
(frame 70 70 120 120 'ink 2)
(poly '(70 70 190 70 244 28 124 28) 'paper)
(path '(70 70 124 28 244 28 190 70) 'ink 2)
(poly '(190 190 190 70 244 28 244 148) 'paper)
(path '(190 190 244 148 244 28) 'ink 2)
(rect 71 131 59 58 'cool)
(line 130 70 130 190 'ink 1)
(line 70 130 190 130 'ink 1)
(line 130 70 184 28 'ink 1)
(line 97 49 217 49 'ink 1)
(line 217 49 217 169 'ink 1)
(line 190 130 244 88 'ink 1)
(label 100 214 "1/2 ft" 'small)
(label 130 14 "1 ft cube: 8 small cubes" 'small 'bold)
(caption "One small cube is (1/2) cubed = 1/8 cubic foot")
```

```check
(fraction
  (ask "Use" (math "V = s^3") ". What is the volume of a cube with edge length 1/3 yard, in cubic yards?")
  (answer 1 27) (equivalent) (true "(1/3)^3 = 1/27")
  (wrong-if (1 9) "1/9 is (1/3) squared. Volume has three factors: (1/3) · (1/3) · (1/3).")
  (wrong-if (3 3) "Cubing is not multiplying by 3. Multiply three factors of 1/3.")
  (hint "3 · 3 · 3 = 27."))
```

---

## Distance at a constant speed

A car at a constant speed of 65 miles per hour goes $d = 65t$ miles in
$t$ hours.

For $t = 2.5$: $d = 65 * 2.5 = 162.5$ miles.

```check
(number
  (ask "Use d = 65t. How far does the car go in 4 hours?")
  (answer 260) (from "65 * 4") (unit "miles")
  (wrong-if 69 "69 is 65 + 4. The car goes 65 miles in each of 4 hours: 65 · 4.")
  (hint "65 · 4."))
```

---

## Worked example

```example
(example
  (problem "The area of a square is $A = s^2$. Find the area of a square tile with side length 0.6 meter.")
  (step "Substitute: $A = 0.6^2 = 0.6 * 0.6$.")
  (step "$6 * 6 = 36$, and tenths times tenths make hundredths.")
  (answer "$A = 0.36$ square meter"))
```

Now you finish one. A cube has edge length 1.5 inches. $V = 1.5^3$.
First, $1.5 * 1.5 = 2.25$.

```check
(text
  (ask "Then 2.25 · 1.5 = ? What is the volume in cubic inches?")
  (accept "3.375") (accept "3.3750")
  (true "1.5^3 = 3.375")
  (wrong-if "4.5" "4.5 is 1.5 · 3. Cubing multiplies three factors of 1.5.")
  (wrong-if "2.25" "2.25 is 1.5 squared. Multiply by 1.5 once more.")
  (hint "225 · 15 = 3375. Then place the decimal point: 3 places."))
```

---

## Practice

```check
(text
  (ask "Use A = s^2 for a square with side length 2.5 meters. What is its area, in square meters?")
  (accept "6.25") (accept "6.250")
  (true "2.5^2 = 6.25")
  (wrong-if "5" "5 is 2.5 · 2. Squaring multiplies 2.5 by itself.")
  (wrong-if "4.25" "Multiply 2.5 · 2.5 in full: 25 · 25 = 625, so 6.25.")
  (hint "2.5 · 2.5."))
```

```check
(number
  (ask "Use d = 65t for t = 1/2 hour. How many miles?")
  (answer 32.5) (from "65 * (1/2)") (unit "miles")
  (wrong-if 130 "130 is 65 · 2. Half an hour is less than 1 hour, so the car goes less than 65 miles.")
  (hint "Half of 65."))
```

---

```check
(choice
  (ask "A formula for the cost of a party is C = 50 + 8g, for g guests. Which is the cost for 10 guests?")
  (right "130 dollars" (true "50 + 8 * 10 = 130"))
  (wrong "580 dollars" (true "(50 + 8) * 10 = 580")
    "That adds 50 + 8 first. Multiply first: 8 · 10 = 80, then add 50.")
  (wrong "68 dollars" (true "50 + 8 + 10 = 68")
    "8g is 8 times g. Multiply: 8 · 10.")
  (hint "8 · 10 first."))
```

```check
(fraction
  (ask "Use P = 4s for a square with side length 3/8 inch. What is the perimeter, in inches?")
  (answer 3 2) (equivalent) (true "4 * (3/8) = 3/2")
  (wrong-if (3 32) "That divides by 4. The perimeter is 4 sides: 4 · (3/8) = 12/8.")
  (wrong-if (12 32) "12/32 multiplies the denominator by 4 too, so it still equals 3/8. Multiply only the numerator: 4 · 3 = 12, so 12/8.")
  (hint "4 · (3/8) = 12/8."))
```

So: to use a formula, substitute the values you know, then evaluate with the order of operations.
