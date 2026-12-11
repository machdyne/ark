# Expressions

```lesson
(objective "Tell an expression from an equation, and find the value of a numerical expression with the order of operations, such as 4 + 3 x 5 = 19.")
(standards "5.OA.A.1")
(minutes 20)
(keywords "expression (in math)" "numerical expression")
```

You can tell an expression from an equation, and find the value of an
expression.

An **expression** is numbers joined by operation signs, such as + and
×, with no equal sign. It names a number without saying anything
about it.

- $4 + 3 * 5$ is an expression.
- $4 + 3 * 5 = 19$ is an equation. It says that two things are equal.

An equation has an equal sign. An expression does not.

```check
(choice
  (ask "Which one is an expression?")
  (right "12 - 4 × 2")
  (wrong "12 - 4 × 2 = 4"
    "This has an equal sign, so it is an equation: it says 12 - 4 × 2 and 4 are equal.")
  (wrong "7 + 1 = 8"
    "This has an equal sign. It is an equation, which says 7 + 1 and 8 are equal.")
  (hint "Look for an equal sign."))
```

---

## Numerical expressions

An expression made only of numbers and operation signs is a
**numerical expression**. $18 ÷ 3 + 2$ is a numerical expression. Its
value is the number it names: 8.

Later in math you meet expressions with letters too. In this unit, all
of them are numerical expressions.

```check
(choice
  (ask "What is the value of the numerical expression 10 - 6 + 1?")
  (right "5" (true "10 - 6 + 1 = 5"))
  (wrong "3" (false "10 - 6 + 1 = 3")
    "That adds 6 + 1 first. With only + and -, work from left to right: 10 - 6 = 4, then 4 + 1 = 5.")
  (wrong "10 - 6 + 1 = 5" "That is an equation that gives the value. The value itself is the number 5.")
  (hint "Left to right: 10 - 6 first."))
```

---

## The order of operations

To find the value of an expression, use the order of operations, as
you learned:

- First, what is in parentheses.
- Then multiply and divide, from left to right.
- Then add and subtract, from left to right.

$4 + 3 * 5$: multiply first, 3 × 5 = 15. Then 4 + 15 = 19.

```check
(number
  (ask "What is the value of 4 + 3 × 5?")
  (answer 19) (from "4 + 3 * 5")
  (wrong-if 35 "35 is 7 × 5: that adds first. Multiply first: 3 × 5 = 15, then 4 + 15.")
  (hint "Multiply first: 3 × 5."))
```

---

## Worked example

```example
(example
  (problem "Find the value of 20 - 12 ÷ 4 + 1.")
  (step "Divide first: 12 ÷ 4 = 3.")
  (step "Now 20 - 3 + 1. Left to right: 20 - 3 = 17.")
  (step "17 + 1 = 18.")
  (answer "The value is 18."))
```

```example
(example
  (problem "Find the value of 6 × 2 + 8 ÷ 4.")
  (step "Multiply and divide first: 6 × 2 = 12, and 8 ÷ 4 = 2.")
  (step (number (ask "12 + 2 = ?") (answer 14) (from "6 * 2 + 8 ÷ 4")
    (wrong-if 5 "That works left to right without the rule: 12 + 8 = 20, 20 ÷ 4 = 5. Divide 8 ÷ 4 first.")))
  (answer "The value is 14."))
```

---

## Practice

```check
(number
  (ask "What is the value of 30 - 4 × 6?")
  (answer 6) (from "30 - 4 * 6")
  (wrong-if 156 "That subtracts first: 26 × 6. Multiply first: 4 × 6 = 24, then 30 - 24.")
  (hint "4 × 6 first."))
```

```check
(number
  (ask "What is the value of 2.5 + 3 × 1.5?")
  (answer 7) (from "2.5 + 3 * 1.5")
  (wrong-if 8.25 "That adds first: 5.5 × 1.5. Multiply first: 3 × 1.5 = 4.5, then 2.5 + 4.5.")
  (hint "3 × 1.5 = 4.5."))
```

