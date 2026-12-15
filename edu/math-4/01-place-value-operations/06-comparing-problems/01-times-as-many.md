# Times as many

```lesson
(objective "Read 35 = 5 x 7 as \"35 is 5 times as many as 7\", and write an equation for a statement that compares by multiplying.")
(standards "4.OA.A.1")
(minutes 20)
(keywords "multiplicative comparison")
```

You can read a multiplication equation as a comparison of 2 amounts.

Ana has 7 stickers. Ben has 5 times as many. Ben's stickers are 5
groups the size of Ana's: 5 × 7 = 35.

Move the slider to change how many times as many Ben has.

```figure
(define n (slider 'n 2 6 5 "Times as many" 1))
(text 60 62 "Ana" 'right 'body 'bold)
(m4p1-tape 70 42 40 30 1 "7" "")
(text 60 142 "Ben" 'right 'body 'bold)
(m4p1-tape 70 122 (* 40 n) 30 n "7" (fmt (* 7 n) 0))
(label 160 200 (string-append (fmt (* 7 n) 0) " = " (fmt n 0) " × 7") 'big 'bold)
```

```check
(number
  (ask "24 = 6 × 4. So 24 is how many times as many as 4?")
  (answer 6) (from "24 / 4")
  (wrong-if 20 "20 is how many more: 24 - 4. The equation says 24 is 6 groups of 4: 6 times as many.")
  (wrong-if 4 "4 is the amount being compared to. 24 is 6 groups of 4.")
  (hint "24 = 6 × 4. Count the groups of 4."))
```

---

## Comparing by multiplying

Saying how many times as many one amount is as another is a
**multiplicative comparison**.

35 = 5 × 7 says 2 comparisons, because 5 × 7 = 7 × 5:

- 35 is 5 times as many as 7.
- 35 is 7 times as many as 5.

```check
(choice
  (ask "Which statements does 42 = 6 × 7 show?" )
  (right "42 is 6 times as many as 7, and 7 times as many as 6." (true "42 = 6 * 7") (true "42 = 7 * 6"))
  (wrong "42 is 6 more than 7." (false "42 = 6 + 7")
    "6 more than 7 is 13. The × means groups: 42 is 6 groups of 7.")
  (wrong "42 is 6 times as many as 7, but not 7 times as many as 6."
    "6 × 7 = 7 × 6, so both are true. 42 is also 7 groups of 6.")
  (hint "6 × 7 = 7 × 6."))
```

---

## Write the equation

To turn a comparison into an equation, write the bigger amount, then
=, then how many times × the smaller amount.

"48 is 6 times as many as 8" is 48 = 6 × 8.

```check
(choice
  (ask "Which equation shows \"54 is 9 times as many as 6\"?")
  (right "54 = 9 × 6" (true "54 = 9 * 6"))
  (wrong "54 = 9 + 6" (false "54 = 9 + 6")
    "Times as many means multiply. 9 times as many as 6 is 9 × 6.")
  (wrong "9 = 54 × 6" (false "9 = 54 * 6")
    "54 is the bigger amount, so it stands alone: 54 = 9 × 6.")
  (hint "The bigger amount = how many times × the smaller amount."))
```

---

## With a letter

When an amount is not known, use a letter for it.

"n is 4 times as many as 9" is n = 4 × 9. So n = 36.

```check
(number
  (ask "t is 3 times as many as 8. Write t = 3 × 8. What is t?")
  (answer 24) (from "3 * 8")
  (wrong-if 11 "That adds 3 + 8. 3 times as many as 8 is 3 groups of 8.")
  (wrong-if 5 "That subtracts. 3 times as many as 8 means 3 × 8.")
  (hint "3 groups of 8."))
```

---

## Worked example

```example
(example
  (problem "Write 2 comparisons for 72 = 8 × 9.")
  (step "72 is 8 groups of 9: 72 is 8 times as many as 9.")
  (step "8 × 9 = 9 × 8, so 72 is also 9 groups of 8.")
  (step "72 is 9 times as many as 8.")
  (answer "72 is 8 times as many as 9, and 9 times as many as 8."))
```

```example
(example
  (problem "A tree is 7 times as tall as a bush. The bush is 4 feet tall. Write an equation for t, the tree's height.")
  (step "The tree is the bigger amount.")
  (step "It is 7 times the bush: t = 7 × 4.")
  (step (number (ask "What is t?") (answer 28) (unit "feet") (from "7 * 4")
    (wrong-if 11 "7 times as tall means 7 × 4, not 7 + 4.")))
  (answer "t = 7 × 4 = 28 feet"))
```

