# Sides and angles together

```lesson
(objective "Classify a triangle by its sides and by its angles together, such as a right isosceles triangle, and explain why an equilateral triangle cannot be right.")
(standards "5.G.B.4")
(minutes 25)
```

You can name a triangle by its sides and its angles at the same time.

By its angles, a triangle is right, acute or obtuse. By its sides, it is equilateral, isosceles or scalene. Use one word from each.

This triangle has a right angle and 2 sides of the same length. It is a **right isosceles** triangle.

```figure
(m5p4-shape '(90 190 210 190 90 70) #f)
(m5p4-right 90 190 0)
(m5p4-tick 90 190 210 190 1)
(m5p4-tick 90 190 90 70 1)
(caption "A right isosceles triangle")
```

```check
(choice
  (ask "A triangle has a right angle and sides of 6, 8 and 10 cm. What is it?")
  (right "a right scalene triangle")
  (wrong "a right isosceles triangle" "6, 8 and 10 are all different, so it is scalene, not isosceles.")
  (wrong "an acute scalene triangle" "It has a right angle, so it is a right triangle, not acute.")
  (hint "Name the angle kind, then the side kind."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 5, 5.G.B.4: classify two-dimensional figures in a hierarchy based on properties")
```

---

## More pairs

Many pairs can be drawn: an obtuse isosceles triangle, an acute scalene triangle, an obtuse scalene triangle.

```figure
(define k (choice 'k '("A" "B" "C") "Triangle"))
(cond ((= k 0) (m5p4-shape '(60 180 260 180 160 130) #f) (m5p4-tick 60 180 160 130 2) (m5p4-tick 160 130 260 180 2) (caption "A: obtuse isosceles"))
      ((= k 1) (m5p4-shape '(70 190 250 190 120 80) #f) (caption "B: acute scalene"))
      (else (m5p4-shape '(40 190 280 190 100 130) #f) (caption "C: obtuse scalene")))
```

```check
(choice
  (ask "Triangle A has an obtuse angle at the top, and 2 sides of the same length. What is it?")
  (right "obtuse isosceles")
  (wrong "obtuse equilateral" "Only 2 sides are the same length. Equilateral needs all 3.")
  (wrong "acute isosceles" "The top angle is obtuse, more than a right angle. So the triangle is obtuse.")
  (hint "The tick marks show 2 equal sides."))
```

---

## Why an equilateral triangle is never right

In an equilateral triangle, all 3 angles are the same size. In fact, each is 60°.

If one angle were a right angle, all 3 would be. But 2 right angles on one side make 2 parallel sides that never meet.

So an equilateral triangle cannot be right, and it cannot be obtuse either.

```check
(choice
  (ask "Which triangle can NOT be drawn?")
  (right "a right equilateral triangle")
  (wrong "a right isosceles triangle" "It can: the triangle at the start of this lesson is one.")
  (wrong "an obtuse scalene triangle" "It can: triangle C above is one.")
  (wrong "an acute isosceles triangle" "It can: a tall, thin triangle with 2 equal sides is one.")
  (hint "Every angle of an equilateral triangle is 60°."))
```

```sources
(source "Euclid, Elements, Book I, Proposition 5 and its corollary (an equilateral triangle has equal angles) and Proposition 32 (the angles of a triangle make two right angles)")
```

---

## A worked example

```example
(example
  (problem "A triangle has angles of 30°, 30° and 120°. Two sides are 5 cm, one is 8.7 cm. Name it both ways.")
  (step "120° is more than 90°, so it is obtuse.")
  (step "2 sides are 5 cm, so it is isosceles.")
  (step (choice (ask "So it is") (right "an obtuse isosceles triangle")
          (wrong "an obtuse equilateral triangle" "Only 2 sides are the same: isosceles.")))
  (answer "An obtuse isosceles triangle."))
```

---

## Practice

