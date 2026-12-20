# Writing algebraic expressions

```lesson
(objective "Write algebraic expressions from words, such as \"subtract y from 5\" as 5 - y and \"3 times the sum of n and 2\" as 3(n + 2).")
(standards "6.EE.A.2a")
(minutes 25)
(keywords "algebraic expression")
```

You can turn words about a number into an expression with a variable.

An **algebraic expression** is an expression with at least one
variable, such as $n + 4$ or $3n$. A numerical expression, such as
$3 * 4$, has numbers only.

| Words | Algebraic expression |
|---|---|
| the sum of n and 6 | $n + 6$ |
| the product of 4 and x | $4x$ |
| the quotient of y and 2 | $y ÷ 2$ |
| 9 more than t | $t + 9$ |

```check
(choice
  (ask "Which is an algebraic expression?")
  (right "2w + 1")
  (wrong "2 · 5 + 1" "This has numbers only, so it is a numerical expression. An algebraic expression has a variable.")
  (wrong "2w + 1 = 7" "This has an equal sign, so it is an equation, not an expression.")
  (hint "Look for a letter, and no equal sign."))
```

---

## Subtract from

Order matters when you subtract. "Subtract y from 5" starts with 5 and
takes y away:

$$ 5 - y $$

"5 less than y" starts with y: $y - 5$. Ask yourself: what do you
start with?

```check
(choice
  (ask "Which is \"subtract 8 from k\"?")
  (right "k - 8")
  (wrong "8 - k" "8 - k starts with 8. \"Subtract 8 from k\" starts with k and takes 8 away.")
  (wrong "8k" "8k is 8 times k. The words say subtract.")
  (hint "You take 8 away from k."))
```

---

## Groups in parentheses

"3 times the sum of n and 2" multiplies the whole sum by 3. Put the
sum in parentheses:

$$ 3(n + 2) $$

A number right before parentheses multiplies them, so $3(n + 2)$
stands for $3 * (n + 2)$. Without parentheses, $3n + 2$ multiplies
only n.

```figure
(m6p3-tape 30 70 260 36 3 "n + 2" "3(n + 2)")
(m6p3-tape 30 160 180 36 3 "n" "")
(frame 210 160 27 36 'ink 1.5)
(label 223 183 "2" 'small)
(label 120 148 "3n + 2" 'small 'bold)
(caption "n can be any number: not to scale")
```

```check
(choice
  (ask "Which is \"4 times the difference of x and 1\"?")
  (right "4(x - 1)")
  (wrong "4x - 1" "4x - 1 multiplies only x by 4. The words multiply the whole difference: 4(x - 1).")
  (wrong "4 - (x - 1)" "\"Times\" asks you to multiply, not subtract.")
  (hint "Find the difference first, in parentheses."))
```

---

## Worked example

```example
(example
  (problem "Write \"half of the sum of a and 10\" as an expression.")
  (step "The sum of a and 10 is $a + 10$.")
  (step "Half of it is the sum divided by 2.")
  (step "Keep the sum together with parentheses.")
  (answer "$(a + 10) ÷ 2$, also written $(a + 10)/2$"))
```

Now you write one. Type it with no times sign, such as 5n.

```check
(text
  (ask "Write \"7 more than the product of 2 and n\".")
  (accept "2n+7") (accept "2n + 7") (accept "7+2n") (accept "7 + 2n")
  (accept "2*n+7") (accept "2 * n + 7")
  (wrong-if "2(n+7)" "2(n + 7) is 2 times the sum. Here 7 is added after the product: 2n + 7.")
  (wrong-if "2(n + 7)" "2(n + 7) is 2 times the sum. Here 7 is added after the product: 2n + 7.")
  (hint "The product of 2 and n is 2n.")
  (hint "7 more than it: add 7."))
```

---

## Practice

```check
(text
  (ask "Write \"subtract y from 5\".")
  (accept "5-y") (accept "5 - y")
  (wrong-if "y-5" "y - 5 subtracts 5 from y. Start with 5 and take y away.")
  (wrong-if "y - 5" "y - 5 subtracts 5 from y. Start with 5 and take y away.")
  (hint "What do you start with?"))
```

```check
(text
  (ask "Write \"3 times the sum of n and 2\".")
  (accept "3(n+2)") (accept "3(n + 2)") (accept "3(2+n)") (accept "3(2 + n)")
  (accept "3*(n+2)") (accept "3 * (n + 2)") (accept "(n+2)3") (accept "(n + 2)3")
  (wrong-if "3n+2" "3n + 2 multiplies only n by 3. The whole sum is multiplied: put it in parentheses.")
  (wrong-if "3n + 2" "3n + 2 multiplies only n by 3. The whole sum is multiplied: put it in parentheses.")
  (hint "The sum of n and 2 is n + 2.")
  (hint "3 times all of it: 3( ... )."))
```

