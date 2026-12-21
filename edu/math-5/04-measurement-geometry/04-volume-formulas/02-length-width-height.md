# Volume = length x width x height

```lesson
(objective "Use the formula V = l x w x h to find the volume of a rectangular prism with whole-number edge lengths.")
(standards "5.MD.C.5b")
(minutes 25)
```

You can find the volume of any box with a formula.

A rectangular prism has a length and a width along its bottom. Its **height** is the length of an edge that goes straight up from the bottom.

```figure
(m5p4-boxo 70 200 5 3 2 30)
(label 145 218 "5 cm")
(text 248 194 "3 cm" 'small)
(text 64 175 "2 cm" 'small 'right)
(caption "Length 5 cm, width 3 cm, height 2 cm")
```

```check
(number
  (ask "What is the height of this box? (cm)")
  (answer 2) (unit "cm") (from "2")
  (wrong-if 5 "5 cm is the length, along the front of the bottom. The height goes straight up.")
  (wrong-if 3 "3 cm is the width, going back. The height goes straight up.")
  (hint "Which edge goes up?"))
```

---

## The formula

The volume of a rectangular prism is length times width times height:

$$ V = l * w * h $$

V is the volume. l, w and h are the letters for the length, width and height.

For the box above: $V = 5 * 3 * 2 = 30$. Its volume is 30 cubic centimeters.

```check
(number
  (ask "A box is 6 inches long, 4 inches wide and 3 inches tall. What is its volume?")
  (answer 72) (unit "cubic in") (from "6 * 4 * 3")
  (wrong-if 13 "That adds 6 + 4 + 3. The formula multiplies: 6 × 4 × 3.")
  (wrong-if 24 "6 × 4 = 24 is one layer of cubes. Multiply by the height 3 too.")
  (hint "V = l × w × h")
  (hint "6 × 4 = 24, and 24 × 3 = ?"))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 5, 5.MD.C.5b: apply the formula V = l x w x h")
```

---

## Why it works

Imagine the box packed with 1-centimeter cubes. Each layer has l × w cubes. There are h layers.

So l × w × h counts every cube, hidden ones too.

```check
(choice
  (ask "A box is 4 cm long, 2 cm wide and 5 cm tall. What does 4 × 2 count?")
  (right "the cubes in one layer" (true "4 * 2 = 8"))
  (wrong "all the cubes" "4 × 2 = 8 counts one layer. There are 5 layers, so multiply by 5 too.")
  (wrong "the layers" "There are 5 layers: the height. 4 × 2 is the cubes in each layer.")
  (hint "Length times width covers the bottom."))
```

---

## A worked example

```example
(example
  (problem "A brick is 8 inches long, 4 inches wide and 2 inches tall. Find its volume.")
  (step "V = l × w × h")
  (step "V = 8 × 4 × 2")
  (step (number (ask "8 × 4 × 2 = ? cubic inches") (answer 64) (from "8 * 4 * 2")
          (wrong-if 14 "That adds the edges. Multiply: 8 × 4 = 32, then 32 × 2.")))
  (answer "64 cubic inches."))
```

---

## Practice

```check
(number
  (ask "A box is 10 cm long, 5 cm wide and 4 cm tall. What is its volume?")
  (answer 200) (unit "cubic cm") (from "10 * 5 * 4")
  (wrong-if 19 "That adds. Multiply: 10 × 5 × 4.")
  (hint "10 × 5 = 50."))
```

```check
(number
  (ask "A cube has edges 3 feet long. What is its volume?")
  (answer 27) (unit "cubic ft") (from "3 * 3 * 3")
  (wrong-if 9 "3 × 3 = 9 is one layer. A cube is 3 tall too: 9 × 3.")
  (wrong-if 12 "12 is a cube's number of edges, not its volume. Multiply 3 × 3 × 3.")
  (hint "Length, width and height are all 3."))
```

---

```check
(number
  (ask "A shoe box is 12 inches long, 7 inches wide and 5 inches tall. What is its volume?")
  (answer 420) (unit "cubic in") (from "12 * 7 * 5")
  (wrong-if 84 "84 is one layer: 12 × 7. Multiply by the height 5.")
  (hint "12 × 7 = 84.")
  (hint "84 × 5 = ?"))
```

The volume of a rectangular prism is V = l × w × h, in cubic units.

# Lecture

## A box with no cubes

Last time, you found volume by stacking layers of cubes.

But a real box has no cubes drawn on it. It is just a box.

So you measure its edges instead, and use a formula.

```figure
(if (< (said) 1) (m5p4-box 70 190 5 3 2 30) (m5p4-boxo 70 190 5 3 2 30))
(text 160 40 (if (< (said) 1) "layers of cubes" "just a box") 'centre 'body)
(if (>= (said) 2) (text 160 215 "measure the edges" 'centre 'body 'bold))
```

---

## Length, width, height

A box has a length, a width, and a height.

The length runs along the front of the bottom. The width goes back from
the front.

The height is the edge that goes straight up from the bottom.

```figure
(still (m5p4-boxo 70 190 5 3 2 30))
(if (>= (said) 1)
  (begin
    (line 70 190 220 190 'warm 4)
    (text 145 210 "length" 'centre 'small 'bold)
    (line 220 190 260.5 158.5 'warm 4)
    (text 250 192 "width" 'left 'small 'bold)))
(if (>= (said) 2)
  (begin
    (line 70 190 70 130 'warm 4)
    (text 62 165 "height" 'right 'small 'bold)))
```

---

## The formula

The formula is $V = l * w * h$.

```say
(say "The formula is: V equals l times w times h.")
```

