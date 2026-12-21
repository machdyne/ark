# The area model

```lesson
(objective "Multiply a two-digit number by a one-digit number with an area model split by place value.")
(standards "4.NBT.B.5")
(minutes 25)
(keywords "area model")
```

You can multiply 4 × 36 by cutting a rectangle into easy parts.

Think of 4 × 36 as a rectangle 4 squares tall and 36 squares long. Its
area is 4 × 36 square units.

36 is 30 + 6, so cut the rectangle after 30 columns. Now there are 2
parts: 4 × 30 and 4 × 6.

```figure
(grid 34 50 36 4 7)
(line 244 40 244 88 'ink 2.5)
(label 139 40 "30" 'body 'bold)
(label 265 40 "6" 'body 'bold)
(text 26 70 "4" 'right 'body 'bold)
(label 139 120 "4 × 30 = 120" 'body)
(label 265 120 "4 × 6 = 24" 'small)
(caption "One rectangle, cut into 2 parts")
```

```check
(number
  (ask "What is the area of the big part, 4 × 30?")
  (answer 120) (from "4 * 30")
  (wrong-if 12 "4 × 3 = 12, but 30 is 3 tens. So 4 × 30 is 12 tens: 120.")
  (wrong-if 34 "That adds 4 + 30. The part is 4 rows of 30 squares: multiply.")
  (hint "30 is 3 tens. 4 × 3 = ?"))
```

---

## The area model

You do not need to draw every square. A rectangle with its sides
labelled is enough. A rectangle cut into parts to show a product is an
**area model**.

Cut the long side by place value: tens and ones. Find each part, then
add.

Move the slider to fill in the parts.

```figure
(define k (slider 'k 0 2 2 "Parts" 1))
(m4p1-area 50 60 240 80 '(30 6) '(4) k #f)
(label 160 190 (if (= k 2) "120 + 24 = 144" "") 'big 'bold)
```

```check
(number
  (ask "4 × 36 = 120 + 24. What is 4 × 36?")
  (answer 144) (from "120 + 24") (true "4 * 36 = 144")
  (wrong-if 124 "That is 120 + 4. The second part is 4 × 6 = 24, not 4.")
  (wrong-if 1224 "120 and 24 are added, not written side by side. 120 + 24 = 144.")
  (hint "Add the 2 parts: 120 + 24."))
```

---

## Another area model

7 × 58: cut 58 into 50 and 8.

- 7 × 50 = 350
- 7 × 8 = 56

Add the parts: 350 + 56 = 406.

```figure
(m4p1-area 50 60 240 80 '(50 8) '(7) 2 #f)
(label 160 190 "350 + 56 = 406" 'big 'bold)
```

```check
(number
  (ask "Use an area model: 5 × 47 = ?")
  (answer 235) (from "5 * 40 + 5 * 7") (true "5 * 47 = 235")
  (wrong-if 207 "That is 5 × 40 + 7. Multiply the 7 by 5 too: 5 × 7 = 35.")
  (wrong-if 2035 "200 and 35 are added, not written side by side. 200 + 35 = 235.")
  (hint "Cut 47 into 40 and 7.")
  (hint "5 × 40 = 200 and 5 × 7 = 35."))
```

---

## Worked example

```example
(example
  (problem "Find 6 × 73 with an area model.")
  (step "Cut 73 into 70 and 3.")
  (step "6 × 70 = 420 and 6 × 3 = 18.")
  (step "Add the parts: 420 + 18 = 438.")
  (answer "6 × 73 = 438"))
```

```example
(example
  (problem "Find 8 × 29 with an area model.")
  (step "Cut 29 into 20 and 9.")
  (step "8 × 20 = 160 and 8 × 9 = 72.")
  (step (number (ask "160 + 72 = ?") (answer 232) (from "160 + 72") (true "8 * 29 = 232")
    (wrong-if 222 "160 + 72: 160 + 70 = 230, then 2 more is 232.")))
  (answer "8 × 29 = 232"))
```

---

## Practice

```check
(number
  (ask "3 × 64 = ?")
  (answer 192) (from "3 * 60 + 3 * 4") (true "3 * 64 = 192")
  (wrong-if 184 "That is 3 × 60 + 4. The 4 must be multiplied by 3 too: 3 × 4 = 12.")
  (wrong-if 1812 "180 and 12 are added, not written side by side. 180 + 12 = 192.")
  (hint "3 × 60 = 180 and 3 × 4 = 12."))
```

