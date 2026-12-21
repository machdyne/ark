# Round to the nearest hundred

```lesson
(objective "Round a whole number to the nearest 100 using a number line.")
(standards "3.NBT.A.1")
(minutes 20)
```

You can round bigger numbers to the nearest hundred, the same way.

Look at 320. It is between 300 and 400. It is 20 away from 300 and 80
away from 400. So 320 rounds to 300.

```figure
(number-line 30 290 110 300 400 10 100)
(nl-mark 320 'ink "320")
(arrow (nl-x 320) 140 (nl-x 300) 140 'ink 1.5)
(label 160 180 "320 is closer to 300." 'body)
```

```check
(number
  (ask "Round 380 to the nearest hundred.")
  (answer 400)
  (wrong-if 300 "380 is 80 away from 300 and only 20 away from 400. 400 is closer.")
  (wrong-if 380 "380 is a multiple of 10, but not of 100. Which hundred is it closer to?")
  (hint "Is 380 closer to 300 or 400?"))
```

---

## Find the 2 hundreds

The hundreds digit gives the hundred below. Add 100 to get the hundred
above. 562 is between 500 and 600.

Then look at the tens digit. If it is 0 to 4, the number is closer to
the hundred below. If it is 6 to 9, it is closer to the hundred above.

```figure
(define v (slider 'v 100 999 562 "Number" 1))
(define lo (* 100 (floor (/ v 100))))
(define d (- v lo))
(define r (if (< d 50) lo (+ lo 100)))
(number-line 30 290 110 lo (+ lo 100) 10 100)
(nl-mark v 'ink (fmt v 0))
(if (> d 0) (arrow (nl-x v) 140 (nl-x r) 140 'ink 1.5))
(label 160 180 (if (= d 50) (string-append (fmt v 0) " is halfway. Lesson 3 shows how.")
  (string-append (fmt v 0) " rounds to " (fmt r 0) ".")) 'body)
```

```check
(number
  (ask "Round 562 to the nearest hundred.")
  (answer 600)
  (wrong-if 500 "562 is 62 away from 500 and only 38 away from 600. 600 is closer.")
  (wrong-if 560 "560 is 562 rounded to the nearest ten. To the nearest hundred, pick 500 or 600.")
  (hint "Look at the tens digit, 6."))
```

---

## Hundred or ten?

Read the question with care. 247 rounds to 250 to the nearest ten. It
rounds to 200 to the nearest hundred.

```check
(choice
  (ask "Round 718 to the nearest hundred.")
  (right "700")
  (wrong "720"
    "720 is the nearest ten. The nearest hundred is 700 or 800.")
  (wrong "800"
    "718 is only 18 more than 700. It is 82 away from 800.")
  (hint "Which hundreds is 718 between?"))
```

---

## Worked example

```example
(example
  (problem "Round 449 to the nearest hundred.")
  (step "449 is between 400 and 500.")
  (step "The tens digit is 4, so 449 is less than halfway, 450.")
  (step "400 is closer.")
  (answer "449 rounds to 400."))
```

```example
(example
  (problem "Round 873 to the nearest hundred.")
  (step "873 is between 800 and 900.")
  (step "The tens digit is 7, so it is past halfway, 850.")
  (step (number (ask "What is 873 rounded to the nearest hundred?") (answer 900)
    (wrong-if 800 "873 is 73 away from 800 and only 27 away from 900.")))
  (answer "873 rounds to 900."))
```

---

## Practice

```check
(number
  (ask "Round 230 to the nearest hundred.")
  (answer 200)
  (wrong-if 300 "230 is 30 away from 200 and 70 away from 300.")
  (hint "The tens digit is 3."))
```

```check
(number
  (ask "Round 961 to the nearest hundred.")
  (answer 1000)
  (wrong-if 900 "961 is 61 away from 900 and 39 away from 1000. 1000 is closer.")
  (wrong-if 960 "960 is the nearest ten. The nearest hundred is 900 or 1000.")
  (hint "The hundred after 900 is 1000."))
```

---

