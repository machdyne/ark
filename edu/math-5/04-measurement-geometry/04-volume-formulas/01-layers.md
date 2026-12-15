# Layers of cubes

```lesson
(objective "Find the volume of a rectangular prism as the number of layers times the cubes in each layer, and see that it equals length x width x height.")
(standards "5.MD.C.5a")
(minutes 20)
```

You can find a volume by multiplying instead of counting every cube.

This rectangular prism is packed with unit cubes. Its bottom layer is 4 cubes long and 3 cubes wide.

```figure
(define n (slider 'n 1 4 2 "Layers" 1))
(m5p4-box 70 215 4 3 n 34)
(text 300 30 (string-append (fmt n 0) " layers of 12") 'right 'small)
(caption "4 long, 3 wide: 12 cubes a layer")
```

The bottom layer has $4 * 3 = 12$ cubes.

```check
(number
  (ask "How many cubes are in each layer?")
  (answer 12) (unit "cubes") (from "4 * 3")
  (wrong-if 7 "That adds 4 + 3. A layer is 4 rows of 3 cubes, an array: 4 × 3.")
  (hint "A layer is an array: 4 by 3."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 5, 5.MD.C.5a: find the volume by packing with unit cubes; it is the same as multiplying the edge lengths")
```

---

## Layers times cubes

With 2 layers, the volume is $2 * 12 = 24$ cubic units.

Move the slider: each layer adds 12 more cubes.

```check
(number
  (ask "With 4 layers, what is the volume?")
  (answer 48) (unit "cubic units") (from "4 * 12")
  (wrong-if 16 "That adds 12 + 4. There are 4 layers of 12 cubes: 4 × 12.")
  (wrong-if 19 "That adds 4 + 3 + 12. Multiply the cubes in a layer by the layers: 12 × 4.")
  (hint "4 layers of 12."))
```

---

## Three edges, one product

The cubes in a layer are length × width. The number of layers is how tall the prism is.

So the volume is length × width × how tall: $4 * 3 * 4 = 48$.

```check
(choice
  (ask "A prism is 5 cubes long, 2 wide and 3 tall. Which gives its volume?")
  (right "5 × 2 × 3" (true "5 * 2 * 3 = 30"))
  (wrong "5 + 2 + 3" (false "5 + 2 + 3 = 30") "Adding the edges gives 10, not the cubes. Multiply: a layer of 5 × 2, then 3 layers.")
  (wrong "5 × 2" "5 × 2 = 10 is one layer. There are 3 layers.")
  (hint "Cubes in a layer, times the layers."))
```

---

## A worked example

```figure
(m5p4-box 90 200 3 2 5 26)
(caption "3 long, 2 wide, 5 tall")
```

```example
(example
  (problem "Find the volume of this prism of unit cubes.")
  (step "One layer: 3 × 2 = 6 cubes.")
  (step "There are 5 layers.")
  (step (number (ask "6 × 5 = ? cubic units") (answer 30) (from "3 * 2 * 5")
          (wrong-if 10 "That adds 3 + 2 + 5. Multiply: 6 cubes a layer, 5 layers.")))
  (answer "30 cubic units = 3 × 2 × 5."))
```

---

## Practice

```check
(number
  (ask "A prism of unit cubes has 6 layers, each 2 cubes long and 2 wide. What is its volume?")
  (answer 24) (unit "cubic units") (from "2 * 2 * 6")
  (wrong-if 10 "That adds 2 + 2 + 6. Each layer has 2 × 2 = 4 cubes, and there are 6 layers.")
  (hint "One layer: 2 × 2 = 4."))
```

```check
(number
  (ask "A prism is 7 cubes long, 3 wide and 2 tall. What is its volume?")
  (answer 42) (unit "cubic units") (from "7 * 3 * 2")
  (wrong-if 21 "21 is one layer. There are 2 layers.")
  (hint "7 × 3 = 21 a layer."))
```

The volume of a prism of cubes is the cubes in a layer times the layers: length × width × how tall.

# Lecture

## Too many to count

Here is a box packed with cubes. What is its volume?

You could count every cube, one by one. That is slow. And many of the
cubes are hidden inside.

There is a faster way. You can multiply.

```figure
(still (m5p4-box 60 200 6 4 5 20))
(text 160 40 "how many cubes?" 'centre 'body 'bold)
(if (= (said) 1) (text 160 226 "1, 2, 3, ... too slow" 'centre 'small))
(if (>= (said) 2) (text 160 226 "a faster way: multiply" 'centre 'small 'bold))
```

---

## One layer

Start with the bottom layer. It is four cubes long and three cubes
wide.

Look at it from above. It is an array of cubes, four by three.

Four times three is twelve. So each layer has twelve cubes.

