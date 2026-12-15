# The area formula

```lesson
(objective "Use the formula A = l x w to find the area of a rectangle, and explain it with unit squares.")
(standards "4.MD.A.3")
(minutes 20)
(keywords "formula")
```

You can find the area of any rectangle by multiplying its length by its width.

This rectangle is 6 units long and 4 units wide. It has 4 rows of 6 unit squares.

```figure
(define l (slider 'l 2 8 6 "Length" 1))
(define w (slider 'w 2 5 4 "Width" 1))
(grid 40 30 l w 28)
(frame 40 30 (* l 28) (* w 28) 'ink 2.5)
(text 160 200 (string-append (fmt l 0) " × " (fmt w 0) " = " (fmt (* l w) 0)) 'centre 'big 'bold)
(caption "Area in square units")
```

```check
(number
  (ask "How many unit squares cover a rectangle 6 units long and 4 units wide?")
  (answer 24) (unit "square units") (from "6 * 4")
  (wrong-if 10 "That adds 6 + 4. There are 4 rows of 6 squares: 4 × 6.")
  (wrong-if 20 "20 is the perimeter: the way around. Area counts the squares inside.")
  (hint "4 rows of 6."))
```

---

## A formula

A **formula** is a rule written with letters that tells you how to work out an amount.

The area of a rectangle is its length times its width:

$$ A = l * w $$

A is the area, l is the length and w is the width.

```check
(choice
  (ask "A rectangle is 9 cm long and 3 cm wide. Which shows its area with the formula?")
  (right "A = 9 × 3 = 27 square cm" (true "9 * 3 = 27"))
  (wrong "A = 9 + 3 = 12 square cm" (false "9 * 3 = 12") "That adds the sides. The formula multiplies: l × w.")
  (wrong "A = 9 + 3 + 9 + 3 = 24 square cm" (false "9 * 3 = 24") "That adds all 4 sides: the perimeter. Area is l × w.")
  (hint "A = l × w"))
```

---

## Big rectangles

The formula works when the squares are too many to count. A field 40 m long and 30 m wide has area $40 * 30 = 1200$ square meters.

```check
(number
  (ask "A parking lot is 50 m long and 20 m wide. What is its area, in square meters?")
  (answer 1000) (unit "square m") (from "50 * 20")
  (wrong-if 140 "140 is the perimeter. Area is l × w: 50 × 20.")
  (wrong-if 70 "That adds 50 + 20. Area multiplies: 50 × 20.")
  (hint "5 × 2 = 10, then 2 zeros."))
```

---

## A worked example

```figure
(frame 40 70 240 90 'ink 2.5)
(text 160 60 "16 ft" 'centre 'small)
(text 34 120 "6 ft" 'right 'small)
(caption "A rug, to scale")
```

```example
(example
  (problem "A rug is 16 feet long and 6 feet wide. What is its area?")
  (step "Use the formula A = l × w.")
  (step "A = 16 × 6.")
  (step (number (ask "16 × 6 = ?") (answer 96) (from "16 * 6")
          (wrong-if 22 "That adds. The formula multiplies l × w.")))
  (answer "The rug has an area of 96 square feet."))
```

---

## Practice

```check
(number
  (ask "A garden is 12 m long and 8 m wide. What is its area, in square meters?")
  (answer 96) (unit "square m") (from "12 * 8")
  (wrong-if 40 "40 is the perimeter. Area is l × w: 12 × 8.")
  (wrong-if 20 "That adds 12 + 8. Multiply: 12 × 8.")
  (hint "A = 12 × 8"))
```

```check
(number
  (ask "A poster is 24 inches long and 18 inches wide. What is its area, in square inches?")
  (answer 432) (unit "square in") (from "24 * 18")
  (wrong-if 84 "84 is the perimeter. Area multiplies: 24 × 18.")
  (hint "24 × 18 = 24 × 10 + 24 × 8."))
```

---

```check
(number
  (ask "A square has sides of 15 cm. What is its area, in square centimeters?")
  (answer 225) (unit "square cm") (from "15 * 15")
  (wrong-if 60 "60 is the perimeter of the square. Area is 15 × 15.")
  (wrong-if 30 "That adds 15 + 15. Multiply: 15 × 15.")
  (hint "A square's length and width are the same: 15 × 15."))
```

The area formula A = l × w counts the unit squares for you.

# Lecture

## How much space?

Area tells you how much space a flat shape covers.

We measure it in unit squares. A unit square is 1 unit long and 1
unit wide.

The area is how many unit squares it takes to cover the shape, with no
gaps and no overlaps.

```figure
(still (frame 76 50 168 112 'ink 2.5))
(if (>= (said) 1)
  (begin
    (rect 20 60 28 28 'warm)
    (frame 20 60 28 28 'ink 1.5)
    (text 34 104 "1 unit" 'centre 'tiny)
    (text 34 114 "square" 'centre 'tiny)))
(if (>= (said) 2) (grid 76 50 6 4 28))
(if (>= (said) 2) (caption "no gaps, no overlaps"))
```

---

## Count the squares

This rectangle is 6 units long and 4 units wide.

Watch it fill with unit squares, one at a time.

When it is full, there are 24 squares. So its area is 24 square
units.

```figure
(still
  (grid 76 40 6 4 28)
  (text 160 30 "6 units" 'centre 'small)
  (text 68 100 "4" 'right 'small))
(define n (if (>= (said) 1) (min 24 (floor (* 4 (modulo (seconds) 10)))) 0))
(for-range 0 n
  (lambda (i)
    (rect (+ 78 (* 28 (modulo i 6))) (+ 42 (* 28 (quotient i 6))) 24 24 'warm)))
(frame 76 40 168 112 'ink 2.5)
(text 160 190 (string-append (fmt n 0) " squares") 'centre 'big 'bold)
```

