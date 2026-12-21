# Multiplying by 1 and 0

```lesson
(objective "Multiply any number by 1 and by 0, and explain each product.")
(standards "3.OA.B.5")
(minutes 15)
```

You can multiply by 1 or by 0 at once, and say why the answer is right.

## Times 1

4 × 1 means 4 groups with 1 in each. That is 4 in all. 1 × 4 means 1
group of 4. That is 4 too.

```figure
(md-groups 18 40 4 1 32 4 'ink)
(label 160 125 "4 × 1 = 4" 'body)
(md-groups 128 140 1 4 32 4 'ink)
(label 160 228 "1 × 4 = 4" 'body)
```

Any number times 1 is that same number. This is a property of
multiplication.

```check
(number
  (ask "8 × 1 = ?")
  (answer 8) (from "8 * 1")
  (wrong-if 9 "9 is 8 + 1. 8 × 1 is 8 groups with 1 in each: 8 in all.")
  (wrong-if 1 "8 groups of 1 hold 8 things, not 1. Any number times 1 is that number.")
  (hint "8 groups with 1 in each. Count them."))
```

---

## Times 0

5 × 0 means 5 groups with 0 in each. The groups are empty, so there
are 0 in all.

```figure
(md-groups 4 80 5 0 28 5 'ink)
(label 160 180 "5 × 0 = 0" 'big)
(caption "5 empty plates")
```

0 × 5 means 0 groups of 5. With no groups, there is nothing. So
0 × 5 = 0 too. Any number times 0 is 0.

```check
(number
  (ask "9 × 0 = ?")
  (answer 0) (from "9 * 0")
  (wrong-if 9 "9 groups with 0 in each hold nothing. 9 × 0 = 0. You may be thinking of 9 + 0, which is 9.")
  (hint "9 empty plates. How many cookies?"))
```

---

## Do not mix up 0 and 1

Adding 0 leaves a number the same: 7 + 0 = 7. But multiplying by 0
gives 0: 7 × 0 = 0. Multiplying by 1 leaves a number the same:
7 × 1 = 7.

```check
(choice
  (ask "Which one is equal to 6?")
  (right "6 × 1" (true "6 * 1 = 6"))
  (wrong "6 × 0"
    "6 × 0 means 6 empty groups, which is 0. It is 6 + 0 that equals 6.")
  (wrong "6 × 6"
    "6 × 6 is 6 groups of 6, which is 36. 6 groups of 1 is 6.")
  (hint "Which factor keeps a number the same when you multiply?"))
```

---

## Worked example

```example
(example
  (problem "Find 1 × 10 and 10 × 0.")
  (step "1 × 10 is 1 group of 10. That is 10.")
  (step "10 × 0 is 10 groups with 0 in each. That is 0.")
  (answer "1 × 10 = 10 and 10 × 0 = 0"))
```

```example
(example
  (problem "Find 0 × 3 and 3 × 1.")
  (step "0 × 3 is 0 groups of 3. With no groups, there is nothing: 0.")
  (step (number (ask "3 × 1 = ?") (answer 3) (from "3 * 1")
    (wrong-if 4 "4 is 3 + 1. 3 × 1 is 3 groups of 1: 3.")))
  (answer "0 × 3 = 0 and 3 × 1 = 3"))
```

---

## Practice

```check
(number
  (ask "1 × 7 = ?")
  (answer 7) (from "1 * 7")
  (wrong-if 8 "8 is 1 + 7. 1 × 7 is 1 group of 7.")
  (wrong-if 1 "1 group of 7 holds 7 things.")
  (hint "1 group of 7."))
```

```check
(number
  (ask "0 × 8 = ?")
  (answer 0) (from "0 * 8")
  (wrong-if 8 "0 × 8 is 0 groups of 8. With no groups there is nothing.")
  (hint "How much is in 0 groups?"))
```

---

```check
(choice
  (ask "Eva has 6 boxes. Each box is empty. Eva says she has 6 × 0 = 6 toys. Is she right?")
  (right "No: 6 empty boxes hold 0 toys, so 6 × 0 = 0")
  (wrong "Yes: there are 6 boxes"
    "There are 6 boxes, but the question is about toys. Each box has 0 toys, so in all there are 0.")
  (hint "How many toys are in each box?"))
```

```check
(number
  (ask "Find the missing factor: 5 × ? = 5")
  (answer 1) (true "5 * 1 = 5")
  (wrong-if 0 "5 × 0 is 0, not 5. Which number of fives makes 5? Or think: 5 groups of what make 5?")
  (wrong-if 5 "5 × 5 is 25. 5 groups of 1 make 5.")
  (hint "5 groups with how many in each make 5?"))
```

So: any number times 1 is that number, and any number times 0 is 0.

# Lecture

## Two easy numbers

Some facts take work. But two numbers make multiplying very easy. They are 1 and 0.

Today you learn to multiply by 1 and by 0 at once.

You will also see why each answer is right. A rule you can explain is a rule you can trust.

```figure
(still
  (text 100 90 "× 1" 'centre 'big 'bold)
  (text 220 90 "× 0" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 150 "at once" 'centre 'body))
(if (>= (said) 2) (text 160 190 "and say why" 'centre 'body 'bold))
```

---

## Groups of 1

Look at 4 times 1. That means 4 groups, with 1 in each group.

Count them: 1, 2, 3, 4. That is 4 in all.

So 4 times 1 is 4. Each group holds just 1, so you only count the groups.

