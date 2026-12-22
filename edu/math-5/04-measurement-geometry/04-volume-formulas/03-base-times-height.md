# Volume = base x height

```lesson
(objective "Use the formula V = b x h, where b is the area of the base, and explain why it gives the same volume as V = l x w x h.")
(standards "5.MD.C.5a" "5.MD.C.5b")
(minutes 25)
(keywords "base (of a prism)")
```

You can find a volume from the area of one face and the height.

The **base** of a prism is the face it stands on. The height is then the edge that meets the base at a right angle.

```figure
(m5p4-boxo 70 200 4 3 3 36)
(line 70 200 118.6 162.2 'cool 1.5)
(line 118.6 162.2 262.6 162.2 'cool 1.5)
(line 118.6 162.2 118.6 54.2 'cool 1.5)
(label 142 215 "the base: 4 by 3, at the bottom")
(text 64 150 "height 3" 'small 'right)
(caption "Thin dashed (or blue) lines: hidden edges")
```

The base here is 4 by 3 units. Its area is $4 * 3 = 12$ square units.

```check
(number
  (ask "A box stands on a base 5 cm by 2 cm. What is the area of its base?")
  (answer 10) (unit "square cm") (from "5 * 2")
  (wrong-if 7 "That adds 5 + 2. The area of a rectangle is length × width.")
  (wrong-if 14 "14 is the perimeter of the base. Area is length × width: 5 × 2.")
  (hint "Area of a rectangle: length × width."))
```

---

## The formula

The base's area tells how many unit cubes cover it: 1 layer. The height tells how many layers.

$$ V = b * h $$

b is the area of the base. Some books write B for it.

```check
(number
  (ask "A prism has a base with an area of 12 square units and a height of 3 units. What is its volume?")
  (answer 36) (unit "cubic units") (from "12 * 3")
  (wrong-if 15 "That adds 12 + 3. The volume is the layer, 12 cubes, times 3 layers.")
  (hint "V = b × h = 12 × 3"))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 5, 5.MD.C.5b: apply the formulas V = l x w x h and V = b x h")
```

---

## The same as l x w x h

The base is l by w, so its area is $b = l * w$.

So $b * h$ is $l * w * h$: the two formulas give the same volume.

```check
(choice
  (ask "A box is 6 by 2 by 4 units. Which equals V = l × w × h?")
  (right "12 × 4, with 12 the area of the 6 by 2 base" (true "(6 * 2) * 4 = 6 * 2 * 4"))
  (wrong "12 + 4" (false "12 + 4 = 6 * 2 * 4") "The base is 12 cubes in a layer, and there are 4 layers. Multiply: 12 × 4.")
  (wrong "6 × 4" (false "6 * 4 = 6 * 2 * 4") "That leaves out the width 2. The base is 6 × 2 = 12.")
  (hint "b = 6 × 2"))
```

---

## Any face can be the base

Stand a box on a different face, and that face is the base. The volume does not change.

A box 5 by 2 by 3: on the 5 by 2 face, $V = 10 * 3$. On the 2 by 3 face, $V = 6 * 5$. Both are 30.

```check
(number
  (ask "Lay the same box on its 5 by 3 face. The base area is 15. What is the height now?")
  (answer 2) (unit "units") (from "30 / 15")
  (wrong-if 3 "3 is part of the base now. The edge left over, at a right angle to the base, is 2.")
  (hint "The edges are 5, 2 and 3. Which one is not in the base?"))
```

---

## A worked example

```example
(example
  (problem "A fish tank has a base with an area of 300 square inches. It is 12 inches tall. Find its volume.")
  (step "V = b × h")
  (step "V = 300 × 12")
  (step (number (ask "300 × 12 = ? cubic inches") (answer 3600) (from "300 * 12")
          (wrong-if 312 "That adds. Multiply the base area by the height.")))
  (answer "3,600 cubic inches."))
```

---

## Practice

```check
(number
  (ask "A box's base has an area of 20 square cm. The box is 6 cm tall. What is its volume?")
  (answer 120) (unit "cubic cm") (from "20 * 6")
  (wrong-if 26 "That adds. V = b × h = 20 × 6.")
  (hint "20 × 6 = ?"))
```

```check
(number
  (ask "A prism has a base 7 ft by 4 ft and a height of 2 ft. Use V = b × h. What is the volume?")
  (answer 56) (unit "cubic ft") (from "(7 * 4) * 2")
  (wrong-if 28 "28 is b, the base area. Multiply by the height 2.")
  (hint "b = 7 × 4 = 28."))
```

V = b × h, with b the area of the base, gives the same volume as V = l × w × h.

# Lecture

## Grouping it a new way

Last time, you used V equals l times w times h. Now you group the same
numbers a new way.

Length times width is the area of the bottom. Call that area b. Then
the volume is b times h.

```figure
(still (math 160 75 "V = l * w * h" 28))
(if (>= (said) 1)
  (begin
    (text 160 120 "l x w: the area of the bottom" 'centre 'small)
    (math 160 175 "V = b * h" 28)))
```

---

## The base

The base of a prism is the face it stands on. Here, the base is the
bottom: five by three units.

The height is the edge that meets the base at a right angle. Here it
goes straight up: four units.

The area of the base is five times three: fifteen square units. We
call it b. Some books write a capital B instead.

```figure
(still (m5p4-boxo 100 190 5 3 4 26))
(path '(100 190 230 190 265.1 162.7 135.1 162.7 100 190) 'warm 3)
(text 165 212 "base: 5 by 3" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (line 100 190 100 86 'warm 4)
    (text 92 140 "height 4" 'right 'small 'bold)))
(if (>= (said) 2) (text 160 35 "b = 5 x 3 = 15 square units" 'centre 'body 'bold))
```

