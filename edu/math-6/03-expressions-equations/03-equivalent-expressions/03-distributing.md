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

# Lecture

## Two ways to pay

Three friends each buy a drink for 2 dollars and a sandwich for x
dollars. What do they pay in all?

One way: each friend pays 2 plus x. Three friends pay 3 times that: 3,
parentheses, 2 plus x.

Another way: the drinks cost 3 times 2, which is 6. The sandwiches
cost 3x. In all, that is 6 plus 3x.

Both ways count the same money. So 3, parentheses, 2 plus x, is
equivalent to 6 plus 3x. Writing the first as the second is called
multiplying out.

```figure
(still
  (for-range 0 3 (lambda (i)
    (frame 70 (+ 35 (* 32 i)) 50 26 'ink 1.5)
    (text 95 (+ 53 (* 32 i)) "2" 'centre 'body)
    (frame 120 (+ 35 (* 32 i)) 100 26 'ink 1.5)
    (text 170 (+ 53 (* 32 i)) "x" 'centre 'body 'bold)))
  (text 95 142 "drink" 'centre 'small)
  (text 170 142 "sandwich" 'centre 'small)
  (text 290 142 "not to scale" 'right 'small))
(if (>= (said) 1) (math 90 180 "3(2 + x)"))
(if (>= (said) 2) (math 230 180 "6 + 3x"))
(if (>= (said) 3) (text 160 212 "the same total" 'centre 'body 'bold))
```

---

## The area model

Here is a picture of the same idea. A rectangle is 3 units high and 2
plus x units wide.

Its area is height times width. That is 3 times the whole sum: 3,
parentheses, 2 plus x.

Now cut it into two parts. The left part is 3 by 2, with an area of 6.
The right part is 3 by x, with an area of 3x.

Add the parts, and you get 6 plus 3x. It is the same rectangle, so the
two areas are equal, whatever number x is.

```figure
(still (text 160 30 "x can be any number: not to scale" 'centre 'small))
(if (< (said) 2)
  (begin
    (frame 70 70 210 90 'ink 2)
    (text 175 62 "2 + x" 'centre 'body 'bold)
    (text 62 120 "3" 'right 'body 'bold))
  (m6p3-rects 70 70 90 '(80 130) '("2" "x") "3" '("6" "3x")))
(if (= (said) 1) (text 175 120 "3(2 + x)" 'centre 'body 'bold))
(if (>= (said) 3) (math 160 205 "3(2 + x) = 6 + 3x"))
```

---

## Check with a number

Say each sandwich costs 5 dollars, so x is 5.

One friend pays 2 plus 5, which is 7. Three friends pay 3 times 7,
which is 21.

The other way: the drinks are 6, and the sandwiches are 3 times 5,
which is 15. And 6 plus 15 is 21 too.

A check like this can catch a slip. But the area model is the reason
the two always match, for every x.

```figure
(still (text 160 40 "x = 5" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (math 160 90 "3(2 + 5) = 3 * 7")
    (text 160 115 "= 21" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (math 160 150 "6 + 3 * 5 = 6 + 15")
    (text 160 175 "= 21" 'centre 'body)))
(if (>= (said) 3) (text 160 210 "the area model is the reason" 'centre 'small 'bold))
```

---

## Every term inside

Here is the rule. The distributive property says that a, parentheses,
b plus c, equals ab plus ac.

To distribute is to hand out, like handing a card to each person at a
table. The 3 outside is handed to each term inside: to the 2, and to
the x.

The common mistake is to hand it to the first term only. 4,
parentheses, x plus 5, is not 4x plus 5. The 4 multiplies the 5 too,
so it is 4x plus 20.

```figure
(still (math 160 55 "a(b + c) = ab + ac" 24))
(if (>= (said) 1)
  (begin
    (text 110 130 "3" 'centre 'big 'bold)
    (text 124 130 "(" 'centre 'big 'bold)
    (text 140 130 "2" 'centre 'big 'bold)
    (text 160 130 "+" 'centre 'big 'bold)
    (text 180 130 "x" 'centre 'big 'bold)
    (text 196 130 ")" 'centre 'big 'bold)
    (path (list 110 110 116 98 134 98 139 108) 'ink 1.5)
    (arrow 134 98 139 108 'ink 1.5)
    (path (list 110 110 120 86 172 86 179 108) 'ink 1.5)
    (arrow 172 86 179 108 'ink 1.5)))
(if (>= (said) 2)
  (begin
    (text 160 175 "4(x + 5) = 4x + 20" 'centre 'body 'bold)
    (text 160 200 "not 4x + 5" 'centre 'small)))
```

