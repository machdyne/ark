# Splitting a rectangle

```lesson
(objective "Split a rectangle into two smaller rectangles to find its area.")
(standards "3.MD.C.7c")
(minutes 20)
```

You can find the area of a big rectangle by splitting it into 2 smaller ones.

A garden is 13 feet by 4 feet. 13 x 4 is not a fact you know yet. So split the 13 into 10 and 3.

```figure
(ms-rect 40 70 180 72 "10 ft" "4 ft" 'warm)
(ms-rect 220 70 54 72 "3 ft" #f 'cool)
(line 220 66 220 146 'ink 4)
(caption "13 ft = 10 ft + 3 ft")
```

$$ 4 * 13 = 4 * 10 + 4 * 3 $$

```check
(number
  (ask "4 x 10 = 40 and 4 x 3 = 12. What is the area of the garden, in square feet?")
  (answer 52) (unit "sq ft") (from "4 * 10 + 4 * 3")
  (wrong-if 40 "40 is only the big part. Add the small part, 12.")
  (wrong-if 17 "That adds the sides: 13 + 4. Add the 2 areas instead: 40 + 12.")
  (hint "40 + 12 = ?"))
```

---

## Split off a 10

Splitting off 10 makes the parts easy. You know how to multiply by 10.

A rug is 12 feet by 7 feet. Split 12 into 10 and 2.

```figure
(ms-rect 50 50 200 140 "10 ft" "7 ft" 'warm)
(ms-rect 250 50 40 140 "2 ft" #f 'cool)
(line 250 46 250 194 'ink 4)
```

```check
(number
  (ask "7 x 10 + 7 x 2 = ? That is the area of the rug, in square feet.")
  (answer 84) (unit "sq ft") (from "7 * 10 + 7 * 2")
  (wrong-if 70 "70 is only 7 x 10. Add 7 x 2 = 14.")
  (wrong-if 72 "7 x 2 is 14, not 2. 70 + 14 = 84.")
  (hint "7 x 10 = 70 and 7 x 2 = 14."))
```

---

## Split either side

You can split the long side or the short side. Pick the split that gives facts you know.

A wall is 14 m by 6 m. Split 14 into 10 and 4: 6 x 10 + 6 x 4.

```check
(choice
  (ask "Which split also gives the area of a 14 by 6 rectangle?")
  (right "6 x 7 + 6 x 7" (true "6 * 7 + 6 * 7 = 6 * 14"))
  (wrong "6 x 10 + 4" (false "6 * 10 + 4 = 6 * 14")
    "The small part is 6 by 4, so its area is 6 x 4, not 4.")
  (wrong "14 x 6 + 14 x 6" (false "14 * 6 + 14 * 6 = 6 * 14")
    "That counts the whole rectangle 2 times. Split it into 2 parts that add up to 14.")
  (hint "The 2 parts must add up to the whole 14 by 6."))
```

---

## A worked example

```figure
(ms-rect 50 50 160 128 "10 m" "8 m" 'warm)
(ms-rect 210 50 32 128 "2 m" #f 'cool)
(line 210 46 210 182 'ink 4)
```

```example
(example
  (problem "A pool is 12 m by 8 m. What is its area?")
  (step "Split 12 into 10 and 2.")
  (step "8 x 10 = 80 and 8 x 2 = 16.")
  (step (number (ask "80 + 16 = ?") (answer 96) (from "80 + 16")
          (wrong-if 86 "16 is 1 ten and 6 ones. 80 + 16 = 96.")))
  (answer "The area is 96 square meters."))
```

---

## Now you finish one

A path is 16 feet by 5 feet. Split 16 into 10 and 6. 5 x 10 = 50.

```check
(number
  (ask "5 x 6 = 30. What is the area of the path, in square feet?")
  (answer 80) (unit "sq ft") (from "5 * 10 + 5 * 6")
  (wrong-if 50 "50 is only the part 10 by 5. Add the part 6 by 5, which is 30.")
  (wrong-if 21 "That adds the sides. Add the 2 areas: 50 + 30.")
  (hint "50 + 30 = ?"))
```

---

