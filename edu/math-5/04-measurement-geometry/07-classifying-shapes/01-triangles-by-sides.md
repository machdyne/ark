# Triangles by their sides

```lesson
(objective "Classify triangles by their sides as equilateral, isosceles or scalene.")
(standards "5.G.B.4")
(minutes 20)
(keywords "equilateral triangle" "isosceles triangle" "scalene triangle")
```

You can sort triangles by how many of their sides are the same length.

An **equilateral triangle** has 3 sides of the same length. The tick marks show sides of the same length.

```figure
(m5p4-shape '(100 190 220 190 160 86.08) #f)
(m5p4-tick 100 190 220 190 1)
(m5p4-tick 220 190 160 86.08 1)
(m5p4-tick 160 86.08 100 190 1)
(caption "An equilateral triangle: 3 sides the same length")
```

```check
(choice
  (ask "A triangle has sides of 4 cm, 4 cm and 4 cm. What kind is it?")
  (right "equilateral")
  (wrong "It cannot be a triangle" "3 sides of the same length do make a triangle: an equilateral triangle.")
  (wrong "a right triangle" "A right triangle has a right angle. With 3 equal sides, no angle can be right.")
  (hint "How many sides are the same length?"))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 5, 5.G.B.4: classify two-dimensional figures in a hierarchy based on properties")
```

---

## Isosceles

An **isosceles triangle** has at least 2 sides of the same length.

```figure
(m5p4-shape '(100 190 220 190 160 60) #f)
(m5p4-tick 220 190 160 60 2)
(m5p4-tick 160 60 100 190 2)
(caption "An isosceles triangle: 2 sides the same length")
```

This course says "at least 2", as many books do. Some books say "exactly 2".

```check
(choice
  (ask "A triangle has sides of 7 in, 7 in and 3 in. What kind is it?")
  (right "isosceles")
  (wrong "equilateral" "Only 2 sides are the same length. An equilateral triangle needs all 3 the same.")
  (wrong "scalene" "Two sides are both 7 in, so the sides are not all different.")
  (hint "Are any 2 sides the same length?"))
```

---

## Scalene

A **scalene triangle** has no 2 sides of the same length. All 3 are different.

```figure
(m5p4-shape '(70 190 250 190 120 80) #f)
(text 160 210 "180" 'centre 'small)
(text 84 130 "121" 'right 'small)
(text 194 130 "170" 'small)
(caption "A scalene triangle: lengths in units")
```

```check
(choice
  (ask "A triangle has sides of 3 cm, 4 cm and 5 cm. What kind is it?")
  (right "scalene" (true "3 != 4"))
  (wrong "isosceles" "No 2 sides are the same: 3, 4 and 5 are all different.")
  (wrong "equilateral" "The sides are 3, 4 and 5 cm, not all the same.")
  (hint "Are any 2 sides the same length?"))
```

---

## A worked example

```example
(example
  (problem "A triangle has sides of 6 ft, 9 ft and 6 ft. Classify it by its sides.")
  (step "Compare the sides: 6 and 6 are the same; 9 is different.")
  (step "So 2 sides are the same length, not 3.")
  (step (choice (ask "What kind of triangle is it?") (right "isosceles")
          (wrong "scalene" "Two sides are both 6 ft. Scalene means no 2 sides the same.")))
  (answer "An isosceles triangle."))
```

---

## Practice

```check
(choice
  (ask "A triangle has sides of 10 m, 8 m and 6 m. What kind is it?")
  (right "scalene")
  (wrong "isosceles" "10, 8 and 6 are all different. Isosceles needs at least 2 the same.")
  (wrong "equilateral" "The sides are not all the same length.")
  (hint "Are any two the same?"))
```

```check
(number
  (ask "An equilateral triangle has one side 9 cm long. What is its perimeter, in cm?")
  (answer 27) (unit "cm") (from "3 * 9")
  (wrong-if 18 "That counts 2 sides. An equilateral triangle has 3 sides of 9 cm.")
  (hint "All 3 sides are 9 cm."))
```

Equilateral: 3 sides the same; isosceles: at least 2 the same; scalene: none the same.

# Lecture

## Sorting triangles

Triangles come in many shapes. Here is one way to sort them: by their
sides.

