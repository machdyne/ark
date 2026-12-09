# Reciprocals

```lesson
(objective "Find the reciprocal of a fraction, a whole number and a mixed number, and show that a number times its reciprocal is 1.")
(standards "6.NS.A.1")
(minutes 20)
(keywords "reciprocal")
```

Every number except 0 has a partner that multiplies with it to make 1.

$$ (3/4) * (4/3) = 12/12 = 1 $$

The **reciprocal** of a number is the number you multiply it by to get 1. The reciprocal of 3/4 is 4/3. For a fraction, the numerator and the denominator change places.

```check
(fraction
  (ask "What is the reciprocal of 2/5?")
  (answer 5 2) (equivalent) (true "(2/5) * (5/2) = 1")
  (wrong-if (2 5) "That is 2/5 itself. (2/5) x (2/5) = 4/25, not 1. Put the 5 on top and the 2 below.")
  (hint "Which fraction times 2/5 gives 10/10?"))
```

---

## Whole numbers

A whole number is a fraction with denominator 1: $6 = 6/1$. So the reciprocal of 6 is 1/6:

$$ 6 * (1/6) = 6/6 = 1 $$

And the reciprocal of a unit fraction is a whole number: the reciprocal of 1/7 is 7.

```check
(fraction
  (ask "What is the reciprocal of 8?")
  (answer 1 8) (equivalent) (true "8 * (1/8) = 1")
  (wrong-if (8 1) "That is 8 itself. 8 x 8 = 64. Which number times 8 is 1?")
  (hint "Write 8 as 8/1."))
```

```check
(number
  (ask "What is the reciprocal of" (math "1/7") "?")
  (answer 7) (from "1 ÷ (1/7)") (true "(1/7) * 7 = 1")
  (wrong-if 0.1428571429 "That is 1/7 itself. (1/7) x (1/7) = 1/49, not 1.")
  (hint "7 sevenths make 1."))
```

---

## Mixed numbers

First write a mixed number as a fraction greater than 1. Then find the reciprocal of that fraction.

$$ 2 1/2 = 5/2 $$

So the reciprocal of $2 1/2$ is 2/5. Check: $(5/2) * (2/5) = 10/10 = 1$.

```check
(fraction
  (ask "What is the reciprocal of" (math "1 1/3") "?")
  (answer 3 4) (equivalent) (true "(4/3) * (3/4) = 1")
  (wrong-if (4 1) "That changes only the fraction part: 1 and 3/1. Write 1 1/3 as 4/3 first.")
  (wrong-if (4 3) "4/3 is 1 1/3 itself. Its reciprocal has the 3 on top: 3/4.")
  (hint "1 1/3 = 4/3."))
```

---

## A number times its reciprocal

A fraction a/b times b/a (a and b not 0) has the same numerator and denominator:

$$ (a/b) * (b/a) = (a * b)/(b * a) = 1 $$

1 is its own reciprocal, since $1 * 1 = 1$.

```check
(choice
  (ask "Which product is 1?")
  (right "(5/8) x (8/5)" (true "(5/8) * (8/5) = 1"))
  (wrong "(5/8) x (5/8)" (false "(5/8) * (5/8) = 1")
    "That is 25/64. To make 1, the numerator and denominator must change places: 8/5.")
  (wrong "(5/8) x (3/8)" (false "(5/8) * (3/8) = 1")
    "5/8 + 3/8 = 1, but that is adding. (5/8) x (3/8) = 15/64.")
  (hint "Which product has the same number on top and below?"))
```

---

## 0 has no reciprocal

0 times any number is 0, never 1. So 0 has no reciprocal.

That is also why you cannot divide by 0. $6 ÷ 2 = 3$ because $3 * 2 = 6$. For $6 ÷ 0$, you would need a number that times 0 makes 6. There is none.

```check
(choice
  (ask "What is the reciprocal of 0?")
  (right "0 has no reciprocal")
  (wrong "0"
    "0 x 0 = 0, not 1. No number times 0 makes 1, so 0 has no reciprocal.")
  (wrong "1"
    "0 x 1 = 0, not 1. Every number times 0 is 0.")
  (hint "What is 0 times any number?"))
```

---

## Worked example

```example
(example
  (problem "Find the reciprocal of 3 2/5.")
  (step "Write it as a fraction: 3 2/5 = 15/5 + 2/5 = 17/5.")
  (step "The reciprocal of 17/5 is 5/17.")
  (step "Check: (17/5) x (5/17) = 85/85 = 1.")
  (answer "The reciprocal of 3 2/5 is 5/17."))
```

```check
(fraction
  (ask "Now you: what is the reciprocal of" (math "2 3/4") "?")
  (answer 4 11) (equivalent) (true "(11/4) * (4/11) = 1")
  (wrong-if (4 3) "That uses only the fraction part. 2 3/4 = 11/4, so its reciprocal is 4/11.")
  (wrong-if (11 4) "11/4 is 2 3/4 itself. Its reciprocal has the 4 on top.")
  (hint "2 3/4 = 8/4 + 3/4 = 11/4."))
```

---

## Practice

```check
(fraction
  (ask "What is the reciprocal of 9/4?")
  (answer 4 9) (equivalent) (true "(9/4) * (4/9) = 1")
  (wrong-if (9 4) "That is 9/4 itself. Put the 4 on top.")
  (hint "Numerator and denominator change places."))
```

```check
(fraction
  (ask "What is the reciprocal of 10?")
  (answer 1 10) (equivalent) (true "10 * (1/10) = 1")
  (wrong-if (10 1) "That is 10 itself. Which number times 10 is 1?")
  (hint "10 = 10/1."))
```

---

```check
(fraction
  (ask "What is the reciprocal of" (math "3 3/4") "?")
  (answer 4 15) (equivalent) (true "(15/4) * (4/15) = 1")
  (wrong-if (4 3) "That uses only 3/4. Write 3 3/4 as 15/4 first.")
  (hint "3 3/4 = 12/4 + 3/4 = 15/4."))
```

```check
(choice
  (ask "Which number is its own reciprocal?")
  (right "1" (true "1 * 1 = 1"))
  (wrong "0" "0 x 0 = 0, not 1. 0 has no reciprocal at all.")
  (wrong "1/2" (false "(1/2) * (1/2) = 1") "(1/2) x (1/2) = 1/4. The reciprocal of 1/2 is 2.")
  (hint "Which number times itself is 1?"))
```

The reciprocal of a number other than 0 is the number that multiplies with it to make 1.