V stands for the volume. The letters l, w and h stand for the length,
the width and the height.

The answer is in cubic units. If the edges are in centimeters, the
volume is in cubic centimeters.

```figure
(still (math 160 80 "V = l * w * h" 32))
(if (>= (said) 1)
  (begin
    (text 160 130 "V: the volume" 'centre 'small)
    (text 160 150 "l, w, h: length, width, height" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "edges in cm: cubic centimeters" 'centre 'body 'bold))
```

---

## Why it works

Why does it work? Imagine packing this box with one-centimeter cubes.

The bottom layer is five by three: fifteen cubes. That is the length
times the width.

The height is two, so there are two layers. Fifteen times two is
thirty.

So the volume is thirty cubic centimeters. The formula counts every
cube, without drawing any.

```figure
(define n (if (>= (said) 2) 2 (if (= (said) 1) 1 0)))
(m5p4-boxo 70 190 5 3 2 30)
(if (> n 0) (m5p4-box 70 190 5 3 n 30))
(if (= (said) 0) (text 160 50 "imagine 1 cm cubes" 'centre 'body))
(if (>= (said) 1) (text 300 40 "a layer: 5 x 3 = 15" 'right 'small))
(if (>= (said) 2) (text 300 62 "2 layers: 15 x 2 = 30" 'right 'small))
(if (>= (said) 3) (text 160 215 "30 cubic centimeters" 'centre 'body 'bold))
```

---

## An easy pair first

You multiply three numbers two at a time. You can pick any pair first.

So pick an easy pair. Say a box is twenty-five centimeters long, seven
wide, and four tall.

Twenty-five times four is one hundred. Then one hundred times seven is
seven hundred.

The volume is seven hundred cubic centimeters.

```figure
(still (math 160 50 "V = 25 * 7 * 4" 24))
(if (>= (said) 1) (text 160 92 "an easy pair: 25 and 4" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 130 "25 x 4 = 100" 'centre 'body)
    (text 160 156 "100 x 7 = 700" 'centre 'body)))
(if (>= (said) 3) (text 160 205 "700 cubic centimeters" 'centre 'body 'bold))
```

---

## Two slips

Watch for two slips.

Volume is not in square units. Square centimeters measure area, a flat
surface. Volume is in cubic centimeters.

And use the same unit for all three edges. A box one meter long and
twenty centimeters wide? Change the meter to one hundred centimeters
first.

```figure
(still (text 160 40 "two slips" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 86 "30 square cm" 'centre 'body)
    (line 100 81 220 81 'bad 2)
    (text 160 112 "30 cubic cm" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 164 "1 m and 20 cm?" 'centre 'body)
    (text 160 190 "1 m = 100 cm first" 'centre 'body 'bold)))
```

---

## A cube

A cube is a rectangular prism whose edges are all the same length.

Here every edge is four inches. So the length, width and height are all
four.

Four times four is sixteen. Sixteen times four is sixty-four. The
volume is sixty-four cubic inches.

```figure
(still (m5p4-box 100 180 4 4 4 20))
(if (>= (said) 1)
  (begin
    (text 140 200 "4 in" 'centre 'small)
    (text 92 144 "4 in" 'right 'small)
    (text 202 176 "4 in" 'left 'small)))
(if (>= (said) 2) (text 160 40 "4 x 4 x 4 = 64 cubic inches" 'centre 'body 'bold))
```

---

## One example, slowly

A fish tank is fifty centimeters long, twenty wide, and thirty tall.
What is its volume?

Use the formula: fifty times twenty times thirty.

Fifty times twenty is one thousand. One thousand times thirty is thirty
thousand.

The volume is thirty thousand cubic centimeters.

A cubic centimeter is the same as a milliliter. So the tank holds
thirty thousand milliliters: thirty liters.

```figure
(still
  (m5p4-boxo 50 190 5 2 3 20)
  (text 100 208 "50 cm" 'centre 'small)
  (text 174 140 "30 cm" 'left 'small)
  (text 174 196 "20 cm" 'left 'small))
(if (>= (said) 1) (text 160 36 "V = 50 x 20 x 30" 'centre 'small))
(if (>= (said) 2) (text 160 58 "50 x 20 = 1,000; then x 30 = 30,000" 'centre 'small))
(if (>= (said) 3) (text 160 82 "30,000 cubic centimeters" 'centre 'small 'bold))
(if (>= (said) 4) (text 160 104 "30,000 mL = 30 L" 'centre 'small 'bold))
```

---

## Different boxes, same volume

Two boxes can look different and still have the same volume.

One box is six by two by two. That is twenty-four cubic units.

The other is four by three by two. That is also twenty-four. The
formula lets you compare them without filling them.

```figure
(still
  (m5p4-boxo 30 170 6 2 2 18)
  (m5p4-boxo 180 170 4 3 2 18))
(if (>= (said) 1) (text 85 200 "6 x 2 x 2 = 24" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 220 200 "4 x 3 x 2 = 24" 'centre 'small)
    (text 160 50 "the same volume" 'centre 'body 'bold)))
```

---

## In short

The volume of a rectangular prism is length times width times height.

Measure the three edges in the same unit. Then multiply them, in any
order.

The answer is in cubic units. Next, you will try some yourself.

```figure
(still (math 160 60 "V = l * w * h" 28))
(m5p4-boxo 90 190 4 2 2 30)
(if (>= (said) 1) (text 160 215 "the same unit, any order" 'centre 'small))
(if (>= (said) 2) (text 160 100 "cubic units" 'centre 'body 'bold))
```

```sources
(source "NIST Handbook 44, Appendix C: 1 milliliter = 1 cubic centimeter")
```
