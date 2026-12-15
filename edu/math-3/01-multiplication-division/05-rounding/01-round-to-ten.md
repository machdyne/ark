# Round to the nearest ten

```lesson
(objective "Round a whole number to the nearest 10 using a number line.")
(standards "3.NBT.A.1")
(minutes 20)
(keywords "round (a number)")
```

You can swap a number for the closest ten, to make it easy to work with.

Look at 43 on the number line. It is between 40 and 50. It is 3 away
from 40 and 7 away from 50. So 40 is the nearest ten.

To **round** a number to the nearest ten is to find the ten it is
closest to. 43 rounds to 40.

```figure
(number-line 30 290 110 40 50 1 10)
(nl-mark 43 'ink "43")
(arrow (nl-x 43) 140 (nl-x 40) 140 'ink 1.5)
(label 160 180 "43 is closer to 40." 'body)
```

```check
(number
  (ask "Round 48 to the nearest ten.")
  (answer 50)
  (wrong-if 40 "40 is the ten below 48. But 48 is only 2 away from 50 and 8 away from 40. 50 is nearer.")
  (wrong-if 48 "Rounding changes 48 to a ten. Which ten, 40 or 50, is closer to 48?")
  (hint "Is 48 closer to 40 or to 50?"))
```

---

## Find the 2 tens

To round, first find the 2 tens on each side of the number.

- 67 is between 60 and 70.
- 21 is between 20 and 30.
- 85 is between 80 and 90.

In a 2-digit number, the tens digit gives the ten below. Add 10 to
get the ten above.

```check
(choice
  (ask "Which 2 tens is 74 between?")
  (right "70 and 80")
  (wrong "60 and 70"
    "74 is more than 70. It has 7 tens, so it is between 70 and 80.")
  (wrong "74 and 84"
    "Tens end in 0. 74 has 7 tens: it is between 70 and 80.")
  (hint "74 has 7 tens. What is 1 more ten?"))
```

---

## Which ten is closer?

Move the slider. The arrow points to the nearest ten.

```figure
(define v (slider 'v 10 99 62 "Number" 1))
(define lo (* 10 (floor (/ v 10))))
(define d (- v lo))
(define r (if (< d 5) lo (+ lo 10)))
(number-line 30 290 110 lo (+ lo 10) 1 10)
(nl-mark v 'ink (fmt v 0))
(if (> d 0) (arrow (nl-x v) 140 (nl-x r) 140 'ink 1.5))
(label 160 180 (if (= d 5) (string-append (fmt v 0) " is halfway. Lesson 3 shows how.")
  (string-append (fmt v 0) " rounds to " (fmt r 0) ".")) 'body)
```

If the ones digit is 1, 2, 3 or 4, the number is closer to the ten
below. If it is 6, 7, 8 or 9, it is closer to the ten above.

```check
(number
  (ask "Round 62 to the nearest ten.")
  (answer 60)
  (wrong-if 70 "70 is 8 away from 62, but 60 is only 2 away. 62 is closer to 60.")
  (hint "The ones digit is 2."))
```

---

## Worked example

```example
(example
  (problem "Round 37 to the nearest ten.")
  (step "37 is between 30 and 40.")
  (step "37 is 7 away from 30 and 3 away from 40.")
  (step "40 is closer.")
  (answer "37 rounds to 40."))
```

```example
(example
  (problem "Round 81 to the nearest ten.")
  (step "81 is between 80 and 90.")
  (step "81 is 1 away from 80 and 9 away from 90.")
  (step (number (ask "What is 81 rounded to the nearest ten?") (answer 80)
    (wrong-if 90 "90 is 9 away from 81, but 80 is only 1 away.")))
  (answer "81 rounds to 80."))
```

---

## Practice

```check
(number
  (ask "Round 26 to the nearest ten.")
  (answer 30)
  (wrong-if 20 "26 is 6 away from 20 and 4 away from 30. 30 is nearer.")
  (hint "Is 26 closer to 20 or 30?"))
```

```check
(number
  (ask "Round 93 to the nearest ten.")
  (answer 90)
  (wrong-if 100 "100 is 7 away from 93, but 90 is only 3 away.")
  (hint "93 is between 90 and 100."))
```

---

```check
(number
  (ask "Round 158 to the nearest ten.")
  (answer 160)
  (wrong-if 150 "158 is 8 away from 150 and 2 away from 160. 160 is nearer.")
  (wrong-if 200 "That rounds to the nearest hundred. The nearest ten to 158 is 150 or 160.")
  (hint "158 is between 150 and 160."))
```

