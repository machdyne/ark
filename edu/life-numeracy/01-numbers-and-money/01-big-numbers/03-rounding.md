# Rounding

```lesson
(objective "Round a whole number to the nearest 10, 100 or 1000.")
(minutes 20)
(keywords "round (a number)")
```

When an exact number is more detail than you need, you round it to a
simpler number close to it.

To **round** a number is to replace it with the nearest number that
ends in zeros: the nearest 10, 100 or 1000. A rent of 1,180 dollars is
"about 1,200 dollars" when rounded to the nearest 100.

On the number line, 1180 sits between 1100 and 1200, and it is closer
to 1200.

```figure
(define n (slider 'n 1100 1200 1180 "Number" 5))
(define r (* 100 (floor (+ (/ n 100) 0.5))))
(number-line 30 290 120 1100 1200 10 50)
(nl-mark n 'warm (fmt n 0))
(nl-mark r 'ink)
(text 160 190 (string-append "To the nearest 100: " (fmt r 0)) 'centre 'body 'bold)
(caption "Halfway, 1150, rounds up.")
```

```check
(choice
  (ask "Round 1130 to the nearest 100.")
  (right "1100")
  (wrong "1200" "1130 is only 30 past 1100 but 70 short of 1200, so 1100 is nearer. Rounding goes to the nearer one, not always up.")
  (wrong "1000" "1000 is the nearest thousand. The nearest hundreds on each side of 1130 are 1100 and 1200.")
  (hint "Set the slider to 1130. Which end is nearer?"))
```

---

## The rule: look at the next digit

You do not need a number line. To round to a place, look at the digit
just to the right of it:

- 0, 1, 2, 3 or 4: round down. The place stays; zeros follow.
- 5, 6, 7, 8 or 9: round up. The place goes up by 1; zeros follow.

A number exactly halfway, like 1150, rounds up by this rule.

```check
(number
  (ask "Round 4,762 to the nearest 1000. Type the answer without a comma.")
  (answer 5000)
  (wrong-if 4000 "Look at the digit after the thousands: it is 7, which is 5 or more. So round up to 5000.")
  (wrong-if 4800 "4800 is the nearest 100. The nearest 1000 has zeros in the hundreds, tens and ones.")
  (hint "The thousands digit is 4. What is the digit just after it?"))
```

---

## When the place goes up from 9

Rounding 3,960 to the nearest 100: the hundreds digit is 9, and the
next digit is 6, so round up. 9 hundreds plus 1 hundred is 10
hundreds, which is a thousand. So the answer is 4,000.

```example
(example
  (problem "Round 2,975 to the nearest 10.")
  (step "The tens digit is 7. The next digit is 5, so round up.")
  (step "7 tens + 1 ten = 8 tens.")
  (answer "2,980"))
```

```example
(example
  (problem "Round 6,951 to the nearest 100.")
  (step "The hundreds digit is 9. The next digit is 5, so round up.")
  (step (number (ask "What is 6,951 to the nearest 100? Type it without a comma.") (answer 7000)
    (wrong-if 6900 "The next digit is 5, so round up, not down.")
    (wrong-if 6000 "The 9 hundreds do not just become 0. 9 hundreds and 1 more is 10 hundreds, a whole thousand, which carries into the thousands: 6 thousand becomes 7 thousand.")))
  (answer "7,000"))
```

---

## Practice

```check
(number
  (ask "Round 384 to the nearest 10.")
  (answer 380)
  (wrong-if 390 "The digit after the tens is 4, which is less than 5, so round down to 380.")
  (wrong-if 400 "400 is the nearest 100. The nearest 10 keeps the tens: 380 or 390.")
  (hint "The tens digit is 8. Look at the ones digit."))
```

```check
(number
  (ask "A crowd of 18,450 people. Round it to the nearest 1000. Type it without a comma.")
  (answer 18000)
  (wrong-if 19000 "The digit after the thousands is 4 (the hundreds), so round down. The 5 further right does not count.")
  (wrong-if 18500 "18500 is 18,450 to the nearest 100. The nearest 1000 ends in three zeros.")
  (hint "The thousands digit is 8. Look only at the digit right after it."))
```

```check
(choice
  (ask "A flight costs 1,250 dollars. Rounded to the nearest 100, what is it?")
  (right "1,300 dollars")
  (wrong "1,200 dollars" "The digit after the hundreds is 5. By the rule, 5 rounds up, so 1,250 becomes 1,300.")
  (wrong "1,000 dollars" "That is the nearest 1000. To the nearest 100, look at the tens digit, 5, and round up.")
  (hint "The hundreds digit is 2. The next digit is 5."))
```

To round, look at the digit just after the place you want: 5 or more
rounds up, 4 or less rounds down.

# Lecture

## More detail than you need

Often an exact number is more detail than you need. A rent of 1,180
dollars a month. A crowd of 18,450. A car trip of 384 kilometres.

