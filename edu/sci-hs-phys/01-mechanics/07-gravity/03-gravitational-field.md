# The gravitational field

```lesson
(objective "Describe gravity as a field, and find g at a planet's surface from its mass and radius.")
(standards "HS-PS2-4")
(minutes 25)
(keywords "field (in physics)" "gravitational field")
```

You can describe the pull of a planet at every point around it, and find the strength of gravity on any world from its mass and size.

A planet pulls on a mass placed anywhere around it, without touching it. Physicists describe this with a **field**: a quantity that has a value at every point in space. A temperature map is a field of numbers; the gravity around a planet is a field of vectors.

The **gravitational field** at a point is the gravitational force on a mass placed there, divided by that mass:

$$ g = F / m $$

Its unit is newtons per kilogram, N/kg, which is the same as m/s². It points toward the planet.

```check
(number
  (ask "A 4 kg mass at some point feels a gravitational force of 39.2 N. What is the gravitational field there?")
  (answer 9.8) (within 0.001) (unit "N/kg") (from "39.2 / 4")
  (wrong-if 156.8 "That multiplies. The field is the force per kilogram: divide by the mass.")
  (hint "g = F / m."))
```

---

## A picture of the field

The arrows show the field at points around a planet: each points toward the planet's center, and its length shows the field's strength. By the inverse-square law, the arrows twice as far from the center are a quarter as long.

```figure
(mc-planet 160 112 26 "planet")
(for-range 0 8
  (lambda (i)
    (let* ((d (deg->rad (* 45 i))) (c (cos d)) (s (sin d)))
      (arrow (+ 160 (* 50 c)) (- 112 (* 50 s)) (+ 160 (* 26 c)) (- 112 (* 26 s)) 'ink 2)
      (arrow (+ 160 (* 100 c)) (- 112 (* 100 s)) (+ 160 (* 94 c)) (- 112 (* 94 s)) 'ink 1.5))))
(caption "Twice as far from the center: a quarter as long")
```

```check
(choice
  (ask "Which way does a planet's gravitational field point?")
  (right "Toward the planet's center, at every point")
  (wrong "Away from the planet"
    "Gravity attracts, so the force on a mass, and the field, point toward the planet.")
  (wrong "Straight down the page, everywhere"
    "Down means toward the center. Around a round planet, that direction is different on each side.")
  (hint "Gravity pulls masses toward the planet."))
```

---

## g at the surface

The force on a mass $m$ at distance $r$ from a planet of mass $M$ is $G M m / r^2$. Dividing by $m$ gives the field:

$$ g = G M / r^2 $$

At the surface, $r$ is the planet's radius. For Earth:

$$ g = (6.67 * 10^-11 * 5.97 * 10^24)/(6.37 * 10^6)^2 = 9.8 $$

in N/kg: the same 9.8 m/s² every falling object has. The mass of the falling object does not appear, which is why all objects fall alike.

```check
(number
  (ask "The Moon has mass 7.35 x 10^22 kg and radius 1.74 x 10^6 m. What is g at its surface? Round to the nearest hundredth.")
  (answer 1.62) (within 0.006) (unit "N/kg") (from "6.67 * 10^-11 * 7.35 * 10^22 / (1.74 * 10^6)^2")
  (wrong-if 9.8 "9.8 N/kg is Earth's field. Use the Moon's own mass and radius in g = G M / R^2.")
  (hint "g = G M / R^2.")
  (hint "Top: 4.90 x 10^12. Bottom: 3.03 x 10^12."))
```

```sources
(source "NASA Goddard Space Flight Center, Moon Fact Sheet (NSSDCA): mass 0.07346 x 10^24 kg, radius 1,737.4 km, surface gravity 1.62 m/s²")
```

---

## A worked example

```example
(example
  (problem "Mars has mass 6.42 x 10^23 kg and radius 3.39 x 10^6 m. Find g at its surface.")
  (step "Top: G M = 6.67 x 10^-11 x 6.42 x 10^23 = 4.28 x 10^13.")
  (step "Bottom: R^2 = (3.39 x 10^6)^2 = 1.15 x 10^13.")
  (step "g = 4.28 / 1.15 = 3.7 N/kg.")
  (answer "About 3.7 m/s², a little over a third of Earth's"))
```

```sources
(source "NASA Goddard Space Flight Center, Mars Fact Sheet (NSSDCA): mass 0.64169 x 10^24 kg, radius 3,389.5 km, surface gravity 3.71 m/s²")
```

