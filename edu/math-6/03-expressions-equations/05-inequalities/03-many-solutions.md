# Infinitely many solutions

```lesson
(objective "Explain why x > 3 has infinitely many solutions, including fractions and decimals such as 3.1 and 3 1/2, and why 3 is not one of them.")
(standards "6.EE.B.8")
(minutes 20)
```

You can see why an inequality such as $x > 3$ has more solutions than
you could ever list.

Every number greater than 3 makes $x > 3$ true: 4, 5, 10 and 1,000,
and also fractions and decimals such as 3.1 and $3 1/2$.

```figure
(m6p3-ineq 30 290 130 0 8 1 3 1)
(dot (nl-x 3.1) 105 'ink)
(text (nl-x 3.1) 95 "3.1" 'centre 'tiny)
(dot (nl-x 3.5) 105 'ink)
(text (nl-x 3.5) 80 "3 1/2" 'centre 'tiny)
(dot (nl-x 5) 105 'ink)
(text (nl-x 5) 95 "5" 'centre 'tiny)
(dot (nl-x 7.25) 105 'ink)
(text (nl-x 7.25) 95 "7.25" 'centre 'tiny)
(caption "Some of the solutions of x > 3, above the line")
```

```check
(choice
  (several)
  (ask "Which are solutions of" (math "x > 3") "? Choose all that are.")
  (right "3.1" (true "3.1 > 3"))
  (right "3 1/2" (true "3 1/2 > 3"))
  (right "100" (true "100 > 3"))
  (wrong "2.9" (false "2.9 > 3") "2.9 is less than 3: it is to the left of 3 on the number line.")
  (hint "Is each number to the right of 3?"))
```

---

## No end to them

Between 3 and 4 alone there are 3.1, 3.01, 3.001, and so on. You can
always find another one.

So $x > 3$ has infinitely many solutions: more than you could ever
list, with no end.

```check
(choice
  (ask "How many solutions does" (math "x > 3") "have?")
  (right "infinitely many")
  (wrong "5, from 4 to 8" "Numbers greater than 8 work too, such as 9 and 50. There is no last one.")
  (wrong "1, the number 4" "4 is one solution, but so are 3.5, 5 and every other number greater than 3.")
  (hint "Is there a greatest number greater than 3?"))
```

---

## 3 is not a solution

For $x = 3$, the inequality says $3 > 3$. But 3 is equal to 3, not
greater. So 3 is not a solution.

On a number line, an open circle at 3 shows that 3 is left out.

```check
(choice
  (ask "Is 3 a solution of" (math "x > 3") "?")
  (right "No: 3 is not greater than 3." (false "3 > 3"))
  (wrong "Yes: it is where the solutions start." "The solutions start just after 3. 3 itself is equal to 3, not greater.")
  (hint "Is 3 > 3 true?"))
```

---

## Worked example

```example
(example
  (problem "Give 3 solutions of $y < 2$, one of them a fraction. Is 2 a solution?")
  (step "Any number less than 2 works: 1, 0, and $1/2$.")
  (step "$1/2 < 2$ is true, so a fraction can be a solution.")
  (step "For $y = 2$: $2 < 2$ is false. So 2 is not a solution.")
  (answer "1, 0 and 1/2 are solutions; 2 is not."))
```

Now you finish one: is 9.99 a solution of $n < 10$?

```check
(choice
  (ask "Is 9.99 a solution of" (math "n < 10") "?")
  (right "Yes: 9.99 is less than 10." (true "9.99 < 10"))
  (wrong "No: it is not a whole number." "The solutions are all numbers less than 10, not only whole numbers, unless a problem says they are counts.")
  (hint "Is 9.99 to the left of 10?"))
```

---

## Practice

```check
(choice
  (several)
  (ask "Which are solutions of" (math "w > 0.5") "? Choose all that are.")
  (right "0.6" (true "0.6 > 0.5"))
  (right "2" (true "2 > 0.5"))
  (wrong "0.5" (false "0.5 > 0.5") "0.5 is equal to 0.5, not greater.")
  (wrong "0.45" (false "0.45 > 0.5") "0.45 is less than 0.50.")
  (hint "Write each with 2 decimal places: 0.60, 0.50, 0.45."))
```

