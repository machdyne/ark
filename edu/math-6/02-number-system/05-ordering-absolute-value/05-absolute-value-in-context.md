# Absolute value as a size

```lesson
(objective "Use absolute value for the size of a quantity, such as an account balance of -30 dollars being a debt of |-30| = 30 dollars, or a depth of 40 feet below sea level.")
(standards "6.NS.C.7c")
(minutes 20)
```

In a real situation, the "-" tells you the direction, and the absolute value tells you the size.

Kim's account balance is -30 dollars. She owes the bank money: a debt. The size of the debt is the absolute value of the account balance, |-30| = 30.

Kim's debt is 30 dollars. You say "a debt of 30 dollars", not "a debt of -30 dollars": the word "debt" already gives the direction.

```check
(number
  (ask "Jo's account balance is -45 dollars. How many dollars does Jo owe?")
  (answer 45) (unit "dollars") (from "abs(-45)")
  (wrong-if -45 "The account balance is -45, but the debt is a size: 45 dollars owed.")
  (wrong-if 0 "A negative account balance is not empty: Jo owes money. The debt is |-45| = 45 dollars.")
  (hint "The size of the debt is the absolute value of the account balance."))
```

---

## Depths

An elevation of -40 feet is 40 feet below sea level. The depth is the absolute value: 40 feet.

```figure
(m6p2-vline 130 20 210 -50 30 5 10 "sea level")
(m6p2-vmark -40 'warm "-40 ft")
(line 215 (m6p2-vy 0) 215 (m6p2-vy -40) 'ink 1.5)
(arrow 215 (m6p2-vy -30) 215 (m6p2-vy -40) 'ink 1.5)
(text 222 (m6p2-vy -18) "depth 40 ft" 'left 'small)
```

```check
(number
  (ask "A shipwreck lies at an elevation of -120 feet. How many feet below sea level is it?")
  (answer 120) (unit "feet") (from "abs(-120)")
  (wrong-if -120 "-120 is the elevation. \"How many feet below\" asks for a size: 120.")
  (hint "The distance from sea level is the absolute value."))
```

---

## Temperatures and changes

-12 °F is 12 degrees below zero: the absolute value, 12, is how far below zero.

A score change of -15 points is a loss of 15 points. A change of 15 is a gain of 15. Both changes have size 15.

```check
(choice
  (ask "A stock's price changes by -2.5 dollars in one day. How do you describe the change?")
  (right "A drop of 2.5 dollars" (true "abs(-2.5) = 2.5"))
  (wrong "A drop of -2.5 dollars" "\"Drop\" already says which way. The size of the drop is |-2.5| = 2.5 dollars.")
  (wrong "A rise of 2.5 dollars" "The change is negative, so the price went down, not up.")
  (hint "The sign tells the direction; the absolute value tells the size."))
```

---

## Worked example

```example
(example
  (problem "Two divers are at -18 feet and -25 feet. How far below sea level is each?")
  (step "The first diver: |-18| = 18 feet below sea level.")
  (step "The second diver: |-25| = 25 feet below sea level.")
  (step "The second diver is deeper: 25 feet is more than 18 feet below.")
  (answer "18 feet and 25 feet below sea level"))
```

```check
(number
  (ask "Now you: a cave floor is at an elevation of -65 meters. How many meters below sea level is it?")
  (answer 65) (unit "meters") (from "abs(-65)")
  (wrong-if -65 "That is the elevation. The depth below sea level is its size: 65.")
  (hint "|-65| = ?"))
```

---

## Practice

```check
(number
  (ask "Ben's account balance is -12.50 dollars. How many dollars does he owe?")
  (answer 12.5) (unit "dollars") (from "abs(-12.5)")
  (wrong-if -12.5 "The debt is a size, so it is not negative: 12.50 dollars owed.")
  (hint "The debt is the absolute value of the account balance."))
```

```check
(choice
  (ask "The temperature is -9 °C. What does |-9| = 9 tell you?")
  (right "It is 9 degrees below zero")
  (wrong "It is 9 degrees above zero" "The absolute value gives only the size. The -9 says it is below zero.")
  (wrong "It is 9 degrees colder than yesterday" "|-9| = 9 compares the temperature with 0 °C, not with yesterday.")
  (hint "Absolute value is the distance from 0."))
```

---

```check
(number
  (ask "A team's score changes by -7 points. How many points did the team lose?")
  (answer 7) (unit "points") (from "abs(-7)")
  (wrong-if -7 "\"How many points did it lose\" asks for a size: 7.")
  (hint "The size of the change is |-7|."))
```

```check
(choice
  (ask "Which account balance stands for the biggest debt?")
  (right "-80 dollars" (true "abs(-80) > abs(-35)"))
  (wrong "-35 dollars" (false "abs(-35) > abs(-80)")
    "-35 is greater than -80, but it is a debt of only 35 dollars. -80 is a debt of 80.")
  (wrong "20 dollars" "A positive account balance is not a debt at all.")
  (hint "Compare the sizes: |-80| and |-35|."))
```

The sign of a quantity tells its direction, and its absolute value tells its size: a debt, a depth, a loss.
