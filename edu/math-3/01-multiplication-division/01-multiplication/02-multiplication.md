# Multiplication

```lesson
(objective "Write a multiplication equation such as 5 x 7 = 35 for 5 groups of 7.")
(standards "3.OA.A.1")
(minutes 20)
(keywords "multiplication" "multiply" "equation")
```

You can write equal groups with a short new sign, ×.

Adding the same number again and again takes a long time. There is a
faster way. When you **multiply**, you find the total of equal groups
in one step. To find 4 groups of 5, you multiply 4 by 5.

```figure
(md-groups 18 50 4 5 32 4 'ink)
(label 160 150 "5 + 5 + 5 + 5 = 20" 'body)
(caption "4 groups of 5")
```

```check
(number
  (ask "You multiply to find 4 groups of 5. What is the total?")
  (answer 20) (from "5 + 5 + 5 + 5")
  (wrong-if 9 "9 is 4 + 5. Multiplying finds 4 groups of 5, which is 5 + 5 + 5 + 5.")
  (hint "Count by 5s, 4 times: 5, 10, 15 ..."))
```

---

## The times sign

**Multiplication** is how you find the total of equal groups. It has
its own sign, ×. You read it as "times".

$$ 4 × 5 = 20 $$

You say: 4 times 5 is 20. In this course, the first number tells how
many groups. The second tells how many are in each group. Some books
put them in the other order. The total is the same either way.

```check
(choice
  (ask "What does 3 × 6 mean, the way this course writes it?")
  (right "3 groups of 6")
  (wrong "3 + 6"
    "The × sign is not a + sign. 3 × 6 means 3 groups of 6, which is 6 + 6 + 6.")
  (wrong "36"
    "3 × 6 is not the digits 3 and 6 put side by side. It means 3 groups of 6.")
  (hint "The first number is the number of groups."))
```

---

## Equations

**4 × 5 = 20** is an **equation**. An equation is a number sentence
with an equal sign, =. The two sides of the = sign have the same value.

4 × 5 has the same value as 20. So the equation is true.

```check
(choice
  (ask "Which one is an equation?")
  (right "3 × 2 = 6")
  (wrong "3 × 2"
    "3 × 2 has no equal sign. An equation needs an = sign with a value on each side.")
  (wrong "3 groups of 2"
    "These are words for equal groups, with no equal sign. An equation has an = sign.")
  (hint "Look for the = sign."))
```

---

## From groups to an equation

Here are 5 groups of 7. Write the number of groups, then ×, then the
number in each group. Then write = and the total.

```figure
(md-groups 4 60 5 7 28 5 'ink)
(label 160 168 "5 × 7 = ?" 'big)
(caption "5 groups of 7")
```

```check
(number
  (ask "5 × 7 = ? What is the total?")
  (answer 35) (from "5 * 7") (true "7 + 7 + 7 + 7 + 7 = 35")
  (wrong-if 12 "12 is 5 + 7. The × sign means 5 groups of 7: add 7 five times.")
  (wrong-if 28 "That is 4 groups of 7. There are 5 groups.")
  (hint "Count by 7s, 5 times.")
  (hint "7, 14, 21, 28 ..."))
```

---

## Worked example

```example
(example
  (problem "There are 3 tables. Each table has 4 chairs. Write a multiplication equation for all the chairs.")
  (step "There are 3 equal groups of 4 chairs.")
  (step "Write the number of groups, then ×, then the number in each: 3 × 4.")
  (step "Find the total: 4 + 4 + 4 = 12.")
  (answer "3 × 4 = 12. There are 12 chairs."))
```

```example
(example
  (problem "There are 6 packs. Each pack has 2 juice boxes. Write a multiplication equation.")
  (step "There are 6 equal groups of 2.")
  (step "Write the number of groups, then ×, then the number in each: 6 × 2.")
  (step (number (ask "6 × 2 = ?") (answer 12) (from "6 * 2")
    (wrong-if 8 "8 is 6 + 2. 6 × 2 means 6 groups of 2: 2 + 2 + 2 + 2 + 2 + 2.")))
  (answer "6 × 2 = 12. There are 12 juice boxes."))
```

---

## Practice