```check
(choice
  (ask "Which area model shows 9 × 46?")
  (right "Sides 9 and 40 + 6, parts 360 and 54" (true "9 * 40 = 360") (true "9 * 6 = 54"))
  (wrong "Sides 9 and 4 + 6, parts 36 and 54"
    "The 4 in 46 is 4 tens: 40. Cut 46 into 40 and 6, not 4 and 6.")
  (wrong "Sides 9 and 40 + 6, parts 360 and 6"
    "Every part is a rectangle 9 tall. The small part is 9 × 6 = 54, not 6.")
  (hint "Cut 46 by place value: tens and ones."))
```

---

```check
(number
  (ask "A shelf has 6 rows of 24 books. How many books is that?")
  (answer 144) (unit "books") (from "6 * 20 + 6 * 4") (true "6 * 24 = 144")
  (wrong-if 30 "That adds 6 + 24. 6 rows of 24 books is 6 × 24.")
  (wrong-if 124 "That is 6 × 20 + 4. Multiply the 4 by 6 too: 6 × 4 = 24.")
  (hint "6 × 20 = 120 and 6 × 4 = 24."))
```

```check
(number
  (ask "7 × 85 = ?")
  (answer 595) (from "7 * 80 + 7 * 5") (true "7 * 85 = 595")
  (wrong-if 565 "That is 7 × 80 + 5. The 5 must be multiplied by 7 too: 7 × 5 = 35.")
  (wrong-if 5635 "560 and 35 are added, not written side by side. 560 + 35 = 595.")
  (hint "7 × 80 = 560 and 7 × 5 = 35."))
```

So: an area model cuts a factor into tens and ones, then adds the parts.

# Lecture

## Too big for one fact

What is 4 times 36? It is not in your multiplication table.

But you know 4 times 30. You learned that kind last time. And 4 times 6 is a fact you know.

Today you will see how two small products make the big one.

```figure
(still (text 160 70 "4 × 36 = ?" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 105 125 "4 × 30" 'centre 'body)
    (text 215 125 "4 × 6" 'centre 'body)))
(if (>= (said) 2) (text 160 175 "two easy parts" 'centre 'body 'bold))
```

---

## A rectangle of squares

Think of 4 times 36 as a rectangle of squares. It has 4 rows of 36.

So it is 4 squares tall and 36 squares long.

Its area is 4 times 36 square units. Find the area, and you have found the product.

```figure
(still (grid 40 70 36 4 7))
(if (>= (said) 1)
  (begin
    (text 166 60 "36" 'centre 'body 'bold)
    (text 32 90 "4" 'right 'body 'bold)))
(if (>= (said) 2) (text 160 150 "area = 4 × 36 square units" 'centre 'body 'bold))
```

---

## Cut it by place value

Counting every square would be slow. So cut the rectangle into easy parts.

36 is 3 tens and 6 ones. So cut it after 30 columns.

Now there are 2 parts. One is 4 by 30. The other is 4 by 6.

```figure
(still
  (grid 40 70 36 4 7)
  (text 32 90 "4" 'right 'body 'bold))
(if (= (said) 0) (text 166 60 "36" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (line 250 60 250 108 'ink 2.5)
    (text 145 60 "30" 'centre 'body 'bold)
    (text 271 60 "6" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 145 135 "4 × 30" 'centre 'body)
    (text 271 135 "4 × 6" 'centre 'body)))
```

---

## Find each part

Now find each part. The big part is 4 times 30.

30 is 3 tens. 4 times 3 tens is 12 tens, and 12 tens is 120.

The small part is 4 times 6. That is a fact you know: 24.

```figure
(still
  (grid 40 70 36 4 7)
  (line 250 60 250 108 'ink 2.5)
  (text 145 60 "30" 'centre 'body 'bold)
  (text 271 60 "6" 'centre 'body 'bold)
  (text 32 90 "4" 'right 'body 'bold)
  (text 145 135 "4 × 30" 'centre 'body)
  (text 271 135 "4 × 6" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 145 160 "12 tens" 'centre 'small)
    (text 145 185 "= 120" 'centre 'body 'bold)))
(if (>= (said) 2) (text 271 185 "= 24" 'centre 'body 'bold))
```

---

## Add the parts

Cutting did not add or take away a single square. The two parts together are still the whole.

So add them. 120 plus 24 is 144.

That means 4 times 36 is 144.

```figure
(still
  (grid 40 70 36 4 7)
  (line 250 60 250 108 'ink 2.5)
  (text 145 60 "30" 'centre 'body 'bold)
  (text 271 60 "6" 'centre 'body 'bold)
  (text 32 90 "4" 'right 'body 'bold)
  (text 145 130 "120" 'centre 'body)
  (text 271 130 "24" 'centre 'body))
(if (>= (said) 1) (text 160 170 "120 + 24 = 144" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 205 "4 × 36 = 144" 'centre 'body))
```