```check
(choice
  (ask "A triangle has 3 angles of 60° and 3 sides of 4 in. Name it both ways.")
  (right "acute equilateral")
  (wrong "right equilateral" "60° is less than 90°: no angle is right. All 3 are acute.")
  (wrong "obtuse equilateral" "No angle is more than 90°. 60° is acute.")
  (hint "Is 60° acute, right or obtuse?"))
```

```check
(choice
  (ask "A triangle has angles of 90°, 50° and 40°, and no 2 sides the same. Name it both ways.")
  (right "right scalene")
  (wrong "right isosceles" "No 2 sides are the same length, so it is scalene.")
  (wrong "acute scalene" "It has a 90° angle, so it is a right triangle.")
  (hint "One angle is 90°."))
```

Name a triangle by its angles and its sides; every pair can be drawn except a right or obtuse equilateral triangle.

# Lecture

## Two ways to sort

You can sort triangles by their angles. A triangle is right, acute or
obtuse.

A right triangle has a right angle. An obtuse triangle has one angle
bigger than a right angle. In an acute triangle, every angle is smaller.

You can also sort triangles by their sides: equilateral, isosceles or
scalene.

Now use both at once. Give a triangle one word from each list.

```figure
(still
  (text 90 50 "angles" 'centre 'body 'bold)
  (text 90 80 "right" 'centre 'body)
  (text 90 104 "acute" 'centre 'body)
  (text 90 128 "obtuse" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 230 50 "sides" 'centre 'body 'bold)
    (text 230 80 "equilateral" 'centre 'body)
    (text 230 104 "isosceles" 'centre 'body)
    (text 230 128 "scalene" 'centre 'body)))
(if (>= (said) 3) (text 160 190 "one word from each" 'centre 'body 'bold))
```

---

## Right isosceles

Cut a square from corner to corner. You get two triangles.

Each one has a right angle, from the corner of the square.

Two of its sides were sides of the square, so they are the same length.

So each half is a right isosceles triangle. The angle word comes first,
then the side word.

```figure
(still
  (frame 90 70 120 120 'ink 2)
  (line 210 190 90 70 'ink 2))
(if (>= (said) 1)
  (begin
    (m5p4-shape '(90 190 210 190 90 70) 'cool)
    (m5p4-right 90 190 0)))
(if (>= (said) 2)
  (begin
    (m5p4-tick 90 190 210 190 1)
    (m5p4-tick 90 190 90 70 1)))
(if (>= (said) 3) (text 160 40 "right isosceles" 'centre 'body 'bold))
```

---

## Right scalene

Not every right triangle is isosceles. This one has sides of six, eight
and ten centimeters.

It has a right angle, so it is a right triangle.

All three sides are different, so it is scalene. It is a right scalene
triangle.

```figure
(still
  (m5p4-shape '(80 190 200 190 80 100) #f)
  (text 140 210 "8 cm" 'centre 'small)
  (text 72 150 "6 cm" 'right 'small)
  (text 146 136 "10 cm" 'left 'small))
(if (>= (said) 1) (m5p4-right 80 190 0))
(if (>= (said) 2) (text 160 50 "right scalene" 'centre 'body 'bold))
```

---

## Obtuse pairs

An obtuse triangle can be isosceles. This wide roof shape has two equal
sides and an obtuse angle on top.

This long, flat triangle has an obtuse angle and three different sides.
It is obtuse scalene.

```figure
(still
  (m5p4-shape '(30 150 150 150 90 120) #f)
  (m5p4-tick 30 150 90 120 2)
  (m5p4-tick 90 120 150 150 2)
  (angle-mark 90 120 12 206.6 333.4)
  (text 90 180 "obtuse isosceles" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (m5p4-shape '(170 150 300 150 200 120) #f)
    (angle-mark 200 120 12 225 343.3)
    (text 235 180 "obtuse scalene" 'centre 'small 'bold)))
```

