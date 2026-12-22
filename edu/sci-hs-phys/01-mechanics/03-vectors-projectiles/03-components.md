# Components

```lesson
(objective "Split a vector into perpendicular components with sine and cosine, and put components back together.")
(standards "HSG-SRT.C.8")
(minutes 30)
(keywords "component (of a vector)" "sine (of an angle)" "cosine (of an angle)")
```

You can split any vector into an east part and a north part, and join such parts back into one vector.

Any vector in a plane is the resultant of two vectors at right angles: one along x (east) and one along y (north). These two are its **components**. A displacement of 5 m at about 53° is the same trip as 3 m east followed by 4 m north.

```figure
(define m (slider 'm 1 7 5 "Magnitude" 0.5))
(define d (slider 'd 0 90 37 "Angle (°)" 1))
(define ax (* m (cos (deg->rad d))))
(define ay (* m (sin (deg->rad d))))
(grid 20 20 14 10 20 'grey)
(if (> ax 0.1) (arrow 60 200 (+ 60 (* 20 ax)) 200 'cool 1.5))
(if (> ay 0.1) (arrow (+ 60 (* 20 ax)) 200 (+ 60 (* 20 ax)) (- 200 (* 20 ay)) 'cool 1.5))
(mc-vec 60 200 (* 20 m) d 'ink)
(if (> d 3) (angle-mark 60 200 26 0 d))
(rect 186 26 110 34 'paper)
(text 190 40 (string-append "x part: " (fmt ax 2)) 'small)
(text 190 56 (string-append "y part: " (fmt ay 2)) 'small)
(caption "1 square = 1 unit; dashed: the components")
```

```check
(choice
  (ask "Set the angle to 0°. What are the components?")
  (right "The x component is the whole vector, and the y component is 0")
  (wrong "Both components are half the vector"
    "At 0° the vector points straight along x. Nothing of it points north, so the y component is 0 and the x component is all of it.")
  (wrong "Both are 0"
    "The vector still has its length. Pointing east, all of it is in the x direction.")
  (hint "Where does the arrow point at 0°?"))
```

---

## Sine and cosine

The vector and its components make a right triangle, with the vector as the long side, the hypotenuse. For an angle $theta$ in a right triangle:

- the **cosine** of $theta$ is the side next to the angle divided by the hypotenuse;
- the **sine** of $theta$ is the side opposite the angle divided by the hypotenuse.

They depend only on the angle, not on the triangle's size. A calculator gives them, set to degrees. Some values: cos 60° and sin 30° are both 0.5.

```sources
(source "OpenStax, Algebra and Trigonometry 2e (2021), section 7.2: right triangle trigonometry")
```

```check
(number
  (ask "A right triangle has a hypotenuse of 10 cm. The side opposite angle theta is 6 cm. What is the sine of theta?")
  (answer 0.6) (from "6 / 10")
  (wrong-if 1.67 "That is hypotenuse over opposite. The sine is opposite divided by hypotenuse, so it is never more than 1.")
  (wrong-if 0.8 "0.8 is the cosine here, the side next to the angle (8 cm) over the hypotenuse.")
  (hint "Sine = opposite / hypotenuse."))
```

---

## Finding components

The x component is next to the angle and the y component is opposite it. So, for a vector of magnitude $A$ at angle $theta$ from the x axis:

$$ A_x = A cos(theta) $$

$$ A_y = A sin(theta) $$

A velocity of 20 m/s at 30° has an x component of 20 x cos 30° = 17.3 m/s and a y component of 20 x sin 30° = 10 m/s.

```check
(number
  (ask "A displacement is 8 m at 60° from east. What is its x (east) component? Round to the nearest tenth.")
  (answer 4) (within 0.06) (unit "m") (from "8 * cos(60 * pi / 180)")
  (wrong-if 6.9 "That is 8 sin(60°), the north component. The east component is next to the angle: use the cosine.")
  (wrong-if 8 "Only part of the vector points east. Multiply 8 by cos(60°) = 0.5.")
  (hint "A_x = A cos(theta).")
  (hint "cos(60°) = 0.5."))
```

