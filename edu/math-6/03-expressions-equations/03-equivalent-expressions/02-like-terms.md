# Combining like terms

```lesson
(objective "Combine like terms to write a shorter equivalent expression, such as 4x + 3x = 7x and 2a + 5 + a = 3a + 5.")
(standards "6.EE.A.3")
(minutes 25)
(keywords "like terms")
```

You can make an expression shorter by adding terms that have the same
variable part.

$4x + 3x$ is 4 x's and 3 more x's. That is 7 x's:

$$ 4x + 3x = 7x $$

The distributive property gives the reason: $4x + 3x = (4 + 3)x = 7x$.

```figure
(m6p3-tape 20 60 160 34 4 "x" "4x")
(m6p3-tape 180 60 120 34 3 "x" "3x")
(m6p3-tape 20 150 280 34 7 "x" "7x")
(caption "4 x's and 3 x's are 7 x's")
```

```check
(text
  (ask "Write" (math "5y + 2y") "as one term.")
  (accept "7y") (accept "7 y") (accept "7*y") (accept "7 * y")
  (wrong-if "10y" "10y would be 5 · 2 y's. You add: 5 y's and 2 more y's.")
  (wrong-if "7y^2" "Adding y's gives more y's, not y squared: 5 + 2 = 7 y's.")
  (hint "5 y's and 2 more y's."))
```

---

## Like terms

**Like terms** are terms with the same variable part, such as $4x$ and
$3x$, or $2a$ and $a$. Numbers with no variable, such as 5 and 8, are
like terms too.

$3x$ and $2y$ are not like terms: x and y can be different numbers.

```check
(choice
  (ask "Which are like terms?")
  (right "6k and k")
  (wrong "6k and 6" "6 has no variable, and 6k has k. They are not like terms, though both have a 6.")
  (wrong "6k and 6m" "k and m can be different numbers, so 6k and 6m are not like terms.")
  (hint "Look at the variable part, not the number."))
```

---

## Combining in a longer expression

In $2a + 5 + a$, the like terms are $2a$ and $a$. Remember that $a$
is $1a$.

$$ 2a + 5 + a = 3a + 5 $$

The 5 has no like term, so it stays as it is.

```check
(text
  (ask "Combine like terms:" (math "2a + 5 + a") ".")
  (accept "3a+5") (accept "3a + 5") (accept "5+3a") (accept "5 + 3a")
  (wrong-if "8a" "5 has no variable, so it cannot join the a's. Combine only 2a and a: 3a + 5.")
  (wrong-if "2a+5" "The last a is 1a. Add it: 2a + a = 3a.")
  (wrong-if "2a + 5" "The last a is 1a. Add it: 2a + a = 3a.")
  (hint "a = 1a."))
```

---

## Worked example

```example
(example
  (problem "Combine like terms: $3x + 4y + 2x + y$.")
  (step "The x terms: $3x + 2x = 5x$.")
  (step "The y terms: $4y + y = 4y + 1y = 5y$.")
  (step "x and y are not like terms, so they stay apart.")
  (answer "$3x + 4y + 2x + y = 5x + 5y$"))
```

Now you finish one: $6n + 4 + 2n + 3$. The n terms give $8n$.

```check
(text
  (ask "Now combine the numbers. What is the whole expression?")
  (accept "8n+7") (accept "8n + 7") (accept "7+8n") (accept "7 + 8n")
  (wrong-if "15n" "4 and 3 have no variable. They combine with each other, not with the n terms.")
  (wrong-if "8n+12" "4 + 3 = 7, not 4 · 3. Like numbers are added.")
  (hint "4 + 3 = 7."))
```

---

## Practice

```check
(choice
  (ask "Which is equivalent to" (math "9m - 4m") "?")
  (right "5m")
  (wrong "5" "9 m's take away 4 m's leaves 5 m's, not the number 5.")
  (wrong "13m" "The sign is minus: 9 - 4 = 5.")
  (hint "9 m's take away 4 m's."))
```

```check
(choice
  (ask "Which is equivalent to" (math "x + 7 + x + x") "?")
  (right "3x + 7")
  (wrong "10x" "7 is not an x term. Only the three x's combine: 3x.")
  (wrong "x + 7" "There are three x's, not one: x + x + x = 3x.")
  (hint "Count the x's."))
```

---

```check
(number
  (ask "Combine" (math "4x + 3x") "and evaluate it for x = 2.5.")
  (answer 17.5) (from "7 * 2.5") (true "4 * 2.5 + 3 * 2.5 = 7 * 2.5")
  (wrong-if 7 "7 is the coefficient. Multiply 7 · 2.5.")
  (hint "7x for x = 2.5."))
```

```check
(choice
  (ask "Why can 3x + 2y not be written as 5xy?")
  (right "x and y can be different numbers, so they are not like terms.")
  (wrong "It can: 3 + 2 = 5." "For x = 1 and y = 2, 3x + 2y = 7 but 5xy = 10. Only like terms combine.")
  (wrong "Because 3 and 2 are different." "Different coefficients are fine, as in 4x + 3x. The variables must match.")
  (hint "Try x = 1 and y = 2 in both."))
```

So: like terms have the same variable part, and you combine them by adding their coefficients.
