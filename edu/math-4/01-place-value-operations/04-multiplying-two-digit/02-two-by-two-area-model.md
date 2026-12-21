# An area model with 4 parts

```lesson
(objective "Multiply two two-digit numbers with an area model of 4 parts.")
(standards "4.NBT.B.5")
(minutes 25)
```

You can multiply 23 × 14 by cutting both sides of a rectangle by place value.

Cut 23 into 20 + 3 along the top. Cut 14 into 10 + 4 down the side.
Now the rectangle has 4 parts. Find each one, then add all 4.

Move the slider to fill in the parts.

```figure
(define k (slider 'k 0 4 4 "Parts" 1))
(m4p1-area 60 40 220 130 '(20 3) '(10 4) k #f)
(label 160 205 (if (= k 4) "200 + 80 + 30 + 12 = 322" "") 'body 'bold)
```

```check
(number
  (ask "The 4 parts of 23 × 14 are 200, 80, 30 and 12. What is 23 × 14?")
  (answer 322) (from "200 + 80 + 30 + 12") (true "23 * 14 = 322")
  (wrong-if 212 "That adds only 200 and 12. The 2 other parts, 80 and 30, are part of the rectangle too.")
  (wrong-if 37 "That adds 23 + 14. The product is the whole area: add all 4 parts.")
  (hint "Add all 4 parts.")
  (hint "200 + 80 = 280. 30 + 12 = 42."))
```

---

## Each part is a product

Each part is one piece of the top times one piece of the side.

36 × 25: the top is 30 + 6 and the side is 20 + 5.

```figure
(m4p1-area 60 40 220 130 '(30 6) '(20 5) 4 #f)
(label 160 205 "600 + 150 + 120 + 30 = 900" 'body 'bold)
```

```check
(number
  (ask "In the area model of 36 × 25, what is the part 6 × 20?")
  (answer 120) (from "6 * 20")
  (wrong-if 12 "6 × 2 = 12, but 20 is 2 tens. So 6 × 20 is 12 tens: 120.")
  (wrong-if 26 "That adds 6 + 20. Each part is a product: 6 × 20.")
  (hint "6 × 2 = 12. 20 is 2 tens."))
```

---

## Another one

47 × 32: the top is 40 + 7 and the side is 30 + 2.

- 40 × 30 = 1,200 and 7 × 30 = 210
- 40 × 2 = 80 and 7 × 2 = 14

```check
(number
  (ask "47 × 32 = 1,200 + 210 + 80 + 14. What is 47 × 32?")
  (answer 1504) (from "1200 + 210 + 80 + 14") (true "47 * 32 = 1504")
  (wrong-if 1214 "That adds only 1,200 and 14. Add all 4 parts: 210 and 80 too.")
  (wrong-if 1404 "Check the sum: 1,200 + 210 = 1,410. Then 1,410 + 80 + 14 = 1,504.")
  (hint "1,200 + 210 = 1,410.")
  (hint "1,410 + 80 + 14 = ?"))
```

---

## Worked example

```example
(example
  (problem "Find 52 × 18 with an area model.")
  (step "Cut 52 into 50 + 2 and 18 into 10 + 8.")
  (step "50 × 10 = 500. 2 × 10 = 20. 50 × 8 = 400. 2 × 8 = 16.")
  (step "Add the 4 parts: 500 + 20 + 400 + 16 = 936.")
  (answer "52 × 18 = 936"))
```

```example
(example
  (problem "Find 64 × 27 with an area model.")
  (step "Cut 64 into 60 + 4 and 27 into 20 + 7.")
  (step "60 × 20 = 1,200. 4 × 20 = 80. 60 × 7 = 420. 4 × 7 = 28.")
  (step (number (ask "1,200 + 80 + 420 + 28 = ?") (answer 1728) (from "1200 + 80 + 420 + 28") (true "64 * 27 = 1728")
    (wrong-if 1228 "That adds only 1,200 and 28. The parts 80 and 420 count too.")))
  (answer "64 × 27 = 1,728"))
```

---

## Practice

