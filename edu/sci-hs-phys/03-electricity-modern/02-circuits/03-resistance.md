# Resistance

```lesson
(objective "Explain what a wire's resistance depends on: its material, length and thickness.")
(standards "HS-PS2-6")
(minutes 25)
(keywords "resistance" "ohm (unit)" "resistor")
```

You can explain why some wires let current through more easily than
others.

As free electrons drift through a metal, they keep bumping into its
vibrating atoms. Each bump turns some of their energy into thermal
energy, and holds the flow back. How strongly a part opposes current is
its **resistance**. The more resistance, the less current a battery
drives through it.

Resistance is the voltage across a part divided by the current through
it, $R = V / I$. It is measured in **ohms** ($Omega$): a part has a
resistance of 1 ohm if 1 V drives 1 A through it.

```sources
(source "OpenStax, Physics (2020), chapter 19, Electrical Circuits")
```

```check
(choice
  (ask "Two lamps are joined in turn to the same battery. Lamp X has the higher resistance. Which carries the bigger current?")
  (right "Lamp Y, with the lower resistance")
  (wrong "Lamp X, with the higher resistance"
    "Resistance holds the current back. With the same battery, more resistance means less current.")
  (wrong "Both carry the same current"
    "The battery is the same, but the resistances differ. The lamp that opposes current less carries more.")
  (hint "Does resistance help the current or hold it back?"))
```

```check
(number
  (ask "A voltage of 6 V drives a current of 2 A through a wire. What is its resistance, in ohms?")
  (answer 3) (from "6 / 2") (unit "ohms")
  (wrong-if 12 "That multiplies. Resistance is voltage divided by current: R = V / I.")
  (hint "R = V / I."))
```

---

## Material, length, thickness

A wire's resistance depends on three things:

- **its material**: copper and aluminum resist little; nichrome, used in
  heaters and toasters, resists far more;
- **its length**: twice as long, twice the resistance, since the
  electrons have twice as far to push through;
- **its thickness**: twice the area of cross-section, half the
  resistance, since there are twice as many paths side by side.

Change the wire.

```figure
(define m (choice 'mat '("Copper" "Nichrome") "Material"))
(define len (slider 'len 1 4 2 "Length (m)" 1))
(define d (slider 'd 1 3 1 "Diameter (mm)" 0.5))
(define rho (if (= m 0) 0.0000000172 0.000001))
(define r (/ (* rho len) (* 0.25 pi d d 0.000001)))
(define w (* 60 len))
(define h (* 9 d))
(rect 40 (- 80 (/ h 2)) w h (if (= m 0) 'warm 'grey))
(frame 40 (- 80 (/ h 2)) w h 'ink 1)
(text 160 150 (string-append "R = " (fmt r (if (< r 0.1) 4 2)) " ohms") 'centre 'body 'bold)
(caption "Resistance of the wire at room temperature.")
```

```sources
(source "OpenStax, College Physics (2012), section 20.3, Resistance and Resistivity")
```

```check
(choice
  (ask "A copper wire is replaced by one twice as long, of the same copper and thickness. What happens to its resistance?")
  (right "It doubles")
  (wrong "It halves"
    "A longer wire gives the electrons farther to push through. Resistance grows with length: twice as long, twice the resistance.")
  (wrong "It stays the same"
    "Same material and thickness, but twice the length. Each meter adds resistance, so the total doubles.")
  (hint "Try it in the figure: length 1 m, then 2 m."))
```

---

## Thicker wires

The area of a round wire's cross-section is $pi d^2 / 4$. Double the
diameter $d$ and the area is $2^2 = 4$ times as big, so the resistance
is a quarter.

That is why the cord of a heater, which carries a large current, is
thicker than the cord of a lamp.

```check
(number
  (ask "A wire has a resistance of 8 ohms. A wire of the same material and length but twice the diameter replaces it. What is its resistance, in ohms?")
  (answer 2) (from "8 / 2^2") (unit "ohms")
  (wrong-if 4 "Twice the diameter gives 4 times the area, not twice. Divide the resistance by 4.")
  (wrong-if 16 "A thicker wire has more paths for the current, so its resistance is lower, not higher.")
  (hint "Twice the diameter: how many times the area?"))
```

---

## Temperature

The resistance of a metal grows as it gets hotter, because its atoms
vibrate more and the electrons bump into them more often. The thin wire
of an old-style lamp has a much higher resistance when it glows white
hot than when it is cold.

In this course, a lamp is treated as having a fixed resistance. That
keeps the arithmetic simple, though a real lamp's resistance changes
as it warms up.

