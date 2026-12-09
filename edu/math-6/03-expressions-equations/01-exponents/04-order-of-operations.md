# Order of operations with exponents

```lesson
(objective "Evaluate numerical expressions with exponents in the order of operations, such as 2 + 3 · 4^2 = 50, and see that (2 + 3)^2 is not 2^2 + 3^2.")
(standards "6.EE.A.1")
(minutes 25)
```

You can evaluate any numerical expression with exponents, once you
know where exponents come in the order of operations.

Exponents come right after parentheses. The full order is:

1. Work inside parentheses.
2. Evaluate exponents.
3. Multiply and divide, from left to right.
4. Add and subtract, from left to right.

```check
(choice
  (ask "In" (math "5 + 2 * 3^2") ", what do you do first?")
  (right "Find 3 squared" (true "5 + 2 * 3^2 = 23"))
  (wrong "Add 5 + 2" "Adding comes last. Exponents come before multiplying and adding.")
  (wrong "Multiply 2 · 3" "Multiplying comes after exponents. The exponent belongs to the 3 alone, so find 3 squared first.")
  (hint "There are no parentheses. What comes next in the order?"))
```

---

## The exponent belongs to its base

In $2 + 3 * 4^2$, the exponent 2 belongs to the 4 alone.

- Exponent: $4^2 = 16$.
- Multiply: $3 * 16 = 48$.
- Add: $2 + 48 = 50$.

Working from left to right instead gives $2 + 3 = 5$, $5 * 4 = 20$,
$20^2 = 400$: that is a different expression.

$$ 2 + 3 * 4^2 = 50 $$

```check
(number
  (ask "Evaluate" (math "4 * 2^3") ".")
  (answer 32) (from "4 * 2^3")
  (wrong-if 512 "512 is 8 cubed: that multiplies 4 · 2 first. The exponent belongs to the 2 alone: 2 cubed is 8, then 4 · 8.")
  (wrong-if 24 "24 is 4 · 2 · 3. The 3 is an exponent: 2 cubed is 2 · 2 · 2 = 8.")
  (hint "2 cubed first.")
  (hint "4 · 8 = ?"))
```

---

## Parentheses come first

With parentheses, work inside them first. Then the exponent belongs to
the whole value inside.

$$ (2 + 3)^2 = 5^2 = 25 $$

$$ 2^2 + 3^2 = 4 + 9 = 13 $$

So $(2 + 3)^2$ is not $2^2 + 3^2$. A square of a sum is not the sum of
the squares.

```figure
(rect 20 50 100 100 'cool)
(grid 20 50 5 5 20)
(frame 20 50 100 100 'ink 2)
(label 70 180 "5 squared = 25" 'small 'bold)
(rect 170 110 40 40 'cool)
(grid 170 110 2 2 20)
(frame 170 110 40 40 'ink 2)
(rect 225 90 60 60 'warm)
(grid 225 90 3 3 20)
(frame 225 90 60 60 'ink 2)
(label 228 180 "4 + 9 = 13" 'small 'bold)
(caption "A 5 by 5 square holds more than a 2 by 2 and a 3 by 3")
```

```check
(number
  (ask "Evaluate" (math "(1 + 4)^2") ".")
  (answer 25) (from "(1 + 4)^2")
  (wrong-if 17 "17 is 1 squared + 4 squared. Add inside the parentheses first: 1 + 4 = 5, then 5 squared.")
  (wrong-if 10 "10 is 5 · 2. 5 squared is 5 · 5.")
  (hint "1 + 4 = 5 first."))
```

---

## Worked example

```example
(example
  (problem "Evaluate $(6 - 2)^2 ÷ 8 + 1$.")
  (step "Parentheses: $6 - 2 = 4$.")
  (step "Exponent: $4^2 = 16$.")
  (step "Divide: $16 ÷ 8 = 2$.")
  (step "Add: $2 + 1 = 3$.")
  (answer "$(6 - 2)^2 ÷ 8 + 1 = 3$"))
```

Now you finish one: $18 ÷ 3^2 * 2$. The exponent first: $3^2 = 9$, so
you have $18 ÷ 9 * 2$.

```check
(number
  (ask "Divide and multiply from left to right. What is" (math "18 ÷ 3^2 * 2") "?")
  (answer 4) (from "18 ÷ 3^2 * 2")
  (wrong-if 1 "1 is 18 ÷ 18: that multiplies 9 · 2 first. Divide and multiply from left to right: 18 ÷ 9 = 2, then 2 · 2.")
  (wrong-if 12 "12 is 18 ÷ 3 · 2: that leaves out the exponent. 3 squared is 9.")
  (hint "18 ÷ 9 = 2.")
  (hint "2 · 2 = ?"))
```

---

## Practice

```check
(number
  (ask "Evaluate" (math "10 - 2^3") ".")
  (answer 2) (from "10 - 2^3")
  (wrong-if 4 "4 is 10 - 6, which takes 2 · 3. 2 cubed is 2 · 2 · 2 = 8.")
  (wrong-if 512 "512 is 8 cubed: that subtracts first. The exponent belongs to the 2: 10 - 8.")
  (hint "2 cubed = 8."))
```

```check
(number
  (ask "Evaluate" (math "5^2 - 4 * 3") ".")
  (answer 13) (from "5^2 - 4 * 3")
  (wrong-if 63 "63 is (25 - 4) · 3, from left to right. Multiply before you subtract: 4 · 3 = 12.")
  (hint "25 - 12."))
```

---

```check
(number
  (ask "Evaluate" (math "3 * (1 + 2)^2") ".")
  (answer 27) (from "3 * (1 + 2)^2")
  (wrong-if 81 "81 is (3 · 3) squared. The exponent belongs to (1 + 2) alone: 3 squared is 9, then 3 · 9.")
  (wrong-if 18 "18 is 3 · 3 · 2. The 2 is an exponent: 3 squared is 9.")
  (hint "1 + 2 = 3. Then 3 squared = 9."))
```

```check
(choice
  (ask "Which has the value 100?")
  (right "(6 + 4) squared" (true "(6 + 4)^2 = 100"))
  (wrong "6 squared + 4 squared" (true "6^2 + 4^2 = 52")
    "6 squared + 4 squared = 36 + 16 = 52. A square of a sum is not the sum of the squares.")
  (wrong "6 + 4 squared" (true "6 + 4^2 = 22")
    "Without parentheses, the exponent belongs to the 4 alone: 6 + 16 = 22.")
  (hint "Which one adds 6 + 4 first?"))
```

So: work inside parentheses, then exponents, then multiply and divide, then add and subtract, each from left to right.
