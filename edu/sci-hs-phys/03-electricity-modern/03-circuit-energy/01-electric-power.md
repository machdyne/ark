# Electric power

```lesson
(objective "Compute electric power with P = IV and P = I^2 R, and explain which lamp glows brighter.")
(standards "HS-PS3-1")
(minutes 25)
(keywords "electric power")
```

You can work out how fast a part uses electric energy, and predict
which of two lamps glows brighter.

Each coulomb passing through a part gives up $V$ joules, and $I$
coulombs pass each second. So the energy the part turns into other
forms each second is

$$ P = I V $$

This is **electric power**, in watts. An ampere is a coulomb per
second and a volt a joule per coulomb, so an ampere times a volt is a
joule per second: 1 watt.

```sources
(source "OpenStax, Physics (2020), chapter 19, Electrical Circuits")
```

```check
(number
  (ask "A lamp on 12 V carries 2 A. What is its power, in watts?")
  (answer 24) (from "2 * 12") (unit "W")
  (wrong-if 6 "That divides. Power is current times voltage: P = I V.")
  (hint "P = I V."))
```

---

## Two more forms

Put Ohm's law, $V = I R$, into $P = I V$:

$$ P = I^2 R $$

$$ P = V^2 / R $$

Use the form whose quantities you know. The current is squared, so
doubling the current through a resistor makes 4 times the power.

```check
(number
  (ask "A current of 3 A flows through a 4 ohm resistor. What is its power, in watts?")
  (answer 36) (from "3^2 * 4") (unit "W")
  (wrong-if 12 "That is I R, which is the voltage, 12 V. Power is I^2 R: 3^2 x 4.")
  (wrong-if 24 "That doubles the current instead of squaring it. 3^2 = 9, and 9 x 4 = 36.")
  (hint "P = I^2 R. Square the current first."))
```

---

## Which lamp is brighter?

A lamp's brightness follows its power. Treat each lamp as a fixed
resistor. Choose series or parallel, and change the lamps.

```figure
(define k (choice 'how '("Series" "Parallel") "Joined in"))
(define r1 (slider 'r1 2 12 4 "Lamp 1 (ohms)" 1))
(define r2 (slider 'r2 2 12 8 "Lamp 2 (ohms)" 1))
(define i (/ 12 (+ r1 r2)))
(define p1 (if (= k 0) (* i i r1) (/ 144 r1)))
(define p2 (if (= k 0) (* i i r2) (/ 144 r2)))
(if (= k 0)
    (begin (path '(50 50 280 50 280 170 50 170) 'ink 1.5)
           (el-cell 50 50 170 "12 V")
           (el-lamp 140 50 (/ p1 72)) (el-lamp 220 50 (/ p2 72))
           (text 140 92 "1" 'centre 'small 'bold) (text 220 92 "2" 'centre 'small 'bold))
    (begin (path '(50 40 240 40) 'ink 1.5) (path '(50 180 240 180) 'ink 1.5)
           (el-cell 50 40 180 "12 V")
           (for-each (lambda (x) (path (list x 40 x 98) 'ink 1.5) (path (list x 122 x 180) 'ink 1.5))
                     '(160 240))
           (dot 160 40) (dot 160 180)
           (el-lamp 160 110 (/ p1 72)) (el-lamp 240 110 (/ p2 72))
           (text 150 165 "1" 'right 'small 'bold) (text 230 165 "2" 'right 'small 'bold)))
(text 160 212 (string-append "P1 = " (fmt p1 1) " W    P2 = " (fmt p2 1) " W") 'centre 'body 'bold)
(caption "Rays: brightness, from each lamp's power.")
```

```check
(choice
  (ask "A 4 ohm and an 8 ohm lamp are in series. Which glows brighter?")
  (right "The 8 ohm lamp")
  (wrong "The 4 ohm lamp"
    "In series both carry the same current, so P = I^2 R is bigger for the bigger resistance. Try it in the figure.")
  (wrong "Both glow the same, since the current is the same"
    "The current is the same, but the resistances are not. P = I^2 R: the 8 ohm lamp turns twice as much energy into light and heat.")
  (hint "In series the current is the same. Which form of the power uses the current?"))
```

---

## In parallel, the reverse

In parallel, each lamp has the same voltage, so use $P = V^2 / R$: the
lamp with the **smaller** resistance takes more current and glows
brighter. That is why a 100 W lamp for a 120 V outlet has a smaller
resistance than a 40 W lamp for the same outlet.