```check
(choice
  (ask "A copper wire is heated. What happens to its resistance?")
  (right "It rises")
  (wrong "It falls"
    "In a metal, heat makes the atoms vibrate more. The electrons bump into them more often, so the resistance rises.")
  (wrong "It stays the same"
    "Resistance depends on temperature as well as on material, length and thickness.")
  (hint "What does heat do to the atoms of the metal?"))
```

---

## Resistors

A **resistor** is a part made to have a set resistance, from less than
an ohm to millions of ohms. Resistors set the currents in electronic
devices. In a circuit diagram, a resistor is a zigzag line.

```figure
(path '(40 100 80 100) 'ink 1.5)
(el-res 80 100 240 100 "resistor, 100 ohms")
(path '(240 100 280 100) 'ink 1.5)
(caption "The symbol for a resistor.")
```

```check
(choice
  (ask "Why do electronic devices use resistors?")
  (right "To set how much current flows in each part")
  (wrong "To store charge for later"
    "A resistor does not store charge. It opposes current, which lets a designer choose the current.")
  (wrong "To make the current bigger"
    "Adding resistance holds current back. Resistors are used to limit and set currents.")
  (hint "What does resistance do to a current?"))
```

---

## A long cord

```example
(example
  (problem "A copper wire 1 m long has a resistance of 0.02 ohm. What is the resistance of 15 m of the same wire?")
  (step "Resistance grows in proportion to length.")
  (step "15 m is 15 times as long, so R = 15 x 0.02.")
  (answer "0.3 ohm."))
```

```check
(number
  (ask "A wire 3 m long has a resistance of 0.6 ohm. What is the resistance of 12 m of the same wire, in ohms? Give it to the nearest tenth.")
  (answer 2.4) (within 0.05) (from "0.6 * 12 / 3") (unit "ohms")
  (wrong-if 0.15 "A longer wire has more resistance, not less. 12 m is 4 times as long as 3 m.")
  (hint "How many times as long is 12 m as 3 m?"))
```

---

## Practice

```check
(choice
  (ask "Which wire has the least resistance?")
  (right "Short, thick and copper")
  (wrong "Long, thick and copper"
    "Length adds resistance. A short wire of the same copper and thickness resists less.")
  (wrong "Short, thick and nichrome"
    "Nichrome resists far more than copper. That is why it is used in heaters.")
  (wrong "Short, thin and copper"
    "A thin wire has fewer paths side by side, so it resists more than a thick one.")
  (hint "Choose the best material, the shortest length and the greatest thickness."))
```

```check
(number
  (ask "A wire's resistance is 2 ohms. Another wire is the same material, twice as long and twice the diameter. What is its resistance, in ohms?")
  (answer 1) (from "2 * 2 / 2^2") (unit "ohms")
  (wrong-if 2 "Twice the length doubles it, but twice the diameter divides it by 4, not by 2.")
  (wrong-if 8 "Twice the diameter makes the wire thicker, which lowers the resistance.")
  (hint "Length: times 2. Diameter: divide by 2^2 = 4."))
```

---

A wire's resistance depends on its material, grows with its length and
falls as it gets thicker; resistors are parts made to a set
resistance, in ohms.

# Lecture

## Bumping through

Free electrons drift through a metal wire. But the wire is not empty:
it is packed with atoms, and the atoms are always vibrating.

The electrons keep bumping into them. Each bump turns some of the
electrons' energy into thermal energy, and holds the flow back.

How strongly a part opposes current is called its resistance.

```figure
(define t (seconds))
(still (frame 20 60 280 125 'ink 1.5))
(for-range 0 24
  (lambda (k)
    (let ((i (modulo k 6)) (j (quotient k 6)))
      (circle (+ 60 (* 40 i) (* 2 (sin (+ (* 9 t) i j))))
              (+ 80 (* 30 j) (* 2 (cos (+ (* 7 t) i))))
              8 'grey))))
(for-range 0 9
  (lambda (i)
    (dot (+ 30 (mc-mod (+ (* 20 t) (* 47 i)) 260))
         (+ 95 (* 30 (modulo i 3)) (* 5 (sin (+ (* 3 t) i))))
         'ink)))
(if (>= (said) 1) (text 160 40 "each bump: thermal energy" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 210 "resistance: how strongly it opposes" 'centre 'small 'bold))
```

---

## Volts over amperes

To measure a resistance, compare two things. One is the voltage across
the part: the push the battery gives. The other is the current through
it.

Resistance is voltage divided by current: $R = V / I$. It is measured
in ohms. One ohm lets 1 volt drive 1 ampere.

```say
(say "Resistance is voltage divided by current: R equals V over I. It is measured in ohms. One ohm lets one volt drive one ampere.")
```

