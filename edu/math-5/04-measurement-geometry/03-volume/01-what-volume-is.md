# What volume is

```lesson
(objective "Explain volume as the amount of space a solid figure takes up, and compare two solids by how many same-size cubes build them.")
(standards "5.MD.C.3")
(minutes 20)
(keywords "volume" "solid figure")
```

Some shapes are flat, and some take up space.

A square drawn on paper is flat. A box, a ball and a brick are not flat. A **solid figure** is a shape that takes up space, like a box.

```figure
(m5p4-shape '(30 120 110 120 110 200 30 200) #f)
(label 70 225 "a flat square")
(m5p4-boxo 190 200 1 1 1 80)
(label 230 225 "a cube: a solid figure")
```

The cube is drawn on flat paper, but it shows a solid: you see its front, top and right side.

```check
(choice
  (ask "Which is a solid figure?")
  (right "a brick")
  (wrong "a rectangle drawn on paper" "A drawing of a rectangle is flat. A solid figure takes up space, like a brick.")
  (wrong "a line segment" "A line segment has only length. It takes up no space.")
  (hint "Could you hold it in your hand and fill a box with it?"))
```

---

## Volume

The **volume** of a solid figure is the amount of space it takes up.

A flat shape has area, but no volume: it takes up no space.

You can measure volume with cubes that are all the same size. Count how many cubes build the solid.

```figure
(m5p4-cubes 110 190 30 '((0 0 0) (1 0 0) (2 0 0) (0 0 1) (1 0 1) (2 0 1)))
(caption "A solid built from same-size cubes, 1 row deep")
```

```check
(number
  (ask "How many cubes build this solid? It is 1 row deep, so no cube is hidden.")
  (answer 6) (unit "cubes") (from "3 * 2")
  (wrong-if 5 "Count again: 3 cubes in the bottom row and 3 in the top row.")
  (hint "Count the bottom row, then the top row.")
  (hint "3 + 3 = ?"))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 5, 5.MD.C.3: volume as an attribute of solid figures")
```

---

## Same volume, different shape

Solid A and solid B are built from the same-size cubes. Each is 1 row deep.

```figure
(m5p4-cubes 30 190 30 '((0 0 0) (1 0 0) (2 0 0) (0 0 1) (1 0 1) (2 0 1)))
(m5p4-cubes 180 190 30 '((0 0 0) (1 0 0) (2 0 0) (0 0 1) (1 0 1) (0 0 2)))
(label 75 220 "A") (label 225 220 "B")
```

```check
(choice
  (ask "Which solid has the greater volume?")
  (right "They have the same volume." (true "3 + 3 = 3 + 2 + 1"))
  (wrong "B, because it is taller" "B is taller, but it has 6 cubes, the same as A. Volume counts the space, not how tall it looks.")
  (wrong "A, because it is wider" "A is wider, but it has 6 cubes, the same as B.")
  (hint "Count the cubes in each.")
  (hint "A: 3 + 3. B: 3 + 2 + 1."))
```

---

## A worked example

Some cubes can be hidden. This solid is 2 cubes wide, 2 deep and 2 tall. 1 cube is hidden: the one at the back of the bottom layer, on the left.

```figure
(m5p4-box 110 200 2 2 2 50)
(caption "2 wide, 2 deep, 2 tall")
```

```example
(example
  (problem "How many cubes build this solid?")
  (step "The bottom layer has 2 in front and 2 behind: 4 cubes.")
  (step "The top layer is the same: 4 cubes.")
  (step (number (ask "So how many cubes in all?") (answer 8) (from "4 + 4")
          (wrong-if 7 "7 is the cubes you can see. Count the hidden one too.")))
  (answer "8 cubes."))
```

---

## Practice

```check
(choice
  (ask "Solid C is 7 cubes. Solid D is 9 cubes of the same size. Which takes up more space?")
  (right "D" (true "9 > 7"))
  (wrong "C" (false "7 > 9") "C has 7 cubes and D has 9. More same-size cubes take up more space.")
  (wrong "You cannot tell without seeing them" "The cubes are all the same size, so the count tells you. 9 cubes take more space than 7.")
  (hint "Which has more cubes of the same size?"))
```

```check
(choice
  (ask "Does a square drawn on paper have volume?")
  (right "No: it is flat, so it takes up no space.")
  (wrong "Yes: its area is its volume" "Area measures a flat surface. Volume measures space, and a flat square takes up none.")
  (hint "Volume is space taken up."))
```

Volume is the space a solid figure takes up; you can compare volumes by counting same-size cubes.

# Lecture

## Flat or solid?

Draw a square on paper. Can you fill it with water? No. It is flat. It
takes up no space.

Now think of a box. You can hold it. You can fill it with sand.

A box is a solid figure: a shape that takes up space. A ball and a brick
are solid figures too.

```figure
(still
  (m5p4-shape '(30 120 110 120 110 200 30 200) #f)
  (label 70 225 "a flat square"))
(if (>= (said) 1)
  (begin
    (m5p4-boxo 190 200 1 1 1 80)
    (label 230 225 "a solid cube")))
(if (>= (said) 2) (text 160 40 "solid: it takes up space" 'centre 'body 'bold))
```

---

## A drawing of a solid

The cube here is drawn on flat paper. So how can it show a solid?

You see three of its faces at once: the front, the top, and the right
side. The slanted lines show depth.

