# Numbers less than 0

```lesson
(objective "Use negative numbers for amounts less than 0, such as a temperature of 5 degrees below zero, -5 °F, and read them on a number line that goes past 0 to the left.")
(standards "6.NS.C.5" "6.NS.C.6")
(minutes 25)
(keywords "negative number" "positive number")
```

Numbers can be less than 0, and you write them with a "-" in front.

On a cold night the temperature is 5 degrees below zero on the Fahrenheit scale. You write that as -5 °F. A number line shows it 5 steps to the left of 0.

A **negative number** is a number less than 0. You write it with a "-" in front and read -5 as "negative 5".

```figure
(number-line 30 290 130 -6 6 1 2)
(nl-mark -5 'warm "-5 °F")
(nl-mark 0 'paper "0 °F")
(caption "5 degrees below zero is 5 steps left of 0")
```

```check
(text
  (ask "The temperature is 8 degrees below zero (Fahrenheit). Write it as a number of degrees.")
  (accept "-8") (accept "- 8") (accept "-8 °F") (accept "-8°F")
  (wrong-if "8" "8 °F is 8 degrees above zero. Below zero is less than 0: write a negative number.")
  (hint "Below zero: put a - in front."))
```

---

## Positive numbers and 0

A **positive number** is a number greater than 0. Positive numbers are to the right of 0 on the number line. You can write a positive number with a "+" in front, +5, but most often you just write 5.

0 is neither positive nor negative. It is where the negative numbers end and the positive numbers begin.

```check
(choice
  (ask "Is 0 a positive number or a negative number?")
  (right "Neither: 0 is not greater than 0 and not less than 0")
  (wrong "Positive" "Positive numbers are greater than 0. 0 is not greater than itself.")
  (wrong "Negative" "Negative numbers are less than 0. 0 is not less than itself.")
  (hint "Is 0 greater than 0? Is it less than 0?"))
```

---

## Reading the number line

Left of 0, each step to the left is 1 less: -1, -2, -3 and so on. The number line goes on forever in both directions.

```figure
(number-line 30 290 130 -6 6 1 2)
(nl-mark -3 'warm "A")
(nl-mark 4 'cool "B")
```

```check
(text
  (ask "Which number is at point A?")
  (accept "-3") (accept "- 3")
  (wrong-if "3" "3 is 3 steps to the right of 0. A is 3 steps to the left: -3.")
  (wrong-if "-4" "Count the steps from 0 to A: there are 3.")
  (hint "Count the steps from 0 to A, going left."))
```

---

## Negative, not minus

Read -4 as "negative 4". "Minus" is the name of subtracting, as in 7 minus 4. The "-" in front of a number on its own tells you the number is less than 0.

```check
(choice
  (ask "How do you read the temperature -4 °C?")
  (right "Negative 4 degrees Celsius")
  (wrong "Minus 4 degrees Celsius" "Minus is for subtracting. A number below 0 is read with \"negative\".")
  (wrong "4 degrees Celsius" "4 °C is above zero. The - tells you it is 4 degrees below zero.")
  (hint "Which word is for subtracting?"))
```

---

## Worked example

```example
(example
  (problem "A parking garage has 2 levels under the street. The street level is 0. Which number is the lowest level?")
  (step "Levels above the street are positive: 1, 2, 3, ...")
  (step "The street level is 0.")
  (step "Levels under the street are less than 0: 1 level down is -1, 2 levels down is -2.")
  (answer "The lowest level is -2."))
```

```check
(text
  (ask "Now you: a diver swims 12 feet below the surface of a lake. The surface is 0. Write the diver's place as a number of feet.")
  (accept "-12") (accept "- 12")
  (wrong-if "12" "12 would be 12 feet above the surface. Below is less than 0: -12.")
  (hint "Below the surface: less than 0."))
```

---

## Practice

```check
(choice
  (several)
  (ask "Which of these are negative numbers? Choose all that are.")
  (right "-7")
  (right "-1")
  (wrong "0" "0 is neither negative nor positive.")
  (wrong "7" "7 is greater than 0, so it is positive.")
  (hint "Negative numbers are less than 0."))
```

```check
(text
  (ask "Which number is 6 steps to the left of 0 on a number line?")
  (accept "-6") (accept "- 6")
  (wrong-if "6" "6 is 6 steps to the right. To the left of 0 the numbers are negative.")
  (hint "Left of 0: less than 0."))
```

---

```check
(choice
  (ask "A temperature of 10 °F falls to 10 degrees below zero. Which number is the new temperature?")
  (right "-10 °F")
  (wrong "0 °F" "0 °F is where it reaches zero. 10 degrees below zero is 10 steps past 0.")
  (wrong "10 °F" "That is where it started, above zero. Below zero is negative: -10 °F.")
  (hint "Below zero is less than 0."))
```

```check
(choice
  (ask "Which number is 2 steps to the right of -5 on a number line?")
  (right "-3" (true "-5 < (-3)"))
  (wrong "-7" "To the right, numbers get greater. -7 is 2 steps to the left of -5.")
  (wrong "3" "Count steps from -5 to the right: -4, -3. You do not pass 0.")
  (hint "Count to the right: -4, then -3."))
```

Negative numbers are less than 0, to the left of 0 on a number line; positive numbers are greater than 0; and 0 is neither.
