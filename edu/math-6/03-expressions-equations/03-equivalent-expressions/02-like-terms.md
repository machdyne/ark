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

# Lecture

## Shorter is easier

Last time, you saw that y plus y plus y is equivalent to 3y. Now you
use that idea to make expressions shorter.

Take 4x plus 3x. That is 4 x's, and then 3 more x's. Put them
together, and you have 7 x's.

So 4x plus 3x is equivalent to 7x: one term instead of two.

```figure
(still
  (m6p3-tape 20 60 160 34 4 "x" "4x")
  (m6p3-tape 180 60 120 34 3 "x" "3x"))
(if (>= (said) 1) (m6p3-tape 20 150 280 34 7 "x" "7x"))
(if (>= (said) 2) (text 160 210 "4x + 3x = 7x" 'centre 'body 'bold))
```

---

## Why it works

Why can you just add the 4 and the 3? The distributive property gives
the reason.

4x plus 3x is the same as 4 plus 3, in parentheses, times x. And 4
plus 3 is 7.

Try x equal to 5. 4 fives are 20, and 3 fives are 15. Together that
is 35. And 7 fives are 35 too.

```figure
(still (math 160 55 "4x + 3x" 24))
(if (>= (said) 1)
  (begin
    (math 160 100 "= (4 + 3)x")
    (math 160 135 "= 7x")))
(if (>= (said) 2)
  (begin
    (text 160 178 "x = 5:  20 + 15 = 35" 'centre 'body)
    (text 160 205 "7 fives = 35" 'centre 'body 'bold)))
```

---

## Like terms

Terms that can be combined like this are called like terms. Like terms
have the same variable part.

4x and 3x are like terms. So are 2a and a. Their coefficients can be
different. What matters is the letter.

Numbers with no variable are like terms too. You can add 5 and 8 to
get 13.

```figure
(still (text 160 45 "like terms: the same variable part" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 160 95 "4x and 3x" 'centre 'body)
    (text 160 125 "2a and a" 'centre 'body)))
(if (>= (said) 2) (text 160 170 "5 and 8" 'centre 'body))
```

---

## Not like terms

3x and 2y are not like terms. x and y can be different numbers.

Some people write 3x plus 2y as 5xy. Try x equal to 1 and y equal
to 2. Then 3x plus 2y is 3 plus 4, which is 7. But 5xy is 5 times 1
times 2, which is 10.

So 5xy is not equivalent. 3x plus 2y is already as short as it gets.

Watch out for 6k and 6, too. Both have a 6, but only one has k. They
are not like terms.

```figure
(still (text 160 45 "3x + 2y" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 88 "x = 1,  y = 2" 'centre 'body)
    (text 160 113 "3x + 2y = 3 + 4 = 7" 'centre 'body)
    (text 160 138 "5xy = 10" 'centre 'body)))
(if (>= (said) 2) (text 160 172 "not 5xy" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 205 "6k and 6: not like terms" 'centre 'small))
```

---

## The hidden 1

Now a longer one: 2a plus 5 plus a.

The like terms are 2a and a. And a on its own is 1a: one a. So 2a plus
a is 3a.

The 5 has no like term, so it stays as it is. The answer is 3a plus 5.

Two slips are common here. 8a adds the 5 to the a's, but 5 is not an a
term. And 2a plus 5 forgets the last a.

```figure
(still
  (m6p3-tape 30 70 80 34 2 "a" "2a")
  (frame 110 70 50 34 'ink 1.5)
  (label 135 92 "5" 'small)
  (m6p3-tape 160 70 40 34 1 "a" "a")
  (text 300 125 "not to scale" 'right 'small))
(if (>= (said) 1) (math 160 145 "a = 1a"))
(if (>= (said) 2) (math 160 182 "2a + 5 + a = 3a + 5"))
(if (>= (said) 3) (text 160 212 "not 8a, not 2a + 5" 'centre 'small 'bold))
```

---

## Taking away

Like terms can be subtracted, too. 9m minus 4m is 9 m's, take away 4
m's.

That leaves 5 m's, which is 5m. It is not the number 5: the m's are
still there.

```figure
(still (m6p3-tape 20 70 270 34 9 "m" "9m"))
(for-range 5 9 (lambda (i) (line (+ 20 (* 30 i)) 104 (+ 50 (* 30 i)) 70 'bad 2)))
(if (>= (said) 1)
  (begin
    (math 160 160 "9m - 4m = 5m" 24)
    (text 160 205 "5m, not 5" 'centre 'body 'bold)))
```

---

## An example, slowly

Here is one with two letters: 3x plus 4y plus 2x plus y.

First, the x terms. 3x plus 2x is 5x.

Then the y terms. 4y plus y is 4y plus 1y, which is 5y.

x and y are not like terms, so they stay apart. The answer is 5x
plus 5y.

```figure
(still (math 160 50 "3x + 4y + 2x + y"))
(if (>= (said) 1) (math 160 95 "3x + 2x = 5x"))
(if (>= (said) 2) (math 160 135 "4y + 1y = 5y"))
(if (>= (said) 3) (math 160 185 "5x + 5y" 24))
```

---

## Check with a number

You can check your work by trying a number. Take 6n plus 4 plus 2n
plus 3. Combined, it is 8n plus 7.

Try n equal to 2. The long one is 12 plus 4 plus 4 plus 3, which
is 23. The short one is 16 plus 7, also 23.

Say you had written 15n. Then n equal to 2 gives 30, and that does not
match. The 4 and the 3 have no n, so they cannot join the n terms.

A match does not prove that two expressions are equivalent: the reason
does that. But a check can catch a slip.

```figure
(still (math 160 50 "6n + 4 + 2n + 3 = 8n + 7" 18))
(if (>= (said) 1)
  (begin
    (text 160 92 "n = 2" 'centre 'body 'bold)
    (text 160 117 "12 + 4 + 4 + 3 = 23" 'centre 'body)
    (text 160 142 "16 + 7 = 23" 'centre 'body)))
(if (>= (said) 2) (text 160 178 "15n gives 30: a slip" 'centre 'body))
(if (>= (said) 3) (text 160 210 "a check catches slips" 'centre 'small 'bold))
```

---

## In the shop

Like terms show up when you shop. Say a pen costs p dollars. You buy 4
pens, and then 3 more.

You paid 4p, and then 3p. Altogether that is 7p dollars, the cost of 7
pens.

If a pen costs 2 dollars, that is 7 times 2, or 14 dollars.

```figure
(still
  (for-range 0 4 (lambda (i) (frame (+ 40 (* 22 i)) 50 12 70 'ink 1.5)))
  (for-range 0 3 (lambda (i) (frame (+ 200 (* 22 i)) 50 12 70 'ink 1.5)))
  (text 79 142 "4p" 'centre 'body)
  (text 228 142 "3p" 'centre 'body))
(if (>= (said) 1) (text 160 175 "4p + 3p = 7p" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 205 "p = 2:  7p = 14 dollars" 'centre 'body))
```

---

## In short

Like terms have the same variable part. Numbers alone are like terms
too.

You combine like terms by adding their coefficients: 4x plus 3x is 7x.
And a single a is 1a.

Terms that are not alike, such as 3x and 2y, stay apart.

```figure
(still (text 160 50 "the same variable part" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (math 160 100 "4x + 3x = 7x")
    (math 160 140 "2a + 5 + a = 3a + 5" 18)))
(if (>= (said) 2) (text 160 195 "3x + 2y stays as it is" 'centre 'body))
```
