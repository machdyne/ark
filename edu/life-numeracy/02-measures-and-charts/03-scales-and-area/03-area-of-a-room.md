# Area of a room

```lesson
(objective "Work out the area of a rectangular room in square meters or square feet.")
(minutes 20)
(keywords "area" "square meter" "square foot")
```

You can work out how much floor a room has, to buy carpet, tiles or paint.

The **area** of a shape is how much flat surface it covers. It is counted in squares:

- a **square meter** (m²) is a square 1 m on each side;
- a **square foot** (sq ft) is a square 1 ft on each side.

This room is 5 m by 3 m. Count the squares.

```figure
(grid 60 60 5 3 40)
(text 160 50 "5 m" 'centre 'small)
(text 50 124 "3 m" 'right 'small)
(text 160 200 "each square is 1 square meter" 'centre 'small)
```

```check
(number
  (ask "How many square meters is the floor of this room?")
  (answer 15) (unit "m²") (from "5 * 3")
  (wrong-if 16 "That is the perimeter: 5 + 3 + 5 + 3. Area counts the squares inside, not the edges.")
  (wrong-if 8 "That adds 5 + 3. Count the squares: 3 rows of 5.")
  (hint "There are 3 rows. How many squares in each?"))
```

---

## Length times width

You do not need to draw the squares. For a rectangle:

area = length times width

A room 4.5 m by 3.2 m has an area of 4.5 * 3.2 = 14.4 m². The answer is in square units: m² or sq ft.

```check
(number
  (ask "A bedroom is 12 ft by 11 ft. What is its area, in square feet?")
  (answer 132) (unit "sq ft") (from "12 * 11")
  (wrong-if 46 "That is the perimeter, the distance around. Area is length times width: 12 * 11.")
  (wrong-if 23 "That adds 12 + 11. Area multiplies: 12 * 11.")
  (hint "Multiply the length by the width."))
```

---

## Same units first

Both sides must be in the same unit. A room 4 m by 250 cm: change 250 cm to 2.5 m, then 4 * 2.5 = 10 m².

```check
(number
  (ask "A hallway is 6 m long and 90 cm wide. What is its area, in square meters?")
  (answer 5.4) (unit "m²") (from "6 * 0.9")
  (wrong-if 540 "6 and 90 are in different units. Change 90 cm to 0.9 m first.")
  (hint "90 cm is 0.9 m."))
```

---

## A worked example

```figure
(nu2-room 55 50 210 150 "14 ft" "10 ft" 'grey)
```

```example
(example
  (problem "Carpet costs \$3 a square foot. What does it cost for a room 14 ft by 10 ft?")
  (step "Area: 14 * 10 = 140 sq ft.")
  (step "Cost: 140 * 3.")
  (answer "\$420."))
```

```check
(number
  (ask "Now you: tiles cost \$25 a square meter. What do they cost for a floor 4 m by 3 m, in dollars?")
  (answer 300) (unit "dollars") (from "4 * 3 * 25")
  (wrong-if 350 "That uses the perimeter, 14 m. Tiles cover the floor: the area is 4 * 3 = 12 m².")
  (hint "Find the area first.")
  (hint "Then multiply by \$25."))
```

---

## Practice

```check
(choice
  (ask "A room is 3 m by 3 m. Another is 2 m by 4 m. Which has more floor?")
  (right "The 3 m by 3 m room: 9 m² against 8 m²" (true "3 * 3 > 2 * 4"))
  (wrong "The 2 m by 4 m room, since 4 m is the longest side"
    "The longest side alone does not decide it. Multiply: 2 * 4 = 8 m², less than 3 * 3 = 9 m².")
  (wrong "They are the same, since 3 + 3 = 2 + 4"
    "Adding the sides gives half the perimeter. The areas are 9 m² and 8 m²: they differ.")
  (hint "Work out each area."))
```

```check
(number
  (ask "A patio is 5.5 m by 4 m. What is its area, in m²?")
  (answer 22) (unit "m²") (from "5.5 * 4")
  (wrong-if 19 "That is the perimeter. Area is length times width.")
  (hint "5.5 * 4."))
```

The area of a rectangle is its length times its width, in square units.

# Lecture

## Inside, not around

The perimeter goes around the edge. The area is the other measure: how
much flat surface a shape covers.

You need the area for anything that covers a surface. Carpet or tiles
for a floor. Paint for a wall. Grass seed for a lawn.

```figure
(still
  (rect 70 40 180 110 'cool)
  (frame 70 40 180 110 'ink 1.5)
  (text 160 180 "area: the surface inside" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (frame 70 40 180 110 'warm 4)
    (text 160 205 "perimeter: the edge" 'centre 'small)))
```

---

## Counting in squares

Area is counted in squares. A square meter is a square 1 meter on
each side.

A square foot is a square 1 foot on each side. A foot is a little less
than a third of a meter, so a square foot is much smaller.

```figure
(still
  (rect 60 70 80 80 'cool)
  (frame 60 70 80 80 'ink 1.5)
  (text 100 62 "1 m" 'centre 'small)
  (text 54 114 "1 m" 'right 'small)
  (text 100 180 "1 square meter" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (rect 200 125.6 24.4 24.4 'cool)
    (frame 200 125.6 24.4 24.4 'ink 1.5)
    (text 212 117 "1 ft" 'centre 'small)
    (text 212 180 "1 square foot" 'centre 'small 'bold)))
```

