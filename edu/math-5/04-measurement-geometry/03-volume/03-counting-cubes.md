# Counting cubes

```lesson
(objective "Find the volume of a solid figure packed with unit cubes without gaps or overlaps by counting them, including cubes hidden from view.")
(standards "5.MD.C.3b" "5.MD.C.4")
(minutes 25)
```

You can find a volume by counting unit cubes, even the ones you cannot see.

This is a drawing of a solid made of unit cubes. It is 3 cubes wide, 2 deep and 2 tall.

```figure
(m5p4-box 80 200 3 2 2 45)
(caption "3 wide, 2 deep, 2 tall")
```

You see 10 cubes. 2 are hidden: the back row of the bottom layer has 3 cubes, and you see only the one on the right.

```check
(number
  (ask "What is the volume of this solid?")
  (answer 12) (unit "cubic units") (from "3 * 2 * 2")
  (wrong-if 10 "10 is the cubes you can see. 2 more are hidden at the back of the bottom layer.")
  (hint "Count one layer: 3 in front and 3 behind.")
  (hint "2 layers of 6 = ?"))
```

---

## Count by layers

Counting one by one is slow, and you can miss hidden cubes. Count one layer, then add the layers.

The top layer shows all its cubes. Every layer below it is the same.

```figure
(define n (slider 'n 1 3 3 "Layers" 1))
(m5p4-box 70 210 4 2 n 40)
(caption "4 wide, 2 deep: 8 cubes a layer")
```

```check
(number
  (ask "With 3 layers, what is the volume?")
  (answer 24) (unit "cubic units") (from "8 + 8 + 8")
  (wrong-if 8 "8 is one layer. There are 3 layers of 8.")
  (wrong-if 18 "That counts only the cubes you see. Each layer has 8, hidden ones too.")
  (hint "Each layer has 4 × 2 = 8 cubes.")
  (hint "8 + 8 + 8 = ?"))
```

---

## A solid that is not a box

This solid has a bottom layer 3 wide and 2 deep. On top, at the left, are 2 more cubes, one in front and one behind.

```figure
(m5p4-cubes 90 200 45 '((0 1 0) (1 1 0) (2 1 0) (0 1 1) (0 0 0) (1 0 0) (2 0 0) (0 0 1)))
```

1 cube is hidden: the back left cube of the bottom layer.

```check
(number
  (ask "What is the volume of this solid?")
  (answer 8) (unit "cubic units") (from "3 * 2 + 2")
  (wrong-if 7 "7 is the cubes you see. The back left cube of the bottom layer is hidden.")
  (wrong-if 12 "That counts 2 full layers. The top layer has only 2 cubes.")
  (hint "Bottom layer: 3 × 2. Top: 2.")
  (hint "6 + 2 = ?"))
```

---

## A worked example

```figure
(m5p4-box 110 210 2 2 3 45)
(caption "2 wide, 2 deep, 3 tall")
```

```example
(example
  (problem "Find the volume of this tower of unit cubes.")
  (step "The top layer has 2 in front and 2 behind: 4 cubes.")
  (step "There are 3 layers. 2 cubes are hidden: the back left cube of each lower layer.")
  (step (number (ask "4 + 4 + 4 = ? cubic units") (answer 12) (from "4 * 3")
          (wrong-if 10 "10 is the cubes you see. Count the 2 hidden ones too.")))
  (answer "12 cubic units."))
```

---

## Practice

```figure
(m5p4-box 60 200 5 2 2 38)
(caption "5 wide, 2 deep, 2 tall")
```

```check
(number
  (ask "What is the volume of this solid?")
  (answer 20) (unit "cubic units") (from "5 * 2 * 2")
  (wrong-if 10 "10 is one layer. There are 2 layers.")
  (wrong-if 16 "That counts only cubes you see. 4 cubes are hidden at the back of the bottom layer.")
  (hint "One layer: 5 × 2 = 10."))
```

```check
(number
  (ask "A box is packed with 4 layers of unit cubes, 6 cubes in each layer. What is its volume?")
  (answer 24) (unit "cubic units") (from "4 * 6")
  (wrong-if 10 "That adds 4 + 6. There are 4 layers of 6 cubes each: 4 × 6.")
  (hint "4 layers of 6."))
```

Count one layer, then add up the layers: that counts the hidden cubes too.

# Lecture

## Cubes you cannot see

Last time, you met unit cubes. Pack a solid with them, count them, and
you have its volume in cubic units.

But in a big solid, many cubes are hidden. They sit at the back, and
inside.

So you need a way to count cubes you cannot see.

```figure
(still (m5p4-box 60 190 4 3 3 36))
(if (= (said) 1) (text 160 215 "many cubes are hidden" 'centre 'body))
(if (>= (said) 2) (text 160 215 "how do you count them?" 'centre 'body 'bold))
```

---

## Counting what you see

Here is a solid four cubes wide, two deep and two tall. Try to count the
cubes you see.

There are eight in front, and four more on top, behind them. One more
shows its side at the back on the right. That is thirteen.

But three cubes are hidden, at the back of the bottom layer. Counting
only what you see gives the wrong answer.