```check
(number
  (ask "Find 38 × 46 with an area model.")
  (answer 1748) (from "30 * 40 + 8 * 40 + 30 * 6 + 8 * 6") (true "38 * 46 = 1748")
  (wrong-if 1248 "That adds only 30 × 40 and 8 × 6. There are 4 parts: 1,200, 320, 180 and 48.")
  (hint "Cut 38 into 30 + 8 and 46 into 40 + 6.")
  (hint "The parts are 1,200, 320, 180 and 48."))
```

```check
(choice
  (ask "Which are the 4 parts of 29 × 73?")
  (right "1,400 and 630 and 60 and 27" (true "29 * 73 = 1400 + 630 + 60 + 27"))
  (wrong "1,400 and 27"
    "Only 2 parts leaves out 20 × 3 and 9 × 70. An area model of 2 two-digit numbers has 4 parts.")
  (wrong "140 and 63 and 6 and 27"
    "The tens are tens: 20 × 70 is 1,400, not 140, and 9 × 70 is 630.")
  (hint "Cut 29 into 20 + 9 and 73 into 70 + 3.")
  (hint "20 × 70, 9 × 70, 20 × 3, 9 × 3."))
```

---

```check
(number
  (ask "34 × 21 = ?")
  (answer 714) (from "30 * 20 + 4 * 20 + 30 * 1 + 4 * 1") (true "34 * 21 = 714")
  (wrong-if 604 "That adds only 30 × 20 and 4 × 1. Add 4 × 20 = 80 and 30 × 1 = 30 too.")
  (hint "The parts are 600, 80, 30 and 4."))
```

```check
(number
  (ask "A rectangle is 56 squares long and 43 squares tall. How many squares is that?")
  (answer 2408) (unit "squares") (from "50 * 40 + 6 * 40 + 50 * 3 + 6 * 3") (true "56 * 43 = 2408")
  (wrong-if 2018 "That adds only 50 × 40 and 6 × 3. The 2 other parts, 240 and 150, are squares too.")
  (wrong-if 99 "That adds 56 + 43. The number of squares is the area: 56 × 43.")
  (hint "The parts are 2,000, 240, 150 and 18."))
```

So: cut both factors into tens and ones, find the 4 parts, and add them all.

# Lecture

## Two big factors

In an area model, you cut one factor into tens and ones. Now try 23 times 14.

Both factors have two digits. So you cut both sides of the rectangle.

That makes 4 parts instead of 2. Find each one, then add all 4.

```figure
(still (text 160 45 "23 × 14" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (frame 90 75 140 90 'ink 1.5)
    (line 192 75 192 165 'ink 2)
    (line 90 130 230 130 'ink 2)))
(if (>= (said) 2) (text 160 200 "4 parts, then add" 'centre 'body 'bold))
```

---

## Cut both sides

Cut 23 along the top, into 20 and 3.

Then cut 14 down the side, into 10 and 4.

The two cuts make 4 smaller rectangles. Each one is easy to find.

```figure
(define parts '((72 42 156 76) (232 42 56 76) (72 122 156 36) (232 122 56 36)))
(still
  (frame 70 40 220 120 'ink 1.5)
  (line 230 40 230 160 'ink 2)
  (text 150 32 "20" 'centre 'body 'bold)
  (text 260 32 "3" 'centre 'body 'bold)
  (text 160 212 "not to scale" 'centre 'small))
(if (>= (said) 2)
  (let ((p (list-ref parts (modulo (floor (seconds)) 4))))
    (rect (car p) (cadr p) (caddr p) (cadddr p) 'grey)))
(if (>= (said) 1)
  (begin
    (line 70 120 290 120 'ink 2)
    (text 62 85 "10" 'right 'body 'bold)
    (text 62 145 "4" 'right 'body 'bold))
  (text 62 105 "14" 'right 'body 'bold))
(if (>= (said) 2) (text 160 188 "4 parts" 'centre 'body 'bold))
```

---

## Each part is a product

Each part is one piece of the top times one piece of the side.

The big part is 20 times 10. Tens times tens give hundreds, so it is 200.

Beside it is 3 times 10, which is 30. Below are 20 times 4, which is 80, and 3 times 4, which is 12.

