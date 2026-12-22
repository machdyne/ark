# Mirrors

```lesson
(objective "Use the law of reflection to trace rays from a plane mirror and find where the image is.")
(standards "HS-PS4-5")
(minutes 25)
(keywords "ray (of light)" "normal (to a surface)" "angle of incidence" "law of reflection" "image (in optics)")
```

You learn the rule light follows at a mirror, and why your reflection
seems to stand behind the glass.

To follow where light goes, draw a **ray**: a straight line with an
arrow showing the direction the light travels. Where a ray meets a
surface, draw the **normal**: a line at right angles to the surface at
that point.

The angle between the arriving ray and the normal is the
**angle of incidence**. The **law of reflection** says the reflected
ray leaves at the same angle to the normal, on the other side of it:

$$ theta_r = theta_i $$

Both angles are measured from the normal, not from the surface.

```sources
(source "OpenStax, College Physics 2e (2022), section 25.1, The Ray Aspect of Light, and section 25.2, The Law of Reflection")
```

```check
(number
  (ask "A ray hits a flat mirror at 35 degrees from the normal. At what angle from the normal does it reflect, in degrees?")
  (answer 35) (unit "degrees")
  (wrong-if 55 "55 degrees is the angle from the mirror's surface. Measured from the normal, the reflected ray makes the same angle as the arriving one.")
  (wrong-if 145 "The ray does not go on through the mirror. It bounces back at 35 degrees on the other side of the normal.")
  (hint "Law of reflection: the two angles from the normal are equal."))
```

---

## Tracing rays from a mirror

A point of light, O, shines on a flat mirror. Move where the ray meets
the mirror. The dashed line is the normal there.

```figure
(define py (slider 'p 40 200 150 "Where it hits" 10))
(define ox 110)
(define oy 90)
(define dx (- 200 ox))
(define dy (- py oy))
(define a (rad->deg (atan (abs dy) dx)))
(define s (min (/ 180 dx) (if (> dy 0) (/ (- 205 py) dy) (if (< dy 0) (/ (- py 15) (- dy)) 10))))
(still
  (rect 200 25 6 185 'grey)
  (line 200 25 200 210 'ink 2)
  (text 210 20 "mirror" 'small)
  (circle ox oy 5 'warm)
  (text (- ox 12) (+ oy 4) "O" 'right 'small))
(line 130 py 270 py 'cool 1)
(arrow ox oy 200 py 'ink 1.5)
(arrow 200 py (- 200 (* s dx)) (+ py (* s dy)) 'ink 1.5)
(line 200 py (+ 200 dx) (- py dy) 'grey 1)
(circle (+ 200 dx) oy 4 'grey)
(text (+ 200 dx) (- oy 10) "image" 'centre 'small)
(text 160 230 (string-append "angle in = angle out = " (fmt a 0) " degrees") 'centre 'small 'bold)
```

```check
(choice
  (ask "Move the slider to different points. What do the dotted lines behind the mirror have in common?")
  (right "They all meet at one point behind the mirror, as far behind it as O is in front")
  (wrong "They spread out and never meet"
    "Try several positions: every reflected ray, traced back behind the mirror, passes through the same point.")
  (wrong "They meet on the mirror's surface"
    "They meet behind the mirror, at the same distance behind it as O is in front.")
  (hint "Watch the grey dot behind the mirror as you move the slider."))
```

---

## The image

All the reflected rays seem to come from one point behind the mirror.
Your eye traces the light back along straight lines, so you see the
point of light there. A place from which light seems to come, or to
which it is brought together, after a mirror, is an
**image**.

For a flat (plane) mirror, the image is as far behind the mirror as
the object is in front, and the same size. No light really reaches the
place behind the glass: the rays only seem to come from there.

```check
(number
  (ask "You stand 2.0 m in front of a flat mirror. How far are you from your image, in meters?")
  (answer 4) (unit "m") (from "2 * 2.0")
  (wrong-if 2 "That is the distance from you to the mirror. The image is 2.0 m behind the mirror, so 4.0 m from you.")
  (hint "The image is as far behind the mirror as you are in front."))
```

---

## Worked example

```example
(example
  (problem "A ray strikes a mirror at 20 degrees from the mirror's surface. What is the angle of reflection?")
  (step "Angles are measured from the normal, which is at 90 degrees to the surface.")
  (step "Angle of incidence: 90 - 20 = 70 degrees.")
  (step "Law of reflection: the angle of reflection is also 70 degrees from the normal.")
  (answer "70 degrees from the normal"))
```

