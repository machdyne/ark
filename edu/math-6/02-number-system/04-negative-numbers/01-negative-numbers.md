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

# Lecture

## A cold night

It is a winter evening, and the thermometer reads 10 degrees. As the
night goes on, it gets colder.

The temperature drops to 0. But it does not stop there. It keeps
falling.

By morning, it is 5 degrees below zero. How do you write a number that
is less than 0?

```figure
(define t (seconds))
(define v (if (>= (said) 1) (- 10 (* 15 (min 1 (/ t 6)))) 10))
(define vv (if (>= (said) 2) -5 v))
(m6p2-vline 120 30 210 -10 10 1 5 "0 degrees")
(m6p2-vmark vv 'warm)
(text 250 60 "degrees" 'centre 'small)
(text 250 90 (fmt vv 0) 'centre 'big 'bold)
(if (>= (said) 2) (text 250 150 "5 below zero" 'centre 'small))
(if (>= (said) 2) (text 250 180 "how to write it?" 'centre 'small 'bold))
```

---

## Negative numbers

You write it with a dash in front: negative 5. A number less than 0 is
called a negative number.

On a number line, negative numbers are to the left of 0. Negative 5 is
5 steps to the left.

Each step to the left is 1 less: negative 1, negative 2, negative 3, and
so on. The line goes on forever.

```figure
(number-line 30 290 130 -6 6 1 2)
(text 160 50 "-5" 'centre 'big 'bold)
(if (>= (said) 1)
  (begin
    (nl-mark -5 'warm "-5")
    (nl-mark 0 'paper "0")))
(if (>= (said) 2)
  (begin
    (nl-jump 0 -1 'cool "-1")
    (nl-jump -1 -2 'cool "-1")
    (nl-jump -2 -3 'cool "-1")
    (arrow 40 190 20 190 'ink 1.5)
    (text 60 194 "forever" 'left 'tiny)))
```

---

## Positive numbers and 0

Numbers greater than 0 are positive. They are to the right of 0.

You could write positive 5 with a plus sign in front. But most of the
time, you just write 5.

And 0 itself? It is neither positive nor negative. It is the place
where the negatives end and the positives begin.

```figure
(number-line 30 290 120 -6 6 1 2)
(if (>= (said) 0)
  (begin
    (rect (nl-x 0.15) 80 (- (nl-x 6) (nl-x 0.15)) 12 'cool)
    (text (nl-x 3) 70 "positive" 'centre 'small 'bold)))
(if (>= (said) 1) (text (nl-x 5) 160 "+5 = 5" 'centre 'small))
(if (>= (said) 2)
  (begin
    (rect (nl-x -6) 80 (- (nl-x -0.15) (nl-x -6)) 12 'warm)
    (text (nl-x -3) 70 "negative" 'centre 'small 'bold)
    (nl-mark 0 'paper "0")
    (text 160 205 "0 is neither" 'centre 'body 'bold)))
```

---

## Negative, not minus

When you see a dash in front of 5, read it as "negative 5". Some people
say "minus 5", but that is a different idea.

Minus is the name for taking away, as in 7 minus 4. That is an action.

The dash in front of a number on its own tells you where the number is:
below 0.

```figure
(text 160 60 "-5   \"negative 5\"" 'centre 'big 'bold)
(if (>= (said) 1) (text 160 120 "7 - 4   \"7 minus 4\"" 'centre 'body))
(if (>= (said) 1) (text 160 142 "taking away" 'centre 'small))
(if (>= (said) 2) (text 160 200 "-5 on its own: below 0" 'centre 'small 'bold))
```

---

## Below the street

Negative numbers are useful whenever there is a zero to count from.

In a parking garage, the street is level 0. Floors above are 1, 2 and
3.

Floors under the street are negative. One level down is negative 1. Two
levels down is negative 2.

```figure
(m6p2-vline 120 30 200 -2 3 1 1 "street")
(define (floor-box v)
  (frame 190 (- (m6p2-vy v) 12) 80 24 'grey 1))
(for-range 0 4 (lambda (k) (floor-box k)))
(if (>= (said) 1) (m6p2-vmark 2 'cool "above"))
(if (>= (said) 2)
  (begin
    (floor-box -1) (floor-box -2)
    (m6p2-vmark -2 'warm "2 down")))
```

---

## Count the steps

Here is a common slip. Point A is 3 steps left of 0. Some people count
the ticks and say negative 4. Count the steps, not the ticks.

Another: what is 2 steps to the right of negative 5? Going right, the
numbers get bigger. Negative 4, then negative 3.

So the answer is negative 3, not negative 7. Negative 7 is to the left.

```figure
(number-line 30 290 110 -8 2 1 1)
(nl-mark -3 'warm "A")
(if (>= (said) 1)
  (begin
    (nl-mark -5 'cool "")
    (nl-jump -5 -4 'ink "1")
    (nl-jump -4 -3 'ink "2")))
(if (>= (said) 2) (text 160 200 "right: bigger    left: smaller" 'centre 'small 'bold))
```

---

## An example, slowly

A diver swims 12 feet below the surface of a lake. The surface is 0.
What number gives the diver's place?

Above the surface would be positive. The surface is 0.

Below the surface is less than 0. 12 feet below is negative 12.

```figure
(still
  (rect 120 70 160 150 'sky)
  (line 40 70 280 70 'ink 2)
  (text 270 62 "surface: 0" 'right 'small))
(define y (+ 70 (* 120 (min 1 (/ (seconds) 4)))))
(circle 200 y 7 'ink)
(line 200 y 215 (- y 6) 'ink 2)
(if (>= (said) 2)
  (begin
    (line 112 70 112 190 'ink 1)
    (line 106 190 118 190 'ink 1)
    (text 104 194 "-12 feet" 'right 'small 'bold)))
```

---

## In short

Negative numbers are less than 0. You write them with a dash in front
and read them as "negative".

They sit to the left of 0 on a number line, or below 0 on a
thermometer.

Positive numbers are greater than 0. And 0 is neither.

```figure
(number-line 30 290 120 -6 6 1 2)
(nl-mark -4 'warm "-4")
(if (>= (said) 1) (text 90 70 "less than 0" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (nl-mark 4 'cool "4")
    (text 230 70 "greater than 0" 'centre 'small 'bold)
    (text 160 190 "0: neither" 'centre 'body 'bold)))
```