---

## Practice

```check
(choice
  (ask "Which statement matches 30 = 5 × 6?")
  (right "30 is 5 times as many as 6." (true "30 = 5 * 6"))
  (wrong "30 is 5 more than 6." (false "30 = 5 + 6")
    "5 more than 6 is 11. 30 = 5 × 6 means 5 groups of 6.")
  (wrong "6 is 5 times as many as 30." (false "6 = 5 * 30")
    "30 is the bigger amount. 30 is 5 times as many as 6.")
  (hint "Which number is the biggest?"))
```

```check
(number
  (ask "63 is 7 times as many as what number?")
  (answer 9) (from "63 / 7") (true "63 = 7 * 9")
  (wrong-if 56 "56 is 63 - 7. Times as many means 63 = 7 × ?.")
  (wrong-if 441 "63 is the bigger amount. 7 × ? = 63, so the number is 63 ÷ 7.")
  (hint "7 × ? = 63."))
```

---

```check
(choice
  (ask "Which equation shows \"m is 8 times as many as 5\"?")
  (right "m = 8 × 5" (true "8 * 5 = 40"))
  (wrong "m = 8 + 5"
    "Times as many means multiply: 8 × 5.")
  (wrong "5 = 8 × m"
    "m is the bigger amount, so it stands alone: m = 8 × 5.")
  (hint "The bigger amount = how many times × the smaller amount."))
```

```check
(number
  (ask "A pool is 6 times as long as a car. The car is 4 meters long. How long is the pool?")
  (answer 24) (unit "meters") (from "6 * 4")
  (wrong-if 10 "That adds 6 + 4. 6 times as long means 6 × 4.")
  (hint "6 groups of 4 meters."))
```

So: 35 = 5 × 7 says that 35 is 5 times as many as 7.

# Lecture

## Ana and Ben

Ana has 7 stickers. Ben has 5 times as many. How many does Ben have?

Draw Ana's stickers as a strip. Then build Ben's strip out of copies of Ana's. One copy, two, three, four, five.

Ben has 5 groups of 7. That is 5 times 7, which is 35 stickers.

```figure
(define n (if (>= (said) 2) 5 (if (= (said) 1) (min 5 (+ 1 (floor (seconds)))) 0)))
(still
  (text 60 62 "Ana" 'right 'body 'bold)
  (m4p1-tape 70 42 40 30 1 "7" ""))
(text 60 142 "Ben" 'right 'body 'bold)
(if (> n 0) (m4p1-tape 70 122 (* 40 n) 30 n "7" (if (= n 5) "35" "")))
(if (>= (said) 2) (text 160 200 "5 × 7 = 35" 'centre 'big 'bold))
```

---

## A new way to read times

So 35 equals 5 times 7 can tell a story. It says that 35 is 5 times as many as 7.

This is called a multiplicative comparison. That is a long name. It just means comparing two amounts by multiplying.

One amount is a number of copies of the other.

```figure
(text 160 60 "35 = 5 × 7" 'centre 'big 'bold)
(text 160 100 "35 is 5 times as many as 7" 'centre 'small)
(if (>= (said) 1) (text 160 150 "multiplicative comparison" 'centre 'body))
(if (>= (said) 2) (text 160 190 "one amount = copies of the other" 'centre 'small))
```

---

## Two stories in one

Here are 35 dots in 5 rows of 7.

Read it by rows: 5 groups of 7. So 35 is 5 times as many as 7.

Now read it by columns: 7 groups of 5. So 35 is also 7 times as many as 5.

That works because 5 times 7 is the same as 7 times 5.

```figure
(still (dot-array 90 30 5 7 22 'ink))
(define t (seconds))
(if (= (said) 1)
  (let ((r (modulo (floor t) 5)))
    (frame 78 (+ 18 (* 22 r)) 156 24 'ink 2)))
(if (= (said) 2)
  (let ((c (modulo (floor t) 7)))
    (frame (+ 78 (* 22 c)) 18 24 112 'ink 2)))
(if (>= (said) 1) (text 160 165 "rows: 5 times as many as 7" 'centre 'small))
(if (>= (said) 2) (text 160 190 "columns: 7 times as many as 5" 'centre 'small))
(if (>= (said) 3) (text 160 220 "5 × 7 = 7 × 5" 'centre 'body 'bold))
```