---

```check
(choice
  (ask "Which is \"the quotient of m and 6\"?")
  (right "m ÷ 6")
  (wrong "6 ÷ m" "The quotient of m and 6 divides m by 6, in that order.")
  (wrong "6m" "6m is a product. A quotient comes from dividing.")
  (hint "Quotient: divide the first by the second."))
```

```check
(choice
  (ask "Which words fit the expression 10 - 2x?")
  (right "10 minus twice x")
  (wrong "2 times the difference of 10 and x" "That is 2(10 - x). In 10 - 2x, only x is doubled, then taken from 10.")
  (wrong "twice x minus 10" "That is 2x - 10. Here you start with 10.")
  (hint "What do you start with? What is taken away?"))
```

So: an algebraic expression records operations on numbers and variables, with parentheses around a part that is done first.

# Lecture

## From words to symbols

Last time, you read n plus 4 in words, as "4 more than n".

Now you go the other way. You hear words about a number, and you write
them with a variable.

What you write is called an algebraic expression. It is an expression
with at least one variable, such as n plus 4, or 3n.

An expression with numbers only, such as 3 times 4, is a numerical
expression. And if it has an equal sign, it is an equation, not an
expression.

```figure
(still
  (text 160 45 "4 more than n" 'centre 'body)
  (arrow 160 55 160 75 'ink 1.5)
  (math 160 95 "n + 4"))
(if (>= (said) 2)
  (begin
    (text 90 140 "algebraic" 'centre 'small 'bold)
    (text 90 170 "n + 4     3n" 'centre 'body)))
(if (>= (said) 3)
  (begin
    (text 230 140 "numerical" 'centre 'small 'bold)
    (math 230 165 "3 * 4")
    (text 160 205 "2w + 1 = 7 is an equation" 'centre 'small)))
```

---

## Word clues

Some words tell you which operation to use. A sum comes from adding. A
difference comes from subtracting.

A product comes from multiplying. And a quotient comes from dividing.

So the sum of n and 6 is n plus 6. The product of 4 and x is 4x. The
quotient of y and 2 is y divided by 2.

Other words are clues too: "more than", "less than", "times" and "half
of". Listen for them.

```figure
(still
  (m6p3-table 50 40 110 110 '(("sum" "add") ("difference" "subtract"))))
(if (>= (said) 1)
  (m6p3-table 50 88 110 110 '(("product" "multiply") ("quotient" "divide"))))
(if (>= (said) 2)
  (begin
    (math 70 170 "n + 6")
    (math 160 170 "4x")
    (math 250 170 "y ÷ 2")))
(if (>= (said) 3) (text 160 210 "more than, less than, times, half of" 'centre 'small))
```

---

## Subtract from

Now listen to this: subtract y from 5. Which number comes first?

Ask yourself what you start with. You start with 5. Then you take y
away. So you write 5 minus y.

The words say y first, but the expression starts with 5. That is why
subtracting needs care.

```figure
(still
  (text 160 40 "subtract y from 5" 'centre 'body 'bold)
  (text 300 68 "not to scale" 'right 'small)
  (frame 40 80 240 34 'ink 1.5)
  (label 120 102 "5" 'body 'bold))
(if (>= (said) 1)
  (begin
    (frame 200 80 80 34 'ink 3)
    (label 240 102 "y" 'body 'bold)
    (text 240 134 "take away" 'centre 'small)
    (math 160 170 "5 - y" 28)))
(if (>= (said) 2) (text 160 208 "start with 5" 'centre 'small 'bold))
```

---

## Less than

Here is a trap. "5 less than y" is not 5 minus y.

Try it with y equal to 12. 5 less than 12 is 7. And 12 minus 5 is
also 7. So 5 less than y is y minus 5.

With "less than", you start with the number that comes after the
words. "More than" works the same way: 9 more than t is t plus 9.

For adding, the order does not change the answer, so 9 plus t is fine
too. For subtracting and dividing, the order matters.

```figure
(still
  (text 160 40 "5 less than y" 'centre 'body 'bold)
  (text 160 80 "not  5 - y" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 115 "y = 12:  12 - 5 = 7" 'centre 'body)
    (text 160 152 "y - 5" 'centre 'big 'bold)))
(if (>= (said) 2) (text 160 185 "9 more than t:  t + 9" 'centre 'body))
(if (>= (said) 3) (text 160 212 "order matters: subtract, divide" 'centre 'small 'bold))
```

---

## A group in parentheses

Now a longer one: 3 times the sum of n and 2.

The sum of n and 2 is one group, n plus 2. You need 3 of that whole
group. So you put the sum in parentheses, and write 3 in front.