```figure
(still
  (frame 70 40 160 80 'ink 1.5) (frame 230 40 60 80 'ink 1.5)
  (frame 70 120 160 40 'ink 1.5) (frame 230 120 60 40 'ink 1.5)
  (text 150 32 "20" 'centre 'body 'bold) (text 260 32 "3" 'centre 'body 'bold)
  (text 62 85 "10" 'right 'body 'bold) (text 62 145 "4" 'right 'body 'bold)
  (text 160 212 "not to scale" 'centre 'small))
(if (= (said) 0) (text 160 188 "top piece × side piece" 'centre 'body))
(if (>= (said) 1) (text 150 85 "200" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 260 85 "30" 'centre 'body 'bold)
    (text 150 145 "80" 'centre 'body 'bold)
    (text 260 145 "12" 'centre 'body 'bold)))
```

---

## Add all 4

The 4 parts fill the whole rectangle. So add all 4.

200 plus 80 is 280. And 30 plus 12 is 42.

Then 280 plus 42 is 322. So 23 times 14 is 322.

```figure
(still
  (frame 70 40 160 80 'ink 1.5) (frame 230 40 60 80 'ink 1.5)
  (frame 70 120 160 40 'ink 1.5) (frame 230 120 60 40 'ink 1.5)
  (text 150 32 "20" 'centre 'body 'bold) (text 260 32 "3" 'centre 'body 'bold)
  (text 62 85 "10" 'right 'body 'bold) (text 62 145 "4" 'right 'body 'bold)
  (text 150 85 "200" 'centre 'body 'bold) (text 260 85 "30" 'centre 'body 'bold)
  (text 150 145 "80" 'centre 'body 'bold) (text 260 145 "12" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 185 "200 + 80 = 280     30 + 12 = 42" 'centre 'small))
(if (>= (said) 2) (text 160 212 "23 × 14 = 322" 'centre 'big 'bold))
```

---

## A common mistake

Here is a slip people make. They multiply tens by tens, and ones by ones. Then they stop.

For 23 times 14, that gives 200 plus 12, which is only 212.

But look at the rectangle. Two parts are left empty.

Every piece of the top meets every piece of the side. That makes 4 parts, and all 4 count. The answer is 322.

```figure
(still
  (frame 70 40 160 80 'ink 1.5) (frame 230 40 60 80 'ink 1.5)
  (frame 70 120 160 40 'ink 1.5) (frame 230 120 60 40 'ink 1.5)
  (text 150 32 "20" 'centre 'body 'bold) (text 260 32 "3" 'centre 'body 'bold)
  (text 62 85 "10" 'right 'body 'bold) (text 62 145 "4" 'right 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 150 85 "200" 'centre 'body 'bold)
    (text 260 145 "12" 'centre 'body 'bold)
    (text 160 185 "200 + 12 = 212?" 'centre 'body)))
(if (= (said) 2)
  (begin
    (text 260 85 "?" 'centre 'big 'bold)
    (text 150 145 "?" 'centre 'big 'bold)))
(if (>= (said) 3)
  (begin
    (line 90 180 230 180 'ink 2)
    (text 260 85 "30" 'centre 'body 'bold)
    (text 150 145 "80" 'centre 'body 'bold)
    (text 160 212 "all 4 parts: 322" 'centre 'body 'bold)))
```

---

## Another one

Try 36 times 25. The top is 30 and 6. The side is 20 and 5.

30 times 20 is 6 hundreds, or 600. And 6 times 20 is 120.

Below them, 30 times 5 is 150. And 6 times 5 is 30.

Add all 4: 600, 120, 150 and 30 make 900. A nice round answer!

```figure
(still
  (frame 70 40 160 80 'ink 1.5) (frame 230 40 60 80 'ink 1.5)
  (frame 70 120 160 40 'ink 1.5) (frame 230 120 60 40 'ink 1.5)
  (text 150 32 "30" 'centre 'body 'bold) (text 260 32 "6" 'centre 'body 'bold)
  (text 62 85 "20" 'right 'body 'bold) (text 62 145 "5" 'right 'body 'bold)
  (text 160 212 "not to scale" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 150 85 "600" 'centre 'body 'bold)
    (text 260 85 "120" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 150 145 "150" 'centre 'body 'bold)
    (text 260 145 "30" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 188 "600 + 120 + 150 + 30 = 900" 'centre 'body 'bold))
```

---

## An example, slowly

Let's find 64 times 27.

Cut 64 into 60 and 4. Cut 27 into 20 and 7.

60 times 20 is 12 hundreds, or 1,200. And 4 times 20 is 80.