```check
(number
  (ask "Round 85 to the nearest hundred.")
  (answer 100)
  (wrong-if 0 "85 is 85 away from 0 and only 15 away from 100.")
  (wrong-if 90 "90 is the nearest ten. The nearest hundred is 0 or 100.")
  (hint "85 is between 0 and 100."))
```

So: to round to the nearest hundred, find the 2 hundreds around the number and pick the closer one.

# Lecture

## Bigger numbers

In the last lesson, you rounded to the nearest ten. Now the numbers get bigger.

Say a school has 320 children. You can say it has about 300 children.

That is rounding to the nearest hundred. You swap a number for the hundred that is closest to it.

```figure
(still
  (poly '(100 60 220 60 160 28) 'grey)
  (frame 110 60 100 60 'ink 1.5)
  (rect 150 95 20 25 'ink))
(if (>= (said) 1)
  (begin
    (text 160 150 "320 children" 'centre 'body)
    (text 160 184 "about 300" 'centre 'big 'bold)))
(if (>= (said) 2) (text 160 210 "the nearest hundred" 'centre 'body))
```

---

## How far to each hundred?

Here is 320 on a number line. It sits between 300 and 400.

From 300 up to 320 is 20.

From 320 up to 400 is 80.

20 is less than 80. So 300 is the nearest hundred. 320 rounds to 300.

```figure
(number-line 40 280 110 300 400 10 100)
(nl-mark 320 'ink "320")
(if (>= (said) 1)
  (begin
    (line (nl-x 300) 140 (nl-x 320) 140 'ink 1.5)
    (line (nl-x 300) 135 (nl-x 300) 145 'ink 1.5)
    (line (nl-x 320) 135 (nl-x 320) 145 'ink 1.5)
    (text (nl-x 310) 160 "20 away" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (line (nl-x 320) 140 (nl-x 400) 140 'ink 1.5)
    (line (nl-x 400) 135 (nl-x 400) 145 'ink 1.5)
    (text (nl-x 360) 160 "80 away" 'centre 'small)))
(if (>= (said) 3) (text 160 204 "320 rounds to 300" 'centre 'big 'bold))
```

---

## Find the two hundreds

First, find the hundreds on each side of your number. Take 562.

The hundreds digit is 5. So the hundred below is 500.

Add 100 to get the hundred above. That is 600. So 562 is between 500 and 600.

```figure
(still (text 160 50 "562" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (line 145 56 155 56 'ink 2)
    (text 160 86 "5 hundreds: 500" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (number-line 40 280 150 500 600 10 100)
    (nl-mark 562 'ink "562")
    (text 160 206 "between 500 and 600" 'centre 'body 'bold)))
```

---

## The tens digit tells you

Watch the number move between 500 and 600.

When the tens digit is 0, 1, 2, 3 or 4, the number is closer to the hundred below.

When the tens digit is 6, 7, 8 or 9, it is closer to the hundred above.

And 550 is right in the middle. A later lesson shows what to do then.

```figure
(number-line 40 280 110 500 600 10 100)
(define t (floor (/ (seconds) 1.2)))
(define lows '(512 538 527 541))
(define highs '(562 587 574 593))
(define v (if (= (said) 1) (list-ref lows (modulo t 4))
          (if (= (said) 2) (list-ref highs (modulo t 4))
          (if (= (said) 3) 550
            (if (even? t) (list-ref lows (modulo (quotient t 2) 4)) (list-ref highs (modulo (quotient t 2) 4)))))))
(define r (if (< v 550) 500 600))
(nl-mark v 'ink (fmt v 0))
(if (not (= v 550)) (arrow (nl-x v) 140 (nl-x r) 140 'ink 1.5))
(text 160 190
  (if (= v 550) "550 is halfway" (string-append (fmt v 0) " rounds to " (fmt r 0)))
  'centre 'body 'bold)
```

---

## Ten or hundred?

Here is a slip people make. They round to the wrong place.

Take 247. To the nearest ten, 247 rounds to 250.

But to the nearest hundred, 247 is between 200 and 300. It is only 47 away from 200. So it rounds to 200.

So read the question with care. Does it say ten, or hundred?

