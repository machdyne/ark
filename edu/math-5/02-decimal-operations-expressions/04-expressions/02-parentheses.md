# Parentheses

```lesson
(objective "Evaluate expressions with parentheses by working inside them first, such as 2 x (8 + 7) = 30 but 2 x 8 + 7 = 23.")
(standards "5.OA.A.1")
(minutes 20)
(keywords "evaluate")
```

You can evaluate an expression with parentheses by working inside the
parentheses first.

To **evaluate** an expression means to find its value. Parentheses
change the order: what is inside them comes first.

$$ 2 * (8 + 7) = 2 * 15 = 30 $$

$$ 2 * 8 + 7 = 16 + 7 = 23 $$

The same numbers and signs give different values.

```figure
(m5p2-tape 20 50 280 30 2 "8 + 7" "2 × (8 + 7) = 30")
(rect 20 140 (* 280 (/ 16 30)) 30 'cool)
(frame 20 140 (* 280 (/ 16 30)) 30 'ink 1.5)
(line (+ 20 (* 140 (/ 16 30))) 141 (+ 20 (* 140 (/ 16 30))) 169 'paper 3)
(line (+ 20 (* 140 (/ 16 30))) 140 (+ 20 (* 140 (/ 16 30))) 170 'ink 1)
(rect (+ 20 (* 280 (/ 16 30))) 140 (* 280 (/ 7 30)) 30 'warm)
(frame (+ 20 (* 280 (/ 16 30))) 140 (* 280 (/ 7 30)) 30 'ink 1.5)
(label 160 130 "2 × 8 + 7 = 23" 'small 'bold)
(caption "To scale: 30 and 23")
```

```check
(number
  (ask "Evaluate 3 × (4 + 5).")
  (answer 27) (from "3 * (4 + 5)")
  (wrong-if 17 "17 is 3 × 4 + 5: that leaves out the parentheses. Add first: 4 + 5 = 9. Then 3 × 9.")
  (hint "Inside the parentheses first: 4 + 5."))
```

---

## Parentheses anywhere

Parentheses can be at the start, the middle or the end. Work inside
them first, then use the order of operations for the rest.

$(20 - 8) ÷ 4 + 1$: first 20 - 8 = 12. Then 12 ÷ 4 = 3. Then 3 + 1 = 4.

```check
(number
  (ask "Evaluate (20 - 8) ÷ 4 + 1.")
  (answer 4) (from "(20 - 8) ÷ 4 + 1")
  (wrong-if 3 "That stops at 12 ÷ 4 = 3. Add the 1 too: 3 + 1 = 4.")
  (wrong-if 19 "That leaves out the parentheses: 20 - 2 + 1. Work inside them first: 20 - 8 = 12.")
  (hint "20 - 8 = 12 first."))
```

---

## Two pairs

An expression can have two pairs of parentheses. Work inside each pair,
then go on.

$$ (6 + 4) * (5 - 2) = 10 * 3 = 30 $$

```check
(number
  (ask "Evaluate (9 - 3) × (2 + 5).")
  (answer 42) (from "(9 - 3) * (2 + 5)")
  (wrong-if 11 "11 is 6 + 5. You must multiply: 6 × 7.")
  (wrong-if 8 "8 is 9 - 3 × 2 + 5, without the parentheses. Work inside each pair first: 6 and 7. Then 6 × 7.")
  (hint "9 - 3 = 6. 2 + 5 = 7."))
```

---

## Worked example

```example
(example
  (problem "Evaluate 50 - (12 + 3) × 2.")
  (step "Parentheses first: 12 + 3 = 15.")
  (step "Then multiply: 15 × 2 = 30.")
  (step "Then subtract: 50 - 30 = 20.")
  (answer "50 - (12 + 3) × 2 = 20"))
```

```example
(example
  (problem "Evaluate 4 × (1.5 + 2.5).")
  (step "Parentheses first: 1.5 + 2.5 = 4.")
  (step (number (ask "4 × 4 = ?") (answer 16) (from "4 * (1.5 + 2.5)")
    (wrong-if 8.5 "That leaves out the parentheses: 4 × 1.5 + 2.5. Add first, then multiply.")))
  (answer "4 × (1.5 + 2.5) = 16"))
```

---

## Practice

```check
(number
  (ask "Evaluate 7 × (10 - 4).")
  (answer 42) (from "7 * (10 - 4)")
  (wrong-if 66 "66 is 7 × 10 - 4. Subtract inside the parentheses first: 10 - 4 = 6.")
  (hint "10 - 4 first."))
```