```check
(number
  (ask "And its y (north) component? Round to the nearest tenth.")
  (answer 6.9) (within 0.06) (unit "m") (from "8 * sin(60 * pi / 180)")
  (wrong-if 4 "That is the east component, 8 cos(60°). The north side is opposite the angle: use the sine.")
  (hint "A_y = A sin(theta).")
  (hint "sin(60°) is about 0.866."))
```

---

## Putting components back together

Given the components, the magnitude comes from the Pythagorean theorem, and the angle from its tangent, which is the opposite side divided by the side next to the angle:

$$ A = sqrt(A_x^2 + A_y^2) $$

$$ tan(theta) = A_y / A_x $$

Components of 3 m and 4 m give $A = 5$ m, and $tan(theta) = 4/3$, so $theta$ is about 53°, using the inverse tangent key on a calculator.

```check
(number
  (ask "A velocity has components 5 m/s east and 12 m/s north. What is its magnitude?")
  (answer 13) (unit "m/s") (from "sqrt(5^2 + 12^2)")
  (wrong-if 17 "The components are at a right angle, so they do not simply add. Use the Pythagorean theorem.")
  (hint "sqrt(25 + 144)."))
```

---

## A worked example

```example
(example
  (problem "A ball is kicked at 15 m/s, 40° above the ground. Find the horizontal and vertical components of its velocity.")
  (step "Horizontal is next to the angle: v_x = 15 cos(40°) = 15 x 0.766 = 11.5 m/s.")
  (step "Vertical is opposite the angle: v_y = 15 sin(40°) = 15 x 0.643 = 9.6 m/s.")
  (step "Check: sqrt(11.5² + 9.6²) = 15.0 m/s, the speed we started with.")
  (answer "11.5 m/s across and 9.6 m/s up"))
```

Now you finish one.

```check
(number
  (ask "A ball is thrown at 10 m/s, 25° above the ground. What is the vertical component of its velocity? Round to the nearest tenth.")
  (answer 4.2) (within 0.06) (unit "m/s") (from "10 * sin(25 * pi / 180)")
  (wrong-if 9.1 "That is the horizontal component, 10 cos(25°). Vertical is opposite the angle: use the sine.")
  (hint "v_y = v sin(theta)."))
```

---

## Practice

```check
(number
  (ask "A plane flies 200 km at 45° north of east. How far north does it get? Round to the nearest kilometer.")
  (answer 141) (within 0.6) (unit "km") (from "200 * sin(45 * pi / 180)")
  (wrong-if 100 "That is half of 200. At 45° the factor is sin(45°), about 0.707, not 0.5.")
  (hint "North is opposite the angle from east.")
  (hint "200 x sin(45°)."))
```

```check
(choice
  (ask "A vector's angle grows from 10° to 80°, with the same magnitude. What happens to its components?")
  (right "The x component shrinks and the y component grows")
  (wrong "Both grow"
    "The magnitude stays the same, so as one component grows, the other must shrink. Turning toward north moves length from x to y.")
  (wrong "The x component grows and the y component shrinks"
    "Turning toward 90° points the vector more north, so its y part grows. Use the sliders to see.")
  (hint "At 90° the vector points straight north."))
```

```check
(number
  (ask "A displacement has components -6 m (west) and 8 m (north). What is its magnitude?")
  (answer 10) (unit "m") (from "sqrt((-6)^2 + 8^2)")
  (wrong-if 2 "That adds -6 and 8. The components are at a right angle: use the Pythagorean theorem. Squaring removes the minus sign.")
  (hint "sqrt(36 + 64)."))
```

---

So a vector's components are $A cos(theta)$ along x and $A sin(theta)$ along y, and the Pythagorean theorem puts them back into one vector.

# Lecture

## One arrow into two

In the last lesson, you added two arrows at a right angle and got one
arrow, the resultant. Now go the other way.

Here is a single displacement: 5 meters, at about 53 degrees from east.
How far east did it take you? And how far north?

Walk along the grid instead: 3 meters east, then 4 meters north. You
end at the same place, so it is the same trip.