```check
(choice
  (ask "There are 4 groups of 8. Which equation shows them?")
  (right "4 × 8 = 32" (true "4 * 8 = 32"))
  (wrong "4 + 8 = 12"
    "This adds one 4 and one 8. There are 4 groups of 8, so you multiply: 4 × 8.")
  (wrong "4 × 8 = 24" (false "4 * 8 = 24")
    "24 is 3 groups of 8. Count by 8s 4 times: 8, 16, 24, 32.")
  (hint "Count by 8s, 4 times."))
```

```check
(number
  (ask "2 × 9 = ?")
  (answer 18) (from "2 * 9")
  (wrong-if 11 "11 is 2 + 9. 2 × 9 means 2 groups of 9: 9 + 9.")
  (hint "2 groups of 9 is 9 + 9."))
```

---

```check
(number
  (ask "A spider has 8 legs. Write 3 × 8 for 3 spiders. How many legs is that?")
  (answer 24) (unit "legs") (from "3 * 8")
  (wrong-if 11 "11 is 3 + 8. Each spider is a group of 8 legs, so add 8 three times.")
  (hint "8 + 8 + 8"))
```

```check
(choice
  (ask "Which story fits 5 × 3?")
  (right "5 bags with 3 pears in each bag")
  (wrong "5 bags with 15 pears in each bag"
    "15 is the total: 5 × 3 = 15. One bag does not hold the whole total. 5 bags with 3 in each make 15.")
  (wrong "5 pears and 3 more pears"
    "That story adds: 5 + 3. A × story has equal groups.")
  (hint "The first number tells how many groups."))
```

So: to multiply is to find the total of equal groups. You write it as an equation, like 5 × 7 = 35.

# Lecture

## A faster way

In the last lesson, you added equal groups. 4 groups of 5 is 5 plus 5 plus 5 plus 5. That makes 20.

Adding works. But think of 10 groups of 5. You would write 5 ten times! That takes a long time.

There is a faster way. It is called multiplication. When you multiply, you find the total of equal groups in one step.

```figure
(still (md-groups 18 30 4 5 32 4 'ink))
(text 160 130 "5 + 5 + 5 + 5 = 20" 'centre 'body)
(if (>= (said) 1) (text 160 165 "5 + 5 + 5 + 5 + 5 + 5 + 5 + 5 + 5 + 5" 'centre 'small))
(if (>= (said) 2) (text 160 208 "multiply" 'centre 'big 'bold))
```

---

## The times sign

Multiplication has its own sign. It looks like a small x. You read it as "times".

So 4 groups of 5 is 4 times 5. And 4 times 5 is 20.

In this course, the first number tells how many groups. The second number tells how many are in each group.

Some books write the two numbers the other way round. That is fine. The total is the same either way.

```figure
(still (md-groups 34 20 4 5 28 4 'ink))
(text 160 120 (if (>= (said) 1) "4 × 5 = 20" "×") 'centre 'big 'bold)
(if (= (said) 0) (text 160 145 "say: times" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 160 "4: how many groups" 'centre 'small)
    (text 160 180 "5: how many in each" 'centre 'small)))
(if (>= (said) 3) (text 160 210 "the other way round: still 20" 'centre 'small 'bold))
```

---

## Equations

4 times 5 equals 20 is an equation. An equation is a number sentence with an equal sign.

The equal sign says: both sides have the same value.

On one side is 4 times 5. On the other side is 20. They are the same amount, so the equation is true.

But 4 times 5 on its own is not an equation. It has no equal sign.

```figure
(still (ms-balance "4 × 5" "20" 0))
(text 160 36 "4 × 5 = 20" 'centre 'big 'bold)
(if (>= (said) 2)
  (begin
    (text 70 170 "same value:" 'centre 'small)
    (text 70 188 "true" 'centre 'small 'bold)))
(if (>= (said) 3)
  (begin
    (text 252 170 "4 × 5 alone:" 'centre 'small)
    (text 252 188 "no = sign" 'centre 'small 'bold)))
```

---

## From groups to an equation

Here are 5 groups of 7. Let's write an equation for them.

First, write the number of groups: 5. Then the times sign. Then the number in each group: 7.

Now find the total. Count by 7s, five times: 7, 14, 21, 28, 35.

So 5 times 7 equals 35.

