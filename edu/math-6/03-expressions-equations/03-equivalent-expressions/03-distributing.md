# Multiplying out with the distributive property

```lesson
(objective "Use the distributive property to multiply out an expression, such as 3(2 + x) = 6 + 3x, and show it with an area model.")
(standards "6.EE.A.3")
(minutes 25)
```

You can write a product such as $3(2 + x)$ as a sum, by multiplying
each term inside the parentheses.

Think of a rectangle 3 units high and $2 + x$ units wide. It has two
parts:

- a 3 by 2 part, with area $3 * 2 = 6$;
- a 3 by x part, with area $3x$.

The whole area is $3(2 + x)$, and also $6 + 3x$.

```figure
(m6p3-rects 70 70 90 '(90 140) '("2" "x") "3" '("3 · 2 = 6" "3x"))
(label 185 30 "3(2 + x) = 6 + 3x" 'body 'bold)
(caption "x can be any number: not to scale")
```

$$ 3(2 + x) = 6 + 3x $$

```check
(choice
  (ask "Which is equivalent to" (math "4(x + 5)") "?")
  (right "4x + 20")
  (wrong "4x + 5" "The 4 multiplies both terms, the x and the 5: 4 · 5 = 20.")
  (wrong "x + 20" "The 4 multiplies the x too: 4x.")
  (hint "Multiply each term inside by 4."))
```

---

## Every term inside

The distributive property says $a(b + c) = ab + ac$: the number
outside multiplies every term inside. A common mistake is to multiply
only the first term.

$$ 2(3y + 1) = 2 * 3y + 2 * 1 = 6y + 2 $$

```check
(text
  (ask "Multiply out" (math "5(2n + 3)") ".")
  (accept "10n+15") (accept "10n + 15") (accept "15+10n") (accept "15 + 10n")
  (wrong-if "10n+3" "The 5 multiplies the 3 too: 5 · 3 = 15.")
  (wrong-if "10n + 3" "The 5 multiplies the 3 too: 5 · 3 = 15.")
  (wrong-if "7n+8" "Multiply, do not add: 5 · 2n = 10n and 5 · 3 = 15.")
  (hint "5 · 2n = 10n.")
  (hint "5 · 3 = 15."))
```

---

## Differences

The property works for a difference too: $a(b - c) = ab - ac$.

$$ 5(n - 2) = 5n - 10 $$

```check
(choice
  (ask "Which is equivalent to" (math "6(k - 3)") "?")
  (right "6k - 18")
  (wrong "6k - 3" "The 6 multiplies the 3 too: 6 · 3 = 18.")
  (wrong "6k + 18" "The minus stays a minus: 6 · k minus 6 · 3.")
  (hint "6 · k and 6 · 3, with the minus between."))
```

---

## Worked example

```example
(example
  (problem "Multiply out $(1/2)(4x + 6)$.")
  (step "Multiply the first term: $(1/2) * 4x = 2x$.")
  (step "Multiply the second term: $(1/2) * 6 = 3$.")
  (step "Keep the plus between them.")
  (answer "$(1/2)(4x + 6) = 2x + 3$"))
```

Now you finish one: $0.5(8y + 2)$. The first term is $0.5 * 8y = 4y$.

```check
(text
  (ask "What is the whole expression multiplied out?")
  (accept "4y+1") (accept "4y + 1") (accept "1+4y") (accept "1 + 4y")
  (wrong-if "4y+2" "The 0.5 multiplies the 2 too: 0.5 · 2 = 1.")
  (wrong-if "4y + 2" "The 0.5 multiplies the 2 too: 0.5 · 2 = 1.")
  (hint "0.5 · 2 = 1."))
```

---

## Practice

```check
(number
  (ask "Check" (math "3(2 + x) = 6 + 3x") "for x = 4. What value do both sides have?")
  (answer 18) (from "3 * (2 + 4)") (true "3 * (2 + 4) = 6 + 3 * 4")
  (wrong-if 10 "10 is 3 · 2 + 4: that multiplies only the 2. Both sides are 18.")
  (hint "3 · 6 = 18, and 6 + 12 = 18."))
```

```check
(choice
  (ask "Which is equivalent to" (math "7(a + b)") "?")
  (right "7a + 7b")
  (wrong "7a + b" "The 7 multiplies b too.")
  (wrong "7ab" "7ab is 7 times a times b. 7(a + b) is 7 times a sum.")
  (hint "Multiply each term inside by 7."))
```

---

```check
(text
  (ask "Multiply out" (math "8(x + 0.25)") ".")
  (accept "8x+2") (accept "8x + 2") (accept "2+8x") (accept "2 + 8x")
  (wrong-if "8x+0.25" "8 multiplies the 0.25 too: 8 · 0.25 = 2.")
  (wrong-if "8x + 0.25" "8 multiplies the 0.25 too: 8 · 0.25 = 2.")
  (hint "8 · 0.25 = 2."))
```

```check
(choice
  (ask "An area model has height 4 and parts of width x and 3. Which expressions give its whole area?")
  (right "4(x + 3) and 4x + 12")
  (wrong "4(x + 3) and 4x + 3" "The 4 by 3 part has area 12, not 3.")
  (wrong "4 + x + 3" "That adds the sides. The area multiplies height by width.")
  (hint "Find the area of each part, then add."))
```

So: to multiply out $a(b + c)$, multiply every term inside by a: $3(2 + x) = 6 + 3x$.