---

## The area model

You do not need to draw every square. A rectangle with its sides labelled is enough.

A rectangle cut into parts to show a product is an area model.

Write each product in its part. Then add the parts.

```figure
(if (= (said) 0)
  (grid 40 90 36 4 7)
  (m4p1-area 50 60 240 80 '(30 6) '(4) (if (>= (said) 2) 2 0) #f))
(if (>= (said) 1) (text 160 30 "an area model" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 190 "120 + 24 = 144" 'centre 'big 'bold))
```

---

## Another one

Try 7 times 58. Cut 58 by place value: 50 and 8.

The big part is 7 times 50. 7 times 5 tens is 35 tens, or 350.

The small part is 7 times 8, which is 56.

Add the parts. 350 plus 56 is 406.

```figure
(still
  (frame 60 60 180 80 'ink 1.5)
  (frame 240 60 50 80 'ink 1.5)
  (text 150 52 "50" 'centre 'body 'bold)
  (text 265 52 "8" 'centre 'body 'bold)
  (text 52 105 "7" 'right 'body 'bold)
  (text 160 210 "not to scale" 'centre 'small))
(if (>= (said) 1) (text 150 105 "7 × 50 = 350" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 265 96 "7 × 8" 'centre 'small)
    (text 265 118 "56" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 175 "350 + 56 = 406" 'centre 'big 'bold))
```

---

## A common mistake

Here is a slip people make. They multiply the tens, but forget the ones.

For 7 times 58, they write 350 plus 8. That gives 358.

But the small part is a rectangle too. It is 7 tall, not 1. So it is 7 times 8, which is 56.

Every part is multiplied by 7. The answer is 350 plus 56, which is 406.

```figure
(still
  (frame 60 60 180 80 'ink 1.5)
  (frame 240 60 50 80 'ink 1.5)
  (text 150 52 "50" 'centre 'body 'bold)
  (text 265 52 "8" 'centre 'body 'bold)
  (text 52 105 "7" 'right 'body 'bold)
  (text 150 105 "350" 'centre 'body))
(if (>= (said) 1) (text 160 170 "350 + 8 = 358?" 'centre 'body))
(if (>= (said) 2)
  (begin
    (line 92 165 228 165 'ink 2)
    (for-range 1 7 (lambda (i) (line 240 (+ 60 (* i (/ 80 7))) 290 (+ 60 (* i (/ 80 7))) 'ink 1)))
    (text 265 155 "7 rows" 'centre 'small)))
(if (>= (said) 3) (text 160 205 "350 + 56 = 406" 'centre 'body 'bold))
```

---

## An example, slowly

Let's find 8 times 29 with an area model.

Cut 29 by place value: 20 and 9.

The big part is 8 times 20. 8 times 2 tens is 16 tens, or 160.

The small part is 8 times 9, which is 72.

Now add 160 and 72. 160 plus 70 is 230, and 2 more is 232. So 8 times 29 is 232.

```figure
(if (>= (said) 1)
  (m4p1-area 50 60 240 80 '(20 9) '(8) (cond ((>= (said) 3) 2) ((>= (said) 2) 1) (else 0)) #f)
  (begin
    (frame 50 60 240 80 'ink 1.5)
    (text 170 54 "29" 'centre 'body 'bold)
    (text 44 105 "8" 'right 'body 'bold)))
(if (>= (said) 4) (text 160 190 "160 + 72 = 232" 'centre 'big 'bold))
```

---

## In your head

An area model also helps you multiply in your head. Try 3 times 52.

Picture the rectangle. 3 times 50 is 150. And 3 times 2 is 6.

Add them to get 156. With practice, you will not even need to draw it.

```figure
(still
  (frame 60 60 190 70 'ink 1.5)
  (frame 250 60 40 70 'ink 1.5)
  (text 155 52 "50" 'centre 'body 'bold)
  (text 270 52 "2" 'centre 'body 'bold)
  (text 52 100 "3" 'right 'body 'bold)
  (text 160 212 "not to scale" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 155 100 "150" 'centre 'body 'bold)
    (text 270 100 "6" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 180 "3 × 52 = 156" 'centre 'big 'bold))
```

---

## In short

An area model turns a product into a rectangle. Cut the long side into tens and ones.

Multiply to find each part. Then add the parts.

Next, you will practice with shelves of books and more.

```figure
(still (m4p1-area 50 60 240 80 '(30 6) '(4) 2 #f))
(if (>= (said) 1) (text 160 190 "cut, multiply, add" 'centre 'big 'bold))
```
