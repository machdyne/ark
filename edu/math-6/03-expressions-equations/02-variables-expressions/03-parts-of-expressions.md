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

# Lecture

## Names for the parts

Last time, you wrote expressions from words. Here is a new one.

You rent a bike. It costs 4 dollars for each hour, plus 7 dollars for a
helmet. For h hours, you pay 4h plus 7 dollars. For 3 hours, that is 12
plus 7, or 19 dollars.

To talk about an expression clearly, you need names for its parts.
That is what this lesson gives you.

```figure
(still (text 160 40 "a bike rental" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 75 "4 dollars for each hour" 'centre 'body)
    (text 160 97 "7 dollars for a helmet" 'centre 'body)
    (math 160 140 "4h + 7" 28)
    (text 160 172 "h = 3:  12 + 7 = 19 dollars" 'centre 'small)))
(if (>= (said) 2) (text 160 208 "names for the parts" 'centre 'body 'bold))
```

---

## Terms

Look at 4h plus 7. The last thing you do is add, so it is a sum.

The parts that are added are called its terms. Here they are 4h and 7.

A term is a part that is added or subtracted. It can be a number or a
variable. It can also be a product or a quotient of them, like 4h.

So 4h plus 7 has 2 terms.

```figure
(still
  (text 110 72 "4h" 'centre 'big 'bold)
  (text 160 72 "+" 'centre 'big 'bold)
  (text 210 72 "7" 'centre 'big 'bold)
  (text 160 30 "a sum: you add last" 'centre 'small))
(if (>= (said) 1)
  (begin
    (frame 92 48 36 32 'ink 1.5)
    (frame 194 48 32 32 'ink 1.5)
    (line 110 80 100 112 'ink 1)
    (line 210 80 220 112 'ink 1)
    (text 100 128 "term" 'centre 'body)
    (text 220 128 "term" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (text 160 160 "a number, a variable," 'centre 'small)
    (text 160 176 "or a product or quotient of them" 'centre 'small)))
(if (>= (said) 3) (text 160 210 "2 terms: 4h and 7" 'centre 'body 'bold))
```

---

## Counting terms

Now count the terms of 3a plus 5b plus 2.

Split it at each plus sign. You get 3 parts: 3a, 5b and 2. So it has
3 terms.

Here is a trap. Some people count 3 and a as two terms, and get 5. But
3a is 3 times a. It is one product, so it is one term.

A minus sign splits terms too. 7k minus 4 has 2 terms: 7k and 4.

```figure
(still
  (text 70 80 "3a" 'centre 'big 'bold)
  (text 115 80 "+" 'centre 'big 'bold)
  (text 160 80 "5b" 'centre 'big 'bold)
  (text 205 80 "+" 'centre 'big 'bold)
  (text 250 80 "2" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (frame 54 56 32 32 'ink 1.5)
    (frame 144 56 32 32 'ink 1.5)
    (frame 236 56 28 32 'ink 1.5)
    (text 70 110 "1" 'centre 'small)
    (text 160 110 "2" 'centre 'small)
    (text 250 110 "3" 'centre 'small)
    (text 160 140 "3 terms" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 172 "3a is 3 times a: one term" 'centre 'body))
(if (>= (said) 3) (text 160 206 "7k - 4: 2 terms, 7k and 4" 'centre 'body))
```

---

## Coefficient

Now look inside the term 4h. The 4 multiplies h.

The number that multiplies a variable in a term is called its
coefficient. In 4h, the coefficient is 4.

The term 4h is also a product. Its factors are 4 and h.

In the bike rental, the coefficient is the price of each hour: 4
dollars. If the price changes, the coefficient changes.

