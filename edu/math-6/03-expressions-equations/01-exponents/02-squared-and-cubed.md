# Squared and cubed

```lesson
(objective "Read 5^2 as \"5 squared\" and 2^3 as \"2 cubed\", and explain the names with the area of a square and the volume of a cube.")
(standards "6.EE.A.1")
(minutes 20)
(keywords "squared" "cubed")
```

Two powers have names of their own: a power with exponent 2 and a
power with exponent 3.

A square with side length 5 units is 5 rows of 5 unit squares. Its
area is $5 * 5 = 5^2 = 25$ square units.

So $5^2$ is read "5 **squared**": a number squared is the number times
itself, the area of a square with that side length.

```figure
(define s (slider 's 1 6 5 "Side length" 1))
(rect (- 160 (* s 12.5)) 40 (* s 25) (* s 25) 'cool)
(grid (- 160 (* s 12.5)) 40 s s 25)
(frame (- 160 (* s 12.5)) 40 (* s 25) (* s 25) 'ink 2)
(label 160 210 (string-append (fmt s 0) " squared = " (fmt (* s s) 0) " square units") 'body 'bold)
(caption "The area of a square is its side length squared")
```

```check
(number
  (ask "What is 6 squared?")
  (answer 36) (from "6^2")
  (wrong-if 12 "12 is 6 · 2. 6 squared is 6 · 6, the area of a 6 by 6 square.")
  (wrong-if 8 "The 2 is not added. 6 squared is 6 · 6.")
  (hint "A square with side 6 has 6 rows of 6.")
  (hint "6 · 6 = ?"))
```

---

## Squared in words and symbols

"7 squared", "7 to the 2nd power" and $7^2$ all name the same number:
$7 * 7 = 49$.

```check
(choice
  (ask "Which is 9 squared?")
  (right "9 · 9 = 81" (true "9^2 = 9 * 9") (true "9 * 9 = 81"))
  (wrong "9 · 2 = 18" (false "9^2 = 9 * 2")
    "Squared does not double the number. It multiplies the number by itself.")
  (wrong "9 + 9 = 18" (false "9^2 = 9 + 9")
    "That adds 9 to itself. Squared multiplies: 9 · 9.")
  (hint "Picture a square with side 9."))
```

---

## Cubed

A cube with edge length 2 units is 2 layers of 2 rows of 2 unit cubes.
Its volume is $2 * 2 * 2 = 2^3 = 8$ cubic units.

So $2^3$ is read "2 **cubed**": a number cubed is three of it
multiplied, the volume of a cube with that edge length.

```figure
(define n (slider 'n 1 4 2 "Edge length" 1))
(m6p3-cube 100 200 n 30)
(label 160 20 (string-append (fmt n 0) " cubed = " (fmt (* n n n) 0) " cubic units") 'body 'bold)
(caption "The volume of a cube is its edge length cubed")
```

```check
(number
  (ask "What is 3 cubed?")
  (answer 27) (from "3^3")
  (wrong-if 9 "9 is 3 · 3, 3 squared. Cubed has three factors: 3 · 3 · 3.")
  (wrong-if 6 "6 is 3 · 2. Cubed multiplies three 3s.")
  (hint "3 layers of 3 rows of 3 cubes.")
  (hint "3 · 3 = 9, and 9 · 3 = ?"))
```

---

## Worked example

```example
(example
  (problem "A cube has edge length 4 inches. Write its volume as a power and find it.")
  (step "The volume of a cube is its edge length cubed: $4^3$.")
  (step "$4 * 4 = 16$.")
  (step "$16 * 4 = 64$.")
  (answer "The volume is $4^3 = 64$ cubic inches."))
```

Now you finish one. A square has side length 8 feet. Its area is
$8^2$ square feet.

```check
(number
  (ask "What is the area of the square, in square feet?")
  (answer 64) (from "8^2") (unit "square feet")
  (wrong-if 16 "16 is 8 · 2. 8 squared is 8 · 8.")
  (wrong-if 32 "32 is the perimeter, 4 sides of 8. The area is 8 squared.")
  (hint "8 · 8."))
```

---

## Practice

```check
(choice
  (ask "How do you read" (math "10^3") "?")
  (right "10 cubed" (true "10^3 = 1000"))
  (wrong "10 squared" "Squared is exponent 2. The exponent here is 3: cubed.")
  (wrong "10 times 3" (false "10^3 = 10 * 3")
    "10 times 3 is 30. The raised 3 says three 10s are multiplied.")
  (hint "Exponent 2 is squared. Exponent 3 is ...?"))
```

