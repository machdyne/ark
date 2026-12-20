# Forces at angles

```lesson
(objective "Find the net force of forces at angles by adding their components.")
(standards "HS-PS2-1" "HSG-SRT.C.8")
(minutes 30)
```

You can add forces that point in any directions, by splitting each into components and adding those.

A force at an angle does two things at once. A rope pulling a sled at 30° above level pulls it forward and lifts it a little. Its components, found with sine and cosine, give each part:

$$ F_x = F cos(theta) $$

$$ F_y = F sin(theta) $$

```figure
(define th (slider 'th 0 60 30 "Rope angle (°)" 5))
(define F 100)
(define fx (* F (cos (deg->rad th))))
(define fy (* F (sin (deg->rad th))))
(line 10 170 310 170 'ink 2)
(rect 70 140 60 30 'paper)
(frame 70 140 60 30 'ink 2)
(mc-vec 100 155 (* 1.2 F) th 'ink "100 N")
(if (> th 0) (angle-mark 100 155 30 0 th))
(arrow 100 155 (+ 100 (* 1.2 fx)) 155 'cool 1.5)
(if (> fy 1) (arrow (+ 100 (* 1.2 fx)) 155 (+ 100 (* 1.2 fx)) (- 155 (* 1.2 fy)) 'cool 1.5))
(rect 196 186 120 34 'paper)
(text 200 200 (string-append "forward: " (fmt fx 1) " N") 'small)
(text 200 216 (string-append "up: " (fmt fy 1) " N") 'small)
(caption "Dashed: the rope's components, to scale")
```

```check
(number
  (ask "The rope pulls with 100 N at 30°. What is the forward component? Round to the nearest tenth.")
  (answer 86.6) (within 0.06) (unit "N") (from "100 * cos(30 * pi / 180)")
  (wrong-if 50 "That is the upward component, 100 sin(30°). Forward is next to the angle: use the cosine.")
  (wrong-if 100 "Only part of the pull is forward, because the rope is tilted up.")
  (hint "F_x = F cos(theta)."))
```

---

## A tilted pull changes the normal force

The rope's upward component helps hold the sled up, so the snow needs to push up less. For a 20 kg sled pulled at 30° with 100 N:

$$ F_N + 50 = 20 * 9.8 $$

so the normal force is 196 - 50 = 146 N, not 196 N.

```check
(number
  (ask "A 15 kg box is pulled with 80 N at 40° above level. What is the normal force from the floor? Round to the nearest newton.")
  (answer 96) (within 0.6) (unit "N") (from "15 * 9.8 - 80 * sin(40 * pi / 180)")
  (wrong-if 147 "That is the box's weight. The rope's upward part, 80 sin(40°) = 51.4 N, holds some of it up.")
  (wrong-if 86 "That subtracts the forward part, 80 cos(40°). The upward part uses the sine.")
  (hint "Upward component: 80 sin(40°) = 51.4 N.")
  (hint "F_N = 147 - 51.4."))
```

---

## Adding forces by components

To find the net force of several forces at angles:

1. Split each force into its x and y components (with signs).
2. Add all the x components, and separately all the y components.
3. Join the two sums with the Pythagorean theorem.

Two dogs pull a sled. One pulls 60 N east. The other pulls 80 N north. The sums are 60 N east and 80 N north, so the net force is $sqrt(60^2 + 80^2) = 100$ N.

```check
(number
  (ask "Forces of 30 N at 0° and 30 N at 90° act on a crate. What is the size of the net force? Round to the nearest tenth.")
  (answer 42.4) (within 0.06) (unit "N") (from "sqrt(30^2 + 30^2)")
  (wrong-if 60 "The forces are at a right angle, so their sizes do not simply add.")
  (hint "x sum 30 N, y sum 30 N."))
```

---

## A worked example