```check
(choice
  (ask "Players must be over 10 years old. If ages are counted in whole years, which ages meet the rule?")
  (right "11, 12, 13, and every whole number after them")
  (wrong "10, 11, 12, ..." "10 is not over 10. The first whole-year age over 10 is 11.")
  (wrong "only 11" "12, 13 and more are also over 10. There is no last one.")
  (hint "Here the values are counts: whole years."))
```

---

```check
(choice
  (ask "Which statement about" (math "x < 5") "is true?")
  (right "It has infinitely many solutions, and 5 is not one of them.")
  (wrong "Its solutions are 0, 1, 2, 3 and 4." "Those are some solutions, but so are 4.5, 2 1/3 and many more.")
  (wrong "5 is its greatest solution." "5 < 5 is false, so 5 is not a solution. There is no greatest one: 4.9, 4.99, 4.999 ...")
  (hint "Think of 4.9, 4.99, 4.999 ..."))
```

So: an inequality such as $x > 3$ has infinitely many solutions, fractions and decimals too, and 3 itself is not one of them.

# Lecture

## How many work?

Last time, you wrote inequalities from words. For a ride, h is greater
than 48, and you saw that many heights work.

Now a closer look, with a simpler one: x is greater than 3. How many
solutions does it have?

Start with whole numbers. 4 works, and so do 5 and 6. So do 10
and 1,000.

```figure
(still (math 160 50 "x > 3" 28))
(if (>= (said) 1) (m6p3-ineq 30 290 130 0 8 1 3 1))
(if (>= (said) 2)
  (begin
    (circle (nl-x 4) 110 4 'ink)
    (circle (nl-x 5) 110 4 'ink)
    (circle (nl-x 6) 110 4 'ink)
    (text 280 92 "10, 1,000 ..." 'right 'small)))
```

---

## Between the whole numbers

But the whole numbers are only the start. Look between 3 and 4.

3 and a half, or 3.5, is greater than 3, so it is a solution. So
are 3.1 and 3.9.

Solutions do not have to be whole numbers. Any number to the right of
3 works, fractions and decimals too.

```figure
(still
  (text 160 40 "between 3 and 4" 'centre 'body 'bold)
  (number-line 30 290 130 3 4 0.1 0.5)
  (circle (nl-x 3) 130 5 'paper)
  (ring (nl-x 3) 130 5 'ink 2))
(if (>= (said) 1)
  (begin
    (circle 56 130 4 'ink)
    (circle 160 130 4 'ink)
    (circle 264 130 4 'ink)
    (text 56 112 "3.1" 'centre 'small)
    (text 160 112 "3 1/2" 'centre 'small)
    (text 264 112 "3.9" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "fractions and decimals too" 'centre 'body 'bold))
```

---

## Closer and closer

Now move closer to 3. 3.1 works. 3.01 is closer, and it works too.

3.001 is closer still, and then 3.0001. You can always put in another
0 and get a new solution.

So there is no smallest solution. However close you get to 3, there is
another one closer.

```figure
(still
  (text 160 40 "closer to 3" 'centre 'body 'bold)
  (text 160 75 "3.1 > 3" 'centre 'body)
  (text 160 100 "3.01 > 3" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 125 "3.001 > 3" 'centre 'body)
    (text 160 150 "3.0001 > 3 ..." 'centre 'body)))
(if (>= (said) 2) (text 160 200 "no smallest solution" 'centre 'body 'bold))
```

---

## No end

There is no largest solution either. 1,000 works, and so do 1,001 and
a million.

So you could never list them all. Toward 3 or away from it, there is
no end.

We say that x greater than 3 has infinitely many solutions: more than
you could ever list, with no end.

