# Graphing inequalities

```lesson
(objective "Show the solutions of x > c and x < c on a number line with an open circle and an arrow, including a negative c, such as x < -2.")
(standards "6.EE.B.8")
(minutes 25)
```

You can show all the solutions of an inequality at once on a number
line.

To graph $x > 1$:

1. Draw an open circle at 1. It is open because 1 is not a solution.
2. Draw a thick line from the circle to the right, with an arrow. The
   arrow shows that the solutions go on with no end.

Every point on the thick line, fractions and decimals too, is a
solution.

```figure
(define c (slider 'c -4 4 1 "c" 1))
(define d (choice 'd '("x > c" "x < c") "Sign"))
(m6p3-ineq 30 290 140 -5 5 1 c (if (= d 0) 1 -1))
(label 160 80 (string-append "x " (if (= d 0) ">" "<") " " (fmt c 0)) 'big 'bold)
(caption "Open circle at c; greater is to the right")
```

```check
(choice
  (ask "Which way does the arrow go in the graph of" (math "x > 4") "?")
  (right "to the right, toward greater numbers")
  (wrong "to the left" "To the left are the numbers less than 4. x > 4 takes the greater numbers, on the right.")
  (wrong "both ways" "Only numbers on one side of 4 are greater than 4: the right side.")
  (hint "On a number line, greater numbers are to the right."))
```

---

## Less than a negative number

To graph $x < -2$, draw an open circle at -2 and an arrow to the left.

The solutions are -3, -4, -2.5 and every number to the left of -2.
They are all less than -2.

```figure
(m6p3-ineq 30 290 140 -6 4 1 -2 -1)
(label 160 80 "x < -2" 'big 'bold)
(caption "Less than -2: to the left of -2")
```

```check
(choice
  (several)
  (ask "Which are solutions of" (math "x < -2") "? Choose all that are.")
  (right "-3" (true "-3 < -2"))
  (right "-2.5" (true "-2.5 < -2"))
  (wrong "-1" (false "-1 < -2") "-1 is to the right of -2, so it is greater than -2.")
  (wrong "-2" (false "-2 < -2") "-2 is equal to -2, not less. The circle at -2 is open.")
  (hint "Less than -2 is to the left of -2."))
```

---

## Reading a graph

You can read an inequality from its graph: the open circle gives the
number, and the arrow gives the sign.

```figure
(m6p3-ineq 30 290 140 -5 5 1 -1 1)
(caption "What inequality is this?")
```

```check
(choice
  (ask "Which inequality does this graph show?")
  (right "x > -1")
  (wrong "x < -1" "The arrow goes right, toward greater numbers. So the sign is >.")
  (wrong "x > 1" "The circle is at -1, to the left of 0, not at 1.")
  (hint "Where is the circle? Which way is the arrow?"))
```

---

## Worked example

```example
(example
  (problem "Graph $y > -3.5$.")
  (step "The number is -3.5, halfway between -4 and -3. Draw an open circle there.")
  (step "The sign is >, so the solutions are greater: draw the arrow to the right.")
  (step "Check with one point: 0 is on the arrow, and $0 > -3.5$ is true.")
  (answer "An open circle at -3.5 and an arrow to the right."))
```

Now you finish one: graph $t < 0$.

```check
(choice
  (ask "Where does the circle go, and which way is the arrow for" (math "t < 0") "?")
  (right "open circle at 0, arrow to the left")
  (wrong "open circle at 0, arrow to the right" "To the right of 0 are numbers greater than 0. t < 0 takes the numbers less than 0.")
  (wrong "filled circle at 0, arrow to the left" "0 < 0 is false, so 0 is not a solution. The circle is open.")
  (hint "Is 0 a solution? Which side is less than 0?"))
```

---

## Practice

```check
(choice
  (ask "A graph has an open circle at 2 and an arrow to the left. Which inequality is it?")
  (right "x < 2")
  (wrong "x > 2" "The arrow to the left takes the numbers less than 2.")
  (wrong "x < -2" "The circle is at 2, not -2.")
  (hint "Left is less."))
```

```check
(choice
  (ask "Which point is on the graph of" (math "x > -4") "?")
  (right "-3.5" (true "-3.5 > -4"))
  (wrong "-4" (false "-4 > -4") "-4 is not greater than itself. The circle at -4 is open.")
  (wrong "-5" (false "-5 > -4") "-5 is to the left of -4, so it is less than -4.")
  (hint "Greater than -4 is to the right of -4."))
```

---

```check
(choice
  (ask "Why is the circle in the graph of" (math "x < -2") "open?")
  (right "Because -2 is not a solution: -2 is not less than -2.")
  (wrong "Because -2 is a negative number." "The circle is open for any number c in x < c, because c itself is never a solution.")
  (wrong "Because there are infinitely many solutions." "The arrow shows the many solutions. The open circle shows that -2 itself is left out.")
  (hint "Test x = -2."))
```

So: to graph $x > c$ or $x < c$, draw an open circle at c and an arrow to the right for > or to the left for <.
