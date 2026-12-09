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
