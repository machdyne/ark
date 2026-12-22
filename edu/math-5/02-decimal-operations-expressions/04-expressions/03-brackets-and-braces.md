# Brackets and braces

```lesson
(objective "Evaluate expressions with parentheses inside brackets and brackets inside braces, working from the innermost pair outward.")
(standards "5.OA.A.1")
(minutes 25)
(keywords "brackets (in math)" "braces (in math)")
```

You can evaluate an expression with grouping symbols inside other
grouping symbols, from the inside out.

When one pair of parentheses sits inside another, it is hard to see
which pairs belong together. So the outer pair is often written with
square **brackets**, [ and ]. They group just as parentheses do.

`2 x [3 + (4 - 1)]`

Work from the innermost pair outward:

- Parentheses: 4 - 1 = 3.
- Brackets: 3 + 3 = 6.
- Then 2 × 6 = 12.

```figure
(text 160 60 "2 x [3 + (4 - 1)]" 'centre 'big 'bold)
(text 160 110 "2 x [3 + 3]" 'centre 'big)
(text 160 160 "2 x 6" 'centre 'big)
(text 160 210 "12" 'centre 'big 'bold)
(arrow 160 70 160 92 'ink 1)
(arrow 160 120 160 142 'ink 1)
(arrow 160 170 160 192 'ink 1)
```

```check
(number
  (ask "Evaluate 3 x [10 - (2 + 5)].")
  (answer 9) (from "3 * (10 - (2 + 5))")
  (wrong-if 33 "33 is 3 × 10 - 2 + 5: that leaves out the grouping symbols. Start inside: 2 + 5 = 7, then 10 - 7 = 3, then 3 × 3.")
  (wrong-if 23 "23 is 3 × 10 - 7: the 3 multiplies only the 10. The brackets group 10 - 7 = 3 first. Then 3 × 3 = 9.")
  (hint "Innermost first: 2 + 5.")
  (hint "Then 10 - 7 = 3. Then 3 × 3."))
```

---

## Braces

A third layer is written with curly **braces**, { and }. They group just
as parentheses and brackets do. The usual order from inside to outside
is ( ), then [ ], then { }.

`{20 - [2 x (3 + 4)]} ÷ 3`

- Parentheses: 3 + 4 = 7.
- Brackets: 2 × 7 = 14.
- Braces: 20 - 14 = 6.
- Then 6 ÷ 3 = 2.

```check
(number
  (ask "Evaluate {5 + [4 x (6 - 3)]} - 7.")
  (answer 10) (from "(5 + (4 * (6 - 3))) - 7")
  (wrong-if 17 "17 is the value inside the braces. Finish the expression: 17 - 7 = 10.")
  (wrong-if 19 "19 is 5 + 4 × 6 - 3 - 7: that leaves out the grouping symbols. 4 × (6 - 3) is 4 × 3 = 12. Then 5 + 12 = 17, and 17 - 7 = 10.")
  (hint "6 - 3 = 3. Then 4 × 3 = 12.")
  (hint "5 + 12 = 17. Then 17 - 7."))
```

---

## Inside each pair, the usual order

Inside any pair, use the order of operations as usual. In
`[8 + 2 x 3] ÷ 7`, multiply before you add: 2 × 3 = 6, then
8 + 6 = 14, then 14 ÷ 7 = 2.

```check
(number
  (ask "Evaluate [12 - 3 x 2] x 5.")
  (answer 30) (from "(12 - 3 * 2) * 5")
  (wrong-if 90 "90 is 18 × 5: that subtracts first inside the brackets. Multiply first: 3 × 2 = 6, then 12 - 6 = 6.")
  (hint "Inside the brackets, multiply first: 3 × 2."))
```

---

## Worked example

```example
(example
  (problem "Evaluate 40 - [6 x (2 + 3)].")
  (step "Parentheses: 2 + 3 = 5.")
  (step "Brackets: 6 × 5 = 30.")
  (step "Then 40 - 30 = 10.")
  (answer "The value is 10."))
```

```example
(example
  (problem "Evaluate 2 x {1 + [3 x (5 - 1)]}.")
  (step "Parentheses: 5 - 1 = 4.")
  (step "Brackets: 3 × 4 = 12. Braces: 1 + 12 = 13.")
  (step (number (ask "Then 2 × 13 = ?") (answer 26) (from "2 * (1 + (3 * (5 - 1)))")
    (wrong-if 13 "13 is the value inside the braces. Multiply it by 2.")))
  (answer "The value is 26."))
```

---

## Practice

```check
(number
  (ask "Evaluate 5 + [8 ÷ (3 + 1)].")
  (answer 7) (from "5 + (8 ÷ (3 + 1))")
  (wrong-if 3.25 "That adds 5 + 8 first: 13 ÷ 4. The brackets hold 8 ÷ (3 + 1), so work it first: 8 ÷ 4 = 2, then 5 + 2.")
  (hint "3 + 1 = 4 first."))
```