Those two parts, one along x and one along y, are the vector's
components. Every vector on a flat page can be split this way.

```figure
(still (grid 30 20 9 6 30 'grey))
(define p (mc-mod (seconds) 8))
(if (= (said) 0)
  (begin
    (rect 90 92 140 22 'paper)
    (text 160 108 "one arrow into two?" 'centre 'body 'bold)))
(if (>= (said) 1)
  (begin
    (mc-vec 60 200 150 53.13 'ink)
    (angle-mark 60 200 28 0 53.13 "53°")
    (rect 196 30 96 18 'paper)
    (text 200 44 "5 m at 53°" 'small 'bold)))
(if (>= (said) 2)
  (begin
    (arrow 60 200 150 200 'cool 2.5)
    (arrow 150 200 150 80 'cool 2.5)
    (circle (if (< p 3) (+ 60 (* 30 p)) 150) (if (< p 3) 200 (- 200 (* 30 (min 4 (- p 3))))) 5 'warm)))
(if (>= (said) 3)
  (begin
    (text 105 214 "x: 3 m" 'centre 'small 'bold)
    (rect 156 129 52 16 'paper)
    (text 160 141 "y: 4 m" 'small 'bold)))
```

---

## Shadows

A good way to picture a component is as a shadow. Shine a light
straight down on the arrow. Its shadow on the x axis is the x
component.

Shine the light from the side instead. The shadow on the y axis is the
y component.

Now turn the arrow and keep its length. Near 0 degrees, almost all of
it is x. Near 90, almost all of it is y. As one part grows, the other
shrinks.

```figure
(still
  (line 40 190 300 190 'ink 1.5)
  (line 60 210 60 30 'ink 1.5)
  (text 296 182 "x" 'right 'small)
  (text 68 40 "y" 'small))
(define d (if (>= (said) 2) (- 45 (* 40 (cos (/ (* 2 pi (seconds)) 8)))) 37))
(define c (cos (deg->rad d)))
(define s (sin (deg->rad d)))
(define tx (+ 60 (* 150 c)))
(define ty (- 190 (* 150 s)))
(mc-vec 60 190 150 d 'ink)
(line tx ty tx 190 'grey 1)
(line 60 190 tx 190 'warm 5)
(if (>= (said) 1)
  (begin
    (line tx ty 60 ty 'grey 1)
    (line 60 190 60 ty 'warm 5)))
(if (>= (said) 2)
  (begin
    (text 290 40 "length: 5 m" 'right 'small)
    (text 290 58 (string-append "x: " (fmt (* 5 c) 1) " m") 'right 'small 'bold)
    (text 290 76 (string-append "y: " (fmt (* 5 s) 1) " m") 'right 'small 'bold)))
```

---

## Same angle, same shape

The arrow and its two components make a right triangle. The arrow is
the long side, the hypotenuse.

Now make the triangle bigger or smaller, keeping the angle. Every side
grows by the same factor, so the ratios between the sides stay the
same. They depend only on the angle.

Those ratios have names. The cosine of the angle is the side next to
it, divided by the hypotenuse. The sine is the side opposite it,
divided by the hypotenuse.

In the 3, 4, 5 triangle, at about 53 degrees, the cosine is 3 over 5,
or 0.6. The sine is 4 over 5, or 0.8. A calculator set to degrees gives
these for any angle.

```figure
(define s (if (>= (said) 1) (+ 1 (* 0.4 (sin (/ (* 2 pi (seconds)) 6)))) 1))
(define k (* 24 s))
(define bx (+ 120 (* 3 k)))
(define ty (- 190 (* 4 k)))
(path (list 120 190 bx 190 bx ty 120 190) 'ink 2)
(path (list (- bx 8) 190 (- bx 8) 182 bx 182) 'ink 1)
(angle-mark 120 190 20 0 53.13)
(text (+ 120 (* 1.5 k) -8) (- 190 (* 2 k) 4) "hypotenuse" 'right 'small)
(if (= (said) 1) (text 24 40 "same angle: same ratios" 'small 'bold))
(if (>= (said) 2)
  (begin
    (text (+ 120 (* 1.5 k)) 206 "next to it" 'centre 'small)
    (text (+ bx 6) (- 190 (* 2 k)) "opposite" 'small)
    (text 24 40 "cos = next / hyp" 'small)
    (text 24 58 "sin = opposite / hyp" 'small)))
(if (>= (said) 3)
  (begin
    (text 24 80 "53°: cos = 3/5 = 0.6" 'small 'bold)
    (text 24 98 "sin = 4/5 = 0.8" 'small 'bold)))
```

