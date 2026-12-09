# Parts of an expression

```lesson
(objective "Name the parts of an expression with the words sum, term, product, factor, quotient and coefficient, such as the 2 terms of 4x + 7 and the coefficient 4.")
(standards "6.EE.A.2b")
(minutes 25)
(keywords "coefficient")
```

You can name each part of an expression, so you can talk about it
clearly.

The expression $4x + 7$ is a sum. The parts that are added are its
terms. A **term** is a part that is added or subtracted: a number, a
variable, or a product or quotient of them.

$4x + 7$ has 2 terms: $4x$ and $7$.

```figure
(label 120 72 "4x" 'big 'bold)
(label 160 72 "+" 'big 'bold)
(label 200 72 "7" 'big 'bold)
(frame 98 48 44 32 'ink 1.5)
(frame 184 48 32 32 'ink 1.5)
(line 120 80 110 118 'ink 1)
(line 200 80 220 118 'ink 1)
(label 110 136 "term" 'body)
(label 220 136 "term" 'body)
(caption "A sum of 2 terms")
```

```check
(number
  (ask "How many terms does" (math "3a + 5b + 2") "have?")
  (answer 3)
  (wrong-if 2 "Count the parts that are added: 3a, 5b and 2. That is 3 terms.")
  (wrong-if 5 "3a is one term, not two. A number times a variable is a single term.")
  (hint "Split the expression at each + sign."))
```

---

## Coefficient

In the term $4x$, the number 4 multiplies the variable. The
**coefficient** is the number that multiplies a variable in a term.
In $4x$, the coefficient is 4.

$4x$ is also a product: its factors are 4 and $x$.

```check
(number
  (ask "What is the coefficient of y in" (math "9 + 6y") "?")
  (answer 6)
  (wrong-if 9 "9 is a term on its own, with no variable. The coefficient multiplies y: 6.")
  (wrong-if 15 "The coefficient is not a sum of the numbers. It is the number right before y.")
  (hint "Which number multiplies y?"))
```

---

## A coefficient of 1

In $x + 5$, the term $x$ has no number in front. It is the same as
$1x$, one x. So its coefficient is 1.

```check
(choice
  (ask "What is the coefficient of n in" (math "n + 12") "?")
  (right "1")
  (wrong "0" "There is one n, not zero. n is the same as 1n.")
  (wrong "12" "12 is a term on its own. It does not multiply n.")
  (hint "How many n's are there?"))
```

---

## Sum, difference, product, quotient

The last operation you would do decides what an expression is.

| Expression | It is a | Its parts |
|---|---|---|
| $a + 9$ | sum | terms a and 9 |
| $a - 9$ | difference | terms a and 9 |
| $9a$ | product | factors 9 and a |
| $a ÷ 9$ | quotient | a divided by 9 |

```check
(choice
  (ask "What kind of expression is" (math "n ÷ 5") "?")
  (right "a quotient")
  (wrong "a product" "A product multiplies. n ÷ 5 divides n by 5.")
  (wrong "a sum" "There is no adding here. n ÷ 5 divides.")
  (hint "What operation does ÷ stand for?"))
```

---

## Worked example

```example
(example
  (problem "Describe the parts of $2x + 3y + 8$.")
  (step "It is a sum of 3 terms: $2x$, $3y$ and $8$.")
  (step "The term $2x$ is a product with coefficient 2.")
  (step "The term $3y$ is a product with coefficient 3.")
  (step "The term 8 has no variable.")
  (answer "3 terms; coefficients 2 and 3."))
```

Now you finish one: $5m + m + 10$.

```check
(number
  (ask "What is the coefficient of the second term, m?")
  (answer 1)
  (wrong-if 0 "m on its own is 1m, one m. Its coefficient is 1.")
  (wrong-if 5 "5 is the coefficient of the first term, 5m. The second term is m, which is 1m.")
  (hint "m = 1 · m."))
```

---

## Practice

```check
(choice
  (ask "In" (math "7k - 4") ", which is the coefficient?")
  (right "7")
  (wrong "4" "4 is a term with no variable. The coefficient multiplies k.")
  (wrong "k" "k is the variable. The coefficient is the number that multiplies it.")
  (hint "Look right before the k."))
```

```check
(number
  (ask "How many terms does" (math "x + y + z + 1") "have?")
  (answer 4)
  (wrong-if 3 "Count the 1 too: x, y, z and 1 are 4 terms.")
  (hint "Count the parts between the + signs."))
```

---

```check
(choice
  (ask "Which expression is a product of two factors?")
  (right "8w")
  (wrong "8 + w" "8 + w is a sum of 2 terms. A product multiplies.")
  (wrong "w ÷ 8" "w ÷ 8 is a quotient. A product multiplies.")
  (hint "Which one multiplies?"))
```

```check
(choice
  (ask "In" (math "12 + 0.5t") ", what is 0.5?")
  (right "the coefficient of t")
  (wrong "a term" "0.5 is part of the term 0.5t. It is the coefficient that multiplies t.")
  (wrong "a quotient" "Nothing is divided here. 0.5 multiplies t.")
  (hint "What does 0.5 do to t?"))
```

So: the terms of an expression are the parts added or subtracted, and the coefficient is the number that multiplies a variable in a term.