```example
(example
  (problem "Two ropes pull a boat: 200 N at 30° north of east and 200 N at 30° south of east. Find the net force.")
  (step "Rope 1: x = 200 cos(30°) = 173.2 N; y = +200 sin(30°) = +100 N.")
  (step "Rope 2: x = 173.2 N; y = -100 N.")
  (step "Sums: x = 346.4 N; y = 0 N.")
  (answer "346 N east"))
```

Now you finish one.

```check
(number
  (ask "Two ropes pull a crate: 100 N at 60° north of east and 100 N at 60° south of east. What is the net force? Round to the nearest newton.")
  (answer 100) (within 0.6) (unit "N") (from "2 * 100 * cos(60 * pi / 180)")
  (wrong-if 200 "Each rope pulls partly north and partly south; those parts cancel. Only the east parts add: 2 x 100 cos(60°).")
  (wrong-if 173 "That adds the north-south parts. They cancel; add the east parts, each 100 cos(60°) = 50 N.")
  (hint "The y parts cancel.")
  (hint "x: 2 x 100 cos(60°)."))
```

---

## Practice

```check
(number
  (ask "A child pulls a wagon with 40 N at 25° above level. What is the forward component? Round to the nearest tenth.")
  (answer 36.3) (within 0.06) (unit "N") (from "40 * cos(25 * pi / 180)")
  (wrong-if 16.9 "That is the upward part, 40 sin(25°). Forward uses the cosine.")
  (hint "40 cos(25°)."))
```

```check
(choice
  (ask "You pull a heavy box with a rope. Tilting the rope a little upward instead of pulling level does what to the friction on the box?")
  (right "It reduces it, because the upward pull lowers the normal force")
  (wrong "It raises it, because the rope pulls harder"
    "The upward part of the pull lifts some of the box's weight, so the floor pushes up less. Friction, mu F_N, falls with the normal force.")
  (wrong "Nothing: friction depends only on the box's mass"
    "Friction depends on the normal force, which here is less than the weight.")
  (hint "Friction = mu F_N. What happens to F_N?"))
```

```check
(number
  (ask "Three forces act on a ring: 50 N east, 20 N west and 40 N north. What is the size of the net force?")
  (answer 50) (unit "N") (from "sqrt((50 - 20)^2 + 40^2)")
  (wrong-if 110 "Adding all the sizes ignores the directions. x: 50 - 20 = 30 N; y: 40 N.")
  (wrong-if 70 "That adds 30 and 40. They are at a right angle: use the Pythagorean theorem.")
  (hint "x sum: 30 N. y sum: 40 N."))
```

---

So forces at angles add by components: sum the x parts and the y parts separately, then join them with the Pythagorean theorem.

# Lecture

## Two jobs at once

Pull a sled with a rope tilted up at an angle. Your one pull does two
jobs at once.

Part of it drags the sled forward. Part of it lifts the sled, a
little.

Splitting a force into those two parts, one along x and one along y,
is called finding its components. Once every force is in components,
forces at any angle add like plain numbers.

```figure
(define th 40)
(define fx (* 100 (cos (deg->rad th))))
(define fy (* 100 (sin (deg->rad th))))
(still
  (line 20 170 300 170 'ink 2)
  (rect 70 140 60 30 'paper)
  (frame 70 140 60 30 'ink 2))
(mc-vec 100 155 (* 1.2 100) th 'ink "100 N")
(angle-mark 100 155 30 0 th "40°")
(if (>= (said) 1)
  (begin
    (arrow 100 155 (+ 100 (* 1.2 fx)) 155 'cool 2)
    (arrow (+ 100 (* 1.2 fx)) 155 (+ 100 (* 1.2 fx)) (- 155 (* 1.2 fy)) 'cool 2)
    (text 146 192 "forward" 'centre 'small)
    (text 200 120 "up" 'small)))
(if (>= (said) 2) (text 300 40 "x and y: components" 'right 'small 'bold))
```

---

## A right triangle

The force is the long side of a right triangle. Its components are the
two short sides.

The side next to the angle is the x component: $F_x = F cos(theta)$.

```say
(say "The side next to the angle is the x component: F x equals F times the cosine of theta.")
```

