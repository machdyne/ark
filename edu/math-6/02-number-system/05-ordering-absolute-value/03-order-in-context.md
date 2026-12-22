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

# Lecture

## Two cold towns

On one cold morning, it is negative 3 degrees Celsius in one town. In
another town, it is negative 7 degrees.

On a thermometer, negative 3 is higher than negative 7. And higher on
a thermometer is warmer.

So negative 3 degrees is greater than negative 7 degrees. Here, the
inequality tells you something real: the first town is warmer.

```figure
(m6p2-vline 120 30 210 -10 10 1 2 "0 °C")
(m6p2-vmark -3 'cool "-3 °C")
(m6p2-vmark -7 'warm "-7 °C")
(if (>= (said) 1) (text 240 70 "higher: warmer" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (math 240 130 "-3 > -7" 22)
    (text 240 164 "the first town" 'centre 'small)
    (text 240 182 "is warmer" 'centre 'small 'bold)))
```

---

## What greater stands for

In the last two lessons, you compared and ordered numbers on a number
line. In real life, the numbers have units, and "greater" stands for
something.

For temperatures, greater is warmer. For elevations, greater is
higher.

For an account balance, greater is more money in the account, or less
money owed.

```figure
(still (text 160 36 "greater stands for ..." 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 84 "temperature: warmer" 'centre 'body)
    (text 160 118 "elevation: higher" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (text 160 152 "account balance: more money," 'centre 'body)
    (text 160 174 "or less owed" 'centre 'body)))
```

---

## Below sea level

Elevation tells you how high a place is, measured from sea level.
Below sea level, the elevation is negative.

A diver swims at negative 25 feet. The boat's anchor rests at negative
40 feet.

Negative 25 is greater than negative 40. So the diver is higher, closer
to the surface, even though both are below sea level.

```figure
(m6p2-vline 120 30 200 -50 10 5 10 "sea level")
(if (>= (said) 1)
  (begin
    (m6p2-vmark -25 'cool "diver")
    (m6p2-vmark -40 'warm "anchor")))
(if (>= (said) 2)
  (begin
    (math 245 120 "-25 > -40" 22)
    (text 245 156 "diver: higher" 'centre 'small 'bold)))
```

---

## Account balances

An account balance is the money in a bank account. If more is taken
out than was put in, the account balance is negative. Then you owe the
bank.

Jonah's account balance is negative 20 dollars. Elif's account balance
is negative 60 dollars.

Negative 20 is greater than negative 60. So Jonah's account balance is
greater: he owes the bank less.

And any positive account balance is greater than any negative one.
Having 5 dollars is better than owing anything.

```figure
(number-line 30 290 130 -70 10 5 10)
(text 160 40 "account balances, in dollars" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (nl-mark -20 'cool "Jonah")
    (nl-mark -60 'warm "Elif")))
(if (>= (said) 2) (text 160 178 "-20 > -60: Jonah owes less" 'centre 'small 'bold))
(if (>= (said) 3)
  (begin
    (nl-mark 5 'good "5")
    (text 160 204 "positive > negative" 'centre 'small)))
```

---

## Three steps to explain

To explain an inequality in real life, take three steps.

First, compare the numbers. Which one is greater on the number line?

Second, ask what greater stands for here: warmer, higher, or more
money.

Third, say it in a sentence. Negative 80 feet is greater than negative
120 feet. So a place at negative 80 feet is higher.

```figure
(still (text 160 36 "explain it in 3 steps" 'centre 'body 'bold))
(if (>= (said) 1) (text 30 80 "1  compare: which is greater?" 'left 'small))
(if (>= (said) 2) (text 30 108 "2  greater stands for ...?" 'left 'small))
(if (>= (said) 3)
  (begin
    (text 30 136 "3  say it in a sentence" 'left 'small)
    (math 160 180 "-80 > -120" 22)
    (text 160 210 "-80 feet is higher" 'centre 'small 'bold)))
```

---

## Look past the digits

A common slip is to look only at the digits. Someone says negative 18
degrees Fahrenheit is warmer than negative 6, because 18 is more
than 6.

But negative 18 is lower on the thermometer. It is 18 degrees below
zero, and that is much colder.

So negative 6 degrees is greater, and it is warmer.

```figure
(m6p2-vline 120 30 210 -20 5 1 5 "0 °F")
(m6p2-vmark -6 'cool "-6 °F")
(m6p2-vmark -18 'warm "-18 °F")
(text 245 60 "18 > 6, so" 'centre 'small)
(text 245 78 "-18 is warmer?" 'centre 'small)
(if (>= (said) 1) (text 245 120 "lower: colder" 'centre 'small 'bold))
(if (>= (said) 2) (math 245 168 "-6 > -18" 22))
```

---

## Two ways to say it

Every inequality can be said two ways. Negative 3 degrees is greater
than negative 7 degrees: it is warmer.

Turn it around. Negative 7 degrees is less than negative 3 degrees: it
is colder.

Both sentences tell the same story. When the numbers swap, the sign
turns, and warmer becomes colder.

```figure
(math 160 60 "-3 > -7" 24)
(text 160 92 "-3 °C is warmer" 'centre 'small)
(if (>= (said) 1)
  (begin
    (math 160 140 "-7 < -3" 24)
    (text 160 172 "-7 °C is colder" 'centre 'small)))
(if (>= (said) 2) (text 160 208 "swap the numbers, turn the words" 'centre 'small 'bold))
```

---

## One more, slowly

Here is one slowly. A freezer is at negative 18 degrees Celsius.
Outside, it is negative 9 degrees. Compare them.

Place them on a thermometer. Negative 9 is higher than negative 18.

Higher is greater, so negative 9 is greater than negative 18.

For temperatures, greater stands for warmer. So it is warmer outside
than in the freezer. Or the other way round: the freezer is colder.

```figure
(m6p2-vline 120 30 210 -20 5 1 5 "0 °C")
(if (>= (said) 1)
  (begin
    (m6p2-vmark -9 'cool "outside")
    (m6p2-vmark -18 'warm "freezer")))
(if (>= (said) 2) (math 245 90 "-9 > -18" 22))
(if (>= (said) 3)
  (begin
    (text 245 128 "outside: warmer" 'centre 'small 'bold)
    (text 245 150 "freezer: colder" 'centre 'small)))
```

---

## In short

An inequality about real things says more than which number is
greater.

Ask what greater stands for: warmer, higher, or more money.

Then say it in a sentence. And look past the digits: below zero, the
bigger the digits, the lower it is.

```figure
(still (text 160 50 "greater stands for ..." 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 100 "warmer, higher," 'centre 'body)
    (text 160 124 "more money" 'centre 'body)))
(if (>= (said) 2) (text 160 176 "below zero: bigger digits, lower" 'centre 'small 'bold))
```
