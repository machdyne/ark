# Size or order?

```lesson
(objective "Tell statements about absolute value from statements about order, such as an account balance less than -30 dollars being a debt greater than 30 dollars.")
(standards "6.NS.C.7d")
(minutes 25)
```

For negative numbers, "less" in order can come with "more" in size. Read carefully which one a statement is about.

Compare account balances of -50 dollars and -20 dollars.

- Order: -50 < -20. -50 is to the left on the number line.
- Size: |-50| = 50 and |-20| = 20. The first account has the bigger debt.

So the smaller account balance is the bigger debt.

```figure
(number-line 20 300 150 -60 10 5 10)
(nl-mark -50 'warm "-50")
(nl-mark -20 'cool "-20")
(line (nl-x -50) 110 (nl-x 0) 110 'warm 3)
(line (nl-x -20) 95 (nl-x 0) 95 'cool 3)
(text (nl-x -50) 106 "debt 50" 'left 'small)
(text (nl-x -20) 91 "debt 20" 'left 'small)
```

```check
(choice
  (ask "Which statement is true about account balances of -50 dollars and -20 dollars?")
  (right "-50 < -20, and the debt of 50 dollars is bigger" (true "-50 < (-20)") (true "abs(-50) > abs(-20)"))
  (wrong "-50 > -20, since 50 > 20" (false "-50 > (-20)")
    "50 > 20 compares the debts, the sizes. On the number line, -50 is left of -20, so -50 < -20.")
  (wrong "-50 < -20, so the debt of 50 dollars is smaller" (false "abs(-50) < abs(-20)")
    "The order is right, but -50 is farther from 0, so its debt is bigger.")
  (hint "Order is left and right; size is distance from 0."))
```

---

## Less than -30

An account balance less than -30 dollars is to the left of -30, farther from 0. So it stands for a debt greater than 30 dollars.

For example, -45 < -30, and a debt of 45 dollars is more than 30 dollars.

```check
(choice
  (ask "Tom's account balance is less than -30 dollars. What do you know about his debt?")
  (right "It is more than 30 dollars")
  (wrong "It is less than 30 dollars"
    "\"Less than -30\" puts the account balance left of -30, farther from 0. Farther from 0 is a bigger debt.")
  (wrong "He has no debt"
    "An account balance less than -30 is negative, so there is a debt, and it is more than 30 dollars.")
  (hint "Try a number less than -30, such as -40. How big is that debt?"))
```

---

## Colder and farther from 0

The same holds for temperatures below zero. -10 °F < -3 °F: -10 °F is colder. And |-10| > |-3|: -10 °F is farther below zero.

```check
(choice
  (ask "Which statement is about size, not order?")
  (right "|-10| > |-3|: -10 °F is farther from 0 °F" (true "abs(-10) > abs(-3)"))
  (wrong "-10 < -3: -10 °F is colder"
    "That compares positions on the thermometer: it is about order. The size statement uses absolute values.")
  (wrong "-3 > -10: -3 °F is warmer"
    "That is also about order. Size is the distance from 0: |-10| and |-3|.")
  (hint "Size statements use absolute value."))
```

---

## Worked example

```example
(example
  (problem "Elevation A is -80 feet and elevation B is -35 feet. Compare them in order and in size.")
  (step "Order: -80 < -35. A is lower.")
  (step "Size: |-80| = 80 and |-35| = 35. A is farther below sea level.")
  (step "The lower elevation is the greater depth.")
  (answer "-80 < -35, but |-80| > |-35|"))
```

```check
(choice
  (ask "Now you: a fish is at an elevation greater than -10 feet but still below sea level. What do you know about its depth?")
  (right "It is less than 10 feet below sea level")
  (wrong "It is more than 10 feet below sea level"
    "Greater than -10 is to the right of -10, closer to 0. So the fish is less than 10 feet deep.")
  (wrong "It is above sea level"
    "The question says it is below sea level. It is between -10 and 0.")
  (hint "Try -6: greater than -10. How deep is it?"))
```

---

## Practice

```check
(text
  (ask "Write > or < to make it true: |-25| ? |-40|")
  (accept "<")
  (true "abs(-25) < abs(-40)")
  (wrong-if ">" "Compare distances from 0: 25 and 40. 25 < 40. (In order, -25 > -40, but this asks about absolute values.)")
  (hint "|-25| = 25 and |-40| = 40."))
```

```check
(choice
  (ask "Which account balance is less than -100 dollars?")
  (right "-150 dollars, a debt of 150 dollars" (true "-150 < (-100)"))
  (wrong "-75 dollars, a debt of 75 dollars" (false "-75 < (-100)")
    "-75 is to the right of -100, so it is greater. Less than -100 is a debt of more than 100.")
  (wrong "100 dollars" (false "100 < (-100)") "100 is positive, so it is greater than any negative number.")
  (hint "Less than -100 is farther left: a bigger debt."))
```

---

```check
(choice
  (ask "Two numbers are less than 0. One has the greater absolute value. Which is true about it?")
  (right "It is the less of the two numbers")
  (wrong "It is the greater of the two numbers" "For negative numbers, farther from 0 is farther left. Take -9 and -2: |-9| is greater, and -9 < -2.")
  (wrong "You cannot tell" "You can: for negative numbers, the greater absolute value is always farther left.")
  (hint "Try -9 and -2."))
```

```check
(choice
  (ask "A temperature is colder than -5 °C. Which could it be?")
  (right "-8 °C" (true "-8 < (-5)"))
  (wrong "-2 °C" (false "-2 < (-5)")
    "-2 °C is warmer than -5 °C: it is closer to 0. Colder than -5 is farther below zero.")
  (wrong "5 °C" (false "5 < (-5)")
    "5 °C is above zero, warmer than any temperature below zero.")
  (hint "Colder than -5 is lower on the thermometer."))
```

For negative numbers, the less number has the greater absolute value: decide whether a statement is about order or about size.
