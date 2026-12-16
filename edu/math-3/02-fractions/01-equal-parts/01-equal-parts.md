# Equal parts

```lesson
(objective "Tell whether a shape is cut into equal parts or not.")
(standards "3.G.A.2")
(minutes 15)
```

You can tell if a shape is cut into equal parts.

Equal parts are all the same size. Look at bars A and B. Each one is
cut into 4 parts. Are the parts the same size?

```figure
(label 20 46 "A" 'body 'bold)
(frac-bar-at 40 25 240 36 4 0 'warm)
(label 20 136 "B" 'body 'bold)
(fr-cuts 40 115 240 36 '(0.15 0.55 0.7) 0 'warm #f)
(caption "Two bars, each cut into 4 parts.")
```

```check
(choice
  (ask "Which bar is cut into 4 equal parts?")
  (right "Bar A")
  (wrong "Bar B"
    "Bar B has 4 parts too, but some are wide and some are thin. Counting the parts does not tell you if they are equal.")
  (wrong "Both bars"
    "Both bars have 4 parts. But in bar B the parts are not the same size, so they are not equal.")
  (hint "Equal parts are all the same size. In which bar are all 4 parts the same width?"))
```

---

## Count, then compare

To check a shape, do 2 things.

1. Count the parts.
2. Look at the size of each part. Are they all the same?

This shape has 4 parts. Look at their sizes before you answer.

```figure
(fr-cuts 60 40 200 140 '(0.64) 0 'warm #t)
(line 160 40 160 180 'ink 1)
(caption "1 shape, cut into 4 parts.")
```

```check
(choice
  (ask "Is this shape cut into 4 equal parts?")
  (right "No: the 2 top parts are bigger than the 2 bottom parts")
  (wrong "Yes: it has 4 parts"
    "It has 4 parts, but look at their sizes. The 2 top parts are taller than the 2 bottom parts.")
  (wrong "No: equal parts must be squares"
    "Equal parts do not have to be squares. They only have to be the same size. Here the top parts are bigger.")
  (hint "Compare a top part with a bottom part.")
  (hint "Which parts are taller: the top ones or the bottom ones?"))
```

---

## Circles

A circle can be cut into equal parts too. Each cut goes from the
middle to the edge.

Circle A has 3 equal parts. Circle B has 3 parts, but one part is as
big as the other two together.

```figure
(label 85 30 "A" 'body 'bold)
(frac-circle 85 120 70 3 1 'cool)
(label 235 30 "B" 'body 'bold)
(fr-pie 235 120 70 '(0.5 0.75) 1 'cool)
(caption "Each circle is cut into 3 parts. One part is shaded.")
```

```check
(choice
  (ask "Look at circle B. Is the shaded part one of 3 equal parts?")
  (right "No: it is half the circle, so the parts are not equal")
  (wrong "Yes: the circle has 3 parts"
    "The circle has 3 parts, but they are not the same size. The shaded part is as big as the other 2 together.")
  (hint "Is the shaded part the same size as each of the other parts?"))
```

---

## Make the parts equal

Move the slider to move the cut. The bar is 8 inches long. Find the
place where the 2 parts are equal.

```figure
(define c (slider 'cut 1 7 2 "Cut at (inches)" 1))
(fr-cuts 40 50 240 50 (list (/ c 8)) 1 'warm #f)
(for-range 0 9 (lambda (i) (line (+ 40 (* 30 i)) 106 (+ 40 (* 30 i)) 112 'ink 1)))
(text 40 128 "0" 'centre 'small)
(text 280 128 "8" 'centre 'small)
(text 160 165 (string-append (fmt c 0) " inches and " (fmt (- 8 c) 0) " inches") 'centre 'body)
(text 160 195 (if (= c 4) "The parts are equal." "The parts are not equal.") 'centre 'body 'bold)
```

```check
(number
  (ask "When the 2 parts are equal, how long is each part?")
  (answer 4) (unit "inches") (from "8 / 2")
  (wrong-if 2 "With the cut at 2, the parts are 2 inches and 6 inches. They are not the same size.")
  (wrong-if 8 "8 inches is the whole bar. Each of the 2 equal parts is shorter.")
  (hint "The 2 parts must be the same length.")
  (hint "Which number plus itself makes 8?"))
```

---

## Worked example

```example
(example
(problem "A square is cut into 2 parts. One is 3 inches wide. The other is 5 inches wide. Are the parts equal?")
(step "Count the parts: there are 2.")
(step "Compare the sizes: 3 inches wide and 5 inches wide.")
(step "3 and 5 are not the same, so one part is bigger.")
(answer "No. The parts are not equal."))
```