## Practice

```check
(number
  (ask "A rectangle is 18 cm by 3 cm. Split 18 into 10 and 8. What is its area, in square centimeters?")
  (answer 54) (unit "sq cm") (from "3 * 10 + 3 * 8")
  (wrong-if 30 "30 is only 3 x 10. Add 3 x 8 = 24.")
  (wrong-if 21 "That adds the sides. Multiply each part, then add: 30 + 24.")
  (hint "3 x 10 = 30 and 3 x 8 = 24."))
```

```check
(number
  (ask "A deck is 11 feet by 9 feet. What is its area, in square feet?")
  (answer 99) (unit "sq ft") (from "9 * 10 + 9 * 1")
  (wrong-if 90 "90 is only 9 x 10. There is 1 more foot of length: add 9 x 1.")
  (wrong-if 20 "That adds the sides. Split 11 into 10 and 1: 9 x 10 + 9 x 1.")
  (hint "Split 11 into 10 and 1."))
```

---

```check
(choice
  (ask "Which is a good way to find 15 x 6?")
  (right "6 x 10 + 6 x 5" (true "6 * 10 + 6 * 5 = 15 * 6"))
  (wrong "6 x 10 + 5" (false "6 * 10 + 5 = 15 * 6")
    "The second part is 6 by 5. Its area is 6 x 5, not 5.")
  (wrong "15 + 6" (false "15 + 6 = 15 * 6")
    "Adding the sides does not give the area. Split 15 into 10 and 5, multiply, then add.")
  (hint "Split 15 into 10 and 5."))
```

Now you can split a rectangle into 2 smaller rectangles and add their areas.

# Lecture

## A garden too big for a fact

A garden is 13 feet long and 4 feet wide.

Its area is 4 times 13 square feet. But 4 times 13 is not a fact you know yet.

So split the garden into 2 smaller rectangles.

```figure
(still (ms-rect 56 70 234 72 "13 ft" "4 ft" 'warm))
(if (>= (said) 1) (text 160 180 "4 x 13 = ?" 'centre 'body 'bold))
(if (>= (said) 2) (line 236 66 236 146 'ink 4))
```

---

## Split off a 10

Split the 13 feet into 10 feet and 3 feet.

Now there are 2 rectangles. One is 10 feet by 4 feet. The other is 3 feet by 4 feet.

Why 10? Because multiplying by 10 is easy.

```figure
(still
  (ms-rect 56 70 180 72 "10 ft" "4 ft" 'warm)
  (ms-rect 236 70 54 72 "3 ft" #f 'cool)
  (line 236 66 236 146 'ink 4)
  (text 160 180 "13 = 10 + 3" 'centre 'body))
(if (>= (said) 1) (text 160 202 "10 by 4, and 3 by 4" 'centre 'small))
(if (>= (said) 2) (text 160 214 "x 10 is easy" 'centre 'small 'bold))
```

---

## Find each part, then add

4 times 10 is 40. The big part is 40 square feet.

4 times 3 is 12. The small part is 12 square feet.

Add the 2 parts. 40 + 12 = 52. The garden is 52 square feet.

```figure
(still
  (ms-rect 56 70 180 72 "10 ft" "4 ft" 'warm)
  (ms-rect 236 70 54 72 "3 ft" #f 'cool)
  (line 236 66 236 146 'ink 4)
  (text 146 172 "4 x 10 = 40" 'centre 'small))
(if (>= (said) 1) (text 263 172 "4 x 3 = 12" 'centre 'small))
(if (>= (said) 2) (text 160 206 "40 + 12 = 52 square feet" 'centre 'body 'bold))
```

---

## Why you can add

Why can you add the 2 areas? Look at the unit squares, each 1 foot on a side.

The cut does not add any squares. It does not take any away.

So the 2 parts together cover the same area as the whole garden: 40 squares and 12 squares.

```figure
(define g (if (= (said) 1) (* 10 (abs (sin (* 1.2 (seconds))))) 0))
(ms-tiles 56 70 10 4 18 'warm)
(ms-tiles (+ 236 g) 70 3 4 18 'cool)
(if (>= (said) 2)
  (begin
    (text 146 172 "40 squares" 'centre 'small)
    (text 263 172 "12 squares" 'centre 'small)
    (text 160 206 "52 squares in all" 'centre 'body 'bold)))
```