Look at the three sides of a triangle. Then ask: how many are the same
length?

All three, at least two, or none. Each answer has its own name.

```figure
(still
  (m5p4-shape '(30 150 100 150 65 89.4) #f)
  (m5p4-shape '(125 150 185 150 155 70) #f)
  (m5p4-shape '(210 150 300 150 235 95) #f))
(if (>= (said) 1) (text 160 40 "how many sides match?" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 65 176 "all 3" 'centre 'small)
    (text 155 176 "2" 'centre 'small)
    (text 255 176 "none" 'centre 'small)))
```

---

## Tick marks

First, a drawing trick. A small mark across a side is called a tick
mark.

Sides with the same tick marks are the same length. Here, the two
slanted sides have two ticks each, so they match.

The bottom side has no ticks. It is a different length.

```figure
(still (m5p4-shape '(100 190 220 190 160 60) #f))
(if (>= (said) 1)
  (begin
    (m5p4-tick 220 190 160 60 2)
    (m5p4-tick 160 60 100 190 2)
    (text 160 36 "same ticks: same length" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 214 "no ticks: different" 'centre 'small))
```

---

## Equilateral

An equilateral triangle has three sides of the same length.

Its name tells you so. Equilateral means equal sides.

Each side gets the same tick mark. If one side is four centimeters, all
three are.

```figure
(still (m5p4-shape '(100 190 220 190 160 86.08) #f))
(if (>= (said) 0)
  (begin
    (m5p4-tick 100 190 220 190 1)
    (m5p4-tick 220 190 160 86.08 1)
    (m5p4-tick 160 86.08 100 190 1)))
(if (>= (said) 1) (text 160 40 "equal sides" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 160 210 "4 cm" 'centre 'small)
    (text 118 134 "4 cm" 'right 'small)
    (text 202 134 "4 cm" 'small)))
```

---

## Isosceles

An isosceles triangle has at least two sides of the same length.

Here the two slanted sides match. The bottom side is different.

Sides of seven, seven, and three inches make an isosceles triangle. Two
sides are the same.

```figure
(if (>= (said) 2)
  (begin
    (m5p4-shape '(130 190 190 190 160 53.3) #f)
    (m5p4-tick 190 190 160 53.3 2)
    (m5p4-tick 160 53.3 130 190 2)
    (text 160 210 "3 in" 'centre 'small)
    (text 132 150 "7 in" 'right 'small)
    (text 188 150 "7 in" 'small))
  (begin
    (m5p4-shape '(100 190 220 190 160 60) #f)
    (m5p4-tick 220 190 160 60 2)
    (m5p4-tick 160 60 100 190 2)))
(if (>= (said) 1) (text 160 36 "2 sides match" 'centre 'body 'bold))
```

---

## Scalene

A scalene triangle has no two sides the same. All three sides are
different.

There are no tick marks to match, because nothing matches. These sides
are one hundred eighty, one hundred twenty-one, and one hundred seventy
units.

Three, four, and five centimeters make a scalene triangle, too.

```figure
(still (m5p4-shape '(70 190 250 190 120 80) #f))
(if (>= (said) 0) (text 160 40 "no sides match" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 210 "180" 'centre 'small)
    (text 84 130 "121" 'right 'small)
    (text 194 130 "170" 'small)))
(if (>= (said) 2) (text 160 232 "3, 4, 5: all different" 'centre 'small))
```

---

## At least two

Listen closely to the words "at least two".

An equilateral triangle has three sides the same. Three is at least
two. So in this course, every equilateral triangle is also isosceles.

Some books say "exactly two" instead. Then an equilateral triangle is
not isosceles. Check which meaning a book uses.

```figure
(still
  (frame 30 50 260 150 'ink 2)
  (text 160 72 "isosceles: at least 2 the same" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (frame 90 100 140 76 'ink 1.5)
    (text 160 118 "equilateral:" 'centre 'small)
    (text 160 134 "all 3 the same" 'centre 'small)
    (m5p4-shape '(145 170 175 170 160 144.02) #f)))
(if (>= (said) 2) (text 160 226 "some books: exactly 2" 'centre 'small))
```

---

## A sliding corner

Watch a triangle change. Its bottom side stays put, and its top corner
slides.

Most of the time, the three sides are all different. It is scalene.