```example
(example
(problem "A rectangle is cut into 3 parts. Each part is 2 inches wide. Are the parts equal?")
(step "Count the parts: there are 3.")
(step "Compare the sizes: each part is 2 inches wide.")
(step (choice (ask "So, are the parts equal?")
  (right "Yes: all 3 parts are the same size")
  (wrong "No: 3 parts cannot be equal"
    "Any number of parts can be equal. Here all 3 are 2 inches wide, so they are the same size.")))
(answer "Yes. The 3 parts are equal."))
```

---

## Practice

```figure
(label 50 40 "A" 'body 'bold)
(frac-circle 50 105 42 4 0 'warm)
(label 160 40 "B" 'body 'bold)
(fr-cuts 115 63 90 84 '(0.25 0.75) 0 'warm #f)
(label 270 40 "C" 'body 'bold)
(fr-square 228 63 84 2 'tri 0 'warm)
(label 50 190 "4 parts" 'small)
(label 160 190 "3 parts" 'small)
(label 270 190 "2 parts" 'small)
```

```check
(choice (several)
  (ask "Which shapes are cut into equal parts? Choose all that are.")
  (right "A")
  (right "C")
  (wrong "B"
    "Shape B has 3 parts, but the middle one is wider than the others. Its parts are not equal.")
  (hint "Look at each shape. Are all its parts the same size?")
  (hint "In C, the cut goes from corner to corner. The 2 triangles are the same size."))
```

---

```check
(choice
  (ask "Sam cuts a sandwich into 2 parts. One part is much bigger. Sam says, \"I cut it in half.\" Is Sam right?")
  (right "No: halves are 2 equal parts, and these are not equal")
  (wrong "Yes: there are 2 parts"
    "Halves are 2 parts of the same size. A big part and a small part are not halves.")
  (hint "Are the 2 parts the same size?"))
```

```check
(number
  (ask "A ribbon is 6 inches long. You cut it into 2 equal parts. How long is each part?")
  (answer 3) (unit "inches") (from "6 / 2")
  (wrong-if 6 "6 inches is the whole ribbon. Each of the 2 equal parts is shorter.")
  (wrong-if 2 "2 is the number of parts. Each part is 6 inches shared into 2 equal lengths.")
  (hint "The 2 parts are the same length, and together they make 6 inches."))
```

So: a shape is cut into equal parts only when every part is the same
size.

# Lecture

## A fair share

You and a friend share a sandwich. You want it to be fair.

Your friend cuts it like this. One part is big. One part is small. Is that fair? No!

Now it is cut right in the middle. The 2 parts are the same size. That is fair.

Parts that are all the same size are called equal parts.

```figure
(if (= (said) 0) (begin (rect 60 70 200 90 'warm) (frame 60 70 200 90 'ink 1.5)))
(if (= (said) 1)
  (begin
    (fr-cuts 60 70 200 90 '(0.72) 2 'warm #f)
    (text 160 200 "one big, one small" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (fr-cuts 60 70 200 90 '(0.5) 2 'warm #f)
    (text 160 200 "the same size" 'centre 'body)))
(if (>= (said) 3) (text 160 46 "equal parts" 'centre 'big 'bold))
```

---

## Counting is not enough

Look at bar A. It is cut into 4 parts. All 4 parts are the same size.

Bar B is cut into 4 parts too. But some parts are wide, and some are thin.

So bar A has 4 equal parts. Bar B does not. Counting the parts does not tell you if they are equal.

```figure
(still
  (label 34 63 "A" 'body 'bold)
  (frac-bar-at 50 40 230 36 4 0 'warm)
  (label 34 153 "B" 'body 'bold)
  (fr-cuts 50 130 230 36 '(0.15 0.55 0.7) 0 'warm #f))
(if (>= (said) 0) (text 165 100 "4 parts, all the same" 'centre 'small))
(if (>= (said) 1) (text 165 190 "4 parts, wide and thin" 'centre 'small))
(if (>= (said) 2) (text 160 218 "A: equal.   B: not equal." 'centre 'body 'bold))
```

---

## Count, then compare

To check a shape, do 2 things. First, count the parts. This shape has 4.

Then look at the size of each part. The 2 top parts are tall. The 2 bottom parts are short.

So these parts are not equal, even though there are 4 of them.

```figure
(still
  (fr-cuts 50 30 180 140 '(0.64) 0 'warm #t)
  (line 140 30 140 170 'ink 1))
(text 95 80 "1" 'centre 'body)
(text 185 80 "2" 'centre 'body)
(text 95 150 "3" 'centre 'body)
(text 185 150 "4" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 268 80 "tall" 'centre 'small 'bold)
    (text 268 150 "short" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 210 "4 parts, not equal" 'centre 'body 'bold))
```