```example
(example
  (problem "A cat sits 1.5 m in front of a mirror, and you stand right behind the cat, 1.0 m farther back. How far from you is the cat's image?")
  (step "The image of the cat is 1.5 m behind the mirror. You are 1.5 + 1.0 = 2.5 m in front of it.")
  (step (number (ask "Distance from you to the image, in meters?") (answer 4) (unit "m") (from "2.5 + 1.5")
    (wrong-if 3 "That is twice the cat's distance, from the cat to its image. You stand 1.0 m behind the cat.")
    (hint "2.5 m to the mirror, then 1.5 m behind it.")))
  (answer "4.0 m"))
```

---

## Practice

```check
(choice
  (ask "A ray hits a mirror straight on, along the normal. Where does it go?")
  (right "Straight back the way it came")
  (wrong "Along the mirror's surface"
    "Its angle of incidence is 0 degrees, so its angle of reflection is 0 degrees too: back along the normal.")
  (wrong "Through the mirror"
    "A mirror reflects the light. At 0 degrees from the normal, the reflected ray goes straight back.")
  (hint "The angle of incidence is 0."))
```

```check
(number
  (ask "Two flat mirrors meet at a right angle. A ray reflects off the first at 30 degrees from its normal. At what angle from the second mirror's normal does it arrive there, in degrees?")
  (answer 60) (unit "degrees") (from "90 - 30")
  (wrong-if 30 "The two normals are at right angles to each other. A ray at 30 degrees from one is at 90 - 30 from the other.")
  (hint "The two normals are at 90 degrees to each other.")
  (hint "90 - 30."))
```

So: angles of reflection equal angles of incidence, both from the
normal, and a flat mirror forms an image as far behind it as the object
is in front.

# Lecture

## Rays

Light travels in straight lines, as long as nothing gets in its way.
That is why a small lamp casts shadows with sharp edges.

To follow where light goes, we draw rays. A ray is a straight line,
with an arrow to show which way the light travels.

A real beam holds countless rays. We draw only the few we need.

```figure
(define t (seconds))
(still
  (circle 160 110 10 'accent)
  (ring 160 110 10 'ink 1.5))
(for-range 0 8
  (lambda (i)
    (let* ((a (deg->rad (* 45 i))) (c (cos a)) (s (sin a))
           (r (+ 16 (mc-mod (* 40 t) 64))))
      (if (>= (said) 1)
          (arrow (+ 160 (* 16 c)) (- 110 (* 16 s)) (+ 160 (* 80 c)) (- 110 (* 80 s)) 'ink 1.5)
          (line (+ 160 (* 16 c)) (- 110 (* 16 s)) (+ 160 (* 80 c)) (- 110 (* 80 s)) 'grey 1))
      (circle (+ 160 (* r c)) (- 110 (* r s)) 2.5 'warm))))
(if (>= (said) 1) (text 160 214 "a ray: a straight line, an arrow" 'centre 'small 'bold))
(if (>= (said) 2) (text 300 40 "just a few" 'right 'small))
```

---

## The normal

Now let a ray hit a flat mirror. At the point where it hits, draw the
normal: a line at right angles to the mirror.

The angle between the arriving ray and the normal is called the angle
of incidence.

Notice: it is measured from the normal, not from the mirror's surface.

```figure
(still
  (wv-surface 40 280 170 #f)
  (text 270 194 "mirror" 'right 'small)
  (line 160 170 160 60 'grey 1)
  (path '(160 160 170 160 170 170) 'ink 1)
  (text 160 52 "normal" 'centre 'small)
  (wv-ray-in 160 170 40 120 'ink)
  (dot 160 170 'warm))
(if (>= (said) 1)
  (begin
    (angle-mark 160 170 30 90 130 "40°")
    (text 160 214 "angle of incidence, from the normal" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (angle-mark 160 170 50 130 180 "50°")
    (text 30 128 "not this" 'small)))
```

---

## The law of reflection

The law of reflection says the reflected ray leaves at the same angle
to the normal, on the other side of it: $theta_r = theta_i$.

```say
(say "The law of reflection says the reflected ray leaves at the same angle to the normal, on the other side of it: theta r equals theta i.")
```

Watch as the arriving ray tilts. However it tilts, the two angles stay
equal.

A ray that arrives close to the normal leaves close to it. A ray that
skims the mirror skims away.

