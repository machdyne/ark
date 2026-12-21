# The perimeter formula

```lesson
(objective "Use the formula P = 2 x l + 2 x w, or P = 2 x (l + w), to find the perimeter of a rectangle.")
(standards "4.MD.A.3")
(minutes 20)
```

You can find the perimeter of a rectangle with a formula too.

A rectangle has 2 long sides of the same length and 2 short sides of the same width.

```figure
(frame 50 60 220 110 'ink 2.5)
(text 160 52 "l" 'centre 'body 'bold)
(text 160 190 "l" 'centre 'body 'bold)
(text 40 120 "w" 'right 'body 'bold)
(text 280 120 "w" 'left 'body 'bold)
(caption "2 lengths and 2 widths")
```

So the perimeter is 2 lengths plus 2 widths:

$$ P = 2 * l + 2 * w $$

```check
(number
  (ask "A rectangle is 8 cm long and 5 cm wide. What is its perimeter, in cm?")
  (answer 26) (unit "cm") (from "2 * 8 + 2 * 5")
  (wrong-if 13 "That is only 1 length and 1 width: half the way around. Double it.")
  (wrong-if 40 "40 is the area. Perimeter adds the sides: 8 + 5 + 8 + 5.")
  (hint "2 × 8 + 2 × 5"))
```

---

## Another way

You can add 1 length and 1 width first. That goes halfway around. Then double it:

$$ P = 2 * (l + w) $$

For 8 cm and 5 cm: $2 * (8 + 5) = 2 * 13 = 26$. Both formulas give 26 cm.

```check
(number
  (ask "Use P = 2 × (l + w). A rectangle is 7 m long and 3 m wide. What is its perimeter, in meters?")
  (answer 20) (unit "m") (from "2 * (7 + 3)")
  (wrong-if 17 "That is 2 × 7 + 3: the parentheses mean add 7 + 3 first, then double.")
  (wrong-if 21 "21 is the area. Perimeter is 2 × (7 + 3).")
  (hint "7 + 3 = 10. Then 2 × 10."))
```

---

## A worked example

```example
(example
  (problem "A pool is 25 m long and 10 m wide. What is its perimeter?")
  (step "P = 2 × (l + w).")
  (step "l + w = 25 + 10 = 35.")
  (step (number (ask "2 × 35 = ?") (answer 70) (from "2 * (25 + 10)")
          (wrong-if 35 "35 is halfway around. Double it.")))
  (answer "The perimeter is 70 m."))
```

---

## Practice

```check
(number
  (ask "A field is 120 m long and 80 m wide. What is its perimeter, in meters?")
  (answer 400) (unit "m") (from "2 * (120 + 80)")
  (wrong-if 200 "200 is 1 length and 1 width: halfway. Double it.")
  (hint "120 + 80 = 200."))
```

```check
(number
  (ask "A square has sides of 9 inches. What is its perimeter, in inches?")
  (answer 36) (unit "in") (from "4 * 9")
  (wrong-if 81 "81 is the area. The perimeter is 4 sides of 9.")
  (wrong-if 18 "That is only 2 sides. A square has 4.")
  (hint "4 × 9"))
```

---

```check
(choice
  (ask "Which does NOT give the perimeter of a rectangle 6 ft by 4 ft?")
  (right "6 × 4" (true "6 * 4 = 24") (false "6 * 4 = 20"))
  (wrong "2 × 6 + 2 × 4" (true "2 * 6 + 2 * 4 = 20") "This is the perimeter: 2 lengths and 2 widths, 20 ft.")
  (wrong "2 × (6 + 4)" (true "2 * (6 + 4) = 20") "This is the perimeter too: halfway, 10, doubled.")
  (wrong "6 + 4 + 6 + 4" (true "6 + 4 + 6 + 4 = 20") "This adds all 4 sides: the perimeter, 20 ft.")
  (hint "Which one is the area?"))
```

Use P = 2 × l + 2 × w, or P = 2 × (l + w), for the perimeter of a rectangle.

# Lecture

## Around the edge

Perimeter is the distance around the edge of a shape.

Here is a rectangle 8 centimeters long and 5 centimeters wide. Watch a
dot walk around it.