---

## One equation

You can write it all in one line: $4 * 13 = 4 * 10 + 4 * 3$.

```say
(say "You can write it all in one line: 4 times 13 equals 4 times 10, plus 4 times 3.")
```

This is the distributive property again. You break 1 factor into 2 parts.

The cut keeps the 4 feet in both parts. Only the 13 is split.

```figure
(still (math 160 80 "4 * 13 = 4 * 10 + 4 * 3" 24))
(if (>= (said) 1) (text 160 130 "13 = 10 + 3" 'centre 'body))
(if (>= (said) 2)
  (begin
    (ms-rect 70 160 120 30 #f "4" 'warm)
    (ms-rect 190 160 36 30 #f #f 'cool)
    (text 236 180 "4 in both" 'left 'small)))
```

---

## A wall

A wall is 14 meters long and 6 meters high.

Split 14 into 10 and 4. 6 times 10 is 60. 6 times 4 is 24.

Add them: 60 + 24 = 84. The wall is 84 square meters.

Other splits work too, like 8 and 6. But 10 is usually the easiest.

```figure
(still
  (ms-rect 56 50 160 96 "10 m" "6 m" 'warm)
  (ms-rect 216 50 64 96 "4 m" #f 'cool)
  (line 216 46 216 150 'ink 4))
(if (>= (said) 1) (text 160 172 "6 x 10 = 60     6 x 4 = 24" 'centre 'small))
(if (>= (said) 2) (text 160 194 "60 + 24 = 84 square meters" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 214 "or 8 and 6: 48 + 36 = 84" 'centre 'small))
```

---

## A slip to watch for

Here is a slip people make. They add the sides: 13 + 4 = 17. But that is not an area.

Another slip is to stop after the big part. 40 is only the 10 by 4 part.

Find both areas. Then add them: 40 + 12 = 52.

```figure
(still
  (ms-rect 56 70 180 72 "10 ft" "4 ft" 'warm)
  (ms-rect 236 70 54 72 "3 ft" #f 'cool)
  (line 236 66 236 146 'ink 4)
  (text 160 172 "not 13 + 4" 'centre 'small))
(if (>= (said) 1)
  (begin
    (frame 53 67 186 78 'ink 3)
    (text 160 192 "not just 40" 'centre 'small)))
(if (>= (said) 2) (text 160 214 "40 + 12 = 52" 'centre 'body 'bold))
```

---

## An example, slowly

A playground is 17 meters long and 3 meters wide. What is its area?

Split 17 into 10 and 7.

3 times 10 is 30. 3 times 7 is 21.

Add them: 30 + 21 = 51. The playground is 51 square meters.

```figure
(still (text 160 40 "17 m by 3 m" 'centre 'body))
(if (>= (said) 1)
  (begin
    (ms-rect 56 80 130 39 "10 m" "3 m" 'warm)
    (ms-rect 186 80 91 39 "7 m" #f 'cool)
    (line 186 76 186 123 'ink 4)))
(if (>= (said) 2)
  (begin
    (text 121 150 "3 x 10 = 30" 'centre 'small)
    (text 231 150 "3 x 7 = 21" 'centre 'small)))
(if (>= (said) 3) (text 160 190 "30 + 21 = 51 square meters" 'centre 'body 'bold))
```

---

## In short

When a rectangle is too big for a fact you know, split it into 2 rectangles.

Splitting off a 10 makes easy facts.

Find the area of each part. Then add the 2 areas.

```figure
(still
  (ms-rect 56 70 180 72 "10 ft" "4 ft" 'warm)
  (ms-rect 236 70 54 72 "3 ft" #f 'cool)
  (line 236 66 236 146 'ink 4))
(if (>= (said) 1) (text 160 176 "split off a 10" 'centre 'small))
(if (>= (said) 2) (text 160 204 "40 + 12 = 52" 'centre 'body 'bold))
```
