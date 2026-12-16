# Break apart a rectangle

```lesson
(objective "Show with area that 6 x 7 = 6 x 5 + 6 x 2, the distributive property.")
(standards "3.MD.C.7c")
(minutes 20)
```

You can cut a rectangle in 2 and see a multiplication fact as 2 easier facts.

This rectangle is 7 units long and 6 units wide. A line cuts it into 2 smaller rectangles: 6 by 5 and 6 by 2.

```figure
(ms-tiles 70 40 5 6 26 'warm)
(ms-tiles 200 40 2 6 26 'cool)
(line 200 36 200 200 'ink 4)
(text 135 32 "5" 'centre 'small)
(text 226 32 "2" 'centre 'small)
(text 62 122 "6" 'right 'small)
(caption "6 x 7 cut into 6 x 5 and 6 x 2")
```

```check
(number
  (ask "Find 6 x 5 and 6 x 2, then add them. What is the whole area, in square units?")
  (answer 42) (unit "square units") (from "6 * 5 + 6 * 2")
  (wrong-if 30 "30 is only the left part, 6 x 5. Add the right part, 6 x 2 = 12.")
  (wrong-if 13 "That adds 6 + 5 + 2. Find each area first: 6 x 5 = 30 and 6 x 2 = 12.")
  (hint "6 x 5 = 30.")
  (hint "6 x 2 = 12. Now add."))
```

---

## Cut anywhere

You can cut the rectangle in other places. Move the slider to move the cut. The 2 parts always add up to the same area.

```figure
(define a (slider 'a 1 6 5 "Cut at" 1))
(ms-tiles 70 40 a 6 26 'warm)
(ms-tiles (+ 70 (* 26 a)) 40 (- 7 a) 6 26 'cool)
(line (+ 70 (* 26 a)) 36 (+ 70 (* 26 a)) 200 'ink 4)
(caption (string-append "6 x " (fmt a 0) " + 6 x " (fmt (- 7 a) 0) " = "
  (fmt (* 6 a) 0) " + " (fmt (* 6 (- 7 a)) 0) " = 42"))
```

```check
(number
  (ask "Cut after column 4. What is 6 x 4 + 6 x 3?")
  (answer 42) (from "6 * 4 + 6 * 3")
  (wrong-if 24 "24 is only the left part, 6 x 4. Add the right part, 6 x 3 = 18.")
  (hint "6 x 4 = 24 and 6 x 3 = 18.")
  (hint "24 + 18 = ?"))
```

---

## The distributive property

The area does not change when you cut. So

$$ 6 * 7 = 6 * 5 + 6 * 2 $$

This is the distributive property. You break 1 factor into 2 parts. Then you multiply each part and add.

```check
(choice
  (ask "A 4 by 9 rectangle is cut into a 4 by 5 and a 4 by 4 rectangle. Which equation does it show?")
  (right "4 x 9 = 4 x 5 + 4 x 4" (true "4 * 9 = 4 * 5 + 4 * 4"))
  (wrong "4 x 9 = 4 x 5 x 4 x 4" (false "4 * 9 = 4 * 5 * 4 * 4")
    "The 2 parts are put side by side, so their areas are added, not multiplied.")
  (wrong "4 x 9 = 4 + 5 + 4 + 4" (false "4 * 9 = 4 + 5 + 4 + 4")
    "That adds the side lengths. Each part's area is a product: 4 x 5 and 4 x 4.")
  (hint "Find the area of each part. Then put the parts together."))
```

---

## A worked example

```figure
(ms-tiles 50 50 5 8 20 'warm)
(ms-tiles 150 50 2 8 20 'cool)
(line 150 46 150 214 'ink 4)
(text 100 42 "5" 'centre 'small)
(text 170 42 "2" 'centre 'small)
(text 42 134 "8" 'right 'small)
```

```example
(example
  (problem "Use area to find 8 x 7.")
  (step "Cut the 8 by 7 rectangle into 8 by 5 and 8 by 2.")
  (step "8 x 5 = 40 and 8 x 2 = 16.")
  (step (number (ask "40 + 16 = ?") (answer 56) (from "40 + 16")
          (wrong-if 46 "40 + 16: 4 tens and 1 ten are 5 tens, then 6 ones.")))
  (answer "8 x 7 = 8 x 5 + 8 x 2 = 56"))
```