```check
(choice
  (ask "A 4 ohm and an 8 ohm lamp are in parallel on 12 V. Which glows brighter?")
  (right "The 4 ohm lamp")
  (wrong "The 8 ohm lamp"
    "In parallel both have 12 V across them. P = V^2 / R is bigger for the smaller resistance: 36 W against 18 W.")
  (wrong "Both glow the same, since the voltage is the same"
    "The voltage is the same, but the smaller resistance lets more current through. P = V^2 / R.")
  (hint "In parallel the voltage is the same. Which form of the power uses the voltage?"))
```

---

## A lamp and a heater

```example
(example
  (problem "A 60 W lamp is designed for 120 V. Find its current and its resistance when lit.")
  (step "I = P / V = 60 / 120 = 0.5 A.")
  (step "R = V / I = 120 / 0.5 = 240 ohms.")
  (step "Check: P = I^2 R = 0.25 x 240 = 60 W.")
  (answer "0.5 A and 240 ohms."))
```

```example
(example
  (problem "A 1,200 W space heater runs on 120 V. What current does it draw?")
  (step "I = P / V.")
  (step (number (ask "What is the current, in amperes?") (answer 10) (from "1200 / 120")
          (wrong-if 144000 "That multiplies. Current is power divided by voltage: I = P / V.")))
  (answer "10 A."))
```

---

## Practice

```check
(number
  (ask "A phone charger supplies 2 A at 5 V. What power does it supply, in watts?")
  (answer 10) (from "2 * 5") (unit "W")
  (wrong-if 2.5 "That divides. P = I V = 2 x 5.")
  (hint "P = I V."))
```

```check
(number
  (ask "What power is used by a 6 ohm resistor with 12 V across it, in watts?")
  (answer 24) (from "12^2 / 6") (unit "W")
  (wrong-if 2 "That is V / R, the current. Power is V^2 / R = 144 / 6.")
  (wrong-if 72 "That is V x R. P = V^2 / R.")
  (hint "P = V^2 / R."))
```

```check
(choice
  (ask "The current through a resistor doubles. What happens to its power?")
  (right "It becomes 4 times as big")
  (wrong "It doubles"
    "P = I^2 R, so the power grows with the square of the current: 2^2 = 4.")
  (wrong "It halves"
    "More current through the same resistance turns more energy into heat, not less.")
  (hint "P = I^2 R. What is 2^2?"))
```

---

Electric power is $P = I V$, or $I^2 R$, or $V^2 / R$: in series the
bigger resistance glows brighter, and in parallel the smaller one.

# Lecture

## How fast

Every electric part turns electric energy into other forms. A lamp makes
light and heat. A heater makes heat. A motor makes motion.

Electric power is how fast it does that: the energy it turns over each
second. It is measured in watts. One watt is one joule each second.

A 60 watt lamp turns over 60 joules every second. A 1,200 watt heater
turns over 1,200 joules every second: twenty times as fast.

```figure
(define t (seconds))
(still
  (el-lamp 80 100 0.5)
  (text 80 150 "lamp" 'centre 'small)
  (frame 190 80 100 40 'ink 1.5)
  (el-res 200 100 280 100 "")
  (text 240 150 "heater" 'centre 'small))
(if (>= (said) 1) (text 160 40 "1 W = 1 J each second" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 80 180 "60 W" 'centre 'small 'bold)
    (text 80 200 (string-append (fmt (* 60 t) 0) " J") 'centre 'small)
    (text 240 180 "1,200 W" 'centre 'small 'bold)
    (text 240 200 (string-append (fmt (* 1200 t) 0) " J") 'centre 'small)
    (text 160 228 "20 times as fast" 'centre 'small)))
```

---

## Power from current and voltage

Where does the power come from? Think about the charge flowing through a
part.

The voltage across the part is the energy each coulomb gives up there:
V joules for each coulomb.

The current is how many coulombs pass each second: I coulombs each
second.

So each second, I coulombs each give up V joules. The power is
$P = I V$.

```say
(say "So each second, I coulombs each give up V joules. The power is P equals I times V.")
```

```figure
(define t (seconds))
(still
  (line 20 120 130 120 'ink 1.5)
  (el-res 130 120 190 120 "")
  (line 190 120 300 120 'ink 1.5))
(for-range 0 9
  (lambda (i)
    (let ((x (+ 20 (mc-mod (+ (* 30 t) (* 31 i)) 280))))
      (if (< x 128) (circle x 120 4 'warm))
      (if (> x 192) (ring x 120 4 'ink 1)))))
(text 160 40 "charge flowing through a part" 'centre 'small)
(if (>= (said) 1) (text 160 90 "each coulomb gives up V joules" 'centre 'small))
(if (>= (said) 2) (text 160 160 "I coulombs each second" 'centre 'small))
(if (>= (said) 3) (math 160 205 "P = I V" 24))
```