---

## Finding components

Now turn those definitions around, and multiply by the hypotenuse. The
hypotenuse is the vector's magnitude, A.

The x component is next to the angle, so $A_x = A cos(theta)$. The y
component is opposite it, so $A_y = A sin(theta)$.

```say
(say "The x component is next to the angle, so A x equals A times the cosine of theta. The y component is opposite it, so A y equals A times the sine of theta.")
```

Take a velocity of 20 meters per second at 30 degrees. The cosine of 30
degrees is about 0.866, so the x component is 17.3 meters per second.
The sine of 30 degrees is 0.5, so the y component is 10.

Each component keeps the vector's unit, and neither can be longer than
the vector itself. If one comes out bigger, something has gone wrong.

```figure
(still
  (mc-vec 40 200 120 30 'ink)
  (angle-mark 40 200 26 0 30 "30°")
  (text 24 120 "A = 20 m/s at 30°" 'small 'bold))
(if (>= (said) 1)
  (begin
    (math 160 50 "A_x = A cos(theta)" 20)
    (math 160 86 "A_y = A sin(theta)" 20)))
(if (>= (said) 2)
  (begin
    (arrow 40 200 143.9 200 'cool 2)
    (arrow 143.9 200 143.9 140 'cool 2)
    (text 175 140 "x: 20 x 0.866" 'small)
    (text 175 158 "= 17.3 m/s" 'small 'bold)
    (text 175 182 "y: 20 x 0.5" 'small)
    (text 175 200 "= 10 m/s" 'small 'bold)))
(if (>= (said) 3) (text 290 116 "none longer than A" 'right 'small 'bold))
```

---

## Components have signs

Components carry signs, just as velocities on a line did. An arrow that
points up and to the left has a negative x component.

Say a displacement is 12 meters west and 5 meters north. Its
components are minus 12 and plus 5. The magnitude is still positive:
the square root of 144 plus 25 is 13 meters. Squaring removes the
minus sign.

```figure
(still
  (line 30 150 290 150 'grey 1)
  (line 160 110 160 200 'grey 1)
  (text 290 166 "east +" 'right 'tiny)
  (text 168 118 "north +" 'tiny))
(mc-vec 160 150 130 157.38 'ink)
(arrow 160 150 40 150 'cool 2)
(arrow 40 150 40 100 'cool 2)
(text 100 168 "-12 m" 'centre 'small 'bold)
(text 48 140 "+5 m" 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 290 70 "sqrt(144 + 25) = 13 m" 'right 'small 'bold)
    (text 290 90 "squared: no minus sign" 'right 'small)))
```

---

## Back together

Now go back the other way. Given the components, the Pythagorean
theorem gives the magnitude, as in the last lesson.

The angle comes from the tangent: $tan(theta) = A_y / A_x$, the side
opposite over the side next to it.

```say
(say "The angle comes from the tangent: tan theta equals A y over A x, the side opposite over the side next to it.")
```

For components of 3 and 4 meters, the magnitude is the square root of
9 plus 16: 5 meters. The tangent is 4 over 3, and the inverse tangent
key on a calculator turns that into about 53 degrees.

The common slip is to add the components: 3 plus 4 is 7. They are at a
right angle, so they do not simply add.