---

## Acute pairs

Acute triangles come in all three side kinds.

A tall, thin triangle with two equal sides is acute isosceles.

An equilateral triangle is always acute. Each of its angles is sixty
degrees.

And a triangle with three different sides and no big angle is acute
scalene.

```figure
(if (>= (said) 1)
  (begin
    (m5p4-shape '(40 170 90 170 65 80) #f)
    (m5p4-tick 90 170 65 80 2)
    (m5p4-tick 65 80 40 170 2)
    (text 65 192 "isosceles" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (m5p4-shape '(125 170 195 170 160 109.4) #f)
    (m5p4-tick 125 170 195 170 1)
    (m5p4-tick 195 170 160 109.4 1)
    (m5p4-tick 160 109.4 125 170 1)
    (text 160 192 "equilateral" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (m5p4-shape '(220 170 290 170 240 110) #f)
    (text 255 192 "scalene" 'centre 'small)))
(text 160 40 "all acute" 'centre 'body 'bold)
```

---

## Never a right equilateral

One pair can never be drawn: a right equilateral triangle. Here is why.

In an equilateral triangle, all three angles are the same size.

So if one angle were a right angle, all three would be.

Try it. Put right angles at both ends of the bottom side. The two sides
go straight up. They are parallel, so they never meet.

With no third corner, there is no triangle. So an equilateral triangle
is never right. For the same reason, it is never obtuse.

```figure
(still (line 100 190 220 190 'ink 2))
(if (>= (said) 1) (text 160 40 "equilateral: 3 equal angles" 'centre 'small))
(if (>= (said) 3)
  (begin
    (m5p4-right 100 190 0)
    (m5p4-right 220 190 90)
    (arrow 100 190 100 70 'ink 2)
    (arrow 220 190 220 70 'ink 2)
    (text 160 120 "parallel:" 'centre 'small)
    (text 160 136 "they never meet" 'centre 'small)))
(if (>= (said) 4) (text 160 212 "no right equilateral" 'centre 'body 'bold))
```

---

## One example, slowly

A triangle has angles of forty, seventy and seventy degrees. Two of its
sides are six centimeters. Name it both ways.

First the angles. Each is less than ninety degrees, so every angle is
acute. It is an acute triangle.

Then the sides. Two sides match, so it is isosceles.

Put the words together: it is an acute isosceles triangle.

```figure
(still
  (m5p4-shape '(119 190 201 190 160 77.2) #f)
  (text 160 100 "40" 'centre 'small)
  (text 132 182 "70" 'centre 'small)
  (text 188 182 "70" 'centre 'small))
(if (>= (said) 1) (text 270 100 "all acute" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (m5p4-tick 119 190 160 77.2 1)
    (m5p4-tick 160 77.2 201 190 1)
    (text 126 130 "6 cm" 'right 'small)
    (text 194 130 "6 cm" 'left 'small)))
(if (>= (said) 3) (text 160 40 "acute isosceles" 'centre 'body 'bold))
```

---

## In short

Name a triangle both ways: first by its angles, then by its sides.

Almost every pair can be drawn, like right isosceles or obtuse scalene.

But an equilateral triangle is never right or obtuse. Its angles are
all sixty degrees. Next, you will name some yourself.

```figure
(still
  (m5p4-shape '(40 160 120 160 40 80) #f)
  (m5p4-right 40 160 0)
  (m5p4-tick 40 160 120 160 1)
  (m5p4-tick 40 160 40 80 1))
(text 80 185 "right isosceles" 'centre 'small)
(if (>= (said) 1)
  (begin
    (m5p4-shape '(160 160 290 160 190 130) #f)
    (text 225 185 "obtuse scalene" 'centre 'small)))
(if (>= (said) 2) (text 160 212 "equilateral: never right" 'centre 'body 'bold))
(text 160 40 "angles, then sides" 'centre 'body 'bold)
```