Telling a friend, you would say the rent is about 1,200 dollars, and
the crowd was about 18,000. That is rounding.

To round a number is to swap it for the nearest number that ends in
zeros: the nearest ten, the nearest hundred or the nearest thousand.

```figure
(still
  (text 50 70 "1,180" 'left 'body)
  (text 50 110 "18,450" 'left 'body)
  (text 50 150 "384" 'left 'body))
(if (>= (said) 1)
  (begin
    (arrow 120 65 160 65 'ink 1.5)
    (arrow 120 105 160 105 'ink 1.5)
    (arrow 120 145 160 145 'ink 1.5)
    (text 170 70 "about 1,200" 'left 'body)
    (text 170 110 "about 18,000" 'left 'body)
    (text 170 150 "about 380" 'left 'body)))
(if (>= (said) 2) (text 160 198 "the nearest 10, 100 or 1000" 'centre 'small 'bold))
```

---

## On the number line

Picture the hundreds as stops along a line. The number 1180 sits
between the stops 1100 and 1200.

It is 80 past 1100, but only 20 short of 1200.

So 1200 is the nearer stop. To the nearest hundred, 1180 rounds
to 1200.

```figure
(define (nx v) (+ 40 (* 2.4 (- v 1100))))
(still
  (line 34 120 286 120 'ink 1.5)
  (for-range 0 11 (lambda (i) (line (nx (+ 1100 (* 10 i))) 115 (nx (+ 1100 (* 10 i))) 125 'ink 1)))
  (text 40 145 "1100" 'centre 'small)
  (text 160 145 "1150" 'centre 'small)
  (text 280 145 "1200" 'centre 'small)
  (circle (nx 1180) 120 5 'warm)
  (text (nx 1180) 100 "1180" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (line (nx 1100) 165 (nx 1180) 165 'cool 3)
    (text 136 184 "80" 'centre 'small)
    (line (nx 1180) 165 (nx 1200) 165 'warm 3)
    (text 256 184 "20" 'centre 'small)))
(if (>= (said) 2) (text 160 210 "nearer: 1200" 'centre 'body 'bold))
```

---

## Nearer, not always up

People sometimes think rounding means going up. It does not. It means
going to the nearer stop.

Take 1130. It is only 30 past 1100, and a long 70 short of 1200.

So 1130 rounds down, to 1100. The stop below can be the nearer one
just as often as the stop above.

```figure
(define (nx v) (+ 40 (* 2.4 (- v 1100))))
(still
  (line 34 120 286 120 'ink 1.5)
  (for-range 0 11 (lambda (i) (line (nx (+ 1100 (* 10 i))) 115 (nx (+ 1100 (* 10 i))) 125 'ink 1)))
  (text 40 145 "1100" 'centre 'small)
  (text 160 145 "1150" 'centre 'small)
  (text 280 145 "1200" 'centre 'small))
(if (>= (said) 1)
  (begin
    (circle (nx 1130) 120 5 'warm)
    (text (nx 1130) 100 "1130" 'centre 'small 'bold)
    (line (nx 1100) 165 (nx 1130) 165 'cool 3)
    (text 76 184 "30" 'centre 'small)
    (line (nx 1130) 165 (nx 1200) 165 'warm 3)
    (text 196 184 "70" 'centre 'small)))
(if (>= (said) 2) (text 160 210 "nearer: 1100" 'centre 'body 'bold))
```

---

## Exactly halfway

What about 1150? It is 50 from 1100 and 50 from 1200. Neither stop is
nearer.

For a tie like this there is a usual rule: round up. So 1150 rounds
to 1200.

A flight that costs 1,250 dollars works the same way. To the nearest
hundred, it is 1,300 dollars.

```figure
(define (nx v) (+ 40 (* 2.4 (- v 1100))))
(still
  (line 34 120 286 120 'ink 1.5)
  (for-range 0 11 (lambda (i) (line (nx (+ 1100 (* 10 i))) 115 (nx (+ 1100 (* 10 i))) 125 'ink 1)))
  (text 40 145 "1100" 'centre 'small)
  (text 280 145 "1200" 'centre 'small)
  (circle (nx 1150) 120 5 'warm)
  (text (nx 1150) 100 "1150" 'centre 'small 'bold)
  (line (nx 1100) 165 (nx 1150) 165 'cool 3)
  (line (nx 1150) 165 (nx 1200) 165 'warm 3)
  (text 100 184 "50" 'centre 'small)
  (text 220 184 "50" 'centre 'small))
(if (>= (said) 1) (text 160 60 "a tie: round up to 1200" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 210 "1,250 rounds to 1,300" 'centre 'small))
```

---

## The rule: look at the next digit

You do not need to draw a line each time. Find the place you are
rounding to, and look at the digit just to its right.