```figure
(still (md-groups 14 40 5 7 26 5 'ink))
(if (>= (said) 1) (text 160 160 (if (>= (said) 3) "5 × 7 = 35" "5 × 7 = ?") 'centre 'big 'bold))
(if (>= (said) 2)
  (begin
    (text 40 116 "7" 'centre 'small 'bold)
    (text 100 116 "14" 'centre 'small 'bold)
    (text 160 116 "21" 'centre 'small 'bold)
    (text 220 116 "28" 'centre 'small 'bold)
    (text 280 116 "35" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 200 "5 groups of 7" 'centre 'body))
```

---

## A slip to watch for

Here is a slip people make. They see 5 times 7, and they add: 5 plus 7 is 12.

But the times sign is not a plus sign. 5 times 7 means 5 groups of 7. That is 7 plus 7 plus 7 plus 7 plus 7.

12 is far too small. Just 2 groups of 7 already make 14.

```figure
(text 160 50 "5 + 7 = 12" 'centre 'big)
(if (>= (said) 1)
  (begin
    (line 100 42 220 42 'ink 2)
    (text 160 90 "5 × 7 = 7 + 7 + 7 + 7 + 7" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (md-groups 108 118 2 7 22 2 'ink)
    (text 160 196 "2 groups of 7 = 14" 'centre 'small)
    (text 160 214 "14 is more than 12" 'centre 'small 'bold)))
```

---

## An example, slowly

There are 3 tables. Each table has 4 chairs. How many chairs are there?

Each table has the same number of chairs. So there are 3 equal groups of 4.

Write the number of groups, then times, then the number in each: 3 times 4.

Find the total. 4 plus 4 is 8, and 8 plus 4 is 12.

So 3 times 4 equals 12. There are 12 chairs.

```figure
(define (tab x)
  (rect (- x 20) 44 40 22 'grey)
  (frame (- x 20) 44 40 22 'ink 1)
  (frame (- x 16) 28 12 12 'ink 1.5)
  (frame (+ x 4) 28 12 12 'ink 1.5)
  (frame (- x 16) 70 12 12 'ink 1.5)
  (frame (+ x 4) 70 12 12 'ink 1.5))
(still (tab 70) (tab 160) (tab 250))
(if (>= (said) 1) (text 40 112 "3 groups of 4" 'left 'body))
(if (>= (said) 2) (text 40 136 "3 × 4" 'left 'body))
(if (>= (said) 3) (text 40 160 "4 + 4 + 4 = 12" 'left 'body))
(if (>= (said) 4) (text 40 200 "3 × 4 = 12 chairs" 'left 'big 'bold))
```

---

## All around you

You can write an equation for any equal groups.

A spider has 8 legs. So 3 spiders are 3 groups of 8. That is 3 times 8.

Count by 8s: 8, 16, 24. So 3 times 8 equals 24 legs.

6 packs with 2 juice boxes in each? That is 6 times 2, which is 12.

```figure
(define (spider x y)
  (circle x y 9 'ink)
  (for-range 0 4
    (lambda (i)
      (let ((dy (- (* 6 i) 9)))
        (line (- x 6) (+ y (/ dy 2)) (- x 24) (+ y dy) 'ink 1.5)
        (line (+ x 6) (+ y (/ dy 2)) (+ x 24) (+ y dy) 'ink 1.5)))))
(still (spider 80 60) (spider 160 60) (spider 240 60))
(if (>= (said) 1) (text 160 140 (if (>= (said) 2) "3 × 8 = 24" "3 × 8") 'centre 'big 'bold))
(if (>= (said) 2)
  (begin
    (text 80 100 "8" 'centre 'small 'bold)
    (text 160 100 "16" 'centre 'small 'bold)
    (text 240 100 "24" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 190 "6 × 2 = 12" 'centre 'body))
```

---

## In short

To multiply is to find the total of equal groups in one step.

The first number tells how many groups. The second tells how many are in each group.

An equation has an equal sign. Both sides have the same value, like 5 times 7 equals 35.

```figure
(still (md-groups 14 20 5 7 26 5 'ink))
(text 160 112 "multiply: equal groups in one step" 'centre 'small)
(if (>= (said) 1) (text 160 146 "5 groups of 7" 'centre 'body))
(if (>= (said) 2) (text 160 190 "5 × 7 = 35" 'centre 'big 'bold))
```