---

## Rows make it quick

You do not have to count one by one. Look at the rows.

Each row has 6 squares. There are 4 rows.

4 rows of 6 is 4 times 6. That is 24, the same as counting.

```figure
(still (grid 76 40 6 4 28) (frame 76 40 168 112 'ink 2.5))
(define r (if (>= (said) 1) (min 4 (+ 1 (floor (modulo (seconds) 6)))) 0))
(for-range 0 r
  (lambda (i)
    (rect 78 (+ 42 (* 28 i)) 164 24 (if (even? i) 'warm 'cool))
    (text 256 (+ 60 (* 28 i)) "6" 'small 'bold)))
(if (>= (said) 2) (text 160 195 "4 x 6 = 24" 'centre 'big 'bold))
```

---

## A formula

A formula is a rule written with letters. It tells you how to work
out an amount.

For a rectangle, the area is the length times the width:
$A = l * w$.

```say
(say "For a rectangle, the area is the length times the width: A equals l times w.")
```

A is the area. l is the length, and w is the width. Put in the
numbers, and multiply.

```figure
(still (frame 76 40 168 84 'ink 2.5))
(text 160 32 "l = length" 'centre 'small)
(text 70 86 "w" 'right 'small 'bold)
(if (>= (said) 1) (math 160 165 "A = l * w" 30))
(if (>= (said) 2) (text 160 215 "A: area" 'centre 'small))
```

---

## A mistake to watch for

Some people add the length and the width. 6 plus 4 is 10. But that is
not the area.

Others add all 4 sides and get 20. That is the perimeter: the way
around the edge. Watch the dot go around.

Area is not the edge. It counts the squares inside. 4 times 6 is 24.

```figure
(still (grid 76 40 6 4 28) (frame 76 40 168 112 'ink 2.5))
(if (>= (said) 0) (text 160 180 "6 + 4 = 10: no" 'centre 'small))
(if (>= (said) 1)
  (let* ((d (modulo (* 60 (seconds)) 560))
         (x (cond ((< d 168) (+ 76 d)) ((< d 280) 244) ((< d 448) (- 244 (- d 280))) (else 76)))
         (y (cond ((< d 168) 40) ((< d 280) (+ 40 (- d 168))) ((< d 448) 152) (else (- 152 (- d 448))))))
    (circle x y 5 'bad)
    (text 160 200 "6 + 4 + 6 + 4 = 20: the edge" 'centre 'small)))
(if (>= (said) 2) (text 160 225 "area: 4 x 6 = 24 inside" 'centre 'body 'bold))
```

---

## Too many to count

The formula helps most when there are too many squares to count.

A field is 40 meters long and 30 meters wide. That would be a lot of
squares!

Use the formula. 4 times 3 is 12. Then put on the 2 zeros. The area is
1,200 square meters.

```figure
(still (rect 60 40 200 150 'plant) (frame 60 40 200 150 'ink 2))
(text 160 32 "40 m" 'centre 'small)
(text 54 120 "30 m" 'right 'small)
(if (>= (said) 1) (grid 60 40 40 30 5 'paper))
(if (>= (said) 2) (text 160 220 "40 x 30 = 1,200 square m" 'centre 'body 'bold))
```

---

## An example, slowly

A rug is 16 feet long and 6 feet wide. What is its area?

Use the formula. A equals 16 times 6.

Here is a trick. Split 16 into 10 and 6. 10 times 6 is 60. 6 times 6
is 36.

Add them: 60 and 36 make 96. The rug is 96 square feet.

```figure
(still (frame 32 60 256 96 'ink 2.5))
(text 160 52 "16 ft" 'centre 'small)
(text 26 112 "6 ft" 'right 'tiny)
(if (>= (said) 1) (text 160 30 "A = 16 x 6" 'centre 'body))
(if (>= (said) 2)
  (begin
    (rect 34 62 156 92 'warm)
    (line 192 60 192 156 'ink 2)
    (text 112 112 "10 x 6 = 60" 'centre 'small 'bold)
    (text 240 112 "6 x 6 = 36" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 200 "60 + 36 = 96 square feet" 'centre 'body 'bold))
```

---

## Tiles on a floor

You use area when you cover a floor with square tiles.

Say a floor is 8 tiles long and 5 tiles wide. How many tiles do you
need?

8 times 5 is 40. You need 40 tiles. The formula counts them for you.

```figure
(still (grid 48 40 8 5 28))
(define n (if (>= (said) 1) (min 40 (floor (* 6 (modulo (seconds) 9)))) 0))
(for-range 0 n
  (lambda (i)
    (rect (+ 50 (* 28 (modulo i 8))) (+ 42 (* 28 (quotient i 8))) 24 24 'earth)))
(frame 48 40 224 140 'ink 2)
(if (>= (said) 2) (text 160 210 "8 x 5 = 40 tiles" 'centre 'big 'bold))
```

---

## In short

Area counts the unit squares inside a shape.

For a rectangle, you do not need to count them. Use the formula: area
is length times width.

And remember: the perimeter goes around the edge. The area fills the
inside.

```figure
(still (grid 76 40 6 4 28) (frame 76 40 168 112 'ink 2.5))
(if (>= (said) 1) (math 160 190 "A = l * w" 28))
(if (>= (said) 2) (text 160 228 "area: inside. perimeter: edge" 'centre 'small))
```