```figure
(still
  (text 146 100 "4" 'centre 'big 'bold)
  (text 162 100 "h" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 85 55 "coefficient" 'centre 'body 'bold)
    (arrow 115 62 140 80 'ink 1.5)))
(if (>= (said) 2)
  (begin
    (path (list 138 108 138 116 170 116 170 108) 'ink 1)
    (text 154 138 "a product" 'centre 'body)
    (text 154 160 "factors: 4 and h" 'centre 'small)))
(if (>= (said) 3) (text 160 205 "4 dollars for each hour" 'centre 'body 'bold))
```

---

## A coefficient of 1

Now take y plus 5. There is no number in front of y. Does y have a
coefficient?

It does. y on its own is one y. You could write it as 1y. So its
coefficient is 1.

It is not 0. Zero y's would be nothing at all, and the y would be gone.

```figure
(still (math 160 60 "y + 5" 28))
(if (>= (said) 1)
  (begin
    (math 160 112 "1y + 5" 24)
    (text 160 145 "coefficient 1" 'centre 'body)))
(if (>= (said) 2) (text 160 195 "not 0: there is one y" 'centre 'body 'bold))
```

---

## What does the number do?

What about the 7 in 4h plus 7? It is a term on its own. It multiplies
no variable, so it is not a coefficient.

Now look at 7k minus 4. Here the 7 is right before k, so 7 is the
coefficient. The 4 is a term on its own.

So the same digit can have different names. Ask what it does. If it
multiplies a variable, it is a coefficient.

```figure
(still
  (math 95 70 "4h + 7")
  (text 175 70 "7: a term" 'left 'small))
(if (>= (said) 1)
  (begin
    (math 95 130 "7k - 4")
    (text 175 124 "7: coefficient" 'left 'small)
    (text 175 142 "4: a term" 'left 'small)))
(if (>= (said) 2) (text 160 200 "does it multiply a variable?" 'centre 'body 'bold))
```

---

## The last operation

Which word names the whole expression? The last operation you would do
decides.

In 4h plus 7, the order of operations says to multiply first. Adding
comes last, so it is a sum.

In the same way, a plus 9 is a sum, and a minus 9 is a difference.
Both have the terms a and 9.

Then 9a is a product, with the factors 9 and a. And a divided by 9 is a
quotient.

```figure
(still (text 160 212 "the last operation decides" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 160 160 "4h + 7: multiply, then add" 'centre 'body)
    (text 160 182 "add last: a sum" 'centre 'body 'bold)))
(if (>= (said) 2)
  (m6p3-table 50 30 100 120
    (if (>= (said) 3)
      '(("a + 9" "sum") ("a - 9" "difference") ("9a" "product") ("a ÷ 9" "quotient"))
      '(("a + 9" "sum") ("a - 9" "difference")))))
```

---

## An example, slowly

Here is one to do slowly: 2x plus y plus 8. Name all its parts.

First, split it at the plus signs. The terms are 2x, y and 8. Adding
comes last, so it is a sum of 3 terms.

The term 2x is a product. Its coefficient is 2.

The term y is one y, so its coefficient is 1.

And 8 has no variable. It is a term with no coefficient.

```figure
(still (math 160 55 "2x + y + 8" 26))
(if (>= (said) 1) (text 160 100 "a sum of 3 terms" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 130 "2x: coefficient 2" 'centre 'body))
(if (>= (said) 3) (text 160 155 "y = 1y: coefficient 1" 'centre 'body))
(if (>= (said) 4) (text 160 180 "8: no variable" 'centre 'body))
```

---

## In short

A term is a part of an expression that is added or subtracted. To
count the terms, split at the plus and minus signs.

A coefficient is the number that multiplies a variable in a term. With
no number in front, it is 1.

And the last operation names the whole expression: a sum, a
difference, a product or a quotient.

Next comes the practice. Now you name the parts yourself.

```figure
(still
  (math 160 55 "4h + 7" 28)
  (text 160 100 "terms: 4h and 7" 'centre 'body))
(if (>= (said) 1) (text 160 130 "coefficient: 4" 'centre 'body))
(if (>= (said) 2) (text 160 165 "sum, difference, product, quotient" 'centre 'small 'bold))
```