```figure
(define th (if (>= (said) 1) (+ 50 (* 25 (sin (/ (* 2 pi (seconds)) 6)))) 40))
(still
  (wv-surface 40 280 170 #f)
  (line 160 170 160 80 'grey 1)
  (math 160 52 "theta_r = theta_i" 22))
(wv-ray-in 160 170 th 100 'ink)
(wv-ray-out 160 170 th 100 #f 'ink)
(angle-mark 160 170 30 90 (+ 90 th))
(angle-mark 160 170 30 (- 90 th) 90)
(text 40 200 (string-append "in: " (fmt th 0) "°") 'small)
(text 280 200 (string-append "out: " (fmt th 0) "°") 'right 'small)
(if (>= (said) 2) (text 160 214 "steep in, steep out" 'centre 'small 'bold))
```

---

## From the normal, not the surface

Here is a slip people often make. A ray strikes a mirror at 25 degrees
from the surface. What is the angle of reflection?

First find the angle from the normal. The normal is at 90 degrees to
the surface, so the angle of incidence is 90 minus 25: 65 degrees.

So the ray reflects at 65 degrees from the normal too. Answering 25
degrees from the normal would be wrong.

```figure
(still
  (wv-surface 40 280 170 #f)
  (line 160 170 160 80 'grey 1)
  (wv-ray-in 160 170 65 120 'ink)
  (angle-mark 160 170 50 155 180 "25°"))
(text 160 40 (if (>= (said) 1) "90 - 25 = 65° from the normal" "25° from the surface") 'centre 'small 'bold)
(if (>= (said) 1) (angle-mark 160 170 30 90 155 "65°"))
(if (>= (said) 2)
  (begin
    (wv-ray-out 160 170 65 120 #f 'ink)
    (angle-mark 160 170 30 25 90 "65°")
    (text 160 62 "reflected: 65° from the normal" 'centre 'small)))
```

---

## Many rays

Now stand a small lamp, O, in front of an upright mirror. Light leaves
it in every direction.

Each ray that hits the mirror bounces by the law of reflection. The
reflected rays spread out.

Trace them back behind the glass, and something neat happens. They
all seem to come from one point.

```figure
(define hits '(70 95 145 170))
(still
  (rect 200 40 6 160 'grey)
  (line 200 40 200 200 'ink 2)
  (text 212 52 "mirror" 'small)
  (circle 120 120 5 'warm)
  (text 108 124 "O" 'right 'small)
  (for-each (lambda (py) (arrow 120 120 200 py 'ink 1.5)) hits))
(if (>= (said) 1)
  (for-each (lambda (py) (arrow 200 py 128 (+ py (* 0.9 (- py 120))) 'ink 1.5)) hits))
(if (>= (said) 2)
  (begin
    (for-each (lambda (py) (line 200 py 280 120 'grey 1)) hits)
    (circle 280 120 4 'grey)
    (text 280 104 "image" 'centre 'small 'bold)))
```

---

## The image

Your eye cannot tell that the light bounced. It traces each ray back
in a straight line, so you see the lamp there, behind the glass. That
point is the image.

For a flat mirror, the image is as far behind the mirror as the object
is in front. And it is the same size.

But no light really reaches the space behind the glass. The rays only
seem to come from there.

```figure
(still
  (rect 200 40 6 160 'grey)
  (line 200 40 200 200 'ink 2)
  (circle 120 120 5 'warm)
  (text 108 124 "O" 'right 'small)
  (arrow 120 120 200 160 'ink 1.5)
  (arrow 200 160 132 194 'ink 1.5)
  (ring 126 197 6 'ink 1.5)
  (circle 126 197 2.5 'ink)
  (text 114 201 "eye" 'right 'small)
  (line 200 160 280 120 'grey 1)
  (circle 280 120 5 'grey)
  (ring 280 120 5 'ink 1)
  (text 280 104 "image" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (line 120 70 200 70 'warm 1.5)
    (line 206 70 280 70 'warm 1.5)
    (for-each (lambda (x) (line x 66 x 74 'warm 1.5)) '(120 200 206 280))
    (text 160 62 "d" 'centre 'small 'bold)
    (text 243 62 "d" 'centre 'small 'bold)
    (text 160 40 "the same distance, the same size" 'centre 'small)))
(if (>= (said) 2) (text 250 190 "no light here" 'centre 'small))
```

---

## An example, slowly

A lamp stands 0.8 meters in front of a mirror. How far is the lamp
from its image?

