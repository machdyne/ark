# A part as one quantity

```lesson
(objective "View part of an expression as a single quantity, such as 2(8 + 7) as a product of two factors and (8 + 7) as one factor that is also a sum of two terms.")
(standards "6.EE.A.2b")
(minutes 20)
```

You can look at a group in parentheses as one single quantity, and
also as the parts inside it.

Look at $2(8 + 7)$. From outside, it is a product of 2 factors: 2 and
$(8 + 7)$.

Inside, $(8 + 7)$ is a sum of 2 terms, 8 and 7. It is one factor and a
sum at the same time.

```figure
(m6p3-tape 40 80 240 40 2 "8 + 7" "2(8 + 7) = 30")
(label 160 160 "each part: 8 + 7 = 15" 'body 'bold)
(caption "2 copies of the one quantity 8 + 7")
```

```check
(choice
  (ask "How can you describe" (math "2(8 + 7)") "?")
  (right "a product of 2 and the sum 8 + 7")
  (wrong "a sum of 2, 8 and 7" "The 2 is not added. It multiplies the whole group (8 + 7).")
  (wrong "a product of 3 factors: 2, 8 and 7" "8 and 7 are added inside the parentheses, so the group is one factor.")
  (hint "What does the 2 do to the parentheses?"))
```

---

## One quantity, many sizes

You can reason about a group without working it out. In $3(x + 2)$,
the group $(x + 2)$ is one quantity. The expression is 3 times that
quantity, whatever x is.

```check
(number
  (ask "Suppose x + 2 is 10. What is 3(x + 2)?")
  (answer 30) (from "3 * 10")
  (wrong-if 13 "13 is 3 + 10. 3(x + 2) is 3 times the quantity x + 2.")
  (wrong-if 32 "32 is 3 · 10 + 2: that puts 10 in place of x. But 10 is the whole group x + 2, so 3 times it is 30.")
  (hint "3 times the group."))
```

---

## Groups inside sums

In $5(n + 1) - 3$, the whole expression is a difference of 2 terms.
The first term, $5(n + 1)$, is a product. Inside it, $(n + 1)$ is a
sum.

```check
(choice
  (ask "What is the first term of" (math "5(n + 1) - 3") "?")
  (right "5(n + 1)")
  (wrong "5" "5 is a factor of the first term, not the whole term. The term is the product 5(n + 1).")
  (wrong "n + 1" "n + 1 is a factor of the first term. The term is the product 5(n + 1).")
  (hint "Split the expression at the minus sign outside the parentheses."))
```

---

## Worked example

```example
(example
  (problem "Describe $(a + 6) ÷ 2$.")
  (step "The last operation is dividing by 2, so it is a quotient.")
  (step "The group $(a + 6)$ is divided as one quantity.")
  (step "Inside the group, $a + 6$ is a sum of 2 terms.")
  (answer "A quotient: the sum a + 6 divided by 2, which is half of the sum."))
```

Now you finish one: $4(y - 2)$.

```check
(choice
  (ask "Which describes" (math "4(y - 2)") "?")
  (right "a product of 4 and the difference y - 2")
  (wrong "a difference of 4y and 2" "That is 4y - 2. Here the 4 multiplies the whole group (y - 2).")
  (wrong "a sum of 4 and y - 2" "There is no + between 4 and the parentheses. A number before parentheses multiplies.")
  (hint "What does the 4 do?"))
```

---

## Practice

```check
(number
  (ask "Evaluate" (math "2(8 + 7)") ".")
  (answer 30) (from "2 * (8 + 7)")
  (wrong-if 23 "23 is 2 · 8 + 7. The 2 multiplies the whole group: 2 · 15.")
  (wrong-if 17 "17 is 2 + 8 + 7. The 2 multiplies.")
  (hint "8 + 7 = 15 first."))
```

```check
(choice
  (ask "In" (math "6 + 3(k + 4)") ", how many terms are there?")
  (right "2: 6 and 3(k + 4)")
  (wrong "3: 6, 3 and k + 4" "3 and (k + 4) are multiplied, so together they are one term.")
  (wrong "4: 6, 3, k and 4" "Only the + outside the parentheses splits terms. Inside, k + 4 is part of one factor.")
  (hint "Look only at the + signs outside the parentheses."))
```

---

```check
(choice
  (ask "Without evaluating: how does 10(25 + 13) compare with 25 + 13?")
  (right "It is 10 times as large.")
  (wrong "It is 10 more." "10(25 + 13) multiplies the sum by 10. It does not add 10.")
  (wrong "It is the same." "The group 25 + 13 is multiplied by 10, so the value changes.")
  (hint "What does the 10 do to the group?"))
```

So: a group in parentheses can be one factor or one term, and also a sum or difference of the terms inside it.
