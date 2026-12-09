# Comparing on a number line

```lesson
(objective "Read and write an inequality as a statement about positions on a number line, such as -3 > -7 because -3 is to the right of -7.")
(standards "6.NS.C.7a")
(minutes 20)
(keywords "inequality")
```

On a number line that goes from left to right, the number farther to the right is the greater one. That is true for negative numbers too.

-3 is to the right of -7, so -3 is greater than -7. You write -3 > -7.

An **inequality** is a statement that one number is greater than (>) or less than (<) another. The sign opens toward the greater number.

```figure
(number-line 20 300 140 -8 8 1 2)
(nl-mark -7 'warm "-7")
(nl-mark -3 'cool "-3")
(arrow 180 90 290 90 'ink 1.5)
(text 235 80 "greater to the right" 'centre 'small)
(caption "-3 is right of -7, so -3 > -7")
```

```check
(choice
  (ask "Which inequality is true?")
  (right "-3 > -7" (true "-3 > (-7)"))
  (wrong "-7 > -3" (false "-7 > (-3)")
    "-7 is to the left of -3 on the number line, so it is less. 7 is more than 3, but -7 is farther below 0.")
  (hint "Which of the two is farther to the right?"))
```

---

## Two ways to say it

-3 > -7 says "-3 is greater than -7": -3 is to the right of -7.

-7 < -3 says "-7 is less than -3": -7 is to the left of -3.

Both inequalities describe the same two points.

```check
(choice
  (ask "Which says the same as -2 > -5?")
  (right "-5 < -2" (true "-5 < (-2)"))
  (wrong "-5 > -2" (false "-5 > (-2)")
    "That says -5 is to the right of -2, but it is to the left. Turn the statement around and the sign turns too: -5 < -2.")
  (wrong "-2 < -5" (false "-2 < (-5)")
    "That says -2 is to the left of -5, but it is to the right.")
  (hint "-2 is to the right of -5. Say it starting with -5."))
```

---

## Negative and positive

Every negative number is to the left of 0, and every positive number is to the right. So every negative number is less than every positive number.

-100 < 2, even though 100 is more than 2.

```check
(choice
  (ask "Which is greater: -100 or 2?")
  (right "2" (true "2 > (-100)"))
  (wrong "-100" (false "-100 > 2")
    "100 is more than 2, but -100 is 100 steps to the left of 0. 2 is to the right of 0, so it is greater.")
  (hint "Which side of 0 is each on?"))
```

---

## A common mistake

Some people say -9 > -2 because 9 > 2. But -9 is 9 steps left of 0, and -2 is only 2 steps left. -9 is farther left, so it is less: -9 < -2.

```check
(text
  (ask "Write > or < to make it true: -9 ? -2")
  (accept "<")
  (true "-9 < (-2)")
  (wrong-if ">" "-9 is farther left than -2, so -9 is less: -9 < -2.")
  (hint "Which is farther to the left?"))
```

---

## Worked example

```example
(example
  (problem "Compare -4 and -6 with > or <.")
  (step "Place them: -4 is 4 steps left of 0, -6 is 6 steps left.")
  (step "-4 is to the right of -6.")
  (step "The number to the right is greater.")
  (answer "-4 > -6, or -6 < -4"))
```

```check
(text
  (ask "Now you: write > or < to make it true: -1 ? -8")
  (accept ">")
  (true "-1 > (-8)")
  (wrong-if "<" "-1 is only 1 step left of 0, to the right of -8. So -1 is greater: -1 > -8.")
  (hint "Which is closer to 0 on the left?"))
```

---

## Practice

```check
(text
  (ask "Write > or < to make it true: 0 ? -5")
  (accept ">")
  (true "0 > (-5)")
  (wrong-if "<" "-5 is left of 0, so 0 is greater: 0 > -5.")
  (hint "Negative numbers are left of 0."))
```

```check
(choice
  (ask "What does -6 < 1 say about the number line?")
  (right "-6 is to the left of 1")
  (wrong "-6 is to the right of 1" "< tells you the first number is less, so it is to the left.")
  (wrong "-6 is farther from 0 than 1" "That is true here, but it is not what < says. < says -6 is to the left of 1.")
  (hint "Less is to the left."))
```

---

```check
(choice
  (ask "Which inequality is true?")
  (right "-10 < -1" (true "-10 < (-1)"))
  (wrong "-10 > -1" (false "-10 > (-1)")
    "-10 is 10 steps left of 0, to the left of -1. So it is less.")
  (wrong "-1 < -10" (false "-1 < (-10)")
    "-1 is to the right of -10, so -1 is greater, not less.")
  (hint "Which one is farther left?"))
```

```check
(text
  (ask "Write > or < to make it true: -12 ? 3")
  (accept "<")
  (true "-12 < 3")
  (wrong-if ">" "12 is more than 3, but -12 is left of 0 and 3 is right of it. -12 < 3.")
  (hint "Which side of 0 is each on?"))
```

An inequality tells you which of two numbers is farther right on a number line: the greater number is always to the right.