---

## Watts from amperes and volts

Check the units. An ampere is a coulomb per second. A volt is a joule
per coulomb.

Multiply them, and the coulombs cancel. What is left is joules per
second: watts.

So a lamp on 12 volts carrying 2 amperes uses 2 times 12: 24 watts.

```figure
(text 160 40 "1 A = 1 C/s      1 V = 1 J/C" 'centre 'small)
(if (>= (said) 1) (math 160 90 "(C/s) * (J/C) = J/s = W" 20))
(if (>= (said) 2)
  (begin
    (text 160 140 "2 A x 12 V = 24 W" 'centre 'body 'bold)
    (el-lamp 160 195 0.6)))
```

---

## Two more forms

Ohm's law says V equals I R. Put that into P equals I V.

You get $P = I^2 R$, and also $P = V^2 / R$.

```say
(say "You get P equals I squared R, and also P equals V squared over R.")
```

All three give the same answer. Use the one whose quantities you know.

Notice the square. Double the current through a resistor, and the power
becomes four times as big, not twice. So 3 amperes through 4 ohms is 9
times 4: 36 watts, not 24.

```figure
(math 160 36 "P = I V,   V = I R" 20)
(if (>= (said) 1)
  (begin
    (math 160 78 "P = I^2 R" 20)
    (math 160 114 "P = V^2 / R" 20)))
(if (>= (said) 2) (text 160 150 "use what you know" 'centre 'small))
(if (>= (said) 3)
  (begin
    (text 160 184 "2 x the current: 4 x the power" 'centre 'small 'bold)
    (text 160 206 "3 A, 4 ohms: 9 x 4 = 36 W" 'centre 'small)))
```

---

## Lamps in series

Which of two lamps glows brighter? A lamp's brightness follows its
power. Treat each lamp as a fixed resistor.

Put a 4 ohm and an 8 ohm lamp in series on 12 volts. In series, the same
current flows through both: 1 ampere.

So use P equals I squared R. The 4 ohm lamp gets 4 watts. The 8 ohm lamp
gets 8 watts. The bigger resistance glows brighter.

```figure
(define t (seconds))
(still
  (path '(50 50 280 50 280 170 50 170) 'ink 1.5)
  (el-cell 50 50 170 "12 V")
  (text 140 28 "4 ohms" 'centre 'small)
  (text 220 28 "8 ohms" 'centre 'small))
(for-range 0 12
  (lambda (i)
    (let ((p (el-loop-pt 50 50 230 120 (+ (* 30 t) (* 58.3 i)))))
      (dot (car p) (cadr p) 'warm))))
(el-lamp 140 50 (if (>= (said) 1) 0.4 0))
(el-lamp 220 50 (if (>= (said) 1) 0.8 0))
(if (>= (said) 1) (text 165 125 "same current: 1 A" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 140 98 "4 W" 'centre 'small)
    (text 220 98 "8 W" 'centre 'small 'bold)))
(text 160 212 (if (>= (said) 2) "bigger R: brighter" "brightness follows power") 'centre 'body 'bold)
```

---

## Lamps in parallel

Now put the same two lamps in parallel on 12 volts. In parallel, each
lamp has the full 12 volts across it.

So use P equals V squared over R. The 4 ohm lamp gets 144 over 4: 36
watts. The 8 ohm lamp gets 18 watts.

Now the smaller resistance glows brighter. It lets more current
through.

Same two lamps, opposite answers. So ask first: what is the same for
both, the current or the voltage?

```figure
(still
  (path '(50 40 240 40) 'ink 1.5)
  (path '(50 180 240 180) 'ink 1.5)
  (el-cell 50 40 180 "12 V")
  (for-each (lambda (x) (path (list x 40 x 98) 'ink 1.5) (path (list x 122 x 180) 'ink 1.5))
            '(160 240))
  (dot 160 40) (dot 160 180)
  (text 150 165 "4 ohms" 'right 'small)
  (text 230 165 "8 ohms" 'right 'small))
(el-lamp 160 110 (if (>= (said) 1) 0.9 0))
(el-lamp 240 110 (if (>= (said) 1) 0.45 0))
(if (>= (said) 1)
  (begin
    (text 168 152 "36 W" 'small 'bold)
    (text 248 152 "18 W" 'small)))
(text 160 210 (if (>= (said) 2) "smaller R: brighter" "each lamp: the full 12 V") 'centre 'small 'bold)
(if (>= (said) 3) (text 160 230 "same current, or same voltage?" 'centre 'small))
```

---

## At home

The outlets in a house are in parallel, so every lamp gets the same
voltage: 120 volts in the United States.

