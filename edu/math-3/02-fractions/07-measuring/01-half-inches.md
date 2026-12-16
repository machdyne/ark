# Half inches

```lesson
(objective "Measure a length to the nearest half inch with a ruler.")
(standards "3.MD.B.4")
(minutes 20)
(keywords "half inch" "mixed number")
```

You can measure a length to the nearest half inch.

On a ruler, each inch is cut into 2 equal parts by a shorter mark. The
length of 1 of those parts is a **half inch**: $1/2$ inch.

```figure
(fr-ruler 40 110 4 60 2)
(rect 40 80 150 20 'warm)
(frame 40 80 150 20 'ink 1)
(line 70 60 70 108 'ink 1)
(label 70 52 "1/2 inch" 'small)
(caption "The bar starts at 0 and ends at a half-inch mark.")
```

```check
(number
  (ask "How many half inches make 1 inch?")
  (answer 2) (true "2 * 1/2 = 1")
  (wrong-if 1 "1 half inch is only half of an inch. You need 2 halves to make the whole inch.")
  (hint "A half is 1 of 2 equal parts."))
```

---

## Reading a half

A bar that ends at the half mark after 2 is 2 inches and a half inch
more. You write it $2 1/2$ inches and say "2 and a half inches".
A whole number and a fraction written together, like $2 1/2$, is a
**mixed number**. It means 2 wholes and $1/2$ more.

```figure
(fr-ruler 40 110 4 60 2)
(rect 40 80 210 20 'cool)
(frame 40 80 210 20 'ink 1)
(caption "A bar on a ruler, starting at 0.")
```

```check
(number
  (ask "How long is this bar, in inches?")
  (answer 3.5) (unit "inches") (from "3 + 1/2")
  (wrong-if 3 "The bar goes past the 3. It ends at the half mark after 3.")
  (wrong-if 4 "The bar does not reach the 4. It stops halfway between 3 and 4.")
  (wrong-if 7 "7 is the number of half inches. In inches that is 3 and a half.")
  (hint "Find the last whole inch the bar passes. Then look at the half mark.")
  (hint "Type it as a mixed number, like 2 1/2."))
```

---

## To the nearest half inch

Most things do not end right on a mark. Then you find the half-inch
mark that is nearest to the end. Move the slider.

```figure
(define L (slider 'len 1.1 3.9 2.3 "Length" 0.1))
(define h (/ (round (* 2 L)) 2))
(fr-ruler 40 110 4 60 2)
(rect 40 80 (* 60 L) 20 'warm)
(frame 40 80 (* 60 L) 20 'ink 1)
(arrow (+ 40 (* 60 h)) 60 (+ 40 (* 60 h)) 78 'ink 1.5)
(text 160 190 (string-append "Nearest half inch: " (fr-mixed (* 2 h) 2) " inches") 'centre 'body 'bold)
```

```check
(number
  (ask "A crayon ends a little past the 2-inch mark, nearer to 2 than to the half mark after it. How long is it, to the nearest half inch?")
  (answer 2) (unit "inches")
  (wrong-if 2.5 "The end is nearer to 2 than to 2 1/2. Choose the nearest mark.")
  (wrong-if 3 "3 is a whole inch farther on. The nearest mark is 2.")
  (hint "Which mark is the end closest to?"))
```

---

## Start at 0

Line up one end of the thing with the 0 mark. If you start at 1, every
length comes out 1 inch too long.

```check
(choice
  (ask "Ty lines up a stick with the 1 on the ruler. Its other end is at" (math "4 1/2") ". How long is the stick?")
  (right "3 1/2 inches" (true "4 1/2 - 1 = 3 1/2"))
  (wrong "4 1/2 inches" (false "4 1/2 - 1 = 4 1/2")
    "The stick starts at 1, not 0. The first inch of the ruler is not under the stick, so take 1 inch away.")
  (hint "How many inches are there from 1 to 4 1/2?"))
```

---

## Worked example

```example
(example
(problem "A leaf starts at 0. Its tip is between 1 1/2 and 2, closer to 1 1/2. How long is it, to the nearest half inch?")
(step "The marks around the tip are 1 1/2 and 2.")
(step "The tip is closer to 1 1/2.")
(answer "The leaf is about 1 1/2 inches long."))
```

```example
(example
(problem "A paper clip starts at 0. Its end is between 1 and 1 1/2, closer to 1 1/2. How long is it, to the nearest half inch?")
(step "The marks around the end are 1 and 1 1/2.")
(step (choice (ask "Which mark is nearer the end?")
  (right "1 1/2")
  (wrong "1"
    "The end is closer to 1 1/2. Choose the mark nearest the end.")))
(answer "The paper clip is about 1 1/2 inches long."))
```

---

## Practice

```figure
(fr-ruler 40 110 4 60 2)
(rect 40 80 88 20 'warm)
(frame 40 80 88 20 'ink 1)
(caption "A ribbon on a ruler, starting at 0.")
```

```check
(number
  (ask "How long is the ribbon, to the nearest half inch?")
  (answer 1.5) (unit "inches")
  (wrong-if 1 "The end is past 1 and very near the half mark after it. The nearest mark is 1 1/2.")
  (wrong-if 2 "The ribbon ends before 2, and nearer to 1 1/2.")
  (hint "Find the half-inch mark nearest the end of the ribbon.")
  (hint "Type it as a mixed number, like 2 1/2."))
```

So: line up the end with 0, then read the half-inch mark nearest the
other end.

# Lecture

## Halves on a ruler

Here is a ruler. The long marks show the inches: 0, 1, 2, 3 and 4.

Between each pair of inch marks is a shorter mark. It cuts the inch into 2 equal parts.

Each part is a half inch. 2 half inches make 1 inch.