Below them, 60 times 7 is 420. And 4 times 7 is 28.

Now add. 1,200 plus 80 is 1,280. Then 420 more is 1,700. Then 28 more is 1,728.

```figure
(still
  (frame 70 40 160 80 'ink 1.5) (frame 230 40 60 80 'ink 1.5)
  (frame 70 120 160 40 'ink 1.5) (frame 230 120 60 40 'ink 1.5)
  (text 160 212 "not to scale" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 150 32 "60" 'centre 'body 'bold) (text 260 32 "4" 'centre 'body 'bold)
    (text 62 85 "20" 'right 'body 'bold) (text 62 145 "7" 'right 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 150 85 "1,200" 'centre 'body 'bold)
    (text 260 85 "80" 'centre 'body 'bold)))
(if (>= (said) 3)
  (begin
    (text 150 145 "420" 'centre 'body 'bold)
    (text 260 145 "28" 'centre 'body 'bold)))
(if (>= (said) 4) (text 160 188 "64 × 27 = 1,728" 'centre 'big 'bold))
```

---

## Chairs in a hall

Say a hall has 32 rows, with 47 chairs in each row. How many chairs is that?

You need 47 times 32. Cut 47 into 40 and 7, and 32 into 30 and 2.

The 4 parts are 1,200, 210, 80 and 14.

Add 1,200 and 210 to get 1,410. Add 80 and 14 more, and you get 1,504 chairs.

```figure
(still (text 160 20 "47 × 32" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (frame 70 50 160 80 'ink 1.5) (frame 230 50 60 80 'ink 1.5)
    (frame 70 130 160 30 'ink 1.5) (frame 230 130 60 30 'ink 1.5)
    (text 150 44 "40" 'centre 'body 'bold) (text 260 44 "7" 'centre 'body 'bold)
    (text 62 95 "30" 'right 'body 'bold) (text 62 150 "2" 'right 'body 'bold)
    (text 160 212 "not to scale" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 150 95 "1,200" 'centre 'body 'bold) (text 260 95 "210" 'centre 'body 'bold)
    (text 150 150 "80" 'centre 'body 'bold) (text 260 150 "14" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 188 "1,504 chairs" 'centre 'big 'bold))
```

---

## The biggest part

Look at the sizes of the 4 parts. The part with tens times tens is the biggest.

For 23 times 14, that part is 200. The whole answer, 322, is not far above it.

So the big part gives you a quick check. If your answer is less than it, look again.

```figure
(still
  (frame 60 40 174 100 'ink 1.5) (frame 234 40 26 100 'ink 1.5)
  (frame 60 140 174 40 'ink 1.5) (frame 234 140 26 40 'ink 1.5)
  (text 147 32 "20" 'centre 'body 'bold) (text 247 32 "3" 'centre 'body 'bold)
  (text 52 95 "10" 'right 'body 'bold) (text 52 165 "4" 'right 'body 'bold)
  (text 247 95 "30" 'centre 'small) (text 147 165 "80" 'centre 'small)
  (text 247 165 "12" 'centre 'small))
(if (= (said) 0) (rect 62 42 170 96 'grey))
(text 147 97 "200" 'centre 'big 'bold)
(if (= (said) 1) (text 160 208 "322: a bit more than 200" 'centre 'body))
(if (>= (said) 2) (text 160 208 "less than 200? look again" 'centre 'body 'bold))
```

---

## In short

To multiply two two-digit numbers, cut both into tens and ones.

That makes 4 parts. Each part is a piece of the top times a piece of the side.

Add all 4 parts. Next, you will practice.

```figure
(still
  (frame 70 40 160 80 'ink 1.5) (frame 230 40 60 80 'ink 1.5)
  (frame 70 120 160 40 'ink 1.5) (frame 230 120 60 40 'ink 1.5)
  (text 150 32 "20" 'centre 'body 'bold) (text 260 32 "3" 'centre 'body 'bold)
  (text 62 85 "10" 'right 'body 'bold) (text 62 145 "4" 'right 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 150 85 "200" 'centre 'body 'bold) (text 260 85 "30" 'centre 'body 'bold)
    (text 150 145 "80" 'centre 'body 'bold) (text 260 145 "12" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 195 "add all 4 parts" 'centre 'big 'bold))
```