Say 12 volts drives 3 amperes through a heater coil. Its resistance is
12 over 3: 4 ohms. Multiplying, to get 36, is the slip.

```figure
(still
  (path '(60 60 120 60) 'ink 1.5)
  (path '(200 60 260 60 260 99) 'ink 1.5)
  (path '(260 121 260 160 60 160) 'ink 1.5)
  (el-cell 60 60 160 "")
  (el-res 120 60 200 60 "R")
  (path '(120 60 120 100 149 100) 'ink 1.5)
  (path '(171 100 200 100 200 60) 'ink 1.5)
  (dot 120 60) (dot 200 60)
  (el-meter 160 100 "V")
  (el-meter 260 110 "A"))
(if (>= (said) 1) (math 160 184 "R = V / I" 22))
(if (>= (said) 2)
  (begin
    (text 160 130 "12 V" 'centre 'small 'bold)
    (text 244 114 "3 A" 'right 'small 'bold)
    (text 160 214 "R = 12 / 3 = 4 ohms" 'centre 'small 'bold)))
```

---

## More resistance, less current

With the same battery, more resistance means less current. Join a
2 ohm part to a 6 volt battery, and 3 amperes flow.

Swap in a 6 ohm part. Now only 1 ampere flows.

Three times the resistance gives a third of the current.

```figure
(define R (if (>= (said) 1) 6 2))
(define I (/ 6 R))
(define t (seconds))
(still
  (path '(60 60 110 60) 'ink 1.5)
  (path '(210 60 260 60 260 99) 'ink 1.5)
  (path '(260 121 260 160 60 160) 'ink 1.5)
  (el-cell 60 60 160 "6 V")
  (el-meter 260 110 "A"))
(el-res 110 60 210 60 (string-append (fmt R 0) " ohms"))
(for-range 0 6
  (lambda (k)
    (let ((p (el-loop-pt 60 60 200 100 (mc-mod (+ (* 15 I t) (* 100 k)) 600))))
      (dot (car p) (cadr p) 'warm))))
(text 244 114 (string-append (fmt I 0) " A") 'right 'small 'bold)
(if (>= (said) 2) (text 160 200 "3 times the R: a third of the I" 'centre 'small 'bold))
```

---

## The material

What sets a wire's resistance? First, its material. Copper and
aluminum resist very little, which is why wires are made of them.

Nichrome, a mix of nickel and chromium, resists about 60 times as
much as copper of the same size.

So a nichrome wire gets hot when a current flows. Toasters and heaters
use it.

```figure
(define t (seconds))
(still
  (rect 40 70 240 14 'warm)
  (frame 40 70 240 14 'ink 1)
  (text 40 62 "copper, 1 m long, 1 mm thick" 'small)
  (text 280 104 "0.022 ohm" 'right 'small 'bold))
(for-range 0 8
  (lambda (i) (dot (+ 44 (mc-mod (+ (* 40 t) (* 29 i)) 232)) 77 'ink)))
(if (>= (said) 1)
  (begin
    (rect 40 140 240 14 'grey)
    (frame 40 140 240 14 'ink 1)
    (text 40 132 "nichrome, the same size" 'small)
    (text 280 174 "1.27 ohms" 'right 'small 'bold)))
(if (>= (said) 2) (text 160 210 "heaters and toasters: nichrome" 'centre 'small 'bold))
```

---

## The length

Second, length. A wire twice as long has twice the resistance: the
electrons have twice as far to push through.

Say 2 meters of copper wire has 0.04 ohm. Then 10 meters of the same
wire is 5 times as long, so it has 5 times as much: 0.2 ohm.

```figure
(define two (>= (said) 1))
(rect 40 80 (if two 40 100) 12 'warm)
(frame 40 80 (if two 40 100) 12 'ink 1)
(rect 40 140 200 12 'warm)
(frame 40 140 200 12 'ink 1)
(text 40 72 (if two "2 m: 0.04 ohm" "length L: R") 'small 'bold)
(text 40 132 (if two "10 m: 5 times, 0.2 ohm" "length 2L: 2R") 'small 'bold)
(if two (text 160 200 "5 times as long: 5 times the R" 'centre 'small))
```

---

## The thickness

Third, thickness. A wire with twice the area of cross-section has half
the resistance, since there are twice as many paths side by side.

For a round wire, the area is $pi d^2 / 4$. Double the diameter, and
the area grows 2 squared: 4 times. So the resistance is a quarter.

```say
(say "For a round wire, the area is pi d squared over four. Double the diameter, and the area grows two squared: four times. So the resistance is a quarter.")
```

A common slip is to halve it instead.

This is why a heater's cord, which carries a large current, is thicker
than a lamp's.