The side across from the angle is the y component: $F_y = F sin(theta)$.

```say
(say "The side across from the angle is the y component: F y equals F times the sine of theta.")
```

For 100 newtons at 40 degrees: 100 times cos 40 is 76.6 newtons
forward. And 100 times sin 40 is 64.3 newtons up.

```figure
(still
  (line 60 180 160 180 'grey 1)
  (line 160 180 160 96 'grey 1)
  (arrow 60 180 160 96 'ink 2.5)
  (angle-mark 60 180 30 0 40 "40°")
  (text 96 128 "F" 'right 'body 'bold))
(if (>= (said) 1)
  (begin
    (line 60 180 160 180 'cool 2.5)
    (text 110 198 "F_x" 'centre 'small)
    (math 245 70 "F_x = F cos(theta)" 16)))
(if (>= (said) 2)
  (begin
    (line 160 180 160 96 'cool 2.5)
    (text 168 142 "F_y" 'small)
    (math 245 110 "F_y = F sin(theta)" 16)))
(if (>= (said) 3)
  (begin
    (text 300 160 "F_x = 76.6 N" 'right 'small 'bold)
    (text 300 178 "F_y = 64.3 N" 'right 'small 'bold)))
```

---

## Which is which?

Mixing up sine and cosine is the usual mistake. There is a quick
check.

Turn the angle down to zero. The rope is level, and the whole pull is
forward. Cos 0 is 1, so F x is all of F.

Turn it up to 90 degrees. The rope points straight up, and the whole
pull lifts. Sin 90 is 1.

In between, the pull is shared. More angle: less forward, more lift.

```figure
(define th (if (= (said) 1) 0 (if (= (said) 2) 90 (if (>= (said) 3) (- 45 (* 45 (cos (/ (* 2 pi (seconds)) 8)))) 40))))
(define fx (* 100 (cos (deg->rad th))))
(define fy (* 100 (sin (deg->rad th))))
(still
  (line 20 180 300 180 'ink 2)
  (rect 60 150 60 30 'paper)
  (frame 60 150 60 30 'ink 2))
(mc-vec 90 165 100 th 'ink)
(if (> fx 1) (arrow 90 165 (+ 90 fx) 165 'cool 2))
(if (> fy 1) (arrow (+ 90 fx) 165 (+ 90 fx) (- 165 fy) 'cool 2))
(text 300 40 (string-append "angle: " (fmt th 0) "°") 'right 'small 'bold)
(text 300 60 (string-append "forward: " (fmt fx 1) " N") 'right 'small)
(text 300 80 (string-append "up: " (fmt fy 1) " N") 'right 'small)
```

---

## The lift helps

The up component matters. A 25 kilogram sled sits on level snow. Its
weight is 25 times 9.8: 245 newtons.

Pull it with 120 newtons at 30 degrees. The up part is 120 times sin
30: 60 newtons. The rope now holds up some of the sled.

Up and down still balance, so the snow pushes up less: 245 minus 60 is
185 newtons. That is the normal force.

Less normal force means less friction. That is one reason a rope tilted
up a little can make a heavy load easier to drag.

```figure
(still
  (rect 134 104 32 32 'paper)
  (frame 134 104 32 32 'ink 2)
  (circle 150 120 2.5 'ink))
(mc-vec 150 120 73.5 270 'ink "weight 245 N")
(if (>= (said) 1)
  (begin
    (mc-vec 150 120 36 30 'ink "rope 120 N")
    (arrow 181 120 181 102 'cool 2)
    (text 188 118 "60 N" 'small)))
(if (>= (said) 2) (mc-vec 144 120 55.5 90 'ink "F_N 185 N"))
(if (>= (said) 2) (text 24 120 "245 - 60 = 185" 'small))
(if (>= (said) 3) (text 300 36 "less F_N: less friction" 'right 'small 'bold))
```

---

## The recipe

Now take several forces, at any angles. The recipe has three steps.

First, split each force into x and y components, with signs: east and
north are plus, west and south are minus.