```figure
(still (md-groups 18 40 4 1 32 4 'ink))
(text 160 140 "4 groups, 1 in each" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 50 30 "1" 'centre 'small 'bold)
    (text 122 30 "2" 'centre 'small 'bold)
    (text 194 30 "3" 'centre 'small 'bold)
    (text 266 30 "4" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 190 "4 × 1 = 4" 'centre 'big 'bold))
```

---

## 1 group

Now look at 1 times 4. That is 1 group of 4. That is 4 too.

This fits the commutative property. 4 times 1 and 1 times 4 have the same product.

Any number times 1 is that same number. 8 times 1 is 8. 1 times 7 is 7.

This is true for every number. So it is a property of multiplication.

```figure
(still (md-groups 128 30 1 4 32 4 'ink))
(text 160 120 "1 × 4 = 4" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 148 "4 × 1 = 1 × 4" 'centre 'body))
(if (>= (said) 2) (text 160 176 "8 × 1 = 8      1 × 7 = 7" 'centre 'body))
(if (>= (said) 3) (text 160 208 "any number × 1 = that number" 'centre 'small 'bold))
```

---

## Empty groups

Now try 0. 5 times 0 means 5 groups with 0 in each.

Think of 5 plates with no cookies on them. All the plates are empty.

How many cookies are there in all? None. So 5 times 0 is 0.

```figure
(still (md-groups 14 40 5 0 26 5 'ink))
(text 160 120 "5 groups, 0 in each" 'centre 'body)
(if (>= (said) 1) (text 160 150 "5 empty plates" 'centre 'small))
(if (>= (said) 2) (text 160 196 "5 × 0 = 0" 'centre 'big 'bold))
```

---

## No groups

What about 0 times 5? That means 0 groups of 5.

With no groups, there is nothing to count. So 0 times 5 is 0 too.

Any number times 0 is 0. Even a big number! 1,000 times 0 is still 0.

```figure
(still
  (frame 90 36 140 70 'ink 1)
  (text 160 76 "no groups" 'centre 'small))
(text 160 26 "0 groups of 5" 'centre 'small)
(if (>= (said) 1) (text 160 150 "0 × 5 = 0" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 196 "1,000 × 0 = 0" 'centre 'body))
```

---

## Times 0 is not plus 0

Here is a slip people make. Adding 0 and multiplying by 0 are not the same.

7 plus 0 is 7. Nothing is added, so 7 stays 7.

But 7 times 0 is 0. That is 7 empty groups.

It is times 1 that keeps a number the same. 7 times 1 is 7.

```figure
(still (text 160 30 "+ 0 and × 0 are not the same" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 50 76 "7 + 0 = 7" 'left 'big)
    (text 180 74 "adds nothing" 'left 'small)))
(if (>= (said) 2)
  (begin
    (text 50 126 "7 × 0 = 0" 'left 'big 'bold)
    (text 180 124 "7 empty groups" 'left 'small)))
(if (>= (said) 3)
  (begin
    (text 50 176 "7 × 1 = 7" 'left 'big 'bold)
    (text 180 174 "7 groups of 1" 'left 'small)))
```

---

## An example, slowly

Let's find 1 times 10, and then 10 times 0.

1 times 10 is 1 group of 10. That is just 10.

10 times 0 is 10 groups with 0 in each. Every group is empty, so it is 0.

So 1 times 10 is 10, and 10 times 0 is 0.

```figure
(if (>= (said) 1)
  (begin
    (md-groups 40 40 1 10 40 1 'ink)
    (text 80 150 "1 × 10 = 10" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (md-groups 168 50 10 0 9 5 'ink)
    (text 230 150 "10 × 0 = 0" 'centre 'body)))
(if (= (said) 0) (text 160 110 "1 × 10 = ?     10 × 0 = ?" 'centre 'body))
(if (>= (said) 3) (text 160 200 "10 and 0" 'centre 'big 'bold))
```

---

## All around you

You can see 1 and 0 all around you. A car has 1 steering wheel.

So 6 cars have 6 times 1 steering wheels. That is 6.

A fish has no legs at all. So 9 fish have 9 times 0 legs. That is 0 legs!

```figure
(define (wheel x y)
  (ring x y 12 'ink 1.5)
  (line (- x 12) y (+ x 12) y 'ink 1)
  (line x y x (+ y 12) 'ink 1))
(define (fish x y)
  (circle x y 10 'grey)
  (poly (list (+ x 8) y (+ x 20) (- y 8) (+ x 20) (+ y 8)) 'grey))
(still
  (for-range 0 6 (lambda (i) (wheel (+ 46 (* 34 (modulo i 3))) (+ 60 (* 34 (quotient i 3))))))
  (for-range 0 9 (lambda (i) (fish (+ 194 (* 34 (modulo i 3))) (+ 50 (* 30 (quotient i 3)))))))
(if (>= (said) 1) (text 80 160 "6 × 1 = 6" 'centre 'body 'bold))
(if (>= (said) 2) (text 228 160 "9 × 0 = 0" 'centre 'body 'bold))
```

---

## In short

Any number times 1 is that same number. Each group holds just 1.

Any number times 0 is 0. Empty groups, or no groups, make nothing.

And do not mix up times 0 with plus 0.

```figure
(still (text 160 60 "any number × 1 = that number" 'centre 'small 'bold))
(if (>= (said) 1) (text 160 110 "any number × 0 = 0" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 170 "7 × 0 = 0, but 7 + 0 = 7" 'centre 'body))
```
