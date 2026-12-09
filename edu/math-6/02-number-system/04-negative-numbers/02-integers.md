# Integers

```lesson
(objective "Find and place integers on a horizontal number line, and name the integer at a marked point.")
(standards "6.NS.C.6c")
(minutes 20)
(keywords "integer")
```

The whole numbers and the negative numbers -1, -2, -3 and so on together make a family of numbers you can place on a number line.

An **integer** is one of the numbers ..., -3, -2, -1, 0, 1, 2, 3, ...: the whole numbers and the negative numbers -1, -2, -3 and so on. Integers sit on the tick marks 1 step apart.

Fractions and decimals between the ticks, such as 1/2 or -2.5, are not integers.

```figure
(define n (slider 'n -8 8 -6 "Integer" 1))
(number-line 20 300 140 -8 8 1 2)
(nl-mark n 'warm (fmt n 0))
(caption "move the slider: integers sit on the ticks")
```

```check
(choice
  (several)
  (ask "Which of these are integers? Choose all that are.")
  (right "-6")
  (right "0")
  (right "15")
  (wrong "2.5" "2.5 is halfway between 2 and 3. It is not on a tick, so it is not an integer.")
  (wrong "1/2" "1/2 is between 0 and 1. Integers are whole steps from 0.")
  (hint "Integers are whole numbers or a negative sign in front of a whole number."))
```

---

## Placing an integer

To place a negative integer, start at 0 and count steps to the left. -6 is 6 steps left of 0. A positive integer is that many steps to the right.

```check
(text
  (ask "Move the slider. Which integer is 4 steps to the left of 0?")
  (accept "-4") (accept "- 4")
  (wrong-if "4" "4 is 4 steps to the right of 0. To the left, the integers are negative.")
  (hint "Left of 0 the numbers have a negative sign."))
```

---

## Lines with bigger steps

Not every number line counts by 1. On this line each tick is 5 more than the tick to its left. Point C is 3 ticks left of 0. 3 ticks are $3 * 5 = 15$, so C is at -15.

```figure
(number-line 20 300 140 -20 20 5)
(nl-mark -15 'warm "C")
(nl-mark 10 'cool "D")
```

```check
(text
  (ask "Which integer is at point D?")
  (accept "10")
  (wrong-if "2" "D is 2 ticks right of 0, but each tick is 5. 2 x 5 = 10.")
  (wrong-if "-10" "D is to the right of 0, so it is positive: 10.")
  (hint "Each tick is 5."))
```

---

## Numbers on every other tick

On this line the ticks are 1 apart, but only every second tick has a number.

```figure
(number-line 20 300 140 -10 10 1 2)
(nl-mark -7 'warm "A")
(nl-mark 3 'cool "B")
```

```check
(text
  (ask "Which integer is at point A?")
  (accept "-7") (accept "- 7")
  (wrong-if "-6" "A is one tick to the left of -6, so it is 1 less: -7.")
  (wrong-if "-8" "A is one tick to the right of -8. To the right, numbers are greater: -7.")
  (hint "A is between -8 and -6."))
```

---

## Worked example

```example
(example
  (problem "On a number line with ticks 4 apart, where is -12?")
  (step "-12 is left of 0, since it is negative.")
  (step "Each tick is 4. 12 ÷ 4 = 3.")
  (step "So -12 is 3 ticks to the left of 0.")
  (answer "3 ticks left of 0"))
```

```check
(number
  (ask "Now you: on a number line with ticks 10 apart, how many ticks to the left of 0 is -50?")
  (answer 5) (unit "ticks") (from "50 ÷ 10")
  (wrong-if 50 "Each tick is 10, not 1. 50 ÷ 10 = 5 ticks.")
  (hint "50 ÷ 10 = ?"))
```

---

## Practice

```figure
(number-line 20 300 140 -10 10 1 2)
(nl-mark -7 'warm "A")
(nl-mark 3 'cool "B")
```

```check
(text
  (ask "Which integer is at point B?")
  (accept "3")
  (wrong-if "4" "B is one tick to the left of 4: 3.")
  (wrong-if "-3" "B is to the right of 0, so it is positive.")
  (hint "B is between 2 and 4."))
```

```check
(number
  (ask "How many integers are there from -3 to 3, counting -3 and 3?")
  (answer 7) (from "3 + 1 + 3")
  (wrong-if 6 "Do not forget 0: -3, -2, -1, 0, 1, 2, 3.")
  (wrong-if 3 "Count both sides of 0 and 0 itself: -3, -2, -1, 0, 1, 2, 3.")
  (hint "List them: -3, -2, -1, 0, ..."))
```

---

```check
(choice
  (ask "Which statement is true?")
  (right "Every whole number is an integer.")
  (wrong "Every integer is a whole number." "-4 is an integer, but it is not a whole number. Whole numbers are 0, 1, 2, ...")
  (wrong "-3.5 is an integer." "-3.5 is halfway between -4 and -3, not on a tick. It is not an integer.")
  (hint "Is -4 a whole number?"))
```

```check
(text
  (ask "Which integer is 1 step to the left of -9?")
  (accept "-10") (accept "- 10")
  (wrong-if "-8" "-8 is 1 step to the right of -9. To the left, numbers get less.")
  (hint "Going left, count -9, -10."))
```

Integers are the whole numbers and the negative numbers -1, -2, -3 and so on; each sits on a tick of the number line.