```check
(number
  (ask "Evaluate [7 + (9 - 4)] x 2.")
  (answer 24) (from "(7 + (9 - 4)) * 2")
  (wrong-if 12 "12 is the value in the brackets. Multiply it by 2.")
  (wrong-if 17 "The brackets group 7 + 5, so add before you multiply: 12 × 2.")
  (hint "9 - 4 = 5. Then 7 + 5 = 12."))
```

---

```check
(number
  (ask "Evaluate {30 - [4 x (1 + 2)]} ÷ 6.")
  (answer 3) (from "(30 - (4 * (1 + 2))) ÷ 6")
  (wrong-if 18 "18 is the value inside the braces. Divide it by 6.")
  (wrong-if 4 "4 × (1 + 2) is not 4 × 1 + 2 = 6. Add first: 4 × 3 = 12. Then 30 - 12 = 18, and 18 ÷ 6 = 3.")
  (hint "1 + 2 = 3. 4 × 3 = 12. 30 - 12 = 18."))
```

```check
(choice
  (ask "In 6 x [2 + (8 - 5)], what do you work out first?")
  (right "8 - 5, the innermost pair")
  (wrong "6 x 2, from left to right"
    "Grouping symbols come before the left-to-right rule. Start with the innermost pair, the parentheses.")
  (wrong "2 + 8, inside the brackets"
    "The parentheses inside the brackets group 8 - 5. Work them first.")
  (hint "Find the pair that has no other pair inside it."))
```

So: work from the innermost pair outward, parentheses, then brackets, then braces, with the usual order inside each pair.

# Lecture

## Pairs inside pairs

In the last lesson, parentheses told you what to do first. But
sometimes one group sits inside another group.

Then you get one pair of parentheses inside another. At the end, two
closing marks stand side by side. It is hard to see which marks belong
together.

So the outer pair gets a new shape.

```figure
(still (text 160 60 "2 × (3 + (4 - 1))" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (frame 223 40 24 28 'ink 2)
    (text 160 100 "which pairs go together?" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 160 "2 × [3 + (4 - 1)]" 'centre 'big 'bold)
    (text 160 185 "the outer pair: a new shape" 'centre 'small)))
```

---

## Brackets

The new shape is square brackets. They group numbers just as
parentheses do.

Now the expression reads 2 times a group in brackets. Inside the
brackets is 3 plus another group in parentheses: 4 minus 1.

You can see at once which marks belong together. The small pair sits
inside the big pair.

```figure
(still
  (text 100 60 "[  ]" 'centre 'big 'bold)
  (text 100 85 "brackets" 'centre 'small)
  (text 220 60 "(  )" 'centre 'big 'bold)
  (text 220 85 "parentheses" 'centre 'small))
(if (>= (said) 1) (text 160 140 "2 × [3 + (4 - 1)]" 'centre 'big 'bold))
(if (>= (said) 2)
  (begin
    (frame 163 120 74 26 'ink 2)
    (frame 110 116 140 34 'ink 2)
    (text 160 185 "a small pair inside a big pair" 'centre 'small)))
```

---

## From the inside out

To evaluate it, start with the innermost pair. That is the pair with
no other pair inside it: the parentheses.

Inside them, 4 minus 1 is 3. Now the brackets hold 3 plus 3.

Next, work the brackets: 3 plus 3 is 6.

Last, 2 times 6 is 12. The value is 12.

```figure
(still (text 160 45 "2 × [3 + (4 - 1)]" 'centre 'big 'bold))
(if (= (said) 0) (frame 163 25 74 26 'ink 2))
(if (>= (said) 1)
  (begin
    (arrow 160 55 160 75 'ink 1)
    (text 160 95 "2 × [3 + 3]" 'centre 'big)))
(if (>= (said) 2)
  (begin
    (arrow 160 105 160 125 'ink 1)
    (text 160 145 "2 × 6" 'centre 'big)))
(if (>= (said) 3)
  (begin
    (arrow 160 155 160 175 'ink 1)
    (text 160 195 "12" 'centre 'big 'bold)))
```

---

## Braces

Sometimes there is a third layer. Then the outside pair gets curly
braces.

The usual order, from inside to outside, is parentheses, then brackets,
then braces.

All three group in the same way. Their shapes just make the layers easy
to see.

```figure
(still
  (text 60 70 "( )" 'centre 'big 'bold)
  (text 160 70 "[ ]" 'centre 'big 'bold)
  (text 260 70 "{ }" 'centre 'big 'bold)
  (text 60 95 "parentheses" 'centre 'small)
  (text 160 95 "brackets" 'centre 'small)
  (text 260 95 "braces" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (arrow 60 130 260 130 'ink 1.5)
    (text 60 150 "inside" 'centre 'small)
    (text 260 150 "outside" 'centre 'small)))
(if (>= (said) 2) (text 160 195 "all three group the same way" 'centre 'small 'bold))
```

---

## Three layers

Here is an expression with all three layers. After the braces, it
divides by 3.

Parentheses first: 3 plus 4 is 7.

Then the brackets: 2 times 7 is 14.