It walks 8, then 5, then 8, then 5. That is 26 centimeters in all.

```figure
(still
  (frame 80 40 160 100 'ink 2)
  (text 160 32 "8 cm" 'centre 'small)
  (text 248 94 "5 cm" 'left 'small))
(if (>= (said) 1)
  (let* ((d (modulo (* 80 (seconds)) 520))
         (x (cond ((< d 160) (+ 80 d)) ((< d 260) 240) ((< d 420) (- 240 (- d 260))) (else 80)))
         (y (cond ((< d 160) 40) ((< d 260) (+ 40 (- d 160))) ((< d 420) 140) (else (- 140 (- d 420))))))
    (circle x y 5 'warm)))
(if (>= (said) 2) (text 160 195 "8 + 5 + 8 + 5 = 26 cm" 'centre 'big 'bold))
```

---

## Two of each

A rectangle's opposite sides are the same length. So it has 2 lengths
and 2 widths.

You can take the 2 lengths together. 2 times 8 is 16.

Then take the 2 widths together. 2 times 5 is 10.

Add them: 16 plus 10 is 26. As a formula, $P = 2 * l + 2 * w$.

```say
(say "Add them: 16 plus 10 is 26. As a formula, P equals 2 times l, plus 2 times w.")
```

```figure
(still
  (frame 80 40 160 100 'ink 2)
  (text 160 32 "8 cm" 'centre 'small)
  (text 160 158 "8 cm" 'centre 'small)
  (text 72 94 "5 cm" 'right 'small)
  (text 248 94 "5 cm" 'left 'small))
(if (>= (said) 1)
  (begin
    (line 80 40 240 40 'warm 5)
    (line 80 140 240 140 'warm 5)
    (text 90 182 "2 x 8 = 16" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (line 80 40 80 140 'cool 5)
    (line 240 40 240 140 'cool 5)
    (text 230 182 "2 x 5 = 10" 'centre 'small)))
(if (>= (said) 3) (math 160 215 "P = 2 * l + 2 * w" 20))
```

---

## Halfway around

Here is another way. Go from one corner to the opposite corner. That is
one length and one width.

It is halfway around. 8 plus 5 is 13.

The other half is just the same. So double it: 2 times 13 is 26.

As a formula, $P = 2 * (l + w)$. Do the part in parentheses first.

```say
(say "As a formula, P equals 2 times, l plus w. Do the part in parentheses first.")
```

```figure
(still
  (frame 80 40 160 100 'ink 2)
  (text 160 32 "8 cm" 'centre 'small)
  (text 248 94 "5 cm" 'left 'small))
(path (list 80 40 240 40 240 140) 'warm 5)
(if (>= (said) 1) (text 160 162 "8 + 5 = 13: halfway" 'centre 'body))
(if (>= (said) 2)
  (begin
    (path (list 240 140 80 140 80 40) 'cool 5)
    (text 160 186 "2 x 13 = 26" 'centre 'body 'bold)))
(if (>= (said) 3) (math 160 215 "P = 2 * (l + w)" 20))
```

---

## The same 4 sides

Both formulas give 26. That is no accident.

2 lengths and 2 widths are the same as 2 pairs of one length and one
width.

It is the same 4 sides, just added in a different order.

```figure
(define (seg x y n role) (rect x y (* 9 n) 22 role) (frame x y (* 9 n) 22 'ink 1) (text (+ x (* 4.5 n)) (- y 6) (fmt n 0) 'centre 'small))
(still
  (seg 43 70 8 'warm) (seg 115 70 8 'warm) (seg 187 70 5 'cool) (seg 232 70 5 'cool))
(if (>= (said) 1)
  (begin
    (seg 43 140 8 'warm) (seg 115 140 5 'cool) (seg 160 140 8 'warm) (seg 232 140 5 'cool)
    (line 43 172 158 172 'ink 1.5)
    (line 160 172 277 172 'ink 1.5)
    (text 100 188 "8 + 5" 'centre 'small)
    (text 218 188 "8 + 5" 'centre 'small)))
(if (>= (said) 2) (math 160 212 "2 * 8 + 2 * 5 = 2 * (8 + 5)" 18))
```

---

## A square