Now you finish one.

```check
(number
  (ask "A planet has the same mass as Earth but twice its radius. What is g at its surface? Round to the nearest hundredth.")
  (answer 2.45) (within 0.006) (unit "N/kg") (from "9.8 / 2^2")
  (wrong-if 4.9 "Twice the radius gives 1/4 of the field, not 1/2: the radius is squared.")
  (wrong-if 19.6 "A larger radius puts the surface farther from the center, so the field is weaker.")
  (hint "g = G M / R^2: R doubles."))
```

---

## Practice

```check
(choice
  (ask "Why do N/kg and m/s² measure the same thing?")
  (right "A newton is a kg m/s², so N/kg is m/s²")
  (wrong "They do not: one is a force and one is an acceleration"
    "N/kg is force per mass, which by F = ma is an acceleration. 1 N/kg = 1 (kg m/s²)/kg = 1 m/s².")
  (hint "What is a newton in kg, m and s?"))
```

```check
(number
  (ask "A 70 kg astronaut stands on Mars, where g = 3.7 N/kg. What is her weight there?")
  (answer 259) (unit "N") (from "70 * 3.7")
  (wrong-if 18.9 "That divides. Weight = m g.")
  (hint "W = m g."))
```

```check
(choice
  (ask "A planet has twice Earth's mass and twice Earth's radius. How does its surface gravity compare with Earth's?")
  (right "Half of Earth's")
  (wrong "The same as Earth's"
    "Twice the mass doubles g, but twice the radius divides it by 4. 2 / 4 = 1/2.")
  (wrong "Twice Earth's"
    "The radius is squared, so its doubling has the bigger effect.")
  (hint "g = G M / R^2: M x 2, R^2 x 4."))
```

---

So the gravitational field is the force per kilogram at each point, pointing toward the planet, and at a planet's surface it is $g = G M / R^2$.

# Lecture

## A pull across empty space

A planet pulls on things all around it, without touching them. How do
we describe a pull that reaches across empty space?

Physicists use a field: a quantity that has a value at every point in
space.

A weather map of temperatures is a field of numbers, one at each
place. The gravity around a planet is a field of arrows: a size and a
direction at each place.

```figure
(if (< (said) 2)
  (begin
    (mc-planet 160 120 30 "planet")
    (for-range 0 4
      (lambda (i)
        (let* ((d (deg->rad (+ 45 (* 90 i)))) (c (cos d)) (s (sin d))
               (x (+ 160 (* 80 c))) (y (- 120 (* 80 s))))
          (rect (- x 5) (- y 5) 10 10 'grey)
          (arrow x y (- x (* 22 c)) (+ y (* 22 s)) 'ink 2))))
    (text 160 34 "a pull without touching" 'centre 'small 'bold)))
(if (= (said) 1)
  (for-range 0 7
    (lambda (i)
      (for-range 0 5
        (lambda (j) (dot (+ 40 (* 40 i)) (+ 40 (* 40 j)) 'grey))))))
(if (>= (said) 2)
  (begin
    (frame 24 50 120 120 'ink 1)
    (for-range 0 3
      (lambda (i)
        (for-range 0 3
          (lambda (j)
            (text (+ 44 (* 40 i)) (+ 80 (* 35 j)) (+ 12 (* 2 i) (* 3 j)) 'centre 'small)))))
    (text 84 194 "temperature: numbers" 'centre 'small)
    (mc-planet 236 110 14 "")
    (for-range 0 8
      (lambda (i)
        (let* ((d (deg->rad (* 45 i))) (c (cos d)) (s (sin d)))
          (arrow (+ 236 (* 44 c)) (- 110 (* 44 s)) (+ 236 (* 24 c)) (- 110 (* 24 s)) 'ink 1.5))))
    (text 236 194 "gravity: arrows" 'centre 'small)))
```

---

## Force per kilogram

To measure the field at a point, put a mass there. Measure the
gravitational force on it, and divide by the mass: $g = F / m$.

```say
(say "To measure the field at a point, put a mass there. Measure the gravitational force on it, and divide by the mass: g equals F over m.")
```

Near the Earth's surface, a 1 kilogram mass feels 9.8 newtons. A 2
kilogram mass feels 19.6. A 5 kilogram mass feels 49.

The force changes, but the force per kilogram does not: 9.8 newtons
per kilogram each time. The field belongs to the place, not to the
mass you test it with.