The image is 0.8 meters behind the mirror. So from lamp to image is
0.8 plus 0.8: 1.6 meters.

Now move the lamp 0.3 meters closer to the mirror. The image moves 0.3
meters closer too, from the other side.

Lamp and image are now 0.5 plus 0.5 meters apart: 1 meter. The gap
shrank by 0.6 meters, twice as much as the lamp moved.

```figure
(define d (if (>= (said) 2) 0.5 0.8))
(define lx (- 200 (* 100 d)))
(define ix (+ 200 (* 100 d)))
(still
  (rect 200 60 6 100 'grey)
  (line 200 60 200 160 'ink 2))
(if (>= (said) 2)
  (begin
    (ring 120 110 7 'grey 1)
    (ring 280 110 7 'grey 1)))
(circle lx 110 7 'accent)
(ring lx 110 7 'ink 1.5)
(line lx 84 200 84 'ink 1)
(text (/ (+ lx 200) 2) 76 (string-append (fmt d 1) " m") 'centre 'small)
(if (>= (said) 1)
  (begin
    (circle ix 110 7 'grey)
    (ring ix 110 7 'ink 1)
    (line 206 84 ix 84 'ink 1)
    (text (/ (+ 206 ix) 2) 76 (string-append (fmt d 1) " m") 'centre 'small)
    (line lx 176 ix 176 'warm 1.5)
    (line lx 171 lx 181 'warm 1.5)
    (line ix 171 ix 181 'warm 1.5)
    (text 200 196 (string-append (fmt (* 2 d) 1) " m") 'centre 'small 'bold)))
(text 160 40 (cond ((>= (said) 3) "0.5 + 0.5 = 1.0 m: 0.6 m less")
                   ((>= (said) 2) "lamp and image: each 0.3 m closer")
                   ((>= (said) 1) "0.8 + 0.8 = 1.6 m")
                   (else "a lamp 0.8 m from a mirror")) 'centre 'small 'bold)
(if (>= (said) 3) (text 160 214 "the gap shrinks twice as much" 'centre 'small 'bold))
```

---

## Half your height

Here is a puzzle. How tall must a wall mirror be for you to see
yourself from your eyes down to your feet?

Follow the light from your feet. It hits the mirror and bounces up
into your eyes. By the law of reflection, it hits the mirror halfway
up, between the height of your feet and the height of your eyes.

So the mirror needs to be only half that height. And it does not
matter how far from it you stand.

```figure
(define t (seconds))
(define px (if (>= (said) 2) (+ 100 (* 40 (sin (/ (* 2 pi t) 6)))) 100))
(still
  (wv-surface 30 290 200 #f)
  (text 160 36 "eyes to feet: how tall a mirror?" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (frame 220 40 6 160 'ink 1)
    (rect 220 64 6 68 'warm)
    (frame 220 64 6 68 'ink 1.5)
    (line (+ px 9) 64 220 64 'grey 1)
    (text 160 214 "half your height, at any distance" 'centre 'small 'bold))
  (rect 220 40 6 160 'grey))
(circle px 64 9 'paper)
(ring px 64 9 'ink 1.5)
(dot (+ px 4) 63 'ink)
(line px 73 px 150 'ink 2)
(line px 150 (- px 8) 200 'ink 2)
(line px 150 (+ px 8) 200 'ink 2)
(line px 95 (- px 12) 125 'ink 2)
(line px 95 (+ px 12) 125 'ink 2)
(if (>= (said) 1)
  (begin
    (arrow px 200 220 132 'warm 1.5)
    (arrow 220 132 (+ px 4) 66 'warm 1.5)
    (text 234 136 "halfway" 'small)))
```

---

## In short

Draw rays, and measure every angle from the normal.

The law of reflection: $theta_r = theta_i$, on the other side of the
normal.

```say
(say "The law of reflection: theta r equals theta i, on the other side of the normal.")
```

A flat mirror makes an image as far behind it as the object is in
front, and the same size. Now practice.

```figure
(still
  (wv-surface 60 260 170 #f)
  (line 160 170 160 90 'grey 1)
  (wv-ray-in 160 170 40 90 'ink)
  (angle-mark 160 170 30 90 130)
  (text 160 40 "angles from the normal" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (wv-ray-out 160 170 40 90 #f 'ink)
    (angle-mark 160 170 30 50 90)
    (math 160 72 "theta_r = theta_i" 22)))
(if (>= (said) 2) (text 160 200 "image: as far behind, same size" 'centre 'small 'bold))
```