```check
(number
  (ask "What is 1 cubed?")
  (answer 1) (from "1^3")
  (wrong-if 3 "3 is 1 · 3. 1 cubed is 1 · 1 · 1.")
  (hint "One unit cube."))
```

---

```check
(number
  (ask "What is 10 squared?")
  (answer 100) (from "10^2")
  (wrong-if 20 "20 is 10 · 2. 10 squared is 10 · 10.")
  (hint "A 10 by 10 square."))
```

```check
(number
  (ask "A cube has edge length 5 centimeters. What is its volume?")
  (answer 125) (from "5^3") (unit "cubic centimeters")
  (wrong-if 25 "25 is 5 squared, the area of one face. The volume is 5 cubed.")
  (wrong-if 15 "15 is 5 · 3. Cubed multiplies three 5s: 5 · 5 · 5.")
  (hint "5 · 5 · 5.")
  (hint "25 · 5 = ?"))
```

So: a number squared is the area of a square with that side length, and a number cubed is the volume of a cube with that edge length.

# Lecture

## A name from a shape

Last time, you saw 5 to the 2nd power as a square of dots. Now look at
why that picture fits so well.

Draw a square with side length 5 units. Fill it with unit squares, one
row at a time.

There are 5 rows of 5. So the area is 5 times 5, which is 25 square
units.

That is why 5 to the 2nd power is read "5 squared". A number squared
is the area of a square with that side length.

```figure
(define r (if (>= (said) 1) (min 5 (+ 1 (floor (seconds)))) 0))
(if (> r 0) (rect 100 36 120 (* 24 r) 'cool))
(grid 100 36 5 5 24)
(frame 100 36 120 120 'ink 2)
(text 90 101 "side 5" 'right 'small 'bold)
(if (>= (said) 2) (text 160 176 "5 rows of 5 = 25 square units" 'centre 'small))
(if (>= (said) 3) (math 160 200 "5^2 = 25"))
```

---

## Three ways to say it

You can say "7 squared". You can say "7 to the 2nd power". Or you can
write 7 with a small raised 2.

All three name the same number: 7 times 7, which is 49.

A number squared is the number times itself. There are two equal
factors, one for each side of the square.

```figure
(still
  (text 160 50 "7 squared" 'centre 'body)
  (text 160 78 "7 to the 2nd power" 'centre 'body)
  (math 160 110 "7^2"))
(if (>= (said) 1) (math 160 155 "7 * 7 = 49" 24))
(if (>= (said) 2) (text 160 205 "the number times itself" 'centre 'small 'bold))
```

---

## Not times 2

Here is the most common slip. What is 6 squared? Some people say 12.

But 12 is 6 times 2. That is only 2 rows of 6.

A square with side 6 has 6 rows of 6. That is 36 unit squares. So 6
squared is 36.

Some people even add, and get 8. The 2 is not added, and it is not a
factor. It counts the 6s.

```figure
(if (>= (said) 1) (rect 30 50 120 40 'warm))
(grid 30 50 6 6 20)
(frame 30 50 120 120 'ink 2)
(text 90 192 "6 by 6" 'centre 'small)
(text 235 70 "6 squared = ?" 'centre 'body)
(if (>= (said) 1) (text 235 105 "2 rows: 12" 'centre 'body))
(if (>= (said) 2) (text 235 140 "6 rows: 36" 'centre 'body 'bold))
(if (>= (said) 3) (text 235 175 "not 8, not 12" 'centre 'small))
```

---

## A list of squares

Here are the first few. 1 squared is 1. 2 squared is 4. 3 squared
is 9. And 4 squared is 16.

They grow by more and more each time. From 1 to 4 you add 3, then 5,
then 7.

Keep going, and you reach 10 squared, which is 100. That is the
hundred square: 10 rows of 10.

```figure
(still
  (grid 24 126 1 1 14)
  (grid 50 112 2 2 14)
  (grid 90 98 3 3 14)
  (grid 144 84 4 4 14)
  (text 31 160 "1" 'centre 'body)
  (text 64 160 "4" 'centre 'body)
  (text 111 160 "9" 'centre 'body)
  (text 172 160 "16" 'centre 'body))
(if (>= (said) 1) (text 112 190 "add 3, then 5, then 7" 'centre 'small))
(if (>= (said) 2)
  (begin
    (grid 236 80 10 10 6)
    (text 266 160 "100" 'centre 'body 'bold)))
```

---

## Cubed

