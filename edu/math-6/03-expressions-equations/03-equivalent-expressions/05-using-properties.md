# Rewriting with the properties

```lesson
(objective "Use the commutative and associative properties with like terms to rewrite expressions, such as 5 + 2n + 3 = 2n + 8.")
(standards "6.EE.A.3")
(minutes 25)
```

You can move terms around and regroup them, so like terms sit
together, without changing the value.

Two properties you know let you do this with adding:

- The commutative property: you can add in any order. $a + b = b + a$.
- The associative property: you can group in any way.
  $(a + b) + c = a + (b + c)$.

```check
(choice
  (ask "Which property says" (math "2n + 5 = 5 + 2n") "?")
  (right "the commutative property")
  (wrong "the associative property" "The associative property changes the grouping. Here the order of the two terms changes: commutative.")
  (wrong "the distributive property" "The distributive property multiplies a sum. Here two terms swap places.")
  (hint "What changed: the order or the grouping?"))
```

---

## Like terms together

To rewrite $5 + 2n + 3$:

1. Swap the order (commutative): $2n + 5 + 3$.
2. Group the numbers (associative): $2n + (5 + 3)$.
3. Add: $2n + 8$.

$$ 5 + 2n + 3 = 2n + 8 $$

```check
(text
  (ask "Rewrite" (math "4 + 3x + 6") "with the numbers combined.")
  (accept "3x+10") (accept "3x + 10") (accept "10+3x") (accept "10 + 3x")
  (wrong-if "13x" "4 and 6 have no variable, so they do not combine with 3x. Add 4 + 6.")
  (wrong-if "3x+24" "4 + 6 = 10. Like numbers are added, not multiplied.")
  (hint "Put the numbers together: 3x + 4 + 6."))
```

---

## Multiplying in any order

The same two properties hold for multiplying. So you can rewrite
$3 * x * 4$ as $3 * 4 * x = 12x$.

In $4(2x)$, regroup: $(4 * 2)x = 8x$. This is not the distributive
property: there is no sum inside.

```check
(choice
  (ask "Which is equivalent to" (math "5(3y)") "?")
  (right "15y")
  (wrong "15y + 5" "There is no sum inside, so nothing to distribute. 5 · 3 · y = 15y.")
  (wrong "8y" "8 is 5 + 3. The 5 multiplies: 5 · 3 = 15.")
  (hint "Regroup: (5 · 3)y."))
```

---

## Worked example

```example
(example
  (problem "Rewrite $2x + 7 + 5x + 1$ as short as you can.")
  (step "Swap the order so like terms sit together: $2x + 5x + 7 + 1$.")
  (step "Group them: $(2x + 5x) + (7 + 1)$.")
  (step "Combine: $7x + 8$.")
  (answer "$2x + 7 + 5x + 1 = 7x + 8$"))
```

Now you finish one: $9 + 4a + 2 + a$. The a terms give $5a$.

```check
(text
  (ask "What is the whole expression, as short as you can?")
  (accept "5a+11") (accept "5a + 11") (accept "11+5a") (accept "11 + 5a")
  (wrong-if "16a" "9 and 2 are numbers, not a terms. Combine them apart: 9 + 2 = 11.")
  (wrong-if "4a+11" "a is 1a: 4a + a = 5a.")
  (hint "9 + 2 = 11."))
```

---

## Practice

```check
(choice
  (ask "Which is equivalent to" (math "6 + 2n + 3 + n") "?")
  (right "3n + 9")
  (wrong "2n + 9" "There are two n terms: 2n and n. 2n + n = 3n.")
  (wrong "12n" "6 and 3 are numbers. Only the n terms combine with each other.")
  (hint "Put like terms together first."))
```

```check
(choice
  (ask "Which step uses the associative property?")
  (right "(2n + 5) + 3 = 2n + (5 + 3)")
  (wrong "2n + 5 = 5 + 2n" "Here the order changes. That is the commutative property.")
  (wrong "2(n + 5) = 2n + 10" "Here a product becomes a sum. That is the distributive property.")
  (hint "Which one moves only the parentheses?"))
```

---

```check
(number
  (ask "Rewrite" (math "2 * k * 0.5") "as one term. What is the coefficient of k?")
  (answer 1) (true "2 * 0.5 = 1")
  (wrong-if 2.5 "2.5 is 2 + 0.5. The numbers are multiplied: 2 · 0.5 = 1.")
  (hint "Multiply the numbers: 2 · 0.5."))
```

```check
(number
  (ask "Rewrite" (math "1.5 + y + 2.5") "and evaluate it for y = 3.")
  (answer 7) (from "3 + 4") (true "1.5 + 3 + 2.5 = 7")
  (wrong-if 4 "4 is 1.5 + 2.5. Add y too: 4 + 3.")
  (hint "1.5 + 2.5 = 4, so the expression is y + 4."))
```

So: the commutative and associative properties let you put like terms together and combine them, as in $5 + 2n + 3 = 2n + 8$.