That is why a 100 watt bulb has a smaller resistance than a 40 watt
bulb made for the same outlet. Less resistance lets more current
through, and that means more power.

A small phone charger supplies about 10 watts. A space heater can use 1,200
watts: 10 amperes from a 120 volt outlet.

```figure
(still
  (line 30 60 300 60 'ink 1.5)
  (line 30 180 300 180 'ink 1.5)
  (text 300 52 "120 V" 'right 'small)
  (line 100 60 100 108 'ink 1.5) (line 100 132 100 180 'ink 1.5)
  (line 200 60 200 108 'ink 1.5) (line 200 132 200 180 'ink 1.5)
  (el-lamp 100 120 0.9)
  (el-lamp 200 120 0.36)
  (text 108 172 "100 W" 'small)
  (text 208 172 "40 W" 'small))
(if (>= (said) 1)
  (begin
    (text 100 40 "R = 144 ohms" 'centre 'small 'bold)
    (text 200 40 "R = 360 ohms" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 204 "phone charger: about 10 W" 'centre 'small)
    (text 160 224 "heater: 1,200 W / 120 V = 10 A" 'centre 'small)))
```

---

## An example, slowly

A 60 watt lamp is made for 120 volts. What current does it draw, and
what is its resistance when lit?

Power is I times V, so the current is power over voltage. 60 over 120
is 0.5 amperes.

Ohm's law gives the resistance: R is V over I. 120 over 0.5 is 240
ohms.

Check with another form. I squared R is 0.25 times 240: 60 watts. It
matches.

A slip to avoid: 60 times 120 is 7,200, and that is not a current at all.
Current is power divided by voltage.

```figure
(text 20 30 "P = 60 W, V = 120 V" 'body)
(if (>= (said) 1) (text 20 62 "I = 60 / 120 = 0.5 A" 'body 'bold))
(if (>= (said) 2) (text 20 94 "R = 120 / 0.5 = 240 ohms" 'body 'bold))
(if (>= (said) 3) (text 20 126 "check: 0.25 x 240 = 60 W" 'body))
(if (>= (said) 4) (text 20 180 "not 60 x 120: I = P / V" 'small))
```

---

## Power lines

P equals I squared R explains something you can see from the road:
long power lines carry electricity at very high voltage.

The wires have some resistance, so they waste some power as heat: I
squared R. For the same power, a higher voltage needs a smaller current.

Ten times the voltage means a tenth of the current. And since the
current is squared, only a hundredth of the power is wasted in the
wires.

```figure
(define (pylon x)
  (path (list (- x 10) 110 x 40 (+ x 10) 110) 'ink 1.5)
  (line (- x 14) 50 (+ x 14) 50 'ink 1.5))
(still
  (pylon 50) (pylon 160) (pylon 270)
  (path '(36 46.6 67 58.2 98 62 129 58.2 160 46.6) 'ink 1)
  (path '(160 47.6 189 58.2 220 62 251 58.2 284 46.6) 'ink 1))
(define t (seconds))
(for-range 0 6
  (lambda (i)
    (let ((x (+ 36 (mc-mod (+ (* 20 t) (* 42 i)) 248))))
      (dot x (if (< x 160) (- 62 (* 0.004 (- x 98) (- x 98))) (- 62 (* 0.004 (- x 220) (- x 220)))) 'warm))))
(if (>= (said) 1) (text 160 136 "same power: more V, less I" 'centre 'small))
(if (>= (said) 2)
  (begin
    (line 40 210 280 210 'ink 1.5)
    (rect 80 150 40 60 'warm) (frame 80 150 40 60 'ink 1)
    (rect 200 209 40 1 'warm) (frame 200 208 40 2 'ink 1)
    (text 100 226 "1 x V" 'centre 'small)
    (text 220 226 "10 x V" 'centre 'small)
    (text 220 198 "1/100 wasted" 'centre 'small 'bold)))
```

---

## In short

Electric power is the energy a part turns over each second, in watts.

$P = I V$, or $I^2 R$, or $V^2 / R$.

```say
(say "P equals I V, or I squared R, or V squared over R.")
```

In series, the bigger resistance glows brighter. In parallel, the
smaller one does. Next, the practice.

```figure
(still (text 160 40 "power: joules each second" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (math 80 90 "P = I V" 20)
    (math 170 90 "I^2 R" 20)
    (math 250 90 "V^2 / R" 20)))
(if (>= (said) 2)
  (begin
    (text 160 150 "series: bigger R brighter" 'centre 'small)
    (text 160 172 "parallel: smaller R brighter" 'centre 'small)))
```

```sources
(source "U.S. Energy Information Administration, Electricity explained: delivery to consumers (high-voltage transmission reduces losses)")
```
