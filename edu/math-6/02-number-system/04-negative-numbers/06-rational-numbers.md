# Rational numbers

```lesson
(objective "Place fractions, mixed numbers and decimals and their opposites on a number line, such as -2.5 and -3/4, and call them rational numbers.")
(standards "6.NS.C.6" "6.NS.C.6c")
(minutes 25)
(keywords "rational number")
```

Fractions and decimals have opposites too, and they fill in the number line between the integers on both sides of 0.

2.5 is halfway between 2 and 3. Its opposite, -2.5, is halfway between -2 and -3. The ticks on this line are 1/4 apart.

```figure
(number-line 20 300 140 -3 3 0.25 1)
(nl-mark -2.5 'warm "A")
(nl-mark -1.5 'cool "B")
(nl-mark 2.5 'cool "C")
```

```check
(choice
  (ask "Which point is at -2.5?")
  (right "A")
  (wrong "B" "B is halfway between -2 and -1: that is -1.5. -2.5 is halfway between -3 and -2.")
  (wrong "C" "C is 2.5, to the right of 0. -2.5 is the same distance to the left.")
  (hint "-2.5 is halfway between -3 and -2."))
```

---

## A fraction left of 0

-3/4 is the opposite of 3/4. 3/4 is 3 quarter-steps right of 0, so -3/4 is 3 quarter-steps left of 0. It is between -1 and 0.

```figure
(number-line 20 300 140 -3 3 0.25 1)
(nl-mark -0.75 'warm "-3/4")
(nl-mark 0.75 'cool "3/4")
```

```check
(choice
  (ask "Between which two integers is -1 3/4?")
  (right "-2 and -1")
  (wrong "-1 and 0" "-1 3/4 is more than 1 step left of 0: past -1, 3 more quarters toward -2.")
  (wrong "1 and 2" "1 and 2 are right of 0. -1 3/4 is left of 0.")
  (hint "-1 3/4 is 1 3/4 steps left of 0."))
```

---

## Rational numbers

A **rational number** is a number you can write as a fraction a/b of two integers a and b, where b is not 0.

- $0.5 = 1/2$, and -2.5 can be written as -5/2.
- $3 = 3/1$, and -1 3/4 can be written as -7/4.

So whole numbers, fractions, mixed numbers, decimals that end, and their opposites are all rational numbers. Not every number is rational: in grade 8 you meet some that are not.

```check
(choice
  (ask "Which shows that -2.5 is a rational number?")
  (right "-2.5 = -5/2, a fraction of the integers -5 and 2" (true "-2.5 = (-5/2)"))
  (wrong "-2.5 is less than 0" "Being less than 0 does not make a number rational. Writing it as a fraction of two integers does.")
  (wrong "-2.5 = -2/5" (false "-2.5 = (-2/5)")
    "-2/5 is -0.4. -2.5 is 2 and a half: -5/2.")
  (hint "Write 2.5 as a fraction first."))
```

---

## Opposites of rational numbers

The opposite of a rational number is a rational number, the same distance from 0 on the other side. The opposite of 1.75 is -1.75, and the opposite of -2/3 is 2/3.

```check
(fraction
  (ask "What is the opposite of -2/3?")
  (answer 2 3) (equivalent) (true "-(-2/3) = 2/3")
  (wrong-if (3 2) "3/2 is the reciprocal of 2/3, not the opposite. The opposite is the same distance from 0 on the other side.")
  (hint "Same distance from 0, other side."))
```

---

## Worked example

```example
(example
  (problem "Place -1 1/4 on a number line with ticks 1/4 apart.")
  (step "-1 1/4 is negative, so it is left of 0.")
  (step "Go 1 whole step left of 0, to -1.")
  (step "Go 1 more quarter-step left: 1 tick past -1, toward -2.")
  (answer "-1 1/4 is 1 tick left of -1, 5 ticks left of 0"))
```

```check
(number
  (ask "Now you: how many quarter-step ticks to the left of 0 is -2 1/2?")
  (answer 10) (unit "ticks") (from "(5/2) ÷ (1/4)")
  (wrong-if 2.5 "Each tick is 1/4, not 1. 2 1/2 has 10 quarters.")
  (wrong-if 6 "That counts 4 for the 2 and 2 for the 1/2. Each whole has 4 quarters: 8 + 2 = 10.")
  (hint "Each whole has 4 quarter-steps."))
```

---

## Practice

```figure
(number-line 20 300 140 -2 2 0.5 1)
(nl-mark -1.5 'warm "P")
(nl-mark -0.5 'cool "Q")
(nl-mark 1 'cool "R")
```

```check
(text
  (ask "The ticks are 0.5 apart. What number is at P? Write it as a decimal.")
  (accept "-1.5") (accept "- 1.5") (accept "-1.50")
  (wrong-if "1.5" "P is left of 0, so it is negative: -1.5.")
  (wrong-if "-2.5" "P is between -2 and -1, 1 tick right of -2: -1.5.")
  (hint "P is halfway between -2 and -1."))
```

```check
(choice
  (several)
  (ask "Which of these are rational numbers? Choose all that are.")
  (right "-7")
  (right "0.25")
  (right "-3 1/2")
  (wrong "None of them: negative numbers are not rational" "-7 = -7/1, a fraction of two integers. Negative numbers can be rational.")
  (hint "Can each be written as a fraction of two integers?"))
```

---

```check
(choice
  (ask "Which is true about -0.5 and 0.5?")
  (right "They are opposites, each 1/2 from 0")
  (wrong "They are the same point" "0.5 is right of 0 and -0.5 is left of 0. They are different points.")
  (wrong "-0.5 is not a rational number" "-0.5 = -1/2, a fraction of two integers. It is rational.")
  (hint "Where is each on the number line?"))
```

```check
(text
  (ask "What is the opposite of 1.75?")
  (accept "-1.75") (accept "- 1.75")
  (wrong-if "1.75" "That is 1.75 itself. Its opposite is on the other side of 0.")
  (hint "Same distance, other side of 0."))
```

Fractions, mixed numbers, decimals that end, integers, and their opposites are rational numbers, and each has its place on the number line.