Depth is how far back the shape goes. A flat shape has no depth.

```figure
(still (m5p4-boxo 110 190 1 1 1 100))
(if (>= (said) 1)
  (begin
    (text 160 145 "front" 'centre 'small 'bold)
    (text 182 78 "top" 'centre 'small 'bold)
    (text 232 140 "side" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (arrow 210 200 250 168 'warm 2)
    (text 262 206 "depth" 'centre 'small)))
```

---

## Volume

The volume of a solid is the amount of space it takes up.

A big box has a big volume. A sugar cube has a small one.

A flat square has area, but no volume. Area covers a flat surface.
Volume fills space.

```figure
(still
  (m5p4-boxo 40 180 3 2 2 40)
  (m5p4-boxo 250 180 1 1 1 16))
(if (>= (said) 1)
  (begin
    (text 100 210 "big volume" 'centre 'small)
    (text 262 210 "small" 'centre 'small)))
(if (>= (said) 2) (text 160 40 "area: flat. volume: space." 'centre 'body 'bold))
```

---

## Measure with cubes

How do you measure space? You use cubes that are all the same size.

Build the solid from cubes, one at a time. Watch.

Then count. This solid is six cubes. Its volume is six cubes.

```figure
(define all '((0 0 0) (1 0 0) (2 0 0) (0 0 1) (1 0 1) (2 0 1)))
(define (take l n) (if (or (= n 0) (not (pair? l))) '() (cons (car l) (take (cdr l) (- n 1)))))
(define n
  (cond ((>= (said) 2) 6)
        ((= (said) 1) (min 6 (+ 1 (floor (modulo (seconds) 8)))))
        (else 1)))
(m5p4-cubes 110 170 30 (take all n))
(text 160 210 (string-append "cubes: " (fmt n 0)) 'centre 'body 'bold)
```

---

## Same-size cubes

The cubes must all be the same size. Here is why.

This big cube is one cube. But it takes up the same space as eight
small cubes.

So the count depends on the cube you use. To compare two solids, count
with cubes of the same size.

```figure
(still (m5p4-boxo 40 180 1 1 1 80))
(text 80 210 "1 big cube" 'centre 'small)
(if (>= (said) 1)
  (begin
    (m5p4-box 190 180 2 2 2 40)
    (text 230 210 "8 small cubes" 'centre 'small)
    (text 160 40 "the same space" 'centre 'body 'bold)))
(if (>= (said) 2) (caption "compare with the same size of cube"))
```

---

## Taller is not more

Solid A and solid B are built from the same cubes. Each is one row deep.

B is taller. Does it take up more space?

Count. A has three and three: six. B has three, two and one: six.

They have the same volume. Volume counts the space, not how tall a
shape looks.

```figure
(still
  (m5p4-cubes 30 180 30 '((0 0 0) (1 0 0) (2 0 0) (0 0 1) (1 0 1) (2 0 1)))
  (m5p4-cubes 180 180 30 '((0 0 0) (1 0 0) (2 0 0) (0 0 1) (1 0 1) (0 0 2)))
  (label 75 205 "A") (label 225 205 "B"))
(if (= (said) 1) (text 160 40 "B is taller..." 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 75 226 "3 + 3 = 6" 'centre 'small)
    (text 225 226 "3 + 2 + 1 = 6" 'centre 'small)))
(if (>= (said) 3) (text 160 40 "the same volume" 'centre 'body 'bold))
```

---

## Hidden cubes, slowly

Some cubes can hide. This solid is two cubes wide, two deep, and two
tall.

You can see seven cubes. One is hidden at the back of the bottom layer.

So count by layers. Lift off the top layer. The bottom layer has two in
front and two behind: four cubes.

The top layer has four too. Four plus four is eight cubes.

```figure
(define lift
  (if (>= (said) 2) (* 50 (- 0.5 (* 0.5 (cos (/ (* 2 pi (seconds)) 4))))) 0))
(m5p4-box 110 210 2 2 1 50)
(m5p4-box 110 (- 160 lift) 2 2 1 50)
(if (= (said) 1) (text 40 40 "you see 7" 'small 'bold))
(if (>= (said) 2) (text 10 190 "bottom: 4" 'small 'bold))
(if (>= (said) 3)
  (begin
    (text 10 (- 140 lift) "top: 4" 'small 'bold)
    (text 160 234 "4 + 4 = 8 cubes" 'centre 'body 'bold)))
```

---

## Space all around

Volume is about space, so you meet it often.

When you pack a box, you ask how much space is inside it. A shelf of
books fills space. A fish tank holds a volume of water.

Every time, the question is the same: how much space?

```figure
(still (m5p4-box 70 190 5 3 3 24))
(if (>= (said) 1) (text 160 40 "how much space inside?" 'centre 'body))
(if (>= (said) 2) (text 160 222 "volume: how much space" 'centre 'body 'bold))
```

---

## In short

A solid figure takes up space. Its volume is how much space it takes
up.

To measure volume, build the solid from same-size cubes and count them.

Remember the hidden cubes, and remember that taller is not always more.
Next, you will try some yourself.

```figure
(still (m5p4-box 110 180 2 2 2 40))
(text 160 40 "volume: the space it takes up" 'centre 'body)
(if (>= (said) 1) (text 160 210 "count same-size cubes" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 232 "count the hidden ones too" 'centre 'small))
```