```figure
(still (fr-ruler 40 110 4 60 2))
(if (>= (said) 1)
  (for-range 0 4 (lambda (i) (arrow (+ 70 (* 60 i)) 88 (+ 70 (* 60 i)) 106 'ink 1))))
(if (>= (said) 2)
  (begin
    (rect 40 60 30 18 'warm)
    (frame 40 60 30 18 'ink 1)
    (text 90 74 "1/2 inch" 'left 'small)
    (text 160 190 "2 halves = 1 inch" 'centre 'body 'bold)))
```

---

## Reading a half

This bar starts at 0. It passes the 2. It ends at the half mark after 2.

So it is 2 inches, and a half inch more. You say: 2 and a half inches.

A whole number with a fraction, like 2 and a half, is called a mixed number.

```figure
(still
  (fr-ruler 40 110 4 60 2)
  (rect 40 80 150 20 'cool)
  (frame 40 80 150 20 'ink 1))
(if (>= (said) 1) (text 160 172 "2 and a half inches" 'centre 'body))
(if (>= (said) 2)
  (begin
    (math 110 202 "2 1/2" 22)
    (text 150 206 "a mixed number" 'left 'small 'bold)))
```

---

## Count the halves

You can also count the half inches along the bar.

One half. One. One and a half. Two. Two and a half.

That is 5 half inches. But we give the length in inches: 2 and a half.

```figure
(still
  (fr-ruler 40 110 4 60 2)
  (rect 40 80 150 20 'cool)
  (frame 40 80 150 20 'ink 1))
(if (>= (said) 1)
  (for-range 1 6 (lambda (i) (text (+ 40 (* 30 i)) 70 (fmt i 0) 'centre 'small 'bold))))
(if (>= (said) 2) (text 160 190 "5 halves = 2 1/2 inches" 'centre 'body 'bold))
```

---

## The nearest half inch

Most things do not end right on a mark.

Then find the half-inch mark that is nearest to the end.

Watch the bar grow. The arrow jumps to the nearest half-inch mark.

```figure
(define L (if (>= (said) 2) (+ 1.1 (* 0.3 (modulo (seconds) 9.3))) 2.3))
(define h (/ (round (* 2 L)) 2))
(still (fr-ruler 40 110 4 60 2))
(rect 40 80 (* 60 L) 20 'warm)
(frame 40 80 (* 60 L) 20 'ink 1)
(if (>= (said) 1)
  (begin
    (arrow (+ 40 (* 60 h)) 56 (+ 40 (* 60 h)) 78 'ink 1.5)
    (text 160 190 (string-append "about " (fr-mixed (* 2 h) 2) " inches") 'centre 'body 'bold)))
```

---

## An example, slowly

A leaf starts at 0. Its tip is between 2 marks.

The marks on each side of the tip are 1 and a half, and 2.

Look closely. The tip is closer to 1 and a half.

So the leaf is about 1 and a half inches long.

```figure
(still
  (fr-ruler 40 110 4 60 2)
  (poly '(40 90 70 78 120 80 139 90 120 100 70 102) 'plant)
  (path '(40 90 139 90) 'ink 1))
(if (>= (said) 1)
  (begin
    (arrow 130 56 130 76 'ink 1)
    (arrow 160 56 160 76 'ink 1)
    (text 160 172 "between 1 1/2 and 2" 'centre 'small)))
(if (>= (said) 2) (text 160 192 "closer to 1 1/2" 'centre 'small))
(if (>= (said) 3) (text 160 214 "about 1 1/2 inches" 'centre 'body 'bold))
```

---

## Start at 0

Here is a slip people make. Ty lines up a stick with the 1, not the 0.

The other end is at 4 and a half. So Ty says the stick is 4 and a half inches long.

But the first inch of the ruler is not under the stick. From 1 to 4 and a half is only 3 and a half inches.

So always line up one end with the 0.

```figure
(still
  (fr-ruler 30 110 5 52 2)
  (rect 82 80 182 20 'earth)
  (frame 82 80 182 20 'ink 1))
(if (>= (said) 1) (text 160 176 "Ty says 4 1/2" 'centre 'small))
(if (>= (said) 2)
  (begin
    (line 30 70 82 70 'bad 3)
    (text 56 62 "not used" 'centre 'tiny)
    (text 160 198 "it is 3 1/2 inches" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 216 "start at 0" 'centre 'small))
```

---

## Closer than inches

Why use half inches at all? They let you tell a length more closely.

This crayon is longer than 3 inches. But it is shorter than 4.

With whole inches, you can only say it is about 3 inches. With half inches, you can say it is about 3 and a half. That is closer to its real length.

When you measure, look for the half marks too.

```figure
(still (fr-ruler 40 110 4 60 2))
(if (>= (said) 1)
  (begin
    (rect 40 82 190 16 'warm)
    (frame 40 82 190 16 'ink 1)
    (poly '(230 82 244 90 230 98) 'ink)))
(if (>= (said) 2)
  (begin
    (text 160 176 "nearest inch: about 3" 'centre 'small)
    (text 160 200 "nearest half inch: about 3 1/2" 'centre 'small 'bold)
    (arrow 250 56 250 78 'ink 1.5)))
```

---

## In short

A half inch is 1 of 2 equal parts of an inch.

Line up one end with 0. Then find the half-inch mark nearest the other end.

A length like 2 and a half inches is a mixed number: 2 wholes and a half more.

```figure
(still (fr-ruler 40 110 4 60 2))
(if (>= (said) 0) (begin (rect 40 60 30 18 'warm) (frame 40 60 30 18 'ink 1)))
(if (>= (said) 1) (arrow 40 186 40 150 'ink 1.5))
(if (>= (said) 2) (math 160 200 "2 1/2" 26))
```
