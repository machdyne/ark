# Dividing with common denominators

```lesson
(objective "Divide fractions by writing them with a common denominator and dividing the numerators, such as (3/4) ÷ (1/2) = (3/4) ÷ (2/4) = 3/2, and explain the 1/2 of a group in the answer.")
(standards "6.NS.A.1")
(minutes 25)
```

You can divide fractions by giving them the same denominator and then dividing the numerators.

When the denominators are the same, the parts are the same size. Then you only count parts. $(6/8) ÷ (2/8)$ asks: how many groups of 2 eighths fit in 6 eighths? It works like 6 apples in groups of 2 apples.

$$ (6/8) ÷ (2/8) = 6 ÷ 2 = 3 $$

```check
(number
  (ask "Find" (math "(9/10) ÷ (3/10)") ".")
  (answer 3) (from "(9/10) ÷ (3/10)") (true "(9/10) ÷ (3/10) = 9 ÷ 3")
  (wrong-if 0.27 "That is (9/10) x (3/10). With the same denominator, count groups: 9 tenths in groups of 3 tenths.")
  (wrong-if 0.3 "3/10 is the group size, not the number of groups. 9 ÷ 3 groups fit.")
  (hint "9 tenths in groups of 3 tenths."))
```

---

## Different denominators

When the denominators are different, first write both fractions with a common denominator. The product of the denominators always works. The least common multiple of the denominators gives the smallest one.

$$ (3/4) ÷ (1/2) = (3/4) ÷ (2/4) $$

Now count fourths: how many groups of 2 fourths fit in 3 fourths? That is $3 ÷ 2$.

```check
(choice
  (ask "Which division has the same quotient as" (math "(2/3) ÷ (1/4)") "?")
  (right "(8/12) ÷ (3/12)" (true "(2/3) ÷ (1/4) = (8/12) ÷ (3/12)"))
  (wrong "(2/12) ÷ (1/12)" (false "(2/3) ÷ (1/4) = (2/12) ÷ (1/12)")
    "Only the denominators were changed. To keep each fraction the same size, multiply its numerator by the same number: 2/3 = 8/12.")
  (wrong "(2/7) ÷ (1/7)" (false "(2/3) ÷ (1/4) = (2/7) ÷ (1/7)")
    "Adding the denominators does not give a common denominator. 3 and 4 are both factors of 12, so use twelfths.")
  (hint "3 and 4 are both factors of 12."))
```

---

## Half of a group

$3 ÷ 2 = 3/2 = 1 1/2$. So $(3/4) ÷ (1/2) = 1 1/2$. What is the 1/2?

One group of 2/4 fits in 3/4, and 1/4 is left. That 1/4 is half of a group of 2/4. So 1 1/2 groups fit.

```figure
(frac-bar-at 40 30 240 26 4 3 'warm)
(text 290 48 "3/4" 'left 'small)
(m6p2-fit 40 90 240 1 4 3 2)
(text 290 108 "2/4s" 'left 'small)
(caption "1 group of 2/4, and half of another")
```

```check
(choice
  (ask "In" (math "(3/4) ÷ (1/2) = 1 1/2") ", what does the 1/2 stand for?")
  (right "Half of a group of 1/2 is left over")
  (wrong "1/2 of a whole is left over"
    "Only 1/4 of the whole is left over. That 1/4 is half of a group of 1/2, so the answer says 1/2 of a group.")
  (wrong "The divisor, 1/2"
    "The quotient counts groups. 1 1/2 says one full group of 1/2 and half of another group.")
  (hint "The answer counts groups of 1/2."))
```

---

## The rule

With a common denominator n, divide the numerators:

$$ (a/n) ÷ (b/n) = a ÷ b = a/b $$

$(5/6) ÷ (2/3) = (5/6) ÷ (4/6) = 5 ÷ 4 = 5/4$, which is $1 1/4$ groups.

```check
(fraction
  (ask "Find" (math "(5/6) ÷ (1/3)") ". Write 1/3 in sixths first.")
  (answer 5 2) (equivalent) (true "(5/6) ÷ (1/3) = 5/2")
  (wrong-if (5 18) "That is (5/6) x (1/3). With sixths, 1/3 = 2/6, so divide 5 by 2.")
  (wrong-if (5 1) "1/3 is 2/6, not 1/6. Divide 5 sixths by 2 sixths: 5/2.")
  (hint "1/3 = 2/6.")
  (hint "5 ÷ 2 = 5/2."))
```

---

## Worked example

```example
(example
  (problem "Find (2/3) ÷ (3/4).")
  (step "A common denominator of 3 and 4 is 12.")
  (step "2/3 = 8/12 and 3/4 = 9/12.")
  (step "(8/12) ÷ (9/12) = 8 ÷ 9 = 8/9.")
  (step "Less than one group of 3/4 fits in 2/3: 8/9 of a group.")
  (answer "(2/3) ÷ (3/4) = 8/9"))
```