```figure
(still
  (circle 100 140 15 'warm)
  (ring 100 140 15 'ink 1.5)
  (circle 220 140 30 'warm)
  (ring 220 140 30 'ink 1.5)
  (text 100 196 "d" 'centre 'small 'bold)
  (text 220 196 "2d" 'centre 'small 'bold)
  (text 100 116 "R" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (math 160 56 "pi d^2 / 4" 22)
    (text 220 100 "R / 4" 'centre 'small 'bold)))
(if (>= (said) 2) (text 300 80 "not R / 2" 'right 'small))
(if (>= (said) 1)
  (text 160 214 (if (>= (said) 3) "big current: a thick cord" "twice d: 4 times the area") 'centre 'small 'bold))
```

---

## An example, slowly

Put them together. A wire has a resistance of 2 ohms. Another, of the
same material, is 3 times as long and has twice the diameter. What is
its resistance?

Length first. Three times as long means times 3: that makes 6 ohms.

Then thickness. Twice the diameter is 4 times the area, so divide by
four: 6 over 4 is 1.5 ohms.

Does that make sense? Longer raised it, thicker lowered it, and the
thicker wire won, by a little.

```figure
(still (text 24 40 "R = 2 ohms; 3 x as long, 2 x the d" 'small))
(if (>= (said) 1) (text 24 74 "length: 2 x 3 = 6 ohms" 'body))
(if (>= (said) 2)
  (begin
    (text 24 106 "thickness: 4 x the area" 'body)
    (text 24 138 "6 / 4 = 1.5 ohms" 'body 'bold)))
(if (>= (said) 3) (text 24 180 "from 2 down to 1.5: thicker won" 'small))
```

---

## Hot wires

Resistance also depends on temperature. Heat a metal, and its atoms
vibrate harder. The electrons bump into them more often, so the
resistance rises.

The thin wire of an old-style lamp glows white hot. Its resistance
then is much higher than when it is cold.

In this course, though, we treat a lamp's resistance as fixed. That
keeps the arithmetic simple.

```figure
(define t (seconds))
(define h (- 0.5 (* 0.5 (cos (/ (* 2 pi t) 6)))))
(define a (+ 1 (* 4 h)))
(still
  (frame 20 50 210 120 'ink 1.5)
  (frame 254 50 12 120 'ink 1.5)
  (text 260 42 "heat" 'centre 'small))
(rect 256 (- 168 (* 116 h)) 8 (* 116 h) 'warm)
(for-range 0 20
  (lambda (k)
    (let ((i (modulo k 5)) (j (quotient k 5)))
      (circle (+ 50 (* 38 i) (* a (sin (+ (* 9 t) i j))))
              (+ 72 (* 26 j) (* a (cos (+ (* 7 t) i))))
              7 'grey))))
(if (>= (said) 1) (text 160 196 "a white-hot lamp wire: much more R" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 214 "here: a lamp's R is fixed" 'centre 'small))
```

---

## Resistors

Sometimes resistance is just what you want. A resistor is a part made
to have a set resistance, from under an ohm to millions of ohms.

Resistors set the currents in electronic devices. A small light, an
LED, usually has one joined in line with it, to keep its current
safely small.

In a circuit diagram, a resistor is drawn as a zigzag line.

```figure
(still
  (line 40 80 110 80 'ink 1.5)
  (line 210 80 280 80 'ink 1.5)
  (rect 110 68 100 24 'paper)
  (frame 110 68 100 24 'ink 1.5)
  (for-each (lambda (x) (rect x 68 7 24 'ink)) '(126 142 158 186))
  (text 160 52 "a resistor" 'centre 'small 'bold))
(if (>= (said) 1) (text 160 120 "it sets the current" 'centre 'small))
(if (>= (said) 2)
  (begin
    (path '(40 170 100 170) 'ink 1.5)
    (el-res 100 170 220 170 "100 ohms")
    (path '(220 170 280 170) 'ink 1.5)
    (text 160 206 "its symbol: a zigzag" 'centre 'small 'bold)))
```

---

## In short

Resistance is how strongly a part opposes current: R equals V over I,
in ohms.

A wire's resistance depends on its material, grows with its length,
and falls as the wire gets thicker, by the square of the diameter.

It rises as a metal heats up. Now practice.

```figure
(still (math 160 56 "R = V / I" 26))
(if (>= (said) 1)
  (begin
    (text 160 106 "material: copper low, nichrome high" 'centre 'small)
    (text 160 128 "2 x the length: 2 x the R" 'centre 'small)
    (text 160 150 "2 x the d: R / 4" 'centre 'small)))
(if (>= (said) 2) (text 160 190 "hotter metal: more R" 'centre 'small 'bold))
```