```figure
(still (m5p4-box 60 180 4 2 2 45))
(if (>= (said) 1) (text 160 30 "you see 13 cubes" 'centre 'body))
(if (>= (said) 2) (text 160 212 "3 more are hidden" 'centre 'body 'bold))
```

---

## Count by layers

Here is a better way. Look at the top layer. You can see every one of
its cubes.

Lift it off. It has four in front and four behind: eight cubes.

The layer under it is the same. So it has eight cubes too, hidden ones
and all.

Eight plus eight is sixteen. The volume is sixteen cubic units.

```figure
(define gap (if (>= (said) 1) 30 0))
(m5p4-box 60 190 4 2 1 45)
(m5p4-box 60 (- 145 gap) 4 2 1 45)
(if (>= (said) 1) (text 160 28 "top layer: 4 + 4 = 8" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 215 "8 + 8 = 16 cubic units" 'centre 'body 'bold))
```

---

## Stacking layers

Here is a bigger layer: five cubes wide and three deep. That is three
rows of five, or fifteen cubes.

Now stack more layers on it, one at a time.

Each layer adds fifteen cubes. Three layers make fifteen plus fifteen
plus fifteen: forty-five cubic units.

Adding the same layer again and again is multiplying: three times
fifteen.

```figure
(define h (cond ((= (said) 0) 1) ((= (said) 1) (+ 1 (modulo (floor (/ (seconds) 1.2)) 3))) (else 3)))
(m5p4-box 50 200 5 3 h 34)
(text 160 40
  (cond ((< (said) 2) (string-append "layers: " (fmt h 0) "   cubes: " (fmt (* 15 h) 0)))
        ((= (said) 2) "15 + 15 + 15 = 45")
        (else "3 x 15 = 45 cubic units"))
  'centre 'body 'bold)
```

---

## Not a box

Some solids are not boxes. This one is a staircase, two cubes deep.

Count it by layers. The bottom layer is three wide and two deep: six
cubes.

The middle layer is two wide and two deep: four. The top layer is one
wide and two deep: two.

Six plus four plus two is twelve cubic units. Three of those cubes are
hidden from view.

```figure
(still
  (m5p4-cubes 70 185 40
    '((0 1 0) (1 1 0) (2 1 0) (0 1 1) (1 1 1) (0 1 2)
      (0 0 0) (1 0 0) (2 0 0) (0 0 1) (1 0 1) (0 0 2))))
(if (>= (said) 1) (text 255 170 "6" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 255 130 "4" 'centre 'body 'bold)
    (text 255 90 "2" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 215 "6 + 4 + 2 = 12 cubic units" 'centre 'body 'bold))
```

---

## Squares are not cubes

A common slip is to count squares, not cubes. On this solid, you can
see twenty squares.

There are eight on the front, eight on the top, and four on the right
side.

But a corner cube shows two or three squares, and a hidden cube shows
none. So twenty is wrong. By layers, the volume is sixteen.

```figure
(still (m5p4-box 60 180 4 2 2 45))
(text 160 30
  (cond ((= (said) 0) "20 squares?")
        ((= (said) 1) "8 + 8 + 4 = 20 squares")
        (else "count cubes: 16"))
  'centre 'body 'bold)
(if (>= (said) 2) (text 160 212 "some cubes show 2 or 3 squares" 'centre 'small))
```

---

## One example, slowly

Here is a big cube built from unit cubes. It is three wide, three deep
and three tall.

Look at the top layer. Three rows of three: nine cubes.

Every layer is the same, and there are three layers. Nine plus nine
plus nine is twenty-seven.

The volume is twenty-seven cubic units. Eight of those cubes are hidden
from view!

```figure
(still (m5p4-box 70 190 3 3 3 36))
(if (>= (said) 1)
  (begin
    (path '(70 82 178 82 226.6 44.2 118.6 44.2 70 82) 'warm 3)
    (text 270 70 "top: 9" 'centre 'small 'bold)))
(if (>= (said) 2) (text 270 110 "3 layers" 'centre 'small))
(if (>= (said) 2) (text 160 215 "9 + 9 + 9 = 27 cubic units" 'centre 'body 'bold))
(if (>= (said) 3) (text 270 150 "8 hidden" 'centre 'small 'bold))
```

---

## Stacks in a store

Stores often stack boxes in big blocks like this. Nobody counts every
box one by one.

Count the top layer: six in a row, and three rows. That is eighteen
boxes.

There are two layers, so there are thirty-six boxes. The boxes in the
middle are counted too.

```figure
(still (m5p4-box 50 180 6 3 2 30))
(if (>= (said) 1) (text 160 50 "top layer: 6 x 3 = 18" 'centre 'body))
(if (>= (said) 2) (text 160 212 "2 layers: 18 + 18 = 36 boxes" 'centre 'body 'bold))
```

---

## In short

To find the volume of a solid made of unit cubes, count every cube,
even the hidden ones.

Count one layer from the top, where every cube shows. Then add the
layers.

If the layers are not the same, count each one, and add. Next, you
will try some yourself.

```figure
(still (m5p4-box 90 180 3 2 3 36))
(text 160 30 "count the hidden cubes too" 'centre 'body)
(if (>= (said) 1) (text 160 205 "one layer, then add the layers" 'centre 'body 'bold))
```