Second, add all the x components, and separately all the y
components. Along each line, they are just numbers.

Third, join the two sums with the Pythagorean theorem.

```figure
(still (text 160 40 "forces at any angles" 'centre 'body 'bold))
(if (>= (said) 1) (text 40 84 "1  split each into x and y" 'body))
(if (>= (said) 2) (text 40 120 "2  add the x's; add the y's" 'body))
(if (>= (said) 3)
  (begin
    (text 40 156 "3  join them:" 'body)
    (math 170 194 "F = sqrt(F_x^2 + F_y^2)" 18)))
```

---

## An example, slowly

Two ropes pull a crate. One pulls 100 newtons east. The other pulls 50
newtons at 60 degrees north of east.

Split them. The first is all x: 100. The second has x equal to 50 cos
60, which is 25, and y equal to 50 sin 60, about 43.3.

Add. The x sum is 100 plus 25: 125 newtons. The y sum is 43.3 newtons.

Join them: the square root of 125 squared plus 43.3 squared. That is
about 132 newtons. Less than 150, since the ropes don't pull the same
way.

```figure
(still
  (rect 66 186 28 28 'paper)
  (frame 66 186 28 28 'ink 2))
(mc-vec 80 200 100 0 'ink)
(text 140 214 "100 N" 'centre 'small)
(mc-vec 80 200 50 60 'ink "50 N")
(if (>= (said) 1) (text 24 40 "x: 100 and 25    y: 0 and 43.3" 'small))
(if (>= (said) 2) (text 24 60 "sums: x = 125 N, y = 43.3 N" 'small))
(if (>= (said) 2)
  (begin
    (arrow 180 200 205 200 'cool 2)
    (arrow 205 200 205 156.7 'cool 2)))
(if (>= (said) 3)
  (begin
    (arrow 80 200 205 156.7 'warm 2.5)
    (text 24 84 "sqrt(125^2 + 43.3^2) = 132 N" 'small 'bold)))
```

---

## A wire never quite straight

Components explain something odd. Hang a 20 newton picture from the
middle of a wire, and pull the wire nearly straight.

Each half tilts up only 10 degrees. Only its up component holds the
picture, so each half must give 10 newtons up.

So the pull in each half, T, times sin 10 degrees, is 10. Sin 10 is
only about 0.17, so T is about 58 newtons: nearly three times the
picture's weight.

The straighter the wire, the harder it must pull. A loaded wire can
never be pulled perfectly straight.

```figure
(define a (if (>= (said) 3) (+ 17.5 (* 12.5 (cos (/ (* 2 pi (seconds)) 8)))) 10))
(define sag (+ 80 (* 120 (tan (deg->rad a)))))
(define T (/ 10 (sin (deg->rad a))))
(still
  (rect 34 60 6 140 'grey)
  (rect 280 60 6 140 'grey))
(line 40 80 160 sag 'ink 1.5)
(line 160 sag 280 80 'ink 1.5)
(rect 140 (+ sag 8) 40 30 'paper)
(frame 140 (+ sag 8) 40 30 'ink 1.5)
(line 160 sag 160 (+ sag 8) 'ink 1)
(text 300 40 (string-append "tilt: " (fmt a 0) "°") 'right 'small)
(if (>= (said) 1) (text 24 40 "each half: 10 N up" 'small))
(if (>= (said) 2) (text 160 214 (string-append "T = 10 / sin " (fmt a 0) "° = " (fmt T 0) " N") 'centre 'body 'bold))
```

---

## In short

A force at an angle has components: F cos theta along x, next to the
angle, and F sin theta along y.

To add forces at angles, add the x parts, add the y parts, and join
the sums with the Pythagorean theorem.

Check your sine and cosine at zero and 90 degrees. Now you practice.

```figure
(math 160 50 "F_x = F cos(theta)" 20)
(math 160 90 "F_y = F sin(theta)" 20)
(if (>= (said) 1) (text 160 150 "add x's, add y's, then join" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 190 "0°: all x    90°: all y" 'centre 'small))
```