```figure
(still
  (line 60 190 150 190 'ink 2.5)
  (line 150 190 150 70 'ink 2.5)
  (text 105 206 "3 m" 'centre 'small)
  (text 144 150 "4 m" 'right 'small))
(line 60 190 150 70 'cool 2.5)
(math 160 48 "A = sqrt(A_x^2 + A_y^2)" 18)
(if (>= (said) 1) (math 225 96 "tan(theta) = A_y / A_x" 16))
(if (>= (said) 2)
  (begin
    (text 170 136 "sqrt(9 + 16) = 5 m" 'small)
    (text 170 158 "tan = 4/3" 'small)
    (text 170 178 "angle: about 53°" 'small 'bold)))
(if (>= (said) 3) (text 170 206 "not 3 + 4 = 7" 'small 'bold))
```

---

## An example, slowly

A ball is kicked at 15 meters per second, 40 degrees above the ground.
How fast is it moving across, and how fast up?

Across is next to the angle, so use the cosine. The cosine of 40
degrees is about 0.766. Times 15, that is 11.5 meters per second.

Up is opposite the angle, so use the sine. The sine of 40 degrees is
about 0.643. Times 15, that is 9.6 meters per second.

Check by putting them back together. 11.5 squared plus 9.6 squared is
about 224. Its square root is 15.0: the speed you started with.

```figure
(still
  (mc-vec 60 200 120 40 'ink)
  (angle-mark 60 200 26 0 40 "40°")
  (text 24 36 "15 m/s at 40°" 'small 'bold))
(if (>= (said) 1)
  (begin
    (arrow 60 200 151.9 200 'cool 2)
    (text 106 214 "11.5" 'centre 'small 'bold)
    (text 24 58 "across: 15 x 0.766 = 11.5 m/s" 'small)))
(if (>= (said) 2)
  (begin
    (arrow 151.9 200 151.9 122.9 'cool 2)
    (text 158 165 "9.6" 'small 'bold)
    (text 24 78 "up: 15 x 0.643 = 9.6 m/s" 'small)))
(if (>= (said) 3) (text 24 98 "check: sqrt(11.5^2 + 9.6^2) = 15.0" 'small 'bold))
```

---

## Why split?

Why bother? Because each direction can then be handled on its own.
Gravity pulls only down. It changes the ball's up component and leaves
the across component alone. Soon you will use this to follow a thrown
ball.

Navigators split vectors too. A ship that sails 10 kilometers at 30
degrees north of east has gone about 8.7 kilometers east and 5
kilometers north.

```figure
(still
  (graph 40 70 250 120 0 24 0 11.5)
  (mc-ground 0 24)
  (mc-path 15 40 9.8 0 'grey))
(graph 40 70 250 120 0 24 0 11.5)
(if (= (said) 0)
  (begin
    (text 160 40 "across: stays 11.5 m/s" 'centre 'small)
    (text 160 58 "up: gravity changes it" 'centre 'small)))
(define T (mc-tland 15 40 9.8 0))
(define tt (min T (mc-mod (seconds) 3)))
(define p (mc-ball 15 40 9.8 0 tt 'warm))
(define bx (gx (car p)))
(define by (gy (cadr p)))
(define vy (- (* 15 (sin (deg->rad 40))) (* 9.8 tt)))
(if (< tt T)
  (begin
    (arrow bx by (+ bx 46) by 'cool 2)
    (if (> (abs vy) 0.3) (arrow bx by bx (- by (* 4 vy)) 'ink 2))))
(if (>= (said) 1) (text 160 48 "10 km at 30°: 8.7 km E, 5 km N" 'centre 'small 'bold))
```

---

## In short

A vector can be split into two components at right angles, one along
x and one along y.

The x component is A times the cosine of the angle. The y component is
A times the sine.

The Pythagorean theorem, with the tangent for the angle, puts them back
together. Next, you practice.

```figure
(if (= (said) 0)
  (begin
    (mc-vec 80 190 150 40 'ink)
    (arrow 80 190 194.9 190 'cool 2)
    (arrow 194.9 190 194.9 93.6 'cool 2)
    (text 160 50 "one vector = x part + y part" 'centre 'body 'bold)))
(if (>= (said) 1)
  (begin
    (math 160 56 "A_x = A cos(theta)" 22)
    (math 160 100 "A_y = A sin(theta)" 22)))
(if (>= (said) 2) (math 160 160 "A = sqrt(A_x^2 + A_y^2)" 22))
```