```figure
(text 160 30 (if (>= (said) 3) "ten or hundred?" "247") 'centre 'big 'bold)
(if (>= (said) 1)
  (begin
    (number-line 40 280 80 240 250 1 10)
    (nl-mark 247 'ink "247")
    (text 160 116 "nearest ten: 250" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (number-line 40 280 160 200 300 10 100)
    (nl-mark 247 'ink "247")
    (text 160 204 "nearest hundred: 200" 'centre 'small 'bold)))
```

---

## An example, slowly

Let's round 873 to the nearest hundred.

The hundreds digit is 8. So 873 is between 800 and 900.

873 is 73 away from 800. It is only 27 away from 900.

900 is closer. So 873 rounds to 900. The tens digit, 7, told you so too.

```figure
(still (text 160 40 "round 873" 'centre 'big))
(if (>= (said) 1)
  (begin
    (number-line 40 280 110 800 900 10 100)
    (nl-mark 873 'ink "873")))
(if (>= (said) 2)
  (begin
    (line (nl-x 800) 140 (nl-x 873) 140 'ink 1.5)
    (line (nl-x 800) 135 (nl-x 800) 145 'ink 1.5)
    (line (nl-x 873) 135 (nl-x 873) 145 'ink 1.5)
    (line (nl-x 873) 140 (nl-x 900) 140 'ink 1.5)
    (line (nl-x 900) 135 (nl-x 900) 145 'ink 1.5)
    (text (nl-x 836.5) 160 "73 away" 'centre 'small)
    (text (nl-x 886.5) 160 "27 away" 'centre 'small)))
(if (>= (said) 3) (text 160 204 "873 rounds to 900" 'centre 'big 'bold))
```

---

## Near 1000, and under 100

What about 961? The hundred below is 900. The hundred after 900 is 1000.

961 is 61 away from 900, but only 39 away from 1000. So 961 rounds to 1000.

Small numbers work too. 85 is between 0 and 100. It is only 15 away from 100, so it rounds to 100.

```figure
(number-line 40 280 70 900 1000 10 100)
(nl-mark 961 'ink "961")
(if (>= (said) 1)
  (begin
    (arrow (nl-x 961) 98 (nl-x 1000) 98 'ink 1.5)
    (text 160 120 "961 rounds to 1000" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (number-line 40 280 160 0 100 10 100)
    (nl-mark 85 'ink "85")
    (arrow (nl-x 85) 188 (nl-x 100) 188 'ink 1.5)
    (text 160 210 "85 rounds to 100" 'centre 'small 'bold)))
```

---

## About 500 tickets

People round to the nearest hundred all the time.

Say 487 tickets are sold for a school show. Someone might say about 500 tickets.

487 is only 13 away from 500. So about 500 is close, and easy to say.

```figure
(define (ticket x)
  (frame x 40 38 22 'ink 1.5)
  (line (+ x 28) 40 (+ x 28) 62 'grey 1))
(still
  (for-range 0 6 (lambda (i) (ticket (+ 38 (* 42 i)))))
  (text 160 84 "487 tickets" 'centre 'body))
(if (>= (said) 1) (text 160 210 "about 500" 'centre 'big 'bold))
(if (>= (said) 2)
  (begin
    (number-line 40 280 130 400 500 10 100)
    (nl-mark 487 'ink "487")
    (arrow (nl-x 487) 158 (nl-x 500) 158 'ink 1.5)
    (text 160 182 "only 13 away from 500" 'centre 'small)))
```

---

## In short

To round to the nearest hundred, find the 2 hundreds around the number.

Then pick the hundred that is closer.

The tens digit tells you fast. 0 to 4, go down to the hundred below. 6 to 9, go up to the hundred above.

```figure
(number-line 40 280 110 500 600 10 100)
(nl-mark 538 'ink "538")
(nl-mark 574 'ink "574")
(if (>= (said) 1)
  (begin
    (arrow (nl-x 538) 140 (nl-x 500) 140 'ink 1.5)
    (arrow (nl-x 574) 150 (nl-x 600) 150 'ink 1.5)))
(if (>= (said) 2)
  (begin
    (text 160 186 "0 to 4: down" 'centre 'body 'bold)
    (text 160 210 "6 to 9: up" 'centre 'body 'bold)))
```
