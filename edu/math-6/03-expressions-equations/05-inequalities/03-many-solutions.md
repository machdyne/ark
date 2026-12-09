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
