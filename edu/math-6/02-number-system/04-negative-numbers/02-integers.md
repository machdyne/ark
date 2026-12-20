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

# Lecture

## A family of numbers

Last time, you met negative numbers. Now put them together with the
whole numbers: 0, 1, 2, 3, and so on.

Add negative 1, negative 2, negative 3, and so on, to the left of 0.
Together, all these numbers are called the integers.

Each integer sits on a tick mark, one whole step from the next.

```figure
(still (text 160 40 "the integers" 'centre 'body 'bold))
(number-line 30 290 120 -6 6 1 1)
(for-range 0 7 (lambda (k) (dot (nl-x k) (nl-y) 'cool)))
(text 225 90 "whole numbers" 'centre 'small)
(if (>= (said) 1)
  (begin
    (for-range 1 7 (lambda (k) (dot (nl-x (- k)) (nl-y) 'warm)))
    (text 95 90 "negative" 'centre 'small)))
(if (>= (said) 2) (text 160 190 "integers sit on the ticks" 'centre 'body 'bold))
```

---

## Between the ticks

Numbers between the ticks are not integers. One half sits between 0
and 1, so it is not an integer.

Negative 2.5 sits halfway between negative 3 and negative 2. It is not
an integer either.

Every whole number is an integer. But not every integer is a whole
number. Negative 4 is an integer, and it is not a whole number.

```figure
(still (text 160 40 "between the ticks" 'centre 'body 'bold))
(number-line 30 290 120 -4 4 1 1)
(nl-mark 0.5 'cool "1/2")
(if (>= (said) 1) (nl-mark -2.5 'warm "-2.5"))
(if (>= (said) 2)
  (begin
    (text 160 186 "whole numbers: all integers" 'centre 'small)
    (text 160 208 "-4: an integer, not a whole number" 'centre 'small)))
```

---

## Placing an integer

To place a negative integer, start at 0 and count steps to the left.
Negative 6 is 6 steps to the left.

A positive integer is that many steps to the right. So 4 is 4 steps to
the right of 0.

```figure
(still (text 160 40 "start at 0, count steps" 'centre 'body 'bold))
(number-line 30 290 120 -8 8 1 2)
(define j (min 6 (floor (/ (seconds) 0.6))))
(for-range 0 j (lambda (k) (nl-jump (- k) (- (- k) 1) 'cool "")))
(if (>= j 6) (nl-mark -6 'warm "-6"))
(text 90 186 "6 steps left: -6" 'centre 'small)
(if (>= (said) 1)
  (begin
    (for-range 0 4 (lambda (k) (nl-jump k (+ k 1) 'cool "")))
    (nl-mark 4 'warm "4")
    (text 236 186 "4 steps right: 4" 'centre 'small)))
```

---

## Reading a point

Often only some ticks have numbers. On this line, every second tick is
labeled.

Point A sits one tick to the left of negative 4. Going left, numbers
get less. So A is negative 5.

Check from the other side. A is one tick to the right of negative 6.
Going right, numbers get greater: negative 5 again.

```figure
(still (text 160 40 "every second tick is labeled" 'centre 'small 'bold))
(number-line 30 290 120 -10 10 1 2)
(nl-mark -5 'warm "A")
(if (>= (said) 1)
  (begin
    (ring (nl-x -4) (nl-y) 7 'ink 1)
    (text 160 180 "left of -4: 1 less, -5" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (ring (nl-x -6) (nl-y) 7 'ink 1)
    (text 160 204 "right of -6: 1 more, -5" 'centre 'small)))
```

---

## Bigger steps

Not every number line counts by 1. On this line, each tick is 5 more
than the tick to its left.

Point P is 4 ticks to the left of 0. 4 ticks of 5 make 20, so P is at
negative 20.

So always check the size of a step before you count.

```figure
(still (text 160 40 "each tick: 5" 'centre 'body 'bold))
(number-line 30 290 120 -30 30 5 30)
(nl-mark -20 'warm "P")
(if (>= (said) 1)
  (begin
    (for-range 0 4 (lambda (k) (nl-jump (* -5 k) (* -5 (+ k 1)) 'cool "")))
    (text 160 186 "4 ticks x 5 = 20: P is -20" 'centre 'small)))
(if (>= (said) 2) (text 160 208 "check the step first" 'centre 'small 'bold))
```

---

## Two slips

Two slips are common. The first is to forget the negative sign. A
point to the left of 0 is always negative.

The second is to count ticks instead of steps. From 0 to negative 3
there are 3 steps, but 4 tick marks, if you count the one at 0.

```figure
(still (text 160 40 "left of 0: negative" 'centre 'body 'bold))
(number-line 30 290 120 -5 5 1 5)
(nl-mark -3 'warm "?")
(text 160 184 "not 3, but -3" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (nl-jump 0 -1 'cool "1")
    (nl-jump -1 -2 'cool "2")
    (nl-jump -2 -3 'cool "3")
    (text 160 208 "3 steps, but 4 ticks" 'centre 'small)))
```

---

## Days from the play

Integers help whenever you count from a starting point. Say the school
play is on day 0.

Three days before the play is day negative 3. The day before is day
negative 1.

The day after the play is day 1. Every day gets an integer.

```figure
(still (text 160 40 "days from the play" 'centre 'body 'bold))
(number-line 30 290 140 -4 4 1 1)
(nl-mark 0 'cool "play")
(if (>= (said) 1)
  (begin
    (nl-mark -3 'warm "")
    (nl-mark -1 'warm "")
    (text (nl-x -3) 80 "3 before" 'centre 'small)
    (text (nl-x -1) 80 "1 before" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (nl-mark 1 'warm "")
    (text (nl-x 1) 80 "1 after" 'centre 'small)))
```

---

## An example, slowly

Here is one slowly. How many integers are there from negative 5 to 3,
counting both ends?

Count the negative ones first, from negative 5 up to negative 1. That
makes 5.

Then 0. That is 1 more, and it is the one people forget.

Then 1, 2 and 3: 3 more. In all, 5 plus 1 plus 3 is 9 integers.

```figure
(still (text 160 40 "from -5 to 3: how many?" 'centre 'body 'bold))
(number-line 30 290 120 -6 4 1 1)
(if (>= (said) 1)
  (begin
    (for-range 1 6 (lambda (k) (dot (nl-x (- k)) (nl-y) 'warm)))
    (text (nl-x -3) 90 "5" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (ring (nl-x 0) (nl-y) 6 'ink 2)
    (text (nl-x 0) 90 "1" 'centre 'body 'bold)))
(if (>= (said) 3)
  (begin
    (for-range 1 4 (lambda (k) (dot (nl-x k) (nl-y) 'cool)))
    (text (nl-x 2) 90 "3" 'centre 'body 'bold)
    (text 160 190 "5 + 1 + 3 = 9" 'centre 'big 'bold)))
```

---

## In short

The integers are the whole numbers, together with negative 1, negative
2, negative 3, and so on.

Each one sits on a tick, a whole step from the next. Fractions and
decimals between the ticks are not integers.

To place an integer, start at 0 and count steps: left for negative,
right for positive. Check the size of a step first.

```figure
(still (text 160 40 "integers" 'centre 'big 'bold))
(number-line 30 290 120 -5 5 1 1)
(if (>= (said) 1) (text 160 178 "on the ticks, not between" 'centre 'body))
(if (>= (said) 2) (text 160 206 "left: negative   right: positive" 'centre 'small 'bold))
```
