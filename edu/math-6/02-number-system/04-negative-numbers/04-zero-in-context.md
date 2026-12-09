# What 0 stands for

```lesson
(objective "Use positive and negative numbers for quantities in opposite directions, such as a deposit and a withdrawal or a gain and a loss, and say what 0 stands for in each situation.")
(standards "6.NS.C.5")
(minutes 20)
```

Positive and negative numbers describe amounts that go in opposite directions from a starting point, and 0 is that starting point.

| Positive | 0 | Negative |
|---|---|---|
| above sea level | sea level | below sea level |
| a deposit into an account | no money in or out | a withdrawal from an account |
| a gain of points | no change | a loss of points |
| above zero degrees | zero degrees | below zero degrees |

A deposit of 40 dollars is +40, or just 40. A withdrawal of 40 dollars is -40.

```check
(text
  (ask "You take 25 dollars out of a bank account: a withdrawal. Write it as a positive or negative number of dollars.")
  (accept "-25") (accept "- 25")
  (wrong-if "25" "25 would be a deposit, money put in. Money taken out goes the other way: -25.")
  (hint "Is a withdrawal money in or money out?"))
```

---

## Choosing the positive direction

Usually up, more, or in is positive, and down, less, or out is negative. A height above sea level is positive; a depth below it is negative.

A game gives you points for a right answer and takes them for a wrong one. A gain of 12 points is 12, and a loss of 7 points is -7.

```check
(choice
  (ask "The water in a tank falls 15 centimeters. A rise is positive. Which number stands for the fall?")
  (right "-15")
  (wrong "15" "15 would be a rise of 15 centimeters. A fall goes the other way, so it is negative.")
  (wrong "0" "0 would be no change. The water went down: -15.")
  (hint "A fall is the opposite of a rise."))
```

---

## What 0 stands for

0 does not always stand for "nothing". In each situation, 0 is the starting point that you measure from.

- Elevation: 0 feet is sea level.
- Celsius temperature: 0 °C is where water freezes. On the Fahrenheit scale, water freezes at 32 °F, so 0 °F is a colder temperature.
- Floors of a building: 0 can stand for the ground floor.
- A change in an account: 0 is no change.

```check
(choice
  (ask "A map says a place has an elevation of 0 feet. What does that tell you?")
  (right "The place is at sea level")
  (wrong "The place has no height to measure" "Elevation is measured from sea level. 0 feet tells you the place is exactly at sea level.")
  (wrong "The place is below sea level" "Below sea level is a negative elevation. 0 is sea level itself.")
  (hint "What is elevation measured from?"))
```

---

## Charges in science

Scientists also use positive and negative numbers for electric charge. Rub a balloon on dry hair: the balloon gets a negative charge, and your hair a positive charge. A charge of 0 says an object has as much positive as negative charge. You will meet charge again in science.

```check
(choice
  (ask "Which pair of words describes amounts in opposite directions?")
  (right "credit and debit")
  (wrong "deposit and credit" "A deposit and a credit both add money to an account. They go the same direction.")
  (wrong "debit and withdrawal" "A debit and a withdrawal both take money out. They go the same direction.")
  (hint "One adds money to an account; the other takes it out."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.NS.C.5: positive and negative numbers for temperature, elevation, credits and debits, and positive and negative electric charge")
```

---

## Worked example

```example
(example
  (problem "A submarine is 300 feet below sea level. A plane flies 3,000 feet above sea level. Write each as a number, and say what 0 stands for.")
  (step "Above sea level is positive: the plane is at 3,000 feet.")
  (step "Below sea level is negative: the submarine is at -300 feet.")
  (step "0 stands for sea level, the point both are measured from.")
  (answer "Plane: 3,000. Submarine: -300. 0 is sea level."))
```

```check
(text
  (ask "Now you: a cave is 85 feet below sea level. Write its elevation as a number of feet.")
  (accept "-85") (accept "- 85")
  (wrong-if "85" "85 feet would be above sea level. Below is negative: -85.")
  (hint "Below sea level: less than 0."))
```

---

## Practice

```check
(text
  (ask "You deposit 60 dollars into an account. Write the deposit as a number of dollars.")
  (accept "60") (accept "+60") (accept "+ 60")
  (wrong-if "-60" "A deposit puts money in, so it is positive: 60.")
  (hint "Money in is positive."))
```

```check
(choice
  (ask "In a game, a score change of 0 points stands for")
  (right "no gain and no loss")
  (wrong "a loss of all your points" "A change of 0 is no change. Losing points is a negative change.")
  (wrong "the lowest score in the game" "A change tells you how the score moved. 0 tells you it did not move.")
  (hint "0 is the starting point between gaining and losing."))
```

---

```check
(text
  (ask "An elevator goes from the ground floor (0) to 3 floors below it. Write the floor as a number.")
  (accept "-3") (accept "- 3")
  (wrong-if "3" "3 would be 3 floors above the ground floor. Below is negative.")
  (hint "Below the ground floor: less than 0."))
```

```check
(choice
  (ask "The temperature is 0 °C. Which is true?")
  (right "It is the temperature at which water freezes")
  (wrong "There is no temperature at all" "0 °C is a real temperature: the one where water freezes. Colder ones are below zero.")
  (wrong "It is the coldest temperature there is" "Temperatures go far below 0 °C, such as -20 °C on a cold winter day in many places.")
  (hint "What happens to water at 0 °C?"))
```

In each situation, positive and negative numbers point in opposite directions, and 0 is the starting point you measure from.
