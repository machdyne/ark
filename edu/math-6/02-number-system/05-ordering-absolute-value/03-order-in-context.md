# Order in real life

```lesson
(objective "Write and explain inequalities about real-world quantities, such as -3 °C > -7 °C because -3 °C is warmer.")
(standards "6.NS.C.7b")
(minutes 20)
```

An inequality between two temperatures, heights or account balances tells you which is warmer, higher or bigger.

-3 °C > -7 °C says that -3 °C is warmer than -7 °C. On a thermometer, -3 is higher than -7.

```figure
(m6p2-vline 150 20 210 -10 10 1 2 "0 °C")
(m6p2-vmark -3 'cool "-3 °C")
(m6p2-vmark -7 'warm "-7 °C")
```

```check
(choice
  (ask "Monday's low is -8 °F and Tuesday's low is -2 °F. Which statement is true?")
  (right "-2 °F > -8 °F, so Tuesday's low was warmer" (true "-2 > (-8)"))
  (wrong "-8 °F > -2 °F, so Monday's low was warmer" (false "-8 > (-2)")
    "-8 °F is 8 degrees below zero, colder than 2 below. On a thermometer -8 is lower, so it is less.")
  (wrong "They are equally cold" "They are different temperatures: -8 is lower on the thermometer than -2.")
  (hint "Which is higher on a thermometer?"))
```

---

## Elevations

A greater elevation is higher. A sea turtle at -20 feet is higher than a fish at -50 feet: -20 > -50. Both are below sea level, but the turtle is closer to the surface.

```check
(text
  (ask "A diver is at -35 feet and a reef is at -60 feet. Write > or < to compare: -35 ? -60")
  (accept ">")
  (true "-35 > (-60)")
  (wrong-if "<" "-35 feet is closer to sea level, so it is higher. Higher is greater: -35 > -60.")
  (hint "Which is closer to sea level?"))
```

---

## Account balances

An account balance tells you how much money is in a bank account. When an account is overdrawn, more money has been taken out than was put in, and the account balance is negative.

Mia's account balance is -15 dollars and Raj's is -40 dollars. Since -15 > -40, Mia's account balance is greater: she owes the bank less.

```check
(choice
  (ask "Lee's account balance is -25 dollars and Sara's is 10 dollars. Which is true?")
  (right "10 > -25: Sara's account balance is greater" (true "10 > (-25)"))
  (wrong "-25 > 10: Lee's account balance is greater, since 25 > 10" (false "-25 > 10")
    "Lee owes 25 dollars and Sara has 10 dollars. Any positive account balance is greater than a negative one.")
  (hint "Which is to the right on a number line?"))
```

---

## Explaining an inequality

To explain an inequality in a situation, say what "greater" stands for there: warmer, higher, more money.

```check
(choice
  (ask "What does -12 °C < -4 °C tell you?")
  (right "-12 °C is colder than -4 °C")
  (wrong "-12 °C is warmer than -4 °C" "< says -12 is less. A lower temperature is colder.")
  (wrong "-12 °C is closer to 0 °C" "-12 is 12 degrees from 0 and -4 is only 4. -4 °C is closer to 0 °C.")
  (hint "Less is lower on a thermometer."))
```

---

## Worked example

```example
(example
  (problem "Write an inequality to compare elevations of -150 feet and -95 feet, and explain it.")
  (step "On a vertical number line, -95 is above -150.")
  (step "So -95 > -150, or -150 < -95.")
  (step "A place at -95 feet is higher than a place at -150 feet, though both are below sea level.")
  (answer "-95 > -150: -95 feet is higher"))
```

```check
(choice
  (ask "Now you: which inequality compares -6 °F and -1 °F correctly, with what it says?")
  (right "-6 < -1: -6 °F is colder" (true "-6 < (-1)"))
  (wrong "-6 > -1: -6 °F is warmer" (false "-6 > (-1)")
    "-6 °F is 6 degrees below zero, lower than 1 below. So it is less, and colder.")
  (wrong "-6 < -1: -6 °F is warmer" "The inequality is right, but less is colder, not warmer.")
  (hint "Lower on a thermometer is less and colder."))
```

---

## Practice

```check
(text
  (ask "Write > or < to make it true. A temperature of -2.5 °C compared with -0.5 °C: -2.5 ? -0.5")
  (accept "<")
  (true "-2.5 < (-0.5)")
  (wrong-if ">" "-2.5 °C is colder than -0.5 °C, so it is less.")
  (hint "Which temperature is colder?"))
```

```check
(choice
  (ask "A submarine is at -400 feet and a whale is at -300 feet. Which is true?")
  (right "-300 > -400: the whale is higher" (true "-300 > (-400)"))
  (wrong "-400 > -300: the submarine is higher" (false "-400 > (-300)")
    "400 is more than 300, but -400 feet is deeper. -300 is closer to sea level, so it is higher and greater.")
  (wrong "They are at the same height" "-300 and -400 are different points on the vertical number line.")
  (hint "Which is closer to sea level?"))
```

---

```check
(choice
  (ask "Which account balance is the least?")
  (right "-50 dollars" (true "-50 < (-20)"))
  (wrong "-20 dollars" (false "-20 < (-50)")
    "-20 is to the right of -50, so it is greater. The least is farthest left: -50.")
  (wrong "0 dollars" "0 is greater than every negative number.")
  (hint "Least is farthest to the left."))
```

```check
(choice
  (ask "Which statement fits -10 > -18 for two elevations, in feet?")
  (right "A place at -10 feet is higher than one at -18 feet")
  (wrong "A place at -10 feet is deeper than one at -18 feet" "Greater elevation is higher, not deeper. -18 feet is the deeper place.")
  (wrong "Both places are above sea level" "Both numbers are negative, so both places are below sea level.")
  (hint "Greater elevation is higher."))
```

In a real situation, an inequality says which quantity is warmer, higher or greater, and the greater number is the one to the right or higher up.