Now go up one more step, from flat to solid. Take a cube with edge
length 2 units.

Build it from unit cubes. The bottom layer is 2 rows of 2, which is 4
cubes. A second layer on top makes 8.

So the volume is 2 times 2 times 2, which is 8 cubic units. That is why
2 to the 3rd power is read "2 cubed".

A number cubed is the volume of a cube with that edge length.

```figure
(still
  (text 160 40 "a cube, edge length 2" 'centre 'body)
  (m6p3-cube 80 170 2 40))
(if (>= (said) 1)
  (begin
    (text 255 110 "2 layers" 'centre 'small)
    (text 255 128 "of 4 cubes" 'centre 'small)))
(if (>= (said) 2) (math 160 198 "2^3 = 8" 24))
```

---

## Layer by layer

Try 3 cubed. The bottom layer is 3 rows of 3. That is 3 squared, or 9
cubes.

There are 3 layers like that. 9 times 3 is 27. So 3 cubed is 27.

Watch out for two slips. 9 is only one layer: that is 3 squared. And 6
is 3 times 2, which is not a cube at all.

```figure
(still (m6p3-cube 50 180 3 28))
(text 240 90 "1 layer: 9" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 240 120 "3 layers: 27" 'centre 'body 'bold)
    (math 240 160 "3^3 = 27")))
(if (>= (said) 2) (text 240 200 "not 9, not 6" 'centre 'small))
```

---

## Square units and cubic units

An area is counted in square units. A volume is counted in cubic units.
The names match: squared for area, cubed for volume.

Each face of a cube is a square. A cube with edge 5 centimeters has
faces of 5 squared, or 25 square centimeters each.

But its volume is 5 cubed. 5 times 5 is 25, and 25 times 5 is 125. So
the volume is 125 cubic centimeters.

So 25 is the area of one face, not the volume. Check which one a
question asks for.

```figure
(still
  (m6p3-cube 30 190 5 16)
  (text 70 210 "edge 5 cm" 'centre 'small)
  (text 300 50 "area: square units" 'right 'small)
  (text 300 70 "volume: cubic units" 'right 'small))
(if (>= (said) 1)
  (begin
    (text 300 110 "one face:" 'right 'small)
    (text 300 128 "25 square cm" 'right 'small)))
(if (>= (said) 2)
  (begin
    (text 300 160 "5 cubed = 125" 'right 'body 'bold)
    (text 300 180 "cubic cm" 'right 'small)))
(if (>= (said) 3) (text 300 210 "25 is one face" 'right 'small))
```

---

## An example, slowly

A cube has edge length 4 inches. What is its volume?

The volume of a cube is its edge length cubed. So write 4 to the 3rd
power, or 4 cubed.

Multiply in turn. 4 times 4 is 16. Then 16 times 4 is 64.

So the volume is 64 cubic inches. As a check, that is 4 layers of 16
cubes each.

```figure
(still (text 160 40 "a cube, edge 4 inches" 'centre 'body 'bold))
(if (>= (said) 1) (math 160 80 "4^3" 28))
(if (>= (said) 2)
  (begin
    (math 160 125 "4 * 4 = 16")
    (math 160 160 "16 * 4 = 64")))
(if (>= (said) 3) (text 160 205 "64 cubic inches" 'centre 'body 'bold))
```

---

## Where you meet them

Squares and cubes show up all around you. A square room 12 feet on
each side has a floor area of 12 squared.

12 times 12 is 144. So the floor is 144 square feet.

A cube 10 centimeters on each edge has a volume of 10 cubed. That is
1,000 cubic centimeters: exactly 1 liter.

```figure
(still
  (frame 30 60 100 100 'ink 2)
  (text 80 178 "12 ft by 12 ft" 'centre 'small))
(if (>= (said) 1) (text 80 205 "144 square feet" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (m6p3-cube 185 160 1 70)
    (text 235 185 "1,000 cubic cm" 'centre 'small 'bold)
    (text 235 205 "1 liter" 'centre 'small)))
```

---

## In short

A number squared is the number times itself. It is the area of a
square with that side length.

A number cubed is three of the number, multiplied. It is the volume of
a cube with that edge length.

And remember: 6 squared is 36, not 12. The exponent counts the
factors.

```figure
(still
  (math 160 60 "5^2 = 25")
  (text 160 88 "area of a square" 'centre 'small))
(if (>= (said) 1)
  (begin
    (math 160 125 "2^3 = 8")
    (text 160 153 "volume of a cube" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "6 squared = 36, not 12" 'centre 'body 'bold))
```