---

```check
(choice
  (ask "Which one is an equation?")
  (right "9 × 3 = 27")
  (wrong "9 × 3"
    "This has no equal sign. It is an expression: it names a number, 27, but says nothing about it.")
  (wrong "9 × 3 + 27"
    "No equal sign: an expression. An equation says two things are equal.")
  (hint "An equation has an equal sign."))
```

```check
(number
  (ask "What is the value of 48 ÷ 6 ÷ 2?")
  (answer 4) (from "48 ÷ 6 ÷ 2")
  (wrong-if 16 "That divides 6 ÷ 2 first. Go from left to right: 48 ÷ 6 = 8, then 8 ÷ 2 = 4.")
  (hint "Left to right: 48 ÷ 6 first."))
```

So: an expression names a number and has no equal sign; you find its value with the order of operations.

# Lecture

## Names for numbers

A number can have many names. Twelve, a dozen, and 10 plus 2 all name
the same number.

In math, a name like 10 plus 2 is called an expression. It is numbers
joined by signs such as plus, minus, times and divide.

An expression has no equal sign. It names a number, but it does not
say anything about it.

```figure
(still (text 160 40 "names for 12" 'centre 'body 'bold))
(text 160 85 "twelve     a dozen" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 160 125 "10 + 2" 'centre 'big 'bold)
    (text 160 145 "an expression" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "no equal sign" 'centre 'body))
```

---

## Expression or equation?

Here are two lines. The first is four plus three times five.

The second is the same, but with "equals 19" at the end. That makes it
an equation.

An equation is like a full sentence. It says that two things are
equal. An expression is more like a name, all by itself.

So look for the equal sign. If it has one, it is an equation. If not,
it is an expression.

```figure
(still
  (text 60 80 "4 + 3 × 5" 'left 'big 'bold)
  (text 60 140 "4 + 3 × 5 = 19" 'left 'big 'bold))
(if (>= (said) 0) (text 220 80 "expression" 'left 'small))
(if (>= (said) 1)
  (begin
    (text 220 140 "equation" 'left 'small)
    (frame 156 120 18 26 'ink 2)))
(if (>= (said) 2) (text 160 190 "an equation says: these are equal" 'centre 'small))
(if (>= (said) 3) (text 160 220 "look for the = sign" 'centre 'body 'bold))
```

---

## Numerical expressions

An expression made of only numbers and signs is a numerical
expression. Later you will meet expressions with letters, but not yet.

Every numerical expression has a value: the number it names.

For example, 18 divided by 3, plus 2, has the value 8. Divide first to
get 6, then add 2.

```figure
(still (text 160 50 "18 ÷ 3 + 2" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 90 "its value: the number it names" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 135 "6 + 2" 'centre 'big)
    (text 160 180 "8" 'centre 'big 'bold)))
```

---

## Two answers?

Now find the value of four plus three times five. Two friends try it.

One adds first. 4 and 3 make 7, and 7 times 5 is 35.

The other multiplies first. 3 times 5 is 15, and 4 plus 15 is 19.

They cannot both be right! An expression must name just one number. So
everyone follows the same rule.

```figure
(still (text 160 36 "4 + 3 × 5" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 80 80 "add first" 'centre 'small)
    (text 80 110 "7 × 5" 'centre 'body)
    (text 80 140 "35" 'centre 'big)))
(if (>= (said) 2)
  (begin
    (text 240 80 "multiply first" 'centre 'small)
    (text 240 110 "4 + 15" 'centre 'body)
    (text 240 140 "19" 'centre 'big)))
(if (>= (said) 3) (text 160 200 "one rule for everyone" 'centre 'body 'bold))
```

---

## The order of operations

The rule is called the order of operations.

First, work out anything in parentheses.

Next, multiply and divide, going from left to right.