A number right before parentheses multiplies everything inside them.
So 3, parentheses, n plus 2, stands for 3 times the whole sum.

```figure
(still
  (text 160 40 "3 times the sum of n and 2" 'centre 'body 'bold)
  (text 160 208 "n can be any number: not to scale" 'centre 'small))
(if (>= (said) 1) (m6p3-tape 30 80 260 36 3 "n + 2" "3(n + 2)"))
(if (>= (said) 2) (math 160 160 "3(n + 2) = 3 * (n + 2)"))
```

---

## With or without parentheses

What if you leave the parentheses out? Then you get 3n plus 2. That
multiplies only n by 3, and adds 2 at the end.

Try n equal to 4. In 3 times the sum, n plus 2 is 6, and 3 times 6
is 18.

In 3n plus 2, 3 times 4 is 12, and then you add 2 to get 14. The
answers are different, so the expressions are different.

A calculator works the same way. Type 3 times 4 plus 2, and it
shows 14. To get 18, you must type the parentheses.

```figure
(still
  (m6p3-tape 30 60 260 30 3 "n + 2" "3(n + 2)")
  (m6p3-tape 30 125 180 30 3 "n" "")
  (frame 210 125 27 30 'ink 1.5)
  (label 223 145 "2" 'small)
  (text 120 115 "3n + 2" 'centre 'small 'bold)
  (text 300 115 "not to scale" 'right 'small))
(if (>= (said) 1) (text 160 180 "n = 4:  3(4 + 2) = 18" 'centre 'body))
(if (>= (said) 2) (text 160 205 "n = 4:  3n + 2 = 12 + 2 = 14" 'centre 'body))
```

---

## An example, slowly

Write this as an expression: half of the sum of a and 10.

First, find the group. The sum of a and 10 is a plus 10.

Half of it is the sum divided by 2. Keep the sum together in
parentheses: a plus 10, in parentheses, divided by 2.

Check it with a equal to 6. Then a plus 10 is 16, and half of 16
is 8. Without the parentheses, you would get 6 plus 5, which is 11.
Only the 10 was halved.

```figure
(still (text 160 40 "half of the sum of a and 10" 'centre 'body 'bold))
(if (>= (said) 1) (math 160 80 "a + 10"))
(if (>= (said) 2) (math 160 125 "(a + 10) ÷ 2" 24))
(if (>= (said) 3)
  (begin
    (math 160 168 "(6 + 10) ÷ 2 = 8")
    (text 160 208 "no parentheses: 6 + 5 = 11" 'centre 'small)))
```

---

## When the group is not needed

Try one more: 7 more than the product of 2 and n.

The product of 2 and n is 2n. Then 7 more than that is 2n plus 7.

Here the 7 is added after you multiply, so you need no parentheses.
With 2, parentheses, n plus 7, you would double the 7 as well.

```figure
(still (text 160 40 "7 more than the product of 2 and n" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (m6p3-tape 30 90 170 34 2 "n" "2n")
    (frame 200 90 60 34 'ink 1.5)
    (label 230 112 "7" 'small)
    (math 160 160 "2n + 7" 24)
    (text 160 190 "not to scale" 'centre 'small)))
(if (>= (said) 2) (text 160 212 "not 2(n + 7)" 'centre 'small 'bold))
```

---

## Back to words

You can also go from symbols back to words. Take 10 minus 2x.

What do you start with? You start with 10. What is taken away? It is
2x, which is twice x. So you can say "10 minus twice x".

It is not "2 times the difference of 10 and x". That would be 2,
parentheses, 10 minus x. In 10 minus 2x, only x is doubled.

```figure
(still (math 160 60 "10 - 2x" 28))
(if (>= (said) 1)
  (begin
    (text 160 110 "start with 10" 'centre 'body)
    (text 160 135 "take away twice x" 'centre 'body)
    (text 160 165 "10 minus twice x" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 205 "2(10 - x) is different" 'centre 'small))
```

---

## In short

An algebraic expression is an expression with a variable. You write it
from words by finding the operations.

For subtracting and dividing, ask what you start with. Subtract y from
5 is 5 minus y.

When a whole group is multiplied or divided, put it in parentheses: 3
times the sum of n and 2 is 3, parentheses, n plus 2.

Next comes the practice. Now you write some yourself.

```figure
(still (text 160 45 "algebraic expression" 'centre 'big 'bold))
(if (>= (said) 0) (text 160 80 "words to letters and numbers" 'centre 'small))
(if (>= (said) 1) (text 160 120 "subtract y from 5:  5 - y" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 160 "3 times the sum of n and 2:" 'centre 'small)
    (math 160 188 "3(n + 2)")))
```
