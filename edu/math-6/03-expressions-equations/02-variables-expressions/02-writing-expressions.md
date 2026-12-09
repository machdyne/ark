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