---

## Now you finish one

To find 7 x 6, cut the 7 by 6 rectangle into 7 by 5 and 7 by 1. 7 x 5 = 35.

```check
(number
  (ask "7 x 6 = 7 x 5 + 7 x 1. What is 7 x 6?")
  (answer 42) (from "7 * 5 + 7 * 1")
  (wrong-if 35 "35 is only 7 x 5. Add the other part, 7 x 1 = 7.")
  (wrong-if 36 "7 x 1 is 7, not 1. 35 + 7 = 42.")
  (hint "7 x 1 = 7.")
  (hint "35 + 7 = ?"))
```

---

## Practice

```check
(number
  (ask "Use 9 x 8 = 9 x 5 + 9 x 3. What is 9 x 8?")
  (answer 72) (from "9 * 5 + 9 * 3")
  (wrong-if 45 "45 is only 9 x 5. Add 9 x 3 = 27.")
  (hint "9 x 5 = 45 and 9 x 3 = 27."))
```

```check
(choice
  (ask "A 3 by 8 rectangle is cut into 2 parts. Which pair of parts is right?")
  (right "3 by 6 and 3 by 2" (true "3 * 6 + 3 * 2 = 3 * 8"))
  (wrong "3 by 6 and 3 by 3" (false "3 * 6 + 3 * 3 = 3 * 8")
    "6 + 3 is 9, not 8. The 2 lengths must add up to 8.")
  (wrong "2 by 8 and 3 by 6" (false "2 * 8 + 3 * 6 = 3 * 8")
    "A straight cut down the rectangle keeps the side of 3 in both parts.")
  (hint "Both parts keep the side of 3. The other sides add up to 8."))
```

---

```check
(number
  (ask "6 x 9 = 6 x 5 + 6 x ? What is the missing number?")
  (answer 4) (from "9 - 5")
  (wrong-if 9 "The 9 is split into 5 and another part. 5 + ? = 9.")
  (wrong-if 3 "5 + 3 is 8, not 9. The parts must add up to 9.")
  (hint "5 + ? = 9"))
```

Now you can cut a rectangle in 2 to show the distributive property: 6 x 7 = 6 x 5 + 6 x 2.

# Lecture

## A big fact

Here is a rectangle. It is 7 units long and 6 units wide.

Its area is 6 times 7 square units. But what if you do not know 6 times 7 yet?

You can cut the rectangle into 2 smaller ones. Each one is an easier fact.

```figure
(still
  (ms-tiles 60 50 7 6 22 'warm)
  (frame 60 50 154 132 'ink 2)
  (text 137 40 "7" 'centre 'small)
  (text 52 120 "6" 'right 'small))
(if (>= (said) 1) (text 266 110 "6 x 7 = ?" 'centre 'body 'bold))
(if (>= (said) 2) (line 170 44 170 188 'ink 4))
```

---

## Cut it in 2

Cut after 5 columns. The left part is 6 by 5. The right part is 6 by 2.

Six times 5 is 30. Six times 2 is 12.

Add the 2 parts. 30 plus 12 is 42. So 6 times 7 is 42.

```figure
(still
  (ms-tiles 60 50 5 6 22 'warm)
  (ms-tiles 170 50 2 6 22 'cool)
  (line 170 44 170 188 'ink 4)
  (text 115 40 "5" 'centre 'small)
  (text 192 40 "2" 'centre 'small)
  (text 52 120 "6" 'right 'small))
(if (>= (said) 1)
  (begin
    (text 260 90 "6 x 5 = 30" 'centre 'small)
    (text 260 110 "6 x 2 = 12" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 260 140 "30 + 12" 'centre 'small)
    (text 160 212 "6 x 7 = 42" 'centre 'big 'bold)))
```

---

## Why it works

Why does this work? The cut does not add any squares. It does not take any away.

So the 2 parts together have the same area as the whole.