```check
(number
  (ask "Evaluate 36 ÷ (3 + 6).")
  (answer 4) (from "36 ÷ (3 + 6)")
  (wrong-if 18 "18 is 36 ÷ 3 + 6. Add inside the parentheses first: 3 + 6 = 9. Then 36 ÷ 9.")
  (hint "3 + 6 = 9 first."))
```

---

```check
(choice
  (ask "Which has the value 30?")
  (right "(2 + 4) × 5" (true "(2 + 4) * 5 = 30"))
  (wrong "2 + 4 × 5" (false "2 + 4 * 5 = 30")
    "Without parentheses you multiply first: 2 + 20 = 22.")
  (wrong "2 + (4 × 5)" (false "2 + (4 * 5) = 30")
    "These parentheses hold 4 × 5, which comes first anyway: 2 + 20 = 22.")
  (hint "Which one adds 2 + 4 first?"))
```

```check
(number
  (ask "Evaluate (15 - 3) ÷ (2 + 2).")
  (answer 3) (from "(15 - 3) ÷ (2 + 2)")
  (wrong-if 8 "That is 12 ÷ 2 + 2. But 2 + 2 is in parentheses, so add it first: 4. Then 12 ÷ 4.")
  (hint "15 - 3 = 12. 2 + 2 = 4."))
```

So: to evaluate an expression, work inside the parentheses first, then multiply and divide, then add and subtract.

# Lecture

## Two bags of fruit

Each bag holds 8 apples and 7 pears. You buy 2 bags. How many pieces
of fruit is that?

Each bag holds 8 plus 7. Two bags hold 2 times that. You can write it
as $2 * (8 + 7)$.

```say
(say "Each bag holds 8 plus 7. Two bags hold 2 times that. You can write it as 2 times, 8 plus 7, with 8 plus 7 in parentheses.")
```

The parentheses keep 8 plus 7 together, as one bag.

```figure
(still
  (for-range 0 2 (lambda (i)
    (frame (+ 50 (* 130 i)) 40 90 60 'ink 1.5)
    (text (+ 95 (* 130 i)) 76 "8 + 7" 'centre 'body))))
(if (>= (said) 1) (text 160 150 "2 × (8 + 7)" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 195 "( ) holds one bag together" 'centre 'small))
```

---

## A new word: evaluate

To evaluate an expression means to find its value. It is a new word for
a job you already know.

Parentheses tell you what to do first. Whatever is inside them comes
before anything else.

That is why parentheses are at the top of the order of operations.

```figure
(still
  (text 160 50 "evaluate" 'centre 'big 'bold)
  (text 160 76 "= find the value" 'centre 'body))
(if (>= (said) 1) (text 160 125 "( ) first" 'centre 'big 'bold))
(if (>= (said) 2)
  (begin
    (text 160 165 "then × and ÷" 'centre 'body)
    (text 160 190 "then + and -" 'centre 'body)))
```

---

## Inside first

Evaluate 2 times, 8 plus 7. Start inside the parentheses: 8 plus 7
is 15.

Now the expression is 2 times 15. That is 30.

So $2 * (8 + 7) = 30$. Two bags hold 30 pieces of fruit.

```say
(say "So 2 times, 8 plus 7, equals 30. Two bags hold 30 pieces of fruit.")
```

```figure
(still (text 160 40 "2 × (8 + 7)" 'centre 'big 'bold))
(text 160 72 "= 2 × 15" 'centre 'body)
(if (>= (said) 1) (text 160 102 "= 30" 'centre 'big 'bold))
(if (>= (said) 2) (m5p2-tape 30 160 260 30 2 "8 + 7" "30"))
```

---

## Without the parentheses

Now take the parentheses away. You get 2 times 8, plus 7.

With no parentheses, multiply first. 2 times 8 is 16. Then add 7 to
get 23.

That tells a different story: 2 bags of 8 apples, and 7 pears on their
own.

Same numbers, same signs, but different values. The parentheses change
the order.