---

## With a minus sign

The same works with a minus sign inside. Take 5, parentheses, n
minus 2.

Multiply each term by 5. 5 times n is 5n, and 5 times 2 is 10. The
minus stays between them: 5n minus 10.

Check with n equal to 6. Then n minus 2 is 4, and 5 times 4 is 20.
And 30 minus 10 is 20 too.

```figure
(still (math 160 55 "5(n - 2)" 24))
(if (>= (said) 1) (math 160 105 "= 5n - 10" 24))
(if (>= (said) 2)
  (begin
    (text 160 160 "n = 6:  5 · 4 = 20" 'centre 'body)
    (text 160 185 "30 - 10 = 20" 'centre 'body)))
```

---

## A coefficient inside

Sometimes a term inside already has a coefficient. Take 2, parentheses,
3y plus 1.

The 2 multiplies 3y: 2 groups of 3 y's make 6 y's, or 6y. And 2
times 1 is 2.

So it is 6y plus 2. You multiply the coefficient, and the letter stays
the same.

```figure
(still
  (text 160 35 "2 groups of 3y + 1" 'centre 'body 'bold)
  (m6p3-tape 40 60 150 30 3 "y" "")
  (frame 190 60 30 30 'ink 1.5)
  (text 205 80 "1" 'centre 'small)
  (m6p3-tape 40 105 150 30 3 "y" "")
  (frame 190 105 30 30 'ink 1.5)
  (text 205 125 "1" 'centre 'small)
  (text 160 152 "not to scale" 'centre 'small))
(if (>= (said) 1) (text 160 180 "6 y's and 2 ones" 'centre 'body))
(if (>= (said) 2) (math 160 210 "2(3y + 1) = 6y + 2"))
```

---

## An example, slowly

Here is one with a fraction: one half, times, parentheses, 4x plus 6.

Multiply the first term. Half of 4x is 2x.

Multiply the second term. Half of 6 is 3.

Keep the plus between them. The answer is 2x plus 3.

Check with x equal to 2. Then 4x plus 6 is 14, and half of 14 is 7.
And 2x plus 3 is 4 plus 3, also 7.

```figure
(still (math 160 60 "(1/2)(4x + 6)" 24))
(if (>= (said) 1) (text 160 110 "half of 4x = 2x" 'centre 'body))
(if (>= (said) 2) (text 160 135 "half of 6 = 3" 'centre 'body))
(if (>= (said) 3) (text 160 168 "2x + 3" 'centre 'big 'bold))
(if (>= (said) 4) (text 160 205 "x = 2:  7 and 7" 'centre 'body))
```

---

## In your head

You can use this for mental math, too. Say you buy 6 tickets at 23
dollars each.

Think of 23 as 20 plus 3. Then 6 times 20 is 120, and 6 times 3 is 18.

Add them: 120 plus 18 is 138 dollars. It is the same area model, with
numbers only.

```figure
(still (text 160 35 "6 tickets at 23 dollars" 'centre 'body 'bold))
(if (>= (said) 1) (m6p3-rects 60 70 80 '(160 24) '("20" "3") "6" '("120" "18")))
(if (>= (said) 2) (text 160 190 "120 + 18 = 138 dollars" 'centre 'body 'bold))
```

---

## In short

To multiply out a number times a sum, multiply every term inside by
that number.

So 3, parentheses, 2 plus x, is 6 plus 3x. The area model shows why:
one rectangle, cut into two parts.

It works with a minus sign too, and the minus stays.

Next comes the practice. Now you multiply out some yourself.

```figure
(still (math 160 55 "a(b + c) = ab + ac" 22))
(if (>= (said) 1) (math 160 110 "3(2 + x) = 6 + 3x"))
(if (>= (said) 2) (math 160 160 "5(n - 2) = 5n - 10"))
```