```check
(choice (several)
  (ask "Which numbers round to 50? Choose all.")
  (right "52")
  (right "47")
  (wrong "57"
    "57 is between 50 and 60, and 3 away from 60. It rounds to 60.")
  (wrong "41"
    "41 is 1 away from 40 and 9 away from 50. It rounds to 40.")
  (hint "Find the numbers closer to 50 than to any other ten."))
```

So: to round to the nearest ten, find the 2 tens around the number and pick the closer one.

# Lecture

## Close enough

Sometimes you do not need the exact number. Close is good enough.

Say a book has 43 pages. You can say it has about 40 pages.

That is called rounding. You swap a number for the ten that is closest to it.

```figure
(still
  (frame 110 40 100 80 'ink 1.5)
  (line 160 40 160 120 'ink 1)
  (text 160 140 "43 pages" 'centre 'body))
(if (>= (said) 1) (text 160 180 "about 40 pages" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 210 "rounding" 'centre 'body))
```

---

## How far to each ten?

Here is 43 on a number line. It sits between 40 and 50.

Count from 43 down to 40. That is 3 steps.

Now count from 43 up to 50. That is 7 steps.

3 steps is less than 7 steps. So 40 is the nearest ten. 43 rounds to 40.

```figure
(number-line 40 280 110 40 50 1 10)
(nl-mark 43 'ink "43")
(if (>= (said) 1)
  (begin
    (line (nl-x 40) 140 (nl-x 43) 140 'ink 1.5)
    (line (nl-x 40) 135 (nl-x 40) 145 'ink 1.5)
    (line (nl-x 43) 135 (nl-x 43) 145 'ink 1.5)
    (text (nl-x 41.5) 160 "3 away" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (line (nl-x 43) 140 (nl-x 50) 140 'ink 1.5)
    (line (nl-x 50) 135 (nl-x 50) 145 'ink 1.5)
    (text (nl-x 46.5) 160 "7 away" 'centre 'small)))
(if (>= (said) 3) (text 160 204 "43 rounds to 40" 'centre 'big 'bold))
```

---

## Find the two tens

First, find the tens on each side of your number.

67 is between 60 and 70.

21 is between 20 and 30. And 85 is between 80 and 90.

In a 2-digit number, the tens digit gives the ten below. 67 has 6 tens, so the ten below is 60. Add 10 to get the ten above: 70.

```figure
(define (row y lo v show)
  (line 80 y 240 y 'ink 1.5)
  (line 80 (- y 5) 80 (+ y 5) 'ink 1.5)
  (line 240 (- y 5) 240 (+ y 5) 'ink 1.5)
  (circle (+ 80 (* 16 (- v lo))) y 4 'ink)
  (text (+ 80 (* 16 (- v lo))) (- y 10) (fmt v 0) 'centre 'small 'bold)
  (if show
    (begin
      (text 80 (+ y 20) (fmt lo 0) 'centre 'small)
      (text 240 (+ y 20) (fmt (+ lo 10) 0) 'centre 'small))))
(row 50 60 67 (>= (said) 1))
(row 100 20 21 (>= (said) 2))
(row 150 80 85 (>= (said) 2))
(if (>= (said) 3) (text 160 200 "6 tens: 60. One more ten: 70." 'centre 'small))
```

---

## The ones digit tells you

Watch the number move from 41 to 49.

When the ones digit is 1, 2, 3 or 4, the number is closer to the ten below.

When the ones digit is 6, 7, 8 or 9, the number is closer to the ten above.

And 45 is right in the middle. A later lesson shows what to do then.

```figure
(define t (floor (/ (seconds) 1.2)))
(define v (if (= (said) 1) (+ 41 (modulo t 4))
          (if (= (said) 2) (+ 46 (modulo t 4))
          (if (= (said) 3) 45 (+ 41 (modulo t 9))))))
(define r (if (< v 45) 40 50))
(number-line 40 280 110 40 50 1 10)
(nl-mark v 'ink (fmt v 0))
(if (not (= v 45)) (arrow (nl-x v) 140 (nl-x r) 140 'ink 1.5))
(text 160 190
  (if (= v 45) "45 is halfway" (string-append (fmt v 0) " rounds to " (fmt r 0)))
  'centre 'body 'bold)
```

---

## A slip to watch for

Here is a slip people make. 48 has 4 tens, so some people say it rounds to 40.