```figure
(still (m5p2-tape 30 50 260 30 2 "8 + 7" "2 × (8 + 7) = 30"))
(text 160 110 "2 × 8 + 7" 'centre 'body)
(if (>= (said) 1)
  (begin
    (rect 30 140 (* 260 (/ 16 30)) 30 'cool)
    (frame 30 140 (* 260 (/ 16 30)) 30 'ink 1.5)
    (line (+ 30 (* 130 (/ 16 30))) 141 (+ 30 (* 130 (/ 16 30))) 169 'paper 3)
    (line (+ 30 (* 130 (/ 16 30))) 140 (+ 30 (* 130 (/ 16 30))) 170 'ink 1)
    (rect (+ 30 (* 260 (/ 16 30))) 140 (* 260 (/ 7 30)) 30 'warm)
    (frame (+ 30 (* 260 (/ 16 30))) 140 (* 260 (/ 7 30)) 30 'ink 1.5)
    (text 160 132 "2 × 8 + 7 = 23" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 192 "2 bags of 8, and 7 more" 'centre 'small))
(if (>= (said) 3) (text 160 212 "30 and 23, drawn to scale" 'centre 'small 'bold))
```

---

## Parentheses anywhere

Parentheses can sit at the start, in the middle or at the end. Try
$(20 - 8) ÷ 4 + 1$.

```say
(say "Parentheses can sit at the start, in the middle or at the end. Try 20 minus 8, in parentheses, divided by 4, plus 1.")
```

Inside first: 20 minus 8 is 12. Now it is 12 divided by 4, plus 1.

Then the order of operations takes over. Divide: 12 divided by 4 is 3.

Then add: 3 plus 1 is 4. The value is 4.

```figure
(still (text 160 50 "(20 - 8) ÷ 4 + 1" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 92 "12 ÷ 4 + 1" 'centre 'big))
(if (>= (said) 2) (text 160 134 "3 + 1" 'centre 'big))
(if (>= (said) 3) (text 160 180 "4" 'centre 'big 'bold))
```

---

## Two pairs

An expression can have two pairs of parentheses. Try
$(6 + 4) * (5 - 2)$.

```say
(say "An expression can have two pairs of parentheses. Try 6 plus 4, in parentheses, times 5 minus 2, in parentheses.")
```

Work inside each pair. 6 plus 4 is 10, and 5 minus 2 is 3.

Then multiply: 10 times 3 is 30. Picture 3 rows of 10 squares.

```figure
(still (text 160 40 "(6 + 4) × (5 - 2)" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 78 "10 × 3" 'centre 'big))
(if (>= (said) 2)
  (begin
    (grid 60 100 10 3 20)
    (text 160 192 "3 rows of 10 = 30" 'centre 'body 'bold)))
```

---

## A common slip

Here is a common slip. Evaluate $7 * (10 - 4)$.

```say
(say "Here is a common slip. Evaluate 7 times, 10 minus 4, with 10 minus 4 in parentheses.")
```

Some people start with 7 times 10, which is 70. Then they take away 4,
and get 66.

But the parentheses come first. 10 minus 4 is 6, and 7 times 6 is 42.

So read the whole expression before you start. Find the parentheses
first.

```figure
(still (text 160 40 "7 × (10 - 4)" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 85 "70 - 4 = 66 ?" 'centre 'body))
(if (>= (said) 2)
  (begin
    (line 100 80 220 80 'ink 2)
    (text 160 125 "10 - 4 = 6" 'centre 'body)
    (text 160 160 "7 × 6 = 42" 'centre 'big 'bold)))
(if (>= (said) 3) (text 160 205 "find the ( ) first" 'centre 'body))
```

---

## An example, slowly

Let us evaluate $50 - (12 + 3) * 2$.

```say
(say "Let us evaluate 50 minus, 12 plus 3 in parentheses, times 2.")
```

Parentheses first: 12 plus 3 is 15. Now it is 50 minus 15 times 2.

Next, multiply: 15 times 2 is 30. Now it is 50 minus 30.

Last, subtract: 50 minus 30 is 20. The value is 20.

```figure
(still (text 160 40 "50 - (12 + 3) × 2" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 85 "50 - 15 × 2" 'centre 'big))
(if (>= (said) 2) (text 160 130 "50 - 30" 'centre 'big))
(if (>= (said) 3) (text 160 180 "20" 'centre 'big 'bold))
```

---

## In short

Parentheses group numbers that belong together, like the fruit in one
bag.

To evaluate, work inside the parentheses first.

Then multiply and divide, then add and subtract, from left to right.
Next, you will evaluate some yourself.

```figure
(still (text 160 45 "2 × (8 + 7) = 30" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 100 "( ) first" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 160 130 "then × and ÷" 'centre 'body)
    (text 160 155 "then + and -" 'centre 'body)
    (text 160 185 "left to right" 'centre 'small)))
```