```figure
(still (math 160 50 "g = F / m" 24))
(if (>= (said) 1)
  (begin
    (rect 52 92 16 16 'grey) (frame 52 92 16 16 'ink 1)
    (text 60 84 "1 kg" 'centre 'small)
    (arrow 60 108 60 118 'ink 2)
    (text 60 196 "9.8 N" 'centre 'small)
    (rect 149 92 22 22 'grey) (frame 149 92 22 22 'ink 1)
    (text 160 84 "2 kg" 'centre 'small)
    (arrow 160 114 160 134 'ink 2)
    (text 160 196 "19.6 N" 'centre 'small)
    (rect 244 92 32 32 'grey) (frame 244 92 32 32 'ink 1)
    (text 260 84 "5 kg" 'centre 'small)
    (arrow 260 124 260 174 'ink 2)
    (text 260 196 "49 N" 'centre 'small)))
(if (>= (said) 2) (text 160 214 "each: 9.8 N per kg" 'centre 'small 'bold))
```

---

## Two names, one number

The field's unit is newtons per kilogram. And a newton is a kilogram
meter per second squared.

So newtons per kilogram is the same as meters per second squared: an
acceleration. Earth's field, 9.8 newtons per kilogram, is the 9.8
meters per second squared that every falling object has.

So you can read the same number two ways: as the pull on each
kilogram, or as how fast a free object speeds up.

```figure
(still
  (text 160 50 "N/kg" 'centre 'big 'bold)
  (text 160 84 "N = kg m/s^2" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 116 "N/kg = (kg m/s^2) / kg = m/s^2" 'centre 'small 'bold)
    (text 160 140 "9.8 N/kg = 9.8 m/s^2" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 180 "the pull on each kilogram" 'centre 'small)
    (text 160 204 "or the speed-up of a free fall" 'centre 'small)))
```

---

## A picture of the field

Now draw the field around a planet. At each point, an arrow shows the
pull on one kilogram there.

Every arrow points toward the planet's center. So down is a different
direction at different places. Down on one side of the Earth is up on
the other side.

And the arrows shrink with distance. By the inverse-square law, arrows
twice as far from the center are a quarter as long.

```figure
(still
  (mc-planet 160 112 26 "planet")
  (for-range 0 8
    (lambda (i)
      (let* ((d (deg->rad (* 45 i))) (c (cos d)) (s (sin d)))
        (arrow (+ 160 (* 50 c)) (- 112 (* 50 s)) (+ 160 (* 26 c)) (- 112 (* 26 s)) 'ink 2)
        (arrow (+ 160 (* 100 c)) (- 112 (* 100 s)) (+ 160 (* 94 c)) (- 112 (* 94 s)) 'ink 1.5)))))
(if (>= (said) 1) (text 300 200 "down: inward" 'right 'small 'bold))
(if (>= (said) 2)
  (let* ((r (+ 50 (* 30 (- 1 (cos (/ (* 2 pi (seconds)) 8))))))
         (len (* 24 (/ 2500 (* r r))))
         (x (+ 160 (* r 0.94))) (y (- 112 (* r 0.342))))
    (circle x y 4 'warm)
    (arrow x y (- x (* len 0.94)) (+ y (* len 0.342)) 'warm 2)
    (text 24 214 "2 x far: 1/4" 'small 'bold)))
```

---

## The strength at a surface

To find the field's strength, start from Newton's law. The force on a
mass m, at a distance r from the center of a planet of mass M, is G M m
over r squared.

Divide by m, the mass being pulled: $g = G M / r^2$.

```say
(say "Divide by m, the mass being pulled: g equals G M over r squared.")
```

At the surface, r is the planet's radius. So a planet's surface
gravity depends on just two things: its mass, and its size.

```figure
(math 160 56 "F = G M m / r^2" 22)
(if (>= (said) 1) (math 160 110 "g = G M / r^2" 26))
(if (>= (said) 2)
  (begin
    (mc-planet 80 175 30 "")
    (line 80 175 110 175 'warm 2)
    (text 95 170 "R" 'centre 'small 'bold)
    (text 130 168 "mass M, radius R" 'small)
    (text 130 188 "at the surface: r = R" 'small)))
```

---

## A hammer and a feather

Look at what is missing. The mass of the falling object cancelled out.
So the field gives every object the same acceleration.

A hammer and a feather should fall together, if no air slows the
feather. In 1971, on the Moon, the astronaut David Scott tried exactly
this, on camera. They landed at the same moment.