But look. 48 is 8 away from 40. It is only 2 away from 50.

So 48 rounds to 50. Rounding finds the closest ten, not always the ten below.

```figure
(number-line 40 280 110 40 50 1 10)
(nl-mark 48 'ink "48")
(if (= (said) 0) (text 160 196 "40?" 'centre 'big))
(if (>= (said) 1)
  (begin
    (line (nl-x 40) 140 (nl-x 48) 140 'ink 1.5)
    (line (nl-x 40) 135 (nl-x 40) 145 'ink 1.5)
    (line (nl-x 48) 135 (nl-x 48) 145 'ink 1.5)
    (text (nl-x 44) 160 "8 away" 'centre 'small)
    (line (nl-x 48) 150 (nl-x 50) 150 'ink 1.5)
    (line (nl-x 50) 145 (nl-x 50) 155 'ink 1.5)
    (text (nl-x 49) 172 "2 away" 'centre 'small)))
(if (>= (said) 2) (text 160 206 "48 rounds to 50" 'centre 'big 'bold))
```

---

## An example, slowly

Let us round 37.

First, find the tens. 37 is between 30 and 40.

Then count. 37 is 7 away from 30. It is 3 away from 40.

40 is closer. So 37 rounds to 40.

```figure
(still (text 160 48 "round 37" 'centre 'big))
(if (>= (said) 1)
  (begin
    (number-line 40 280 110 30 40 1 10)
    (nl-mark 37 'ink "37")))
(if (>= (said) 2)
  (begin
    (line (nl-x 30) 140 (nl-x 37) 140 'ink 1.5)
    (line (nl-x 30) 135 (nl-x 30) 145 'ink 1.5)
    (line (nl-x 37) 135 (nl-x 37) 145 'ink 1.5)
    (line (nl-x 40) 135 (nl-x 40) 145 'ink 1.5)
    (line (nl-x 37) 140 (nl-x 40) 140 'ink 1.5)
    (text (nl-x 33.5) 160 "7 away" 'centre 'small)
    (text (nl-x 38.5) 160 "3 away" 'centre 'small)))
(if (>= (said) 3) (text 160 206 "37 rounds to 40" 'centre 'big 'bold))
```

---

## Bigger numbers

This works for bigger numbers too. Take 158.

158 is between 150 and 160.

It is 8 away from 150, but only 2 away from 160. So 158 rounds to 160.

Do not jump to 200. That is the nearest hundred, not the nearest ten.

```figure
(still (text 160 48 "round 158" 'centre 'big))
(if (>= (said) 1)
  (begin
    (number-line 40 280 110 150 160 1 10)
    (nl-mark 158 'ink "158")))
(if (>= (said) 2)
  (begin
    (arrow (nl-x 158) 140 (nl-x 160) 140 'ink 1.5)
    (text 160 180 "158 rounds to 160" 'centre 'big 'bold)))
(if (>= (said) 3) (text 160 210 "not 200" 'centre 'body))
```

---

## Where you round

People round all the time. Say 38 children go on a trip.

A teacher might just say about 40 children. That is close, and it is easy to say.

Rounding makes numbers easy to say. It also makes them easy to add in your head.

```figure
(still
  (for-range 0 38
    (lambda (i) (circle (+ 46 (* 26 (modulo i 10))) (+ 46 (* 24 (quotient i 10))) 7 'ink)))
  (text 160 160 "38 children" 'centre 'body))
(if (>= (said) 1)
  (begin
    (ring 254 118 7 'ink 1.5)
    (ring 280 118 7 'ink 1.5)
    (text 160 196 "about 40" 'centre 'big 'bold)))
```

---

## In short

To round to the nearest ten, find the 2 tens around the number.

Then pick the ten that is closer.

The ones digit tells you fast. 1 to 4, go down to the ten below. 6 to 9, go up to the ten above.

```figure
(number-line 40 280 110 60 70 1 10)
(nl-mark 62 'ink "62")
(nl-mark 67 'ink "67")
(if (>= (said) 1)
  (begin
    (arrow (nl-x 62) 140 (nl-x 60) 140 'ink 1.5)
    (arrow (nl-x 67) 140 (nl-x 70) 140 'ink 1.5)))
(if (>= (said) 2)
  (begin
    (text 160 186 "1 to 4: down" 'centre 'body 'bold)
    (text 160 210 "6 to 9: up" 'centre 'body 'bold)))
```