That is why you can add them.

```figure
(define g (if (= (said) 0) (* 12 (abs (sin (* 1.2 (seconds))))) 0))
(ms-tiles 60 50 5 6 22 'warm)
(ms-tiles (+ 170 g) 50 2 6 22 'cool)
(if (>= (said) 1) (text 160 212 "30 + 12 = 42 squares" 'centre 'body 'bold))
(if (>= (said) 2) (text 258 120 "add" 'centre 'body))
```

---

## Cut anywhere

You can cut in other places too. Watch the cut move.

Each time, the 2 parts add up to 42.

So pick a cut that makes easy facts. Fives and twos are easy.

```figure
(define a (if (>= (said) 2) 5 (+ 1 (modulo (floor (/ (seconds) 2)) 6))))
(ms-tiles 60 50 a 6 22 'warm)
(ms-tiles (+ 60 (* 22 a)) 50 (- 7 a) 6 22 'cool)
(line (+ 60 (* 22 a)) 44 (+ 60 (* 22 a)) 188 'ink 4)
(text 160 210 (string-append "6 x " (fmt a 0) " + 6 x " (fmt (- 7 a) 0) " = "
  (fmt (* 6 a) 0) " + " (fmt (* 6 (- 7 a)) 0) " = 42") 'centre 'small)
(if (>= (said) 1) (text 258 110 "always 42" 'centre 'small 'bold))
```

---

## A name for it

This has a name. It is called the distributive property.

You break one factor into 2 parts. Here, 7 becomes 5 and 2.

Then you multiply each part, and add.

```figure
(still (text 160 60 "the distributive property" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 110 "7 = 5 + 2" 'centre 'big))
(if (>= (said) 2) (text 160 160 "6 x 7 = 6 x 5 + 6 x 2" 'centre 'big 'bold))
```

---

## A slip to watch for

Here is a slip people make. They multiply the 2 parts together. But the parts sit side by side, so their areas are added.

Another slip is to add the sides: 6 plus 5 plus 2. That makes 13. But 13 is not an area.

Find the area of each part first. Then add the areas.

```figure
(still
  (ms-tiles 60 50 5 6 22 'warm)
  (ms-tiles 170 50 2 6 22 'cool)
  (line 170 44 170 188 'ink 4))
(text 260 90 "not 30 x 12" 'centre 'small)
(if (>= (said) 1) (text 260 120 "not 6 + 5 + 2" 'centre 'tiny))
(if (>= (said) 2) (text 160 212 "30 + 12 = 42" 'centre 'body 'bold))
```

---

## An example, slowly

Let's find 8 times 7 with area.

Make an 8 by 7 rectangle. Cut it into 8 by 5 and 8 by 2.

Eight times 5 is 40. Eight times 2 is 16.

Add them. 40 plus 16 is 56. So 8 times 7 is 56.

```figure
(if (>= (said) 1)
  (begin
    (ms-tiles 50 40 5 8 20 'warm)
    (ms-tiles 150 40 2 8 20 'cool)
    (line 150 36 150 204 'ink 4)
    (text 42 124 "8" 'right 'small)))
(if (>= (said) 2)
  (begin
    (text 205 90 "8 x 5 = 40" 'left 'small)
    (text 205 112 "8 x 2 = 16" 'left 'small)))
(if (>= (said) 3)
  (begin
    (text 205 144 "40 + 16 = 56" 'left 'small)
    (text 205 176 "8 x 7 = 56" 'left 'body 'bold)))
```

---

## In short

You can cut a rectangle into 2 smaller rectangles.

The area of the whole is the 2 areas added together.

So a hard fact becomes 2 easy facts: 6 times 7 is 6 times 5, plus 6 times 2.

```figure
(still
  (ms-tiles 60 50 5 6 22 'warm)
  (ms-tiles 170 50 2 6 22 'cool)
  (line 170 44 170 188 'ink 4))
(if (>= (said) 1) (text 260 110 "30 + 12" 'centre 'small))
(if (>= (said) 2) (text 160 212 "6 x 7 = 6 x 5 + 6 x 2" 'centre 'body 'bold))
```
