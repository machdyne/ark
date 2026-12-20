# The inverse-square law

```lesson
(objective "Predict how the force of gravity changes with distance by the inverse-square law.")
(standards "HS-PS2-4")
(minutes 20)
(keywords "inverse-square law")
```

You can predict how much weaker gravity gets as you move away from a planet, without computing the whole formula.

In $F = G m_1 m_2 / r^2$, the distance is squared in the bottom. So the force follows an **inverse-square law**: it changes as 1 over the square of the distance.

- Twice as far: $1/2^2 = 1/4$ of the force.
- Three times as far: $1/3^2 = 1/9$.
- Half as far: $2^2 = 4$ times the force.

```check
(choice
  (ask "Two masses are moved twice as far apart. What happens to the gravitational force between them?")
  (right "It becomes 1/4 as large")
  (wrong "It becomes 1/2 as large"
    "The distance is squared in the formula. Twice the distance gives 2² = 4 times the bottom, so 1/4 of the force.")
  (wrong "It stays the same, because the masses are the same"
    "The masses are the same, but the force also depends on the distance between them.")
  (hint "Square the change in distance."))
```

---

## Measured from the center

For a planet, $r$ is measured from the planet's center, not from its surface. Standing on Earth you are already one Earth radius, 6,370 km, from the center. To be twice as far, you would need to be 6,370 km above the surface.

Move the slider: the distance from Earth's center, in Earth radii, and the pull on an object compared with its weight at the surface.

```figure
(define x (slider 'x 1 5 2 "r (Earth radii)" 0.5))
(graph 50 30 250 160 0 5 0 1.2)
(graph-axes 1 0.2 "r / R" "F / F surface")
(line (gx 1) (gy 0) (gx 1) (gy 1.2) 'grey 1)
(text (gx 0.5) (gy 0.5) "inside" 'centre 'tiny)
(text (gx 0.5) (gy 0.4) "Earth" 'centre 'tiny)
(plot (lambda (r) (if (< r 1) 2 (/ 1 (* r r)))) 'ink 2)
(plot-point x (/ 1 (* x x)) 'warm)
(caption (string-append "at " (fmt x 1) " R the pull is " (fmt (/ 1 (* x x)) 3) " of the surface value"))
```

```check
(number
  (ask "A space probe is 3 Earth radii from Earth's center. Its weight at the surface would be 900 N. How hard does Earth pull on it there?")
  (answer 100) (unit "N") (from "900 / 3^2")
  (wrong-if 300 "That divides by 3. The force falls as the square of the distance: divide by 9.")
  (wrong-if 225 "That uses 2 radii, the height above the surface. Distances are measured from Earth's center: 3 radii.")
  (hint "Divide by 3²."))
```

---

## A worked example

```example
(example
  (problem "The International Space Station flies about 400 km above Earth's surface. Compare Earth's pull on it with the pull at the surface.")
  (step "Distance from the center: 6,370 km + 400 km = 6,770 km.")
  (step "Ratio of distances: 6,770 / 6,370 = 1.063.")
  (step "Ratio of forces: 1 / 1.063² = 0.885.")
  (answer "About 89% of the surface pull: gravity is still strong there"))
```

```sources
(source "NASA, International Space Station facts and figures: altitude about 400 km (250 miles)")
```

Now you finish one.

```check
(number
  (ask "An object is 1,000 km above Earth's surface. What fraction of its surface weight does it have there? Round to the nearest hundredth.")
  (answer 0.75) (within 0.006) (from "(6370 / 7370)^2")
  (wrong-if 0.86 "That is 6,370 / 7,370 without squaring. The force goes as 1 over the distance squared.")
  (hint "r = 6,370 + 1,000 = 7,370 km.")
  (hint "(6,370 / 7,370)²."))
```

---

## Practice

```check
(number
  (ask "Two asteroids attract with 80 N. They drift to half their distance apart. What is the force now?")
  (answer 320) (unit "N") (from "80 * 2^2")
  (wrong-if 160 "Half the distance gives 4 times the force, because the distance is squared.")
  (wrong-if 20 "Closer means stronger, not weaker.")
  (hint "Half the distance: multiply by 2²."))
```

```check
(number
  (ask "By what factor does the force of gravity change when the distance is made 10 times larger?")
  (answer 0.01) (within 0.0001) (from "1 / 10^2")
  (wrong-if 0.1 "That divides by 10. Divide by 10², 100.")
  (hint "1 / 10²."))
```