```figure
(still (m5p4-box 30 160 4 3 1 30))
(text 90 200 "4 long, 3 wide" 'centre 'small)
(if (>= (said) 1)
  (begin
    (grid 210 70 4 3 22)
    (text 254 60 "from above" 'centre 'small)))
(if (>= (said) 2) (text 160 226 "4 x 3 = 12 cubes a layer" 'centre 'body 'bold))
```

---

## Stack the layers

Now stack another layer on top. It is the same: twelve more cubes.

Keep stacking. Watch the volume grow by twelve each time.

Four layers of twelve is forty-eight cubes.

```figure
(define n
  (cond ((>= (said) 2) 4)
        ((= (said) 1) (+ 1 (modulo (floor (/ (seconds) 1.2)) 4)))
        (else 2)))
(m5p4-box 70 215 4 3 n 30)
(text 300 30 (string-append (fmt n 0) " x 12 = " (fmt (* 12 n) 0)) 'right 'body 'bold)
```

---

## Cubic units

Each cube here is a unit cube. Each of its edges is one unit long.

So we measure volume in cubic units. This prism has a volume of
forty-eight cubic units.

```figure
(still (m5p4-boxo 110 170 1 1 1 90))
(text 155 188 "1 unit" 'centre 'small)
(text 102 130 "1" 'right 'small)
(text 234 172 "1" 'small)
(if (>= (said) 1) (text 160 222 "48 cubic units" 'centre 'body 'bold))
```

---

## Three edges

Look at where the numbers came from.

The cubes in a layer are the length times the width: four times three.

The number of layers is the height: four.

So the volume is length times width times height. Four times three
times four is forty-eight.

```figure
(still (m5p4-box 70 210 4 3 4 30))
(if (>= (said) 1)
  (begin
    (text 130 228 "length 4" 'centre 'small)
    (text 250 196 "width 3" 'small)))
(if (>= (said) 2) (text 64 150 "height 4" 'right 'small))
(if (>= (said) 3) (text 300 30 "4 x 3 x 4 = 48" 'right 'body 'bold))
```

---

## Do not add

Watch out for adding. Four plus three plus four is eleven. That is not
the volume.

And do not stop at one layer. Twelve cubes is only the bottom.

Multiply all three edges. Then every cube is counted, the hidden ones
too.

```figure
(still (text 160 40 "4, 3 and 4" 'centre 'body))
(if (>= (said) 0)
  (begin
    (text 100 90 "4 + 3 + 4 = 11" 'centre 'body)
    (line 40 86 160 86 'bad 2)))
(if (>= (said) 1)
  (begin
    (text 240 90 "only 12" 'centre 'body)
    (line 200 86 280 86 'bad 2)))
(if (>= (said) 2) (text 160 160 "4 x 3 x 4 = 48" 'centre 'big 'bold))
```

---

## One more, slowly

A prism is three cubes long, two wide, and five tall. What is its
volume?

One layer: three times two is six cubes.

There are five layers.

Six times five is thirty. The volume is thirty cubic units.

Check with the edges. Three times two times five is thirty, too.

```figure
(define n (if (>= (said) 2) 5 1))
(m5p4-box 50 210 3 2 n 26)
(if (>= (said) 1) (text 300 60 "a layer: 3 x 2 = 6" 'right 'small))
(if (>= (said) 2) (text 300 84 "5 layers" 'right 'small))
(if (>= (said) 3) (text 300 120 "6 x 5 = 30" 'right 'body 'bold))
(if (>= (said) 4) (text 300 150 "3 x 2 x 5 = 30" 'right 'body))
```

---

## Any order

You can lay a prism down on a different side. Then the layers go
another way.

But the cubes are the same cubes. The count does not change.

That is why you can multiply the three edges in any order. Three times
two times five, or five times two times three: both are thirty.

```figure
(still
  (m5p4-box 30 190 3 2 5 22)
  (m5p4-box 170 190 5 2 3 22))
(if (>= (said) 1)
  (begin
    (text 75 214 "30" 'centre 'body 'bold)
    (text 235 214 "30" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 234 "3 x 2 x 5 = 5 x 2 x 3" 'centre 'small))
```

---

## Packing a crate

People who ship things use this idea. Say a crate holds four boxes
along, three across, and four high.

That is forty-eight boxes. Nobody has to count them one by one.

```figure
(still (m5p4-box 70 210 4 3 4 30))
(if (>= (said) 1) (text 300 30 "48 boxes" 'right 'body 'bold))
```

---

## In short

To find the volume of a prism of cubes, find the cubes in one layer.

Then multiply by the number of layers.

That is the same as length times width times height. Next, you will
try some yourself.

```figure
(still (m5p4-box 50 200 4 3 3 26))
(text 300 40 "a layer: 4 x 3" 'right 'small)
(if (>= (said) 1) (text 300 64 "times 3 layers" 'right 'small))
(if (>= (said) 2) (text 160 228 "length x width x height" 'centre 'body 'bold))
```