On Earth, the air holds the feather back. Gravity itself does not care
what is falling.

```figure
(still (line 60 190 260 190 'ink 2))
(define t (seconds))
(define u (mc-mod t (if (>= (said) 2) 5 3)))
(define yh (+ 60 (* 125 (min 1 (/ (* u u) (if (>= (said) 2) 1 4))))))
(define yf (if (>= (said) 2) (min 185 (+ 60 (* 25 u))) yh))
(rect 117 (- yh 18) 6 18 'ink)
(rect 111 (- yh 24) 18 7 'ink)
(poly (list 196 (- yf 4) 208 (- yf 18) 204 (- yf 22) 194 (- yf 8)) 'grey)
(line 194 yf 206 (- yf 20) 'ink 1.5)
(text 160 34 "m cancels: the same a for all" 'centre 'small 'bold)
(if (>= (said) 1)
  (text 160 212 (if (>= (said) 2) "Earth: air slows the feather" "the Moon, 1971: no air") 'centre 'small))
```

---

## The Earth, slowly

Try it for the Earth. Its mass is 5.97 times 10 to the 24 kilograms.
Its radius is 6.37 times 10 to the 6 meters.

On top, G times M. 6.67 times 5.97 is about 39.8, and the exponents
add: minus 11 plus 24 is 13. That makes 3.98 times 10 to the 14.

Below, the radius squared. 6.37 squared is about 40.6, and 10 to the 6,
squared, is 10 to the 12. That makes 4.06 times 10 to the 13.

Divide. 3.98 over 4.06 is about 0.98, and 10 to the 14 over 10 to the
13 is 10. So g is about 9.8 newtons per kilogram: the g you know.

```figure
(still (mc-planet 270 72 22 "Earth"))
(text 20 34 "M = 5.97 x 10^24 kg, R = 6.37 x 10^6 m" 'small)
(if (>= (said) 1)
  (begin
    (text 20 66 "G M = 6.67 x 5.97 x 10^(-11+24)" 'small)
    (text 20 86 "= 3.98 x 10^14" 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 20 116 "R^2 = 6.37^2 x 10^12" 'small)
    (text 20 136 "= 4.06 x 10^13" 'small 'bold)))
(if (>= (said) 3)
  (begin
    (text 20 170 "g = 3.98 x 10^14 / 4.06 x 10^13" 'small)
    (text 20 196 "= 9.8 N/kg" 'body 'bold)))
```

---

## Mass against size

Mass and size pull in opposite directions. More mass makes g stronger.
A bigger radius makes it weaker, and the radius is squared.

Mercury has only about half the mass of Mars. But it is also smaller,
so its surface is closer to its center.

The two effects almost exactly cancel. Both planets have a surface
gravity of about 3.7 newtons per kilogram, a little over a third of
Earth's.

So a 20 kilogram rover would weigh about 74 newtons on either one,
instead of 196 newtons on Earth.

```figure
(still
  (mc-planet 90 80 28 "Mercury")
  (mc-planet 230 80 38 "Mars"))
(if (= (said) 0)
  (begin
    (text 160 150 "more mass: stronger g" 'centre 'small)
    (text 160 170 "bigger radius: weaker g" 'centre 'small 'bold)))
(if (>= (said) 1)
  (begin
    (text 90 140 "M: 3.3 x 10^23 kg" 'centre 'small)
    (text 90 158 "R: 2,440 km" 'centre 'small)
    (text 230 140 "M: 6.4 x 10^23 kg" 'centre 'small)
    (text 230 158 "R: 3,390 km" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 90 186 "g: 3.7 N/kg" 'centre 'small 'bold)
    (text 230 186 "g: 3.7 N/kg" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 212 "20 kg rover: 74 N, not 196 N" 'centre 'small))
```

---

## In short

The gravitational field is the force per kilogram at each point. It
points toward the planet's center.

At a planet's surface, g is G M over R squared. It depends on the
planet's mass and radius, never on the mass that falls.

Next, you practice.

```figure
(still (math 160 56 "g = F / m" 24))
(if (>= (said) 1) (math 160 120 "g = G M / R^2" 26))
(text 160 180 "toward the center" 'centre 'body 'bold)
```

```sources
(source "NASA, Apollo 15 hammer and feather drop on the Moon (1971)")
(source "NASA Planetary Fact Sheets (NSSDCA): Mercury and Mars")
```