If that digit is 0, 1, 2, 3 or 4, round down: the place stays as it
is, and zeros follow. If it is 5, 6, 7, 8 or 9, round up: the place
goes up by one, and zeros follow.

Why does this work? The next digit tells you whether you are past the
halfway point. Rounding 1180 to the nearest hundred, the next digit is
8: that is 80 past, more than halfway. So it rounds up, to 1200.

```figure
(still (text 160 56 "look at the next digit" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 90 100 "0 1 2 3 4" 'centre 'body)
    (text 90 122 "round down" 'centre 'small)
    (text 230 100 "5 6 7 8 9" 'centre 'body)
    (text 230 122 "round up" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 168 "1180: the next digit is 8" 'centre 'small)
    (text 160 196 "up, to 1200" 'centre 'body 'bold)))
```

---

## One number, three ways

A number can be rounded to different places. It depends on how much
detail you want. Take 4,762.

To the nearest ten, the next digit is the 2 in the ones. That rounds
down, to 4,760.

To the nearest hundred, the next digit is the 6 in the tens. That
rounds up, to 4,800.

To the nearest thousand, the next digit is the 7 in the hundreds. Up
again, to 5,000.

```figure
(still (text 160 50 "4,762" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 50 100 "nearest 10" 'left 'small)
    (text 270 100 "4,760" 'right 'body)))
(if (>= (said) 2)
  (begin
    (text 50 140 "nearest 100" 'left 'small)
    (text 270 140 "4,800" 'right 'body)))
(if (>= (said) 3)
  (begin
    (text 50 180 "nearest 1000" 'left 'small)
    (text 270 180 "5,000" 'right 'body)))
```

---

## Only the next digit counts

Round 18,450 to the nearest thousand. The thousands digit is 8, and
the digit right after it is 4. So round down, to 18,000.

A common slip is to round in steps: 18,450 to 18,500, and then 18,500
to 19,000. That gives the wrong answer.

Check it on the line. 18,450 is 450 past 18,000, but 550 short
of 19,000. The nearer thousand really is 18,000. Look only at the
one digit just after the place, and ignore the rest.

```figure
(still (text 160 50 "18,450 to the nearest 1000" 'centre 'body))
(if (>= (said) 0) (text 160 90 "next digit 4: 18,000" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 136 "18,500, then 19,000" 'centre 'small)
    (line 90 132 230 132 'bad 2)
    (text 160 156 "rounding in steps" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 192 "450 past 18,000" 'centre 'small)
    (text 160 210 "550 short of 19,000" 'centre 'small)))
```

---

## When a 9 goes up

Sometimes the place you round up holds a 9. Round 3,960 to the
nearest hundred. The hundreds digit is 9, and the next digit is 6, so
round up.

But 9 hundreds and 1 more hundred is 10 hundreds, and 10 hundreds is
a thousand. So the answer is 4,000. It rolls over, like a meter going
from 3,999 to 4,000.

In the same way, 6,951 to the nearest hundred is 7,000. And 2,975 to
the nearest ten is 2,980: 7 tens and 1 more ten make 8 tens.

```figure
(still (text 160 50 "3,960 to the nearest 100" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 96 "9 hundreds + 1 hundred" 'centre 'small)
    (text 160 116 "= 10 hundreds = 1 thousand" 'centre 'small)
    (text 160 146 "4,000" 'centre 'big 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 184 "6,951 rounds to 7,000" 'centre 'small)
    (text 160 206 "2,975 to the nearest 10: 2,980" 'centre 'small)))
```

---

## A rounded number is a guide

A rounded number is good for planning and for talking. About 1,200
dollars a month is easy to hold in your head.

But it is not the exact amount. The bill is still 1,180 dollars, and
that is what gets paid.

So use the rounded number to get a feel, and keep the exact one for
the sums that must come out right.

```figure
(still
  (frame 60 50 200 70 'ink 1.5)
  (text 160 74 "rent" 'centre 'small 'bold)
  (text 160 104 "1,180" 'centre 'big))
(if (>= (said) 0) (text 160 150 "about 1,200: to plan" 'centre 'body))
(if (>= (said) 1) (text 160 180 "1,180: what is paid" 'centre 'body 'bold))
```

---

## In short

To round, find the place you want and look at the next digit. 5 or
more rounds up; 4 or less rounds down. A tie, exactly halfway, rounds
up.

Look at that one digit only, not the ones after it. If a 9 goes up, it
carries into the place on its left.

Next, the practice.

```figure
(still
  (text 160 60 "find the place, look at the next digit" 'centre 'small 'bold)
  (text 90 110 "0 to 4" 'centre 'body)
  (text 90 132 "down" 'centre 'small)
  (text 230 110 "5 to 9" 'centre 'body)
  (text 230 132 "up" 'centre 'small))
(if (>= (said) 1) (text 160 184 "only the one digit counts" 'centre 'small))
```