```check
(fraction
  (ask "Now you: find" (math "(1/2) ÷ (2/3)") ". Use sixths.")
  (answer 3 4) (equivalent) (true "(1/2) ÷ (2/3) = 3/4")
  (wrong-if (4 3) "That divides 4 by 3. The dividend is 1/2 = 3/6 and the divisor 2/3 = 4/6, so 3 ÷ 4.")
  (wrong-if (1 3) "That is (1/2) x (2/3). In sixths, divide the numerators: 3 ÷ 4.")
  (hint "1/2 = 3/6 and 2/3 = 4/6."))
```

---

## Practice

```check
(number
  (ask "Find" (math "(3/5) ÷ (3/10)") ".")
  (answer 2) (from "(3/5) ÷ (3/10)") (true "(6/10) ÷ (3/10) = 6 ÷ 3")
  (wrong-if 1 "The numerators are both 3, but fifths and tenths are different sizes. 3/5 = 6/10.")
  (hint "3/5 = 6/10."))
```

```check
(fraction
  (ask "Find" (math "(7/8) ÷ (1/4)") ".")
  (answer 7 2) (equivalent) (true "(7/8) ÷ (1/4) = 7/2")
  (wrong-if (7 32) "That is (7/8) x (1/4). Write 1/4 as 2/8 and divide 7 by 2.")
  (wrong-if (7 1) "1/4 is 2/8, not 1/8. 7 eighths in groups of 2 eighths: 7/2.")
  (hint "1/4 = 2/8."))
```

---

```check
(fraction
  (ask "Find" (math "(1/3) ÷ (1/2)") ".")
  (answer 2 3) (equivalent) (true "(1/3) ÷ (1/2) = 2/3")
  (wrong-if (3 2) "That is (1/2) ÷ (1/3), the other way round. 1/3 = 2/6 is the dividend, 1/2 = 3/6 the divisor: 2 ÷ 3.")
  (hint "1/3 = 2/6 and 1/2 = 3/6."))
```

```check
(choice
  (ask "Lin finds" (math "(7/8) ÷ (1/4) = 3 1/2") ". What is the 1/2?")
  (right "Half of a group of 1/4: 1/8 is left after 3 groups" (true "(7/8) - 3 * (1/4) = 1/8"))
  (wrong "1/2 of a whole is left after 3 groups" (false "(7/8) - 3 * (1/4) = 1/2")
    "3 groups of 1/4 make 6/8, and 7/8 - 6/8 = 1/8 is left. 1/8 is half of a group of 1/4.")
  (wrong "It is a mistake: the answer must be a whole number"
    "A quotient of fractions can be a mixed number. Here 3 groups fit, and half of another group.")
  (hint "How much is left after 3 groups of 1/4?"))
```

With a common denominator, dividing fractions is dividing the numerators; a fraction in the answer is part of a group.

# Lecture

## Parts of the same size

Last time, you asked how many groups fit. When both fractions have the
same denominator, that question gets easy.

Take six eighths divided by two eighths. The parts are all eighths, so
they are all the same size. You only need to count parts.

6 eighths in groups of 2 eighths is like 6 apples in groups of 2
apples. 3 groups fit.

```figure
(still (text 160 30 "parts of the same size" 'centre 'small 'bold))
(if (>= (said) 1) (m6p2-fit 40 60 240 1 8 6 2))
(if (>= (said) 2) (math 160 170 "(6/8) ÷ (2/8) = 6 ÷ 2 = 3" 18))
```

---

## Different denominators

Most of the time, the denominators are different. Take three fourths
divided by one half.

Fourths and halves are different sizes, so you cannot just count
parts. First, write both fractions with a common denominator.

One half is two fourths. Now the question is: how many groups of 2
fourths fit in 3 fourths? That is 3 divided by 2.

```figure
(still
  (frac-bar-at 40 50 220 24 4 3 'warm)
  (text 270 67 "3/4" 'left 'small))
(define two (>= (said) 2))
(frac-bar-at 40 100 220 24 (if two 4 2) (if two 2 1) 'cool)
(text 270 117 (if two "2/4" "1/2") 'left 'small)
(if (>= (said) 1) (text 160 150 "parts of different sizes" 'centre 'small))
(if (>= (said) 2) (math 160 190 "(3/4) ÷ (2/4) = 3 ÷ 2" 18))
```

---

## Which common denominator?

Which common denominator should you use? The product of the
denominators always works. For five sixths divided by one fourth, 6
times 4 is 24, so twenty-fourths work.

The least common multiple gives the smallest one. The least common
multiple of 6 and 4 is 12. So you can use twelfths: ten twelfths
divided by three twelfths.

Careful: change the numerators too. Five sixths is ten twelfths, not
five twelfths.