```figure
(still
  (m6p3-ineq 30 290 130 0 8 1 3 1)
  (text 280 100 "1,000, 1,001 ..." 'right 'small))
(if (>= (said) 1) (text 160 185 "you can never list them all" 'centre 'body))
(if (>= (said) 2) (text 160 60 "infinitely many" 'centre 'big 'bold))
```

---

## 3 is not one

What about 3 itself? Put 3 in place of x: 3 is greater than 3.

That is false. 3 is equal to 3, not greater. So 3 is not a solution.

That is why the circle at 3 is open. The solutions start just after 3,
but 3 is left out.

```figure
(still (math 160 55 "3 > 3" 28))
(if (>= (said) 1) (text 160 95 "false: 3 is equal to 3" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (m6p3-ineq 30 290 145 0 8 1 3 1)
    (text 160 200 "open circle: 3 is left out" 'centre 'small 'bold)))
```

---

## Less than works the same

Less than works the same way. Take y is less than 2.

1 works, and so does 0. One half works too: a fraction can be a
solution.

But 2 does not work: 2 is not less than 2. Close to 2, there is
1.9, then 1.99, then 1.999, with no greatest one.

```figure
(still
  (math 160 50 "y < 2" 28)
  (m6p3-ineq 30 290 130 0 6 1 2 -1))
(if (>= (said) 1)
  (begin
    (circle 30 110 4 'ink)
    (circle 52 110 4 'ink)
    (circle 73 110 4 'ink)
    (text 52 96 "1/2" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 180 "1.9, 1.99, 1.999 ..." 'centre 'body)
    (text 160 205 "2 is left out" 'centre 'small 'bold)))
```

---

## When values are counts

Sometimes the values are counts. A game is for more than 2 players.

You cannot have 2 and a half players. So here the solutions are only
whole numbers: 3, 4, 5, and so on.

Even so, the first one is 3, not 2. 2 players is not more than 2.

```figure
(still
  (math 160 55 "p > 2" 28)
  (number-line 30 290 130 0 8 1 1))
(if (>= (said) 1)
  (begin
    (for-range 3 9 (lambda (i) (circle (+ 30 (* 32.5 i)) 130 5 'ink)))
    (text 160 180 "whole numbers only" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (circle 95 130 5 'paper)
    (ring 95 130 5 'ink 2)
    (text 160 205 "the first is 3" 'centre 'small 'bold)))
```

---

## An example, slowly

Here is one to do slowly. Give three solutions of t greater than 1.5,
and say whether 1.5 is one.

2 is greater than 1.5, so 2 works. So does 1.6, which is just a little
more.

For a fraction, try 1 and 3 quarters. That is 1.75, which is greater
than 1.5. It works.

And 1.5 itself? 1.5 is greater than 1.5 is false. So 1.5 is not a
solution.

```figure
(still
  (math 160 50 "t > 1.5" 24)
  (m6p3-ineq 30 290 150 0 4 1 1.5 1))
(if (>= (said) 1)
  (begin
    (text 160 82 "2 and 1.6" 'centre 'body)
    (circle 160 132 4 'ink)
    (circle 134 132 4 'ink)))
(if (>= (said) 2)
  (begin
    (text 160 104 "1 3/4 = 1.75" 'centre 'body)
    (circle 144 132 4 'ink)))
(if (>= (said) 3) (text 160 205 "1.5 > 1.5 is false" 'centre 'body 'bold))
```

---

## In short

x greater than 3 has infinitely many solutions. Every number to the
right of 3 works, with no end.

Fractions and decimals work too, such as 3.1 and 3 and a half, unless
the values are counts.

And 3 itself is not a solution, because 3 is not greater than 3. The
open circle shows it.

```figure
(still
  (math 160 50 "x > 3" 28)
  (m6p3-ineq 30 290 120 0 8 1 3 1))
(if (>= (said) 1) (text 160 170 "3.1, 3 1/2, 4, 100 ..." 'centre 'body))
(if (>= (said) 2) (text 160 205 "3 is left out" 'centre 'small 'bold))
```