---

## Circles

A circle can be cut into equal parts too. Each cut goes from the middle to the edge.

Circle A has 3 parts. They are all the same size.

Circle B has 3 parts too. But one part is half the circle. It is as big as the other 2 together.

So circle A has equal parts. Circle B does not.

```figure
(still
  (label 90 42 "A" 'body 'bold)
  (label 230 42 "B" 'body 'bold))
(frac-circle 90 115 58 3 (if (>= (said) 1) 1 0) 'cool)
(fr-pie 230 115 58 '(0.5 0.75) (if (>= (said) 2) 1 0) 'cool)
(if (>= (said) 3)
  (begin
    (text 90 200 "equal" 'centre 'small 'bold)
    (text 230 200 "not equal" 'centre 'small 'bold)))
```

---

## Same size, not same look

Equal parts have to be the same size. They do not have to look like a box or a slice.

This square is cut across the middle. You get 2 rectangles, the same size.

This square is cut from corner to corner. You get 2 triangles. They are the same size too.

Both squares are cut into 2 equal parts. Each part is one half of its square.

```figure
(fr-square 40 50 90 2 'grid (if (>= (said) 1) 1 0) 'warm)
(fr-square 190 50 90 2 'tri (if (>= (said) 2) 1 0) 'warm)
(if (>= (said) 1) (text 85 170 "2 rectangles" 'centre 'small))
(if (>= (said) 2) (text 235 170 "2 triangles" 'centre 'small))
(if (>= (said) 3) (text 160 210 "2 equal parts each" 'centre 'body 'bold))
```

---

## Move the cut

Here is a bar 8 inches long. Watch the cut move along it.

When the cut is at 2, the parts are 2 inches and 6 inches. They are not equal.

When the cut is at 4, the parts are 4 inches and 4 inches. Now they are equal.

Look: 4 and 4 make 8. Each equal part is half of the bar.

```figure
(still
  (for-range 0 9 (lambda (i) (line (+ 40 (* 30 i)) 106 (+ 40 (* 30 i)) 112 'ink 1)))
  (text 40 128 "0" 'centre 'small)
  (text 280 128 "8" 'centre 'small))
(define c
  (cond ((= (said) 0) (+ 1 (modulo (floor (/ (seconds) 1.5)) 7)))
        ((= (said) 1) 2)
        (else 4)))
(fr-cuts 40 50 240 50 (list (/ c 8)) 1 'warm #f)
(text 160 165 (string-append (fmt c 0) " inches and " (fmt (- 8 c) 0) " inches") 'centre 'body)
(text 160 195 (if (= c 4) "equal" "not equal") 'centre 'body 'bold)
```

---

## An example, slowly

Let's check one slowly. A square is cut into 2 parts. One part is 3 inches wide. The other is 5 inches wide.

First, count the parts. There are 2.

Next, compare the sizes. 3 inches and 5 inches are not the same.

So one part is bigger than the other. The parts are not equal.

```figure
(still
  (fr-cuts 40 40 120 120 '(0.375) 0 'warm #f)
  (text 62 180 "3 in" 'centre 'small)
  (text 122 180 "5 in" 'centre 'small))
(if (>= (said) 1) (text 185 70 "2 parts" 'left 'body))
(if (>= (said) 2) (text 185 100 "3 is not 5" 'left 'body))
(if (>= (said) 3) (text 185 140 "not equal" 'left 'body 'bold))
```

---

## Equal parts all around

You see equal parts all the time.

A pizza is cut into 8 slices. If the slices are equal, everyone gets the same.

Many chocolate bars are made of equal pieces. So they break into fair parts.

When someone says they cut something in half, check. Are the 2 parts the same size?

```figure
(if (>= (said) 1)
  (begin
    (frac-circle 95 110 58 8 0 'warm)
    (text 95 200 "8 equal slices" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (ms-tiles 200 60 3 4 25 'grey)
    (text 238 200 "12 equal pieces" 'centre 'small)))
```

---

## In short

Equal parts are all the same size.

To check a shape, count the parts. Then compare their sizes.

The number of parts is not enough. Every part must be the same size.

```figure
(still (frac-bar-at 50 40 220 40 4 0 'warm))
(text 160 110 "all the same size" 'centre 'body)
(if (>= (said) 1) (text 160 150 "count, then compare" 'centre 'body))
(if (>= (said) 2) (text 160 196 "every part the same" 'centre 'big 'bold))
```