---

## Why b times h works

Why does this work? Cover the base with unit cubes. Fifteen square
units of base hold fifteen cubes: one layer.

The height says how many layers fit. Here, four.

So the volume is fifteen times four: sixty cubic units.

```figure
(define n (cond ((= (said) 0) 1) ((= (said) 1) (+ 1 (modulo (floor (/ (seconds) 1.2)) 4))) (else 4)))
(m5p4-boxo 100 190 5 3 4 26)
(m5p4-box 100 190 5 3 n 26)
(text 160 30 (string-append "15 cubes a layer, " (fmt n 0) (if (= n 1) " layer" " layers")) 'centre 'small)
(if (>= (said) 2) (text 160 215 "15 x 4 = 60 cubic units" 'centre 'body 'bold))
```

---

## The same formula

The base is a rectangle, l by w. So its area, b, is l times w.

Put that into b times h, and you get l times w times h. It is the same
formula, grouped another way.

For this box: fifteen times four, or five times three times four. Both
give sixty.

```figure
(still (math 160 55 "V = b * h" 24))
(math 160 105 "b = l * w" 22)
(if (>= (said) 1) (math 160 155 "V = (l * w) * h" 22))
(if (>= (said) 2) (text 160 205 "15 x 4 = 5 x 3 x 4 = 60" 'centre 'body 'bold))
```

---

## Any face can be the base

A box can stand on any face. Whatever face it stands on is the base.

Stand this box on its end. The base is three by four, which is twelve,
and the height is five. Twelve times five is sixty.

Lay it on its big side. The base is five by four, which is twenty, and
the height is three. Twenty times three is sixty again.

The volume does not change. Only the way you group the numbers does.

```figure
(still
  (m5p4-boxo 25 150 5 3 4 12)
  (text 60 175 "15 x 4" 'centre 'small)
  (text 60 195 "= 60" 'centre 'small))
(if (>= (said) 1)
  (begin
    (m5p4-boxo 125 150 3 4 5 12)
    (text 150 175 "12 x 5" 'centre 'small)
    (text 150 195 "= 60" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (m5p4-boxo 210 150 5 4 3 12)
    (text 250 175 "20 x 3" 'centre 'small)
    (text 250 195 "= 60" 'centre 'small)))
(if (>= (said) 3) (text 160 40 "always 60 cubic units" 'centre 'body 'bold))
```

---

## Which edge is the height?

A common slip is to pick the wrong edge for the height.

Lay the box on its five by four face. The base is twenty. The edges five
and four are both in the base.

The height is the edge left over: three. Twenty times four would be
eighty, and that is not the volume.

```figure
(still (m5p4-boxo 80 180 5 4 3 26))
(if (>= (said) 1)
  (begin
    (path '(80 180 210 180 256.8 143.6 126.8 143.6 80 180) 'warm 3)
    (text 160 40 "base: 5 x 4 = 20" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (line 80 180 80 102 'warm 4)
    (text 72 145 "3" 'right 'body 'bold)
    (text 160 212 "20 x 3 = 60, not 20 x 4" 'centre 'body 'bold)))
```

---

## When you know the base area

Sometimes you know the area of the base, but not its sides. That is
when b times h is handy.

Say the bottom of a box covers forty-eight square inches. The box is
ten inches tall.

Then the volume is forty-eight times ten: four hundred eighty cubic
inches. You never needed the length or the width.

```figure
(still
  (m5p4-boxo 100 185 4 3 5 20)
  (path '(100 185 180 185 207 164 127 164 100 185) 'warm 3))
(if (>= (said) 1)
  (begin
    (text 160 30 "b = 48 square inches" 'centre 'small)
    (text 92 135 "10 in" 'right 'small 'bold)))
(if (>= (said) 2) (text 160 212 "V = 48 x 10 = 480 cubic inches" 'centre 'body 'bold))
```

---

## One example, slowly

A sandbox is six feet long and four feet wide. Sand fills it two feet
deep. How much sand is that?

The base is the bottom: six by four, which is twenty-four square feet.

The height is how deep the sand is: two feet.

Twenty-four times two is forty-eight. There are forty-eight cubic feet
of sand.

Check with length times width times height. Six times four times two is
also forty-eight.

```figure
(still
  (m5p4-box 60 180 6 4 2 25)
  (text 135 198 "6 ft" 'centre 'small)
  (text 262 170 "4 ft" 'left 'small)
  (text 52 160 "2 ft" 'right 'small))
(if (>= (said) 1) (text 160 30 "b = 6 x 4 = 24 square feet" 'centre 'small))
(if (>= (said) 2) (text 160 52 "h = 2 feet" 'centre 'small))
(if (>= (said) 3) (text 160 215 "V = 24 x 2 = 48 cubic feet" 'centre 'body 'bold))
(if (>= (said) 4) (text 160 74 "check: 6 x 4 x 2 = 48" 'centre 'small 'bold))
```

---

## In short

The base is the face a prism stands on. Its area is b.

The volume is b times h: the cubes in one layer, times the number of
layers.

It is the same as l times w times h, and any face can be the base. Next,
you will try some yourself.

```figure
(still (math 160 60 "V = b * h" 28))
(if (>= (said) 1) (text 160 115 "one layer x the number of layers" 'centre 'small))
(if (>= (said) 2) (math 160 180 "V = l * w * h" 22))
```
