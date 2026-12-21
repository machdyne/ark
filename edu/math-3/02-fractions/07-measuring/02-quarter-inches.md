# Quarter inches

```lesson
(objective "Measure a length to the nearest quarter inch with a ruler.")
(standards "3.MD.B.4")
(minutes 20)
(keywords "quarter inch")
```

You can measure a length to the nearest quarter inch.

Many rulers cut each inch into 4 equal parts. The length of 1 of those
parts is a **quarter inch**: $1/4$ inch.

The marks have 3 lengths. The longest mark is the inch. The middle
mark is the half inch. The short marks are the quarters.

```figure
(fr-ruler 40 100 4 60 4)
(line 100 60 100 98 'ink 1)
(label 100 52 "1 inch" 'small)
(line 130 75 130 98 'ink 1)
(label 130 67 "1 1/2" 'small)
(line 175 85 175 98 'ink 1)
(label 175 77 "2 1/4" 'small)
(caption "A ruler in quarter inches.")
```

```check
(number
  (ask "How many quarter inches make 1 inch?")
  (answer 4) (true "4 * 1/4 = 1")
  (wrong-if 2 "2 parts make halves. A quarter is 1 of 4 equal parts, so 4 quarters make an inch.")
  (wrong-if 3 "There are 3 short and middle marks inside an inch, but 4 spaces. Count the spaces.")
  (hint "Count the spaces from 0 to 1, not the marks."))
```

---

## Reading quarters

Count the quarters past the last whole inch. 1 quarter past 2 is
$2 1/4$. 2 quarters past 2 is the half mark: $2 1/2$. 3 quarters past
2 is $2 3/4$.

```figure
(fr-ruler 40 110 4 60 4)
(rect 40 80 165 20 'cool)
(frame 40 80 165 20 'ink 1)
(caption "A bar on a ruler, starting at 0.")
```

```check
(number
  (ask "How long is this bar, in inches?")
  (answer 2.75) (unit "inches") (from "2 + 3/4")
  (wrong-if 3 "The bar does not reach the 3. It stops 1 quarter before it.")
  (wrong-if 2.5 "2 1/2 is the middle mark. The bar goes 1 more quarter past it.")
  (wrong-if 2.3 "2.3 is not 2 and 3 quarters. Write the quarters as a fraction: 2 3/4 inches.")
  (hint "Count the quarters past 2.")
  (hint "Type it as a mixed number, like 2 1/4."))
```

---

## To the nearest quarter inch

Find the quarter-inch mark nearest to the end. Move the slider.

```figure
(define L (slider 'len 1.1 3.9 1.6 "Length" 0.1))
(define q (/ (round (* 4 L)) 4))
(fr-ruler 40 110 4 60 4)
(rect 40 80 (* 60 L) 20 'warm)
(frame 40 80 (* 60 L) 20 'ink 1)
(arrow (+ 40 (* 60 q)) 60 (+ 40 (* 60 q)) 78 'ink 1.5)
(text 160 190 (string-append "Nearest quarter inch: " (fr-mixed (round (* 4 q)) 4)) 'centre 'body 'bold)
```

```check
(number
  (ask "A bar ends a little past the 1 1/2 mark, nearer to it than to 1 3/4. What is its length to the nearest quarter inch?")
  (answer 1.5) (unit "inches")
  (wrong-if 1.75 "1 3/4 is farther from the end. The nearest mark is the half mark, 1 1/2.")
  (wrong-if 2 "2 is much farther away. Choose the mark nearest the end.")
  (hint "Which mark is the end closest to?")
  (hint "Type it as a mixed number, like 2 1/4."))
```

---

## Worked example

```example
(example
(problem "A pencil starts at 0 and ends at the 1st short mark after 3. How long is it?")
(step "The last whole inch it passes is 3.")
(step "The 1st short mark after 3 is 1 quarter past 3.")
(answer "The pencil is 3 1/4 inches long."))
```

```example
(example
(problem "A feather starts at 0. Its tip is between 1 1/2 and 1 3/4, closer to 1 3/4. How long is it, to the nearest quarter inch?")
(step "The marks around the tip are 1 1/2 and 1 3/4.")
(step (choice (ask "Which mark is nearer?")
  (right "1 3/4")
  (wrong "1 1/2"
    "The tip is closer to 1 3/4. Choose the nearest mark.")))
(answer "The feather is about 1 3/4 inches long."))
```