---

## Rows of squares

This room is 5 meters by 3. Lay square meters across its floor.

There are 3 rows, with 5 squares in each row. That makes 15 square
meters.

```figure
(still
  (text 160 50 "5 m" 'centre 'small)
  (text 54 124 "3 m" 'right 'small))
(define n (if (>= (said) 1) (modulo (floor (/ (seconds) 1.5)) 4) 0))
(for-range 0 n (lambda (r) (rect 60 (+ 60 (* 40 r)) 200 40 'cool)))
(grid 60 60 5 3 40)
(if (>= (said) 1)
  (text 160 205 (string-append (fmt n 0) " rows of 5 = " (fmt (* 5 n) 0) " squares") 'centre 'small 'bold))
```

---

## Length times width

You do not need to draw the squares. The number of rows, times the
squares in each row, is the length times the width.

It works with parts of a meter too. Take a room 4 meters by 3.5. Three
full rows of 4 make 12. The half row is 4 halves, which make 2 more.
That is 14, and 4 times 3.5 is 14.

```figure
(still
  (text 160 34 "4 m" 'centre 'small)
  (text 74 114 "3.5 m" 'right 'small)
  (grid 80 40 4 3 40)
  (for-range 0 4 (lambda (i) (frame (+ 80 (* 40 i)) 160 40 20 'ink 1))))
(if (= (said) 0) (text 160 205 "area = length x width" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (for-range 0 4 (lambda (i) (begin (rect (+ 80 (* 40 i)) 160 40 20 'cool) (frame (+ 80 (* 40 i)) 160 40 20 'ink 1))))
    (text 160 205 "12 + 2 = 14 = 4 x 3.5" 'centre 'body 'bold)))
```

---

## Square units

The answer is in square units: square meters, or square feet. That
room is 14 square meters, not 14 meters.

Squares grow fast. A rug 2 meters by 2 covers 4 square meters. Double
each side, to 4 by 4, and it covers 16: four times as much, not twice.

```figure
(still (text 160 40 "14 square meters" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (grid 60 90 2 2 20)
    (text 80 165 "2 by 2: 4" 'centre 'small)
    (grid 170 70 4 4 20)
    (text 210 165 "4 by 4: 16" 'centre 'small)
    (text 160 200 "double the sides: 4 times the area" 'centre 'small 'bold)))
```

---

## Area or perimeter?

The room 5 meters by 3 has a perimeter of 16 meters and an area of 15
square meters. The numbers are close, but they answer different
questions.

So ask what you are buying. Baseboard runs along the edge: perimeter.
Carpet covers the floor: area.

And adding the two sides, 5 plus 3, gives neither. It is just half the
way around.

```figure
(still
  (nu2-room 60 60 200 120 "5 m" "3 m" #f)
  (rect 64 64 192 112 'cool)
  (frame 60 60 200 120 'warm 4)
  (text 160 205 "around: 16 m    inside: 15 sq m" 'centre 'small 'bold))
(if (>= (said) 1) (text 160 30 "baseboard: edge   carpet: floor" 'centre 'small))
```

---

## Same units first

As with the perimeter, both sides must be in the same unit before you
multiply.

A hall runner is 3 meters long and 80 centimeters wide. Change 80
centimeters to 0.8 meters. Then 3 times 0.8 is 2.4 square meters.

Multiply 3 by 80 as they stand, and you get 240: a hundred times too
big, and in no unit at all.

```figure
(still
  (rect 40 90 240 64 'cool)
  (frame 40 90 240 64 'ink 1.5)
  (text 160 82 "3 m" 'centre 'small))
(text 160 126 (if (>= (said) 1) "0.8 m wide" "80 cm wide") 'centre 'small 'bold)
(if (>= (said) 1) (text 160 185 "3 x 0.8 = 2.4 sq m" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 208 "not 3 x 80 = 240" 'centre 'small))
```

---

## An example, slowly

Carpet costs 20 a square meter. How much for a room 4 meters by 3.5?

First the area: 4 times 3.5 is 14 square meters.

Then the cost: 14 times 20 is 280.

Check it: the room is a little under 4 by 4, which is 16 square
meters, or 320. So 280 is about right.

One more check: is it the area? The perimeter here is 15 meters, and
15 times 20 is 300. That looks just as believable, which is why you
must ask what you multiplied.

```figure
(still
  (nu2-room 70 50 160 140 "4 m" "3.5 m" #f)
  (text 280 30 "20 per sq m" 'right 'small))
(if (>= (said) 1) (text 150 90 "4 x 3.5 = 14 sq m" 'centre 'small 'bold))
(if (>= (said) 2) (text 150 115 "14 x 20 = 280" 'centre 'body 'bold))
(if (>= (said) 3) (text 150 140 "check: 16 x 20 = 320" 'centre 'small))
(if (>= (said) 4) (text 150 210 "not the perimeter: 15 x 20" 'centre 'small))
```

---

## In short

The area is the surface a shape covers, counted in squares. For a
rectangle, it is the length times the width.

Put both sides in the same unit first, and give the answer in square
units.

Next, the practice: you will work out some areas yourself.

```figure
(still
  (grid 100 40 4 3 30 'grey)
  (text 160 170 "area = length x width" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 195 "same units; square units" 'centre 'small))
```