---

## Times as many, or more than?

Here is a mistake people make. They mix up "times as many" and "more than".

Compare 24 and 4. 24 is 20 more than 4. That is what you add.

But 24 is 6 times as many as 4. That is how many copies of 4 fit in 24.

So "more than" means add or take away. "Times as many" means multiply.

```figure
(still
  (text 60 62 "4" 'right 'body 'bold)
  (m4p1-tape 70 42 36 30 1 "4" "")
  (text 60 142 "24" 'right 'body 'bold))
(if (= (said) 1)
  (begin
    (frame 70 122 216 30 'ink 1.5)
    (line 106 122 106 152 'ink 1)
    (text 196 142 "20 more" 'centre 'small 'bold)))
(if (>= (said) 2) (m4p1-tape 70 122 216 30 6 "4" "6 times as many"))
(if (>= (said) 3)
  (begin
    (text 160 195 "more than: add" 'centre 'body)
    (text 160 220 "times as many: multiply" 'centre 'body 'bold)))
```

---

## Write the equation

You can turn a comparison into an equation.

Write the bigger amount first. Then the equals sign. Then how many times, times the smaller amount.

So "48 is 6 times as many as 8" becomes 48 equals 6 times 8.

```figure
(text 160 50 "48 is 6 times as many as 8" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 110 "bigger = times × smaller" 'centre 'body)))
(if (>= (said) 2) (text 160 170 "48 = 6 × 8" 'centre 'big 'bold))
```

---

## With a letter

Sometimes you do not know an amount yet. Then you can use a letter for it.

Say n is 4 times as many as 9. Write n equals 4 times 9.

4 times 9 is 36. So n is 36. The letter just holds the place until you find the number.

```figure
(text 160 60 "n is 4 times as many as 9" 'centre 'body)
(if (>= (said) 1) (text 160 115 "n = 4 × 9" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 170 "n = 36" 'centre 'big 'bold))
```

---

## An example, slowly

A tree is 7 times as tall as a bush. The bush is 4 feet tall. How tall is the tree?

The tree is the bigger amount. So it stands alone. Call its height t.

The tree is 7 bushes tall. So t equals 7 times 4.

7 times 4 is 28. The tree is 28 feet tall.

```figure
(define n (if (>= (said) 3) 7 (if (= (said) 2) (min 7 (+ 1 (floor (seconds)))) 0)))
(still
  (rect 60 196 30 24 'plant)
  (text 75 188 "bush: 4 ft" 'centre 'tiny)
  (line 20 220 300 220 'ink 1.5))
(for-range 0 n (lambda (i) (frame 150 (- 196 (* 24 i)) 30 24 'ink 1)))
(if (>= (said) 1) (text 250 60 "tree: t" 'centre 'small))
(if (>= (said) 2) (text 250 100 "t = 7 × 4" 'centre 'body 'bold))
(if (>= (said) 3) (text 250 140 "t = 28 feet" 'centre 'body 'bold))
```

---

## Going backward

You can also work backward. 63 is 7 times as many as what number?

Write it as 63 equals 7 times a missing number. Which number times 7 gives 63?

7 times 9 is 63. So the number is 9. Dividing 63 by 7 gives the same answer.

```figure
(text 160 60 "63 is 7 times as many as ?" 'centre 'small)
(if (>= (said) 1) (text 160 110 "63 = 7 × ?" 'centre 'big))
(if (>= (said) 2)
  (begin
    (text 160 160 "7 × 9 = 63" 'centre 'big 'bold)
    (text 160 195 "63 ÷ 7 = 9" 'centre 'body)))
```

---

## In short

A times equation can compare two amounts. 35 equals 5 times 7 says 35 is 5 times as many as 7.

It also says 35 is 7 times as many as 5.

"Times as many" means multiply, not add. Next, you will practice.

```figure
(text 160 60 "35 = 5 × 7" 'centre 'big 'bold)
(text 160 100 "5 times as many as 7" 'centre 'small)
(if (>= (said) 1) (text 160 125 "7 times as many as 5" 'centre 'small))
(if (>= (said) 2) (text 160 175 "times as many: multiply" 'centre 'body 'bold))
```