Last, add and subtract, going from left to right.

```figure
(still (text 160 36 "the order of operations" 'centre 'body 'bold))
(if (>= (said) 1) (text 40 85 "1  ( ) parentheses" 'left 'body))
(if (>= (said) 2) (text 40 125 "2  × and ÷, left to right" 'left 'body))
(if (>= (said) 3) (text 40 165 "3  + and -, left to right" 'left 'body))
```

---

## Step by step

So, back to four plus three times five. There are no parentheses.

Multiply first. 3 times 5 is 15. Now the expression is 4 plus 15.

Then add: 4 plus 15 is 19.

So $4 + 3 * 5 = 19$.

```say
(say "So four plus three times five equals nineteen.")
```

```figure
(still (text 160 50 "4 + 3 × 5" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (frame 152 30 56 28 'ink 2)
    (text 160 100 "4 + 15" 'centre 'big)))
(if (>= (said) 2) (text 160 150 "19" 'centre 'big 'bold))
(if (>= (said) 3) (text 160 205 "4 + 3 × 5 = 19" 'centre 'body 'bold))
```

---

## Left to right

When an expression has only plus and minus, go from left to right. Try
ten minus six, plus one.

Ten minus 6 is 4. Then 4 plus 1 is 5.

A common slip is to add the 6 and the 1 first. That gives 10 minus 7,
which is 3. That is not the value. Left to right gives 5.

```figure
(still (text 160 50 "10 - 6 + 1" 'centre 'big 'bold))
(arrow 90 68 230 68 'ink 1.5)
(if (>= (said) 1)
  (begin
    (text 160 105 "4 + 1" 'centre 'big)
    (text 160 140 "5" 'centre 'big 'bold)))
(if (>= (said) 2) (text 160 185 "not 10 - 7 = 3" 'centre 'body))
```

---

## An example, slowly

Let us find the value of 20 minus 12 divided by 4, plus 1.

There are no parentheses. So divide first: 12 divided by 4 is 3.

Now it is 20 minus 3, plus 1. Only minus and plus are left, so go left
to right.

Twenty minus 3 is 17. Then 17 plus 1 is 18. The value is 18.

```figure
(still (text 160 40 "20 - 12 ÷ 4 + 1" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 80 "12 ÷ 4 = 3" 'centre 'body))
(if (>= (said) 2) (text 160 120 "20 - 3 + 1" 'centre 'big))
(if (>= (said) 3)
  (begin
    (text 160 160 "17 + 1" 'centre 'big)
    (text 160 205 "18" 'centre 'big 'bold)))
```

---

## At the shop

Why multiply first? Think about a shop. You buy a pen for 4 dollars,
and 3 notebooks at 5 dollars each.

The notebooks cost 3 times 5, which is 15 dollars. Add the pen, and the
total is 19 dollars.

That is four plus three times five. The rule matches what really
happens: the times part is worked out first.

```figure
(still
  (frame 30 40 50 60 'ink 1.5)
  (text 55 120 "$4" 'centre 'body 'bold)
  (for-range 0 3 (lambda (i) (frame (+ 130 (* 55 i)) 40 45 60 'ink 1.5)))
  (text 210 120 "3 × $5" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 165 "4 + 15 = 19 dollars" 'centre 'body))
(if (>= (said) 2) (text 160 205 "4 + 3 × 5 = 19" 'centre 'big 'bold))
```

---

## In short

An expression names a number. It has no equal sign. An equation has
one.

To find the value, use the order of operations: parentheses, then
times and divide, then plus and minus.

Work left to right inside each step.

```figure
(still (text 160 40 "expression: no = sign" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 90 "( ) first" 'centre 'body)
    (text 160 115 "then × and ÷" 'centre 'body)
    (text 160 140 "then + and -" 'centre 'body)))
(if (>= (said) 2) (text 160 185 "left to right in each step" 'centre 'body 'bold))
```