```check
(choice
  (ask "An astronaut is 4 Earth radii from Earth's center. Does Earth's gravity still pull on her?")
  (right "Yes, with 1/16 of the pull at the surface")
  (wrong "No: gravity stops above the atmosphere"
    "Gravity reaches out with no end, getting weaker as 1/r^2. It holds the Moon, far beyond 4 Earth radii.")
  (wrong "Yes, with 1/4 of the pull at the surface"
    "Four times as far gives 1/4², which is 1/16, not 1/4.")
  (hint "1 / 4²."))
```

---

So by the inverse-square law, gravity weakens as 1 over the distance squared, measured from the center: twice as far, a quarter of the force.

# Lecture

## Why a square?

You have seen that gravity falls with the distance squared. Here is
one way to picture why.

Think of the pull spreading out from a mass in every direction, the
way light spreads from a bulb. At some distance, it passes through one
patch.

At twice the distance, the same spread covers a patch twice as wide
and twice as tall: four times the area. So each part gets a quarter.

At three times the distance, it covers nine times the area, and each
part gets a ninth.

```figure
(still
  (circle 40 120 6 'grey)
  (ring 40 120 6 'ink 1))
(if (>= (said) 1)
  (begin
    (line 40 120 220 90 'grey 1)
    (line 40 120 220 150 'grey 1)
    (frame 90 110 20 20 'ink 1.5)
    (text 100 170 "r" 'centre 'small)
    (text 100 196 "1" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (frame 140 100 40 40 'ink 1.5)
    (line 160 100 160 140 'ink 1)
    (line 140 120 180 120 'ink 1)
    (text 160 170 "2r" 'centre 'small)
    (text 160 196 "1/4 each" 'centre 'small 'bold)))
(if (>= (said) 3)
  (begin
    (frame 190 90 60 60 'ink 1.5)
    (line 210 90 210 150 'ink 1) (line 230 90 230 150 'ink 1)
    (line 190 110 250 110 'ink 1) (line 190 130 250 130 'ink 1)
    (text 220 170 "3r" 'centre 'small)
    (text 240 196 "1/9 each" 'centre 'small 'bold)))
```

---

## A shortcut

This gives you a shortcut. To compare two distances, you need neither
G nor the masses. Only the ratio of the distances matters.

Multiply the distance by some number. Square that number, and divide
the force by it.

Twice as far: divide by 4. Ten times as far: divide by 100. Half as
far: divide by a quarter, which means multiply by 4.

```figure
(still (text 160 40 "distance x n: force / n^2" 'centre 'body 'bold))
(if (>= (said) 1) (text 60 84 "distance" 'centre 'small))
(if (>= (said) 1) (text 230 84 "force" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 60 114 "x 2" 'centre 'body) (text 230 114 "/ 4" 'centre 'body)
    (text 60 144 "x 10" 'centre 'body) (text 230 144 "/ 100" 'centre 'body)
    (text 60 174 "x 1/2" 'centre 'body) (text 230 174 "x 4" 'centre 'body 'bold)
    (arrow 100 110 190 110 'grey 1)
    (arrow 100 140 190 140 'grey 1)
    (arrow 100 170 190 170 'grey 1)))
```

---

## From the center

One catch. For a planet, the distance is measured from its center.

Standing on the ground, you are already one Earth radius from the
center: 6,370 kilometers.

To be twice as far, you would have to rise 6,370 kilometers above the
ground. A mountain, or a plane, barely changes your distance at all.

```figure
(still (mc-planet 110 150 50 "Earth"))
(circle 110 100 4 'warm)
(if (>= (said) 1)
  (begin
    (line 110 150 110 100 'ink 1.5)
    (text 170 130 "1 R = 6,370 km" 'small)))
(if (>= (said) 2)
  (begin
    (line 110 100 110 50 'warm 1.5)
    (circle 110 50 4 'warm)
    (text 170 56 "2 R: 6,370 km up" 'small 'bold)
    (text 170 200 "a plane: 10 km up" 'small)))
```

---

## An example, slowly

A satellite weighs 1,200 newtons on the ground. It is lifted to 6,370
kilometers above the surface. How hard does the Earth pull on it now?

Distance from the center first. 6,370 plus 6,370 is 12,740
kilometers: 2 Earth radii.

Twice as far: divide by 2 squared, which is 4. The pull is 300
newtons.

A common slip is to use the height as the distance. That gives 1
radius, and no change at all. Always add the radius.