---

## Practice

```figure
(fr-ruler 40 110 4 60 4)
(rect 40 80 74 20 'warm)
(frame 40 80 74 20 'ink 1)
(caption "A twig on a ruler, starting at 0.")
```

```check
(number
  (ask "How long is the twig, to the nearest quarter inch?")
  (answer 1.25) (unit "inches")
  (wrong-if 1 "The twig goes past 1, near the first short mark after it.")
  (wrong-if 1.5 "1 1/2 is the middle mark. The twig ends before it, near 1 1/4.")
  (hint "Count the quarters past 1.")
  (hint "Type it as a mixed number, like 2 3/4."))
```

```check
(choice
  (ask "Which is longer:" (math "2 1/4") "inches or" (math "2 3/4") "inches?")
  (right "2 3/4 inches" (true "2 3/4 > 2 1/4"))
  (wrong "2 1/4 inches" (false "2 1/4 > 2 3/4")
    "Both are 2 inches and some quarters. 3 quarters are more than 1 quarter.")
  (hint "Count the quarters past 2."))
```

So: on a ruler in quarters, count the quarter inches past the last
whole inch, and choose the mark nearest the end.

# Lecture

## Halves cut again

Here is the ruler you know. Each inch is cut into 2 halves.

Now cut each half in half again. Each inch now has 4 equal parts.

Each part is a quarter inch. 4 quarter inches make 1 inch.

```figure
(fr-ruler 40 110 4 60 (if (>= (said) 1) 4 2))
(if (>= (said) 2)
  (begin
    (rect 40 60 15 18 'warm)
    (frame 40 60 15 18 'ink 1)
    (text 64 74 "1/4 inch" 'left 'small)
    (text 160 190 "4 quarters = 1 inch" 'centre 'body 'bold)))
```

---

## Marks of 3 lengths

Now the ruler has marks of 3 lengths.

The longest marks are the inches.

The middle marks are the halves.

The shortest marks are the quarters.

```figure
(still (fr-ruler 40 110 4 60 4))
(if (>= (said) 1)
  (begin
    (arrow 100 50 100 106 'ink 1.5)
    (text 160 172 "longest: inch" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (arrow 130 66 130 106 'ink 1.5)
    (text 160 193 "middle: half" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (arrow 115 82 115 106 'ink 1.5)
    (arrow 145 82 145 106 'ink 1.5)
    (text 160 214 "shortest: quarter" 'centre 'small)))
```

---

## Count the quarters

To read a mark, find the last whole inch. Then count the quarters past it.

1 quarter past 2 is 2 and 1 quarter.

2 quarters past 2 is the half mark. 2 quarters make 1 half, so it is 2 and a half.

3 quarters past 2 is 2 and 3 quarters.

```figure
(still (fr-ruler 40 110 4 60 4))
(define k (min (said) 3))
(if (= k 0)
  (begin
    (arrow 160 56 160 106 'ink 1.5)
    (text 160 48 "the last whole inch: 2" 'centre 'small)))
(if (>= k 1)
  (begin
    (rect 40 80 (* 15 (+ 8 k)) 20 'cool)
    (frame 40 80 (* 15 (+ 8 k)) 20 'ink 1)
    (for-range 0 k (lambda (i) (text (+ 167.5 (* 15 i)) 72 (+ i 1) 'centre 'small 'bold)))
    (math 160 192 (fr-mixed (+ 8 k) 4) 26)))
(if (= k 2) (text 160 214 "2 quarters = 1 half" 'centre 'small))
```

---

## The nearest quarter inch

Most things do not end right on a mark. Then you find the quarter mark nearest the end.

Watch the bar grow. The arrow points to the quarter mark nearest its end.

Quarter marks are closer together than half marks. So your measure comes closer to the real length. That is why many rulers and tape measures have quarter marks.