A square is a rectangle with all 4 sides the same.

So its perimeter is just 4 times one side.

A square with sides of 7 inches has a perimeter of 4 times 7. That is
28 inches. The formula agrees: 2 times 14 is 28.

```figure
(still (frame 104 40 112 112 'ink 2) (text 160 32 "7 in" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 96 100 "7 in" 'right 'small)
    (text 224 100 "7 in" 'left 'small)
    (text 160 168 "7 in" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 196 "4 x 7 = 28 inches" 'centre 'body 'bold)
    (text 160 215 "2 x (7 + 7) = 28" 'centre 'small)))
```

---

## Two slips

Watch out for two slips. Take a rectangle 9 meters long and 2 meters
wide.

Some people multiply, 9 times 2, and get 18. But that is the area: the
space inside.

Others add 9 and 2, and stop at 11. That only goes halfway around.

The perimeter is 2 times 11. That is 22 meters.

```figure
(still
  (frame 61 50 198 44 'ink 2)
  (text 160 42 "9 m" 'centre 'small)
  (text 267 76 "2 m" 'left 'small))
(if (>= (said) 1)
  (begin
    (text 160 130 "9 x 2 = 18: the area" 'centre 'body)
    (line 90 126 230 126 'bad 2)))
(if (>= (said) 2)
  (begin
    (text 160 160 "9 + 2 = 11: halfway" 'centre 'body)
    (line 90 156 230 156 'bad 2)))
(if (>= (said) 3) (text 160 205 "2 x 11 = 22 m" 'centre 'big 'bold))
```

---

## An example, slowly

Rosa's garden is 14 meters long and 6 meters wide. How much fence goes
all the way around it?

A fence goes around the edge. So you need the perimeter.

Use P equals 2 times, l plus w. First, l plus w: 14 plus 6 is 20.

Then double it. 2 times 20 is 40. Rosa needs 40 meters of fence.

Check with the other formula. 2 times 14 is 28. 2 times 6 is 12. And
28 plus 12 is 40.

```figure
(still
  (rect 62 40 196 84 'plant)
  (text 160 32 "14 m" 'centre 'small)
  (text 266 86 "6 m" 'left 'small))
(frame 62 40 196 84 'ink (if (>= (said) 1) 4 1.5))
(if (>= (said) 2) (text 160 150 "14 + 6 = 20" 'centre 'body))
(if (>= (said) 3) (text 160 178 "2 x 20 = 40 m" 'centre 'big 'bold))
(if (>= (said) 4) (text 160 208 "check: 28 + 12 = 40" 'centre 'small))
```

---

## Laps of a field

You meet perimeter when you run laps. A school field is 90 meters long
and 60 meters wide.

One lap is the perimeter. 90 plus 60 is 150, and 2 times 150 is 300
meters.

So 4 laps are 4 times 300. That is 1,200 meters.

```figure
(still
  (rect 70 40 180 120 'plant)
  (frame 70 40 180 120 'ink 2)
  (text 160 32 "90 m" 'centre 'small)
  (text 258 104 "60 m" 'left 'small))
(define d (modulo (* 120 (seconds)) 600))
(define x (cond ((< d 180) (+ 70 d)) ((< d 300) 250) ((< d 480) (- 250 (- d 300))) (else 70)))
(define y (cond ((< d 180) 40) ((< d 300) (+ 40 (- d 180))) ((< d 480) 160) (else (- 160 (- d 480)))))
(circle x y 5 'warm)
(if (>= (said) 1) (text 160 188 "1 lap = 2 x 150 = 300 m" 'centre 'body))
(if (>= (said) 2) (text 160 212 "4 x 300 = 1,200 m" 'centre 'body 'bold))
```

---

## In short

Perimeter is the distance around the edge.

For a rectangle, add 2 lengths and 2 widths: P equals 2 times l, plus
2 times w.

Or go halfway around and double it: P equals 2 times, l plus w. Both
give the same answer.

```figure
(still (text 160 50 "perimeter: around the edge" 'centre 'body 'bold))
(if (>= (said) 1) (math 160 115 "P = 2 * l + 2 * w" 24))
(if (>= (said) 2) (math 160 180 "P = 2 * (l + w)" 24))
```