Then the braces: 20 minus 14 is 6.

Last, divide: 6 divided by 3 is 2.

```figure
(still (text 160 40 "{20 - [2 × (3 + 4)]} ÷ 3" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 80 "{20 - [2 × 7]} ÷ 3" 'centre 'big))
(if (>= (said) 2) (text 160 120 "{20 - 14} ÷ 3" 'centre 'big))
(if (>= (said) 3) (text 160 160 "6 ÷ 3" 'centre 'big))
(if (>= (said) 4) (text 160 200 "2" 'centre 'big 'bold))
```

---

## The usual order inside

Inside any pair, the usual order of operations still holds.

Look at 8 plus 2 times 3, in brackets, then divided by 7. Inside the
brackets, multiply first: 2 times 3 is 6.

Then add: 8 plus 6 is 14. Last, 14 divided by 7 is 2.

```figure
(still (text 160 50 "[8 + 2 × 3] ÷ 7" 'centre 'big 'bold))
(text 160 80 "inside: × and ÷ before + and -" 'centre 'small)
(if (>= (said) 1) (text 160 115 "[8 + 6] ÷ 7" 'centre 'big))
(if (>= (said) 2)
  (begin
    (text 160 160 "14 ÷ 7" 'centre 'big)
    (text 160 205 "2" 'centre 'big 'bold)))
```

---

## A common slip

Here is a slip to watch for. Look at 3 times a group in brackets: 10
minus the group 2 plus 5.

Some people skip the grouping marks and go left to right. 3 times 10 is
30, minus 2 is 28, plus 5 is 33.

But the marks come first. 2 plus 5 is 7. Then 10 minus 7 is 3. Then 3
times 3 is 9.

So always find the innermost pair first.

```figure
(still (text 160 40 "3 × [10 - (2 + 5)]" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 80 "30 - 2 + 5 = 33 ?" 'centre 'body))
(if (>= (said) 2)
  (begin
    (line 84 74 236 74 'ink 2)
    (text 160 115 "2 + 5 = 7" 'centre 'body)
    (text 160 140 "10 - 7 = 3" 'centre 'body)
    (text 160 175 "3 × 3 = 9" 'centre 'big 'bold)))
(if (>= (said) 3) (text 160 210 "innermost pair first" 'centre 'body))
```

---

## An example, slowly

Let us evaluate this one. It is 2 times a group in braces. Inside the
braces is 1 plus a group in brackets. Inside the brackets is 3 times
the group 5 minus 1.

Parentheses: 5 minus 1 is 4.

Brackets: 3 times 4 is 12.

Braces: 1 plus 12 is 13.

Last, 2 times 13 is 26. The value is 26.

```figure
(still (text 160 40 "2 × {1 + [3 × (5 - 1)]}" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 80 "2 × {1 + [3 × 4]}" 'centre 'big))
(if (>= (said) 2) (text 160 120 "2 × {1 + 12}" 'centre 'big))
(if (>= (said) 3) (text 160 160 "2 × 13" 'centre 'big))
(if (>= (said) 4) (text 160 200 "26" 'centre 'big 'bold))
```

---

## Cookies on trays

Layers come from real problems. A baker fills 2 trays. Each tray has 1
big cookie, plus 3 rows of small ones. Each row had 5 cookies, but 1
broke.

One row is 5 minus 1: that is the parentheses. Three rows is the
brackets. One tray, with its big cookie, is the braces.

And 2 trays is 2 times the braces. The value, 26, is the number of
whole cookies.

```figure
(still
  (for-range 0 2 (lambda (t)
    (let ((x0 (+ 30 (* 140 t))))
      (frame x0 50 120 90 'ink 1.5)
      (circle (+ x0 20) 95 10 'grey)
      (for-range 0 3 (lambda (r)
        (for-range 0 5 (lambda (j)
          (if (= j 4)
            (ring (+ x0 40 (* 15 j)) (+ 70 (* 22 r)) 5 'grey 1)
            (circle (+ x0 40 (* 15 j)) (+ 70 (* 22 r)) 5 'ink))))))))))
(if (>= (said) 1)
  (begin
    (text 160 165 "row: (5 - 1)   3 rows: [3 × 4]" 'centre 'small)
    (text 160 185 "1 tray: {1 + 12}" 'centre 'small)))
(if (>= (said) 2) (text 160 210 "2 trays: 2 × 13 = 26" 'centre 'body 'bold))
```

---

## In short

Grouping marks can sit inside each other: parentheses, then brackets,
then braces.

Work from the innermost pair outward.

Inside each pair, use the usual order of operations. Next, you will
evaluate some yourself.

```figure
(still (text 160 50 "{  [  (  )  ]  }" 'centre 'big 'bold))
(text 160 75 "braces, brackets, parentheses" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 120 "innermost pair first," 'centre 'body)
    (text 160 142 "then outward" 'centre 'body)))
(if (>= (said) 2) (text 160 190 "inside each pair: the usual order" 'centre 'small 'bold))
```