```figure
(define L (if (>= (said) 1) (+ 1.1 (* 0.3 (modulo (seconds) 9.3))) 1.6))
(define q (/ (round (* 4 L)) 4))
(still (fr-ruler 40 110 4 60 4))
(rect 40 80 (* 60 L) 20 'warm)
(frame 40 80 (* 60 L) 20 'ink 1)
(arrow (+ 40 (* 60 q)) 56 (+ 40 (* 60 q)) 78 'ink 1.5)
(text 160 190 (string-append "about " (fr-mixed (round (* 4 q)) 4) " inches") 'centre 'body 'bold)
(if (>= (said) 2) (text 160 214 "closer than half inches" 'centre 'small))
```

---

## Count spaces, not marks

Here is a slip people make. Look at 1 inch, made big.

Inside it, there are 3 small marks. So some people say an inch has 3 quarters.

But a quarter is a space between marks, not a mark. Count the spaces: there are 4.

```figure
(still
  (line 60 120 260 120 'ink 2)
  (line 60 100 60 140 'ink 2)
  (line 260 100 260 140 'ink 2)
  (line 160 108 160 132 'ink 1.5)
  (line 110 112 110 128 'ink 1)
  (line 210 112 210 128 'ink 1)
  (text 50 126 "0" 'right 'body)
  (text 270 126 "1" 'left 'body))
(if (>= (said) 1)
  (for-range 0 3 (lambda (i) (text (+ 110 (* 50 i)) 96 (+ i 1) 'centre 'body 'bold))))
(if (>= (said) 2)
  (begin
    (for-range 0 4
      (lambda (i)
        (rect (+ 63 (* 50 i)) 144 44 8 'warm)
        (text (+ 85 (* 50 i)) 172 (+ i 1) 'centre 'body 'bold)))
    (text 160 206 "4 spaces = 4 quarters" 'centre 'body 'bold)))
```

---

## An example, slowly

A crayon starts at 0. Its tip is past the 3.

The marks on each side of the tip are 3, and 3 and 1 quarter.

Look closely. The tip is much closer to 3 and 1 quarter.

So the crayon is about 3 and 1 quarter inches long.

```figure
(still
  (fr-ruler 40 110 4 60 4)
  (rect 40 82 182 16 'warm)
  (frame 40 82 182 16 'ink 1)
  (poly '(222 82 232 90 222 98) 'ink))
(if (>= (said) 1)
  (begin
    (arrow 220 56 220 78 'ink 1)
    (arrow 235 56 235 78 'ink 1)
    (text 160 172 "between 3 and 3 1/4" 'centre 'small)))
(if (>= (said) 2) (text 160 192 "closer to 3 1/4" 'centre 'small))
(if (>= (said) 3) (text 160 214 "about 3 1/4 inches" 'centre 'body 'bold))
```

---

## Which is longer?

Which is longer: 2 and 1 quarter inches, or 2 and 3 quarters inches?

Both are 2 whole inches and some quarters. So compare the quarters.

3 quarters are more than 1 quarter. So 2 and 3 quarters inches is longer.

```figure
(still
  (fr-ruler 40 150 4 60 4)
  (rect 40 60 135 20 'cool)
  (frame 40 60 135 20 'ink 1)
  (rect 40 100 165 20 'warm)
  (frame 40 100 165 20 'ink 1)
  (math 255 78 "2 1/4" 20)
  (math 255 118 "2 3/4" 20))
(if (>= (said) 1) (text 160 44 "2 inches, then quarters" 'centre 'small))
(if (>= (said) 2) (text 160 210 "3 quarters > 1 quarter" 'centre 'body 'bold))
```

---

## In short

A quarter inch is 1 of 4 equal parts of an inch.

To read a mark, find the last whole inch. Then count the quarters past it.

When the end is between marks, choose the quarter mark nearest the end.

```figure
(still (fr-ruler 40 110 4 60 4))
(rect 40 60 15 18 'warm)
(frame 40 60 15 18 'ink 1)
(text 64 74 "1/4 inch" 'left 'small)
(if (>= (said) 1)
  (begin
    (rect 40 84 165 14 'cool)
    (frame 40 84 165 14 'ink 1)
    (math 160 196 "2 3/4" 26)))
(if (>= (said) 2) (text 160 214 "the nearest mark" 'centre 'small 'bold))
```