When the corner is right in the middle, the two slanted sides match. Now
it is isosceles.

Lower the corner to just the right height, and all three sides match.
That is equilateral.

```figure
(define u (modulo (seconds) 8))
(define s (cond ((< u 2) (- (/ u 2) 1)) ((< u 4) 0) ((< u 6) (/ (- u 4) 2)) (else (- 1 (- u 6)))))
(define ax (+ 160 (* 80 s)))
(define ay (if (>= (said) 3) 86.08 60))
(define L (sqrt (+ (* (- ax 100) (- ax 100)) (* (- 190 ay) (- 190 ay)))))
(define R (sqrt (+ (* (- 220 ax) (- 220 ax)) (* (- 190 ay) (- 190 ay)))))
(define same2 (< (abs (- L R)) 1))
(define same3 (and same2 (< (abs (- L 120)) 1)))
(m5p4-shape (list 100 190 220 190 ax ay) #f)
(if same3
  (begin
    (m5p4-tick 100 190 220 190 1)
    (m5p4-tick 220 190 ax ay 1)
    (m5p4-tick ax ay 100 190 1))
  (if same2
    (begin
      (m5p4-tick 220 190 ax ay 2)
      (m5p4-tick ax ay 100 190 2))))
(text 160 224 (cond (same3 "equilateral") (same2 "isosceles") (else "scalene")) 'centre 'body 'bold)
```

---

## One more, slowly

A triangle has sides of six feet, nine feet, and six feet. What kind is
it?

Compare the sides in pairs. Six and six are the same. Nine is different.

So two sides match, not three. It is isosceles.

It is not scalene, because two sides match. It is not equilateral,
because nine is different.

```figure
(still
  (m5p4-shape '(70 190 250 190 160 111) #f)
  (text 160 210 "9 ft" 'centre 'small)
  (text 106 146 "6 ft" 'right 'small)
  (text 214 146 "6 ft" 'small))
(if (>= (said) 1)
  (begin
    (m5p4-tick 70 190 160 111 1)
    (m5p4-tick 160 111 250 190 1)))
(if (>= (said) 2) (text 160 50 "isosceles" 'centre 'big 'bold))
(if (>= (said) 3) (text 160 76 "not scalene, not equilateral" 'centre 'small))
```

---

## On the road

You can see one of these on the road. In the United States, a yield
sign is an equilateral triangle, pointing down.

All three sides are the same, so its perimeter is quick to find. For a
triangle with sides of nine centimeters, the perimeter is three times
nine: twenty-seven centimeters.

```figure
(still
  (m5p4-shape '(100 50 220 50 160 153.92) 'grey)
  (text 160 180 "a yield sign's shape" 'centre 'small))
(if (>= (said) 1)
  (begin
    (m5p4-tick 100 50 220 50 1)
    (m5p4-tick 220 50 160 153.92 1)
    (m5p4-tick 160 153.92 100 50 1)
    (text 160 212 "3 x 9 = 27 cm" 'centre 'body 'bold)))
```

---

## In short

You can sort triangles by how many sides are the same length.

Equilateral: all three sides the same. Isosceles: at least two the same.
Scalene: no two the same.

Compare the sides in pairs, and count the matches. Next, you will try
some yourself.

```figure
(still
  (m5p4-shape '(30 150 100 150 65 89.4) #f)
  (m5p4-tick 30 150 100 150 1)
  (m5p4-tick 100 150 65 89.4 1)
  (m5p4-tick 65 89.4 30 150 1)
  (m5p4-shape '(125 150 185 150 155 70) #f)
  (m5p4-tick 185 150 155 70 2)
  (m5p4-tick 155 70 125 150 2)
  (m5p4-shape '(210 150 300 150 235 95) #f))
(if (>= (said) 1)
  (begin
    (text 65 176 "equilateral" 'centre 'small)
    (text 155 176 "isosceles" 'centre 'small)
    (text 255 176 "scalene" 'centre 'small)))
(if (>= (said) 2) (text 160 216 "compare, then count" 'centre 'body 'bold))
```

```sources
(source "FHWA, Manual on Uniform Traffic Control Devices (MUTCD), the YIELD sign (R1-2): a downward-pointing equilateral triangle")
```