```figure
(text 24 36 "on the ground: 1,200 N" 'body)
(if (>= (said) 1) (text 24 66 "r = 6,370 + 6,370 = 2 R" 'body))
(if (>= (said) 2) (text 24 96 "1,200 / 2^2 = 300 N" 'body 'bold))
(if (>= (said) 3) (text 24 136 "height is not r: add the radius" 'small))
(if (>= (said) 2)
  (begin
    (rect 60 160 30 40 'grey)
    (frame 60 160 30 40 'ink 1)
    (text 75 214 "1,200" 'centre 'small)
    (rect 160 190 30 10 'grey)
    (frame 160 190 30 10 'ink 1)
    (text 175 214 "300" 'centre 'small)))
```

---

## Floating, but not weightless

The International Space Station flies about 400 kilometers up: 6,770
kilometers from the Earth's center.

That ratio, 6,770 over 6,370, is about 1.06. Squared, it is
about 1.13. So the pull up there is about 89 percent of the pull on
the ground.

Then why do astronauts float? Not because gravity is gone. The station
and everyone in it are falling round the Earth together, so nothing
presses on anything.

```figure
(still
  (arc 160 300 140 30 150 'ink 2)
  (text 160 214 "Earth" 'centre 'small))
(define a (+ 1.2 (* 0.7 (mc-mod (/ (seconds) 8) 1))))
(define sx (+ 160 (* 149 (cos a))))
(define sy (- 300 (* 149 (sin a))))
(rect (- sx 8) (- sy 3) 16 6 'ink)
(text 24 40 "400 km up" 'small)
(if (>= (said) 1) (text 300 40 "pull: about 89%" 'right 'small 'bold))
(if (>= (said) 2) (text 300 60 "falling round together" 'right 'small))
```

```sources
(source "NASA, International Space Station facts and figures")
```

---

## The whole curve

Here is the whole picture as a graph. Along the bottom: the distance
from the center, in Earth radii. Up the side: the pull, as a part of
the pull at the surface.

Close in, it falls steeply. From 1 radius to 2, three quarters of the
pull is gone.

Far out, it flattens, but it never reaches zero. Gravity has no edge.

```figure
(define x (+ 3.5 (* 2.5 (sin (/ (* 2 pi (seconds)) 10)))))
(still
  (graph 60 40 230 140 1 6 0 1)
  (graph-axes 1 0.5 "r / R" "F")
  (plot (lambda (r) (/ 1 (* r r))) 'ink 2))
(if (>= (said) 1)
  (begin
    (plot-point 1 1 'warm)
    (plot-point 2 0.25 'warm)
    (text (gx 2.2) (gy 0.5) "1 to 1/4" 'small)))
(if (>= (said) 2)
  (begin
    (plot-point x (/ 1 (* x x)) 'cool)
    (text 300 34 (string-append "r = " (fmt x 1) " R: " (fmt (/ 1 (* x x)) 3)) 'right 'small)))
```

---

## Not only gravity

Gravity is not the only thing that spreads out like this. Light from a
small lamp does too.

Move twice as far from a bare bulb, and its light on a page is a
quarter as bright. It is the same picture: the light spreads over four
times the area.

Later you will meet the electric force between charges. It follows the
same rule.

```figure
(still
  (circle 40 120 8 'accent)
  (ring 40 120 8 'ink 1))
(if (>= (said) 1)
  (begin
    (line 120 100 120 140 'ink 3)
    (line 200 100 200 140 'ink 3)
    (text 120 164 "d" 'centre 'small)
    (text 200 164 "2d" 'centre 'small)
    (rect 112 150 16 40 'grey)
    (text 120 210 "1" 'centre 'small 'bold)
    (rect 192 180 16 10 'grey)
    (text 200 210 "1/4" 'centre 'small 'bold)))
(if (>= (said) 2) (text 300 40 "electric force: 1/r^2 too" 'right 'small))
```

---

## In short

Gravity follows an inverse-square law. Twice as far: a quarter of the
pull.

For a planet, measure from its center, not from the ground.

Compare distances with a ratio, squared. Now you practice.

```figure
(text 160 60 "F goes as 1/r^2" 'centre 'big 'bold)
(if (>= (said) 1) (text 160 130 "r: from the center" 'centre 'body))
(if (>= (said) 2) (text 160 180 "x 2 far: 1/4 the pull" 'centre 'body 'bold))
```