```figure
(still (math 160 44 "(5/6) ÷ (1/4)" 20))
(text 160 96 "product: 6 x 4 = 24" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 122 "least common multiple: 12" 'centre 'small 'bold)
    (math 160 158 "(10/12) ÷ (3/12)" 18)))
(if (>= (said) 2) (text 160 206 "5/6 = 10/12, not 5/12" 'centre 'body 'bold))
```

---

## Half of a group

Back to three fourths divided by one half. 3 divided by 2 is three
halves, which is 1 and one half.

So 1 and a half groups fit. But a half of what?

One group of 2 fourths fits in 3 fourths. Then 1 fourth is left over.

That 1 fourth is half of a group of 2 fourths. So the half in the
answer is half of a group, not half of the whole.

```figure
(still
  (frac-bar-at 40 40 240 26 4 3 'warm)
  (text 160 30 "3/4 in groups of 2/4" 'centre 'small 'bold))
(if (>= (said) 2) (m6p2-fit 40 96 240 1 4 3 2))
(if (< (said) 3)
  (math 160 200 "3 ÷ 2 = 3/2 = 1 1/2" 18)
  (text 160 206 "half of a group, not of the whole" 'centre 'small 'bold))
```

---

## The rule

Here is the rule. With a common denominator n, divide the numerators:
$(a/n) ÷ (b/n) = a ÷ b$.

```say
(say "Here is the rule. With a common denominator n, divide the numerators: a over n, divided by b over n, equals a divided by b.")
```

The denominators drop out, because the parts are the same size. You
are only counting parts.

```figure
(math 160 70 "(a/n) ÷ (b/n) = a ÷ b" 24)
(if (>= (said) 1)
  (begin
    (text 160 140 "the same size parts:" 'centre 'small)
    (text 160 164 "just count them" 'centre 'body 'bold)))
```

---

## Less than one group

Sometimes not even one whole group fits. Take three fifths divided by
nine tenths.

In tenths, three fifths is six tenths. So the question is 6 tenths
divided by 9 tenths: 6 divided by 9.

6 divided by 9 is six ninths, which is two thirds. Only two thirds of
a group fits.

That makes sense. A group needs 9 tenths, and you only have 6 of them.

```figure
(still
  (frac-bar-at 60 50 200 24 10 9 'warm)
  (text 268 67 "9/10" 'left 'small))
(text 160 36 "one group: 9/10" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (m6p2-fit 60 100 200 1 10 6 9)
    (text 268 117 "6/10" 'left 'small)))
(if (>= (said) 2) (text 160 190 "6 ÷ 9 = 6/9 = 2/3" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 214 "6 tenths of the 9 a group needs" 'centre 'small))
```

---

## A slip to avoid

Here is a slip. Someone finds two fifths divided by three tenths by
dividing 2 by 3 straight away.

But fifths and tenths are different sizes. The numerators only count
parts when the parts match.

Two fifths is four tenths. So it is 4 divided by 3: four thirds, or 1
and one third groups.

```figure
(still (math 160 44 "(2/5) ÷ (3/10)" 20))
(text 160 96 "2 ÷ 3? no" 'centre 'body)
(if (>= (said) 1) (text 160 126 "fifths and tenths do not match" 'centre 'small))
(if (>= (said) 2) (math 160 176 "(4/10) ÷ (3/10) = 4 ÷ 3 = 4/3" 18))
```

---

## An example, slowly

Now finish five sixths divided by one fourth, slowly.

Use twelfths. Five sixths is ten twelfths, and one fourth is three
twelfths.

Divide the numerators. 10 divided by 3 is ten thirds, which is 3 and
one third.

What is the third? Three groups of 3 twelfths make 9 twelfths. 1
twelfth is left, and that is one third of a group.

Check by multiplying. Ten thirds times one fourth is ten twelfths,
which is five sixths.

```figure
(text 160 34 "(5/6) ÷ (1/4) = ?" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 62 "= (10/12) ÷ (3/12)" 'centre 'body))
(if (>= (said) 2) (text 160 90 "= 10 ÷ 3 = 3 1/3" 'centre 'body 'bold))
(if (>= (said) 3) (m6p2-fit 40 108 240 1 12 10 3))
(if (>= (said) 4) (text 160 206 "check: (10/3) x (1/4) = 10/12 = 5/6" 'centre 'small))
```

---

## In short

To divide fractions, write them with a common denominator.

Then divide the numerators. The parts are the same size, so you only
count them.

A fraction in the answer is part of a group, not part of the whole.

```figure
(still (text 160 50 "a common denominator" 'centre 'big 'bold))
(if (>= (said) 1) (math 160 104 "(a/n) ÷ (b/n) = a ÷ b" 20))
(if (>= (said) 2) (text 160 176 "a fraction left: part of a group" 'centre 'body))
```
