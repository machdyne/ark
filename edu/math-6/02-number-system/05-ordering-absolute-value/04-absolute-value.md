# Absolute value

```lesson
(objective "Find the absolute value of a rational number as its distance from 0, such as |-6| = 6, |6| = 6 and |0| = 0.")
(standards "6.NS.C.7c")
(minutes 20)
(keywords "absolute value")
```

Every number has a distance from 0 on the number line, and that distance has a name.

The **absolute value** of a number is its distance from 0 on the number line. You write it between two bars: |-6| is "the absolute value of -6". -6 is 6 steps from 0, so |-6| = 6.

```figure
(define v (slider 'v -7 7 -6 "Number" 1))
(number-line 20 300 150 -8 8 1 2)
(if (not (= v 0)) (nl-jump 0 v 'cool))
(nl-mark v 'warm (fmt v 0))
(text 160 40 (string-append "distance from 0: " (fmt (abs v) 0)) 'centre 'body 'bold)
```

```check
(number
  (ask "What is the absolute value of -4?")
  (answer 4) (from "abs(-4)")
  (wrong-if -4 "-4 is the number. Its absolute value is its distance from 0: 4 steps.")
  (hint "How many steps is -4 from 0?"))
```

---

## A number and its opposite

6 is also 6 steps from 0. So |6| = 6 too. A number and its opposite are the same distance from 0, so they have the same absolute value: |6| = |-6| = 6.

```check
(choice
  (several)
  (ask "Which numbers have an absolute value of 9? Choose all that do.")
  (right "9")
  (right "-9")
  (wrong "0" "0 is 0 steps from 0. Its absolute value is 0.")
  (wrong "1/9" "1/9 is less than 1 step from 0. Its absolute value is 1/9.")
  (hint "Which numbers are 9 steps from 0?"))
```

---

## Never negative

A distance is never less than 0, so an absolute value is never negative. The absolute value of a positive number is the number itself. The absolute value of a negative number is its opposite. And 0 is 0 steps from 0, so |0| = 0.

```check
(choice
  (ask "Which statement is true?")
  (right "|0| = 0" (true "abs(0) = 0"))
  (wrong "|0| = 1" (false "abs(0) = 1") "0 is no distance from itself. Its absolute value is 0.")
  (wrong "|-5| = -5" (false "abs(-5) = (-5)") "A distance is never negative. -5 is 5 steps from 0: |-5| = 5.")
  (hint "How far is each number from 0?"))
```

---

## Fractions and decimals

Rational numbers that are not integers have absolute values too. -2.5 is 2.5 steps from 0, so |-2.5| = 2.5. And |-3/4| = 3/4.

```check
(text
  (ask "What is |-1.25|?")
  (accept "1.25") (accept "1.250")
  (true "abs(-1.25) = 1.25")
  (wrong-if "-1.25" "An absolute value is a distance, never negative. -1.25 is 1.25 from 0.")
  (wrong-if "1" "-1.25 is more than 1 step from 0: 1 whole step and a quarter more.")
  (hint "How far is -1.25 from 0?"))
```

---

## Worked example

```example
(example
  (problem "Find |-7| and |3 1/2|.")
  (step "-7 is 7 steps left of 0. Its distance from 0 is 7.")
  (step "3 1/2 is 3 1/2 steps right of 0. Its distance from 0 is 3 1/2.")
  (answer "|-7| = 7 and |3 1/2| = 3 1/2"))
```

```check
(fraction
  (ask "Now you: what is |-2/3|?")
  (answer 2 3) (equivalent) (true "abs(-2/3) = 2/3")
  (wrong-if (3 2) "3/2 is the reciprocal of 2/3. The absolute value is the distance from 0: 2/3.")
  (hint "How far is -2/3 from 0?"))
```

---

## Practice

```check
(number
  (ask "What is |15|?")
  (answer 15) (from "abs(15)")
  (wrong-if -15 "15 is 15 steps from 0. A distance is never negative.")
  (hint "15 is right of 0."))
```

```check
(choice
  (ask "Which number has the greatest absolute value?")
  (right "-8" (true "abs(-8) > abs(5)") (true "abs(-8) > abs(-3)"))
  (wrong "5" (false "abs(5) > abs(-8)")
    "5 is greater than -8, but -8 is farther from 0: 8 steps.")
  (wrong "-3" (false "abs(-3) > abs(-8)")
    "-3 is only 3 steps from 0. -8 is 8 steps away.")
  (hint "Which is farthest from 0, on either side?"))
```

---

```check
(choice
  (ask "Which is true for every number?")
  (right "Its absolute value is 0 or greater")
  (wrong "Its absolute value is greater than 0" "0 has absolute value 0, which is not greater than 0.")
  (wrong "Its absolute value is its opposite" "That is true only for negative numbers and 0. |6| = 6, not -6.")
  (hint "Think of 6, -6 and 0."))
```

```check
(text
  (ask "What is |-0.4|?")
  (accept "0.4") (accept ".4") (accept "0.40")
  (true "abs(-0.4) = 0.4")
  (wrong-if "-0.4" "An absolute value is never negative. -0.4 is 0.4 from 0.")
  (hint "Distance from 0."))
```

The absolute value of a number is its distance from 0: never negative, the same for a number and its opposite, and 0 for 0.
