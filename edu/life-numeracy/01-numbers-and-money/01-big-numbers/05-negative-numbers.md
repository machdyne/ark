# Negative numbers

```lesson
(objective "Read, compare and change negative numbers on a thermometer and a bank balance.")
(minutes 25)
(keywords "negative number" "degree (of temperature)" "balance (of an account)" "overdrawn")
```

Numbers below zero turn up in the weather and in your bank account,
and they follow simple rules.

A **negative number** is a number less than zero. It is written with a
minus sign: -5 is "minus 5" or "negative 5". A thermometer measures
temperature in steps called **degrees**; the numbers below 0 on it are
negative. (Part 2 of the course says more about the two kinds of
degrees in use.)

```figure
(define t (slider 't -20 20 -5 "Temperature" 1))
(nu1-thermo 120 20 180 -20 20 5 t)
(text 220 100 (string-append (fmt t 0) " degrees") 'centre 'body 'bold)
(caption "Below the bold 0 mark, temperatures are negative.")
```

```check
(choice
  (ask "Which temperature is colder: -8 degrees or -3 degrees?")
  (right "-8 degrees" (true "-8 < -3"))
  (wrong "-3 degrees" (false "-3 < -8") "8 is more than 3, but below zero it works the other way. -8 is 8 degrees below 0, further down than -3, so it is colder.")
  (hint "Set the slider to each. Which one reaches less high?"))
```

---

## Going up and down

A rise moves up the thermometer; a fall moves down it. Crossing 0 is no
different: count the steps.

From -4 degrees, a rise of 10 degrees goes up 4 steps to 0, then 6
more to 6 degrees.

$$ -4 + 10 = 6 $$

```figure
(number-line 20 300 110 -10 10 1 2)
(nl-jump -4 6 'warm "+10")
(nl-mark -4 'cool)
(nl-mark 6 'warm)
(caption "From -4, up 10 steps, crosses 0 and ends at 6.")
```

```check
(number
  (ask "It is 3 degrees at night. By morning it has fallen 7 degrees. What is the temperature now?")
  (answer -4) (from "3 - 7")
  (wrong-if 4 "The temperature fell past 0. From 3, down 3 steps reaches 0, and 4 more steps go below it: -4.")
  (wrong-if -10 "It fell 7 degrees from 3, not from -3. Down 3 to 0, then down 4 more: -4.")
  (hint "Count down 3 steps to reach 0. How many steps are left?"))
```

---

## The difference between two temperatures

The difference is the number of steps between them on the thermometer. From
-6 to 5: 6 steps up to 0, then 5 more, so 11 degrees.

```check
(number
  (ask "In the morning it is -9 degrees. In the afternoon it is 4 degrees. By how many degrees has it warmed?")
  (answer 13) (from "4 - (-9)")
  (wrong-if 5 "9 - 4 is 5, but the two temperatures are on opposite sides of 0. Count 9 steps up to 0, then 4 more: 13.")
  (wrong-if -5 "A rise is counted as a number of steps, so it is positive. Count -9 to 0 (9 steps) and 0 to 4 (4 steps).")
  (hint "How many steps from -9 to 0? And from 0 to 4?"))
```

---

## A bank balance

The **balance** of a bank account is the money in it now. Money paid
in adds to it; money paid out takes from it.

If more is paid out than there is, the balance goes below zero. The
account is then **overdrawn**: you owe the bank that money. A balance
of -40 dollars says you owe 40 dollars. Banks often charge a fee for
this, so the statement may show more taken out than you spent.

```check
(number
  (ask "Your balance is 120 dollars. You pay a bill of 150 dollars. What is your balance now?")
  (answer -30) (from "120 - 150")
  (wrong-if 30 "You paid out more than you had, so the balance is below zero: you owe 30 dollars. That is written -30.")
  (wrong-if 270 "Paying a bill takes money out, so subtract: 120 - 150.")
  (hint "Paying 120 takes you to 0. How much more is paid after that?"))
```

---

## Worked example

```example
(example
  (problem "Your balance is -25 dollars. You are paid 200 dollars. What is the balance now?")
  (step "Paying in moves the balance up.")
  (step "The first 25 dollars brings it up to 0.")
  (step "That leaves 175 dollars more.")
  (answer "175 dollars"))
```

```example
(example
  (problem "Your balance is -60 dollars. You pay in 45 dollars. What is the balance now?")
  (step "Paying in moves the balance up, towards 0.")
  (step (number (ask "What is the balance now?") (answer -15) (from "-60 + 45")
    (wrong-if 15 "45 dollars is not enough to reach 0 from -60. You still owe 15 dollars: -15.")
    (wrong-if -105 "Paying in moves the balance up, not down: -60 + 45.")))
  (answer "-15 dollars: you still owe 15."))
```

---

## Practice

```check
(choice
  (ask "Which balance is the worst for the account holder?")
  (right "-200 dollars" (true "-200 < -50"))
  (wrong "-50 dollars" "At -50 you owe 50. At -200 you owe 200, which is worse: -200 is the lower number.")
  (wrong "0 dollars" "At 0 you owe nothing. Both negative balances are worse, and -200 is the lowest.")
  (hint "The lowest number is the most money owed."))
```

```check
(number
  (ask "A freezer is at -18 degrees. The power goes off and it warms by 12 degrees. What temperature is it now?")
  (answer -6) (from "-18 + 12")
  (wrong-if 6 "Warming by 12 from -18 does not reach 0, which needs 18. It stops 6 below 0: -6.")
  (wrong-if -30 "Warming moves up the thermometer, towards 0: -18 + 12.")
  (hint "From -18, how far is it to 0?"))
```

```check
(number
  (ask "Your balance is 35 dollars. You spend 50 dollars and then pay in 100 dollars. What is your balance?")
  (answer 85) (from "35 - 50 + 100")
  (wrong-if -115 "The 100 dollars is paid in, so it moves the balance up: 35 - 50 is -15, then -15 + 100 is 85.")
  (wrong-if 185 "The 50 dollars is spent, so take it away: 35 - 50 + 100.")
  (hint "First 35 - 50. Then add 100."))
```

Below zero, a bigger number after the minus sign is lower: count
steps up or down across 0 to add or take away.

# Lecture

## Below zero

Some numbers go below zero. You meet them in the weather forecast, on
a freezer, and on a bank statement.

A number less than zero is a negative number. It is written with a
minus sign in front. Minus 5 is written as a minus sign and a 5. Some
people say negative 5; it means the same.

A thermometer shows this well. It measures temperature in steps called
degrees. The numbers above 0 go up the tube, and the negative numbers
go on down below it.

```figure
(still (nu1-thermo 120 30 170 -20 20 5 -5))
(if (>= (said) 1)
  (begin
    (text 186 126 "-5" 'left 'big 'bold)
    (text 186 146 "minus 5" 'left 'small)))
(if (>= (said) 2)
  (begin
    (text 186 176 "below 0:" 'left 'small)
    (text 186 194 "negative" 'left 'small 'bold)))
```

---

## Which is colder?

Which is colder: minus 8 degrees, or minus 3?

8 is more than 3, so it is tempting to say minus 8 is warmer. But
below zero it works the other way. Minus 8 is 8 steps below zero, and
minus 3 is only 3. Minus 8 is further down, so it is colder.

So here is the rule. Below zero, a bigger number after the minus sign
is a lower number.

```figure
(still
  (nu1-thermo 90 58 156 -20 20 10 -3)
  (nu1-thermo 220 58 156 -20 20 10 -8)
  (text 90 40 "-3" 'centre 'body)
  (text 220 40 "-8" 'centre 'body))
(if (>= (said) 1)
  (begin
    (frame 196 25 48 20 'warm 2)
    (text 160 214 "-8 is lower: colder" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 196 "bigger after the minus: lower" 'centre 'small))
```

---

## Going up across zero

A rise moves up the scale, and a fall moves down it. Crossing zero is
nothing special: you just count the steps.

Start at minus 4 degrees, and let it warm up by 10. The first 4 steps
take you up to 0. That uses 4 of the 10.

There are 6 steps left, so you end at 6 degrees. Minus 4, plus 10,
is 6.

```figure
(define (vx v) (+ 160 (* 12 v)))
(define k (min 10 (modulo (floor (* 2 (seconds))) 16)))
(still
  (line 30 120 290 120 'ink 1.5)
  (for-range -10 11 (lambda (v) (line (vx v) 115 (vx v) 125 'ink 1)))
  (text (vx -10) 144 "-10" 'centre 'small)
  (text (vx -5) 144 "-5" 'centre 'small)
  (text (vx 0) 144 "0" 'centre 'small 'bold)
  (text (vx 5) 144 "5" 'centre 'small)
  (text (vx 10) 144 "10" 'centre 'small)
  (circle (vx -4) 120 4 'cool))
(circle (vx (+ -4 k)) 120 6 'warm)
(if (>= (said) 1)
  (begin
    (line (vx -4) 100 (vx 0) 100 'cool 3)
    (text (vx -2) 90 "4 up to 0" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (line (vx 0) 100 (vx 6) 100 'warm 3)
    (text (vx 3) 72 "6 more" 'centre 'small)
    (text 160 192 "-4 + 10 = 6" 'centre 'body 'bold)))
```

---

## Falling past zero

The other way works the same. It is 3 degrees at night, and by morning
it has fallen 7 degrees.

Count down. 3 steps take you down to 0. That leaves 4 more steps, and
they go below zero.

So the morning is minus 4 degrees. A common slip is to say 4. But the
temperature went past zero, so the answer must have a minus sign.

```figure
(define (vx v) (+ 160 (* 12 v)))
(define k (min 7 (modulo (floor (* 2 (seconds))) 12)))
(still
  (line 30 120 290 120 'ink 1.5)
  (for-range -10 11 (lambda (v) (line (vx v) 115 (vx v) 125 'ink 1)))
  (text (vx -10) 144 "-10" 'centre 'small)
  (text (vx -5) 144 "-5" 'centre 'small)
  (text (vx 0) 144 "0" 'centre 'small 'bold)
  (text (vx 5) 144 "5" 'centre 'small)
  (text (vx 10) 144 "10" 'centre 'small)
  (circle (vx 3) 120 4 'cool))
(circle (vx (- 3 k)) 120 6 'warm)
(if (>= (said) 1)
  (begin
    (line (vx 3) 100 (vx 0) 100 'cool 3)
    (text (vx 2) 90 "3 down" 'centre 'small)
    (line (vx 0) 100 (vx -4) 100 'warm 3)
    (text (vx -3) 72 "4 more" 'centre 'small)))
(if (>= (said) 2) (text 160 192 "3 - 7 = -4" 'centre 'body 'bold))
```

---

## How far apart?

How far apart are two temperatures? The difference is the number of
steps between them.

In the morning it is minus 6 degrees. In the afternoon it is 5. Count
6 steps up to 0, then 5 more. It has warmed by 11 degrees.

The slip here is to take 5 from 6 and say 1. That only works when both
are on the same side of zero. When zero lies between them, count to
zero from each side, and add.

```figure
(define (vx v) (+ 160 (* 12 v)))
(still
  (line 30 120 290 120 'ink 1.5)
  (for-range -10 11 (lambda (v) (line (vx v) 115 (vx v) 125 'ink 1)))
  (text (vx -10) 144 "-10" 'centre 'small)
  (text (vx -5) 144 "-5" 'centre 'small)
  (text (vx 0) 144 "0" 'centre 'small 'bold)
  (text (vx 5) 144 "5" 'centre 'small)
  (text (vx 10) 144 "10" 'centre 'small))
(if (>= (said) 1)
  (begin
    (circle (vx -6) 120 5 'cool)
    (circle (vx 5) 120 5 'warm)
    (line (vx -6) 100 (vx 0) 100 'cool 3)
    (text (vx -3) 90 "6" 'centre 'small)
    (line (vx 0) 100 (vx 5) 100 'warm 3)
    (text (vx 2.5) 90 "5" 'centre 'small)
    (text 160 182 "6 + 5 = 11 degrees" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 208 "zero between: add the two" 'centre 'small))
```

---

## A bank balance

The balance of a bank account is the money in it now. Money paid in
adds to it, and money paid out takes from it.

Say the balance is 120 dollars, and you pay a bill of 150. The first
120 takes the balance down to zero.

There are 30 dollars still to pay after that. So the balance is minus
30 dollars. You owe the bank 30 dollars.

An account below zero is called overdrawn. Banks often charge a fee
for this, so the statement may show more taken out than you spent.

```figure
(define (mx v) (+ 40 (* 0.8 (+ v 100))))
(still
  (line 34 120 286 120 'ink 1.5)
  (for-range 0 7 (lambda (i) (line (mx (- (* 50 i) 100)) 114 (mx (- (* 50 i) 100)) 126 'ink 1)))
  (text (mx -100) 144 "-100" 'centre 'small)
  (text (mx 0) 144 "0" 'centre 'small 'bold)
  (text (mx 100) 144 "100" 'centre 'small)
  (text (mx 200) 144 "200" 'centre 'small))
(if (>= (said) 1)
  (begin
    (circle (mx 120) 120 5 'cool)
    (line (mx 120) 100 (mx 0) 100 'cool 3)
    (text (mx 60) 90 "120" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (circle (mx -30) 120 5 'warm)
    (line (mx 0) 100 (mx -30) 100 'warm 3)
    (text (mx -15) 72 "30 more" 'centre 'small)
    (text 160 182 "balance: -30" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 208 "overdrawn: you owe 30" 'centre 'small))
```

---

## Paying in

Paying in moves the balance up, towards zero and then past it.

Your balance is minus 25 dollars, and you are paid 200. The first 25
brings the balance up to zero. That leaves 175, so the balance is 175
dollars.

Now a balance of minus 60, and you pay in 45. That is not enough to
reach zero, which would take 60. The balance stops 15 short: minus 15.
You still owe 15 dollars.

```figure
(still (text 160 40 "paying in: up" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 40 84 "-25, paid 200" 'left 'small)
    (text 40 104 "25 to reach 0, 175 left" 'left 'small)
    (text 280 104 "175" 'right 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 40 148 "-60, paid in 45" 'left 'small)
    (text 40 168 "0 needs 60: 15 short" 'left 'small)
    (text 280 168 "-15" 'right 'body 'bold)))
```

---

## The lowest is the worst

Which balance is worse to have: minus 50 dollars, or minus 200? At
minus 200 you owe 200, so that is worse. It is also the lower number,
by the same rule as the thermometer.

The rule helps the other way too. A freezer is at minus 18 degrees.
The power goes off, and it warms up by 12.

To reach zero it would need to warm by 18. It has only warmed by 12,
so it stops 6 below zero: minus 6 degrees.

```figure
(still (nu1-thermo 90 40 170 -20 20 10 -6))
(if (= (said) 0)
  (begin
    (text 170 80 "-50: owe 50" 'left 'small)
    (text 170 110 "-200: owe 200" 'left 'small 'bold)
    (text 170 132 "lower: worse" 'left 'small)))
(if (>= (said) 1)
  (begin
    (text 170 80 "freezer: -18" 'left 'small)
    (text 170 100 "warms by 12" 'left 'small)))
(if (>= (said) 2)
  (begin
    (text 170 130 "18 to reach 0" 'left 'small)
    (text 170 160 "-6 degrees" 'left 'body 'bold)))
```

---

## One step at a time

When there are several changes, take them one at a time, in order.

A balance is 35 dollars. You spend 50, and then you pay in 100.

First, 35 take away 50. The first 35 reaches zero, and 15 more takes
it below: minus 15. Then pay in 100. The first 15 brings it back to
zero, and 85 is left. The balance is 85 dollars.

```figure
(still (text 160 40 "start: 35" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 60 80 "spend 50" 'left 'small)
    (text 60 100 "pay in 100" 'left 'small)))
(if (>= (said) 2)
  (begin
    (text 60 140 "35 - 50 = -15" 'left 'body)
    (text 60 170 "-15 + 100 = 85" 'left 'body)
    (text 160 206 "balance: 85" 'centre 'body 'bold)))
```

---

## In short

A negative number is below zero, and is written with a minus sign.
Below zero, a bigger number after the minus is lower: colder, or more
owed.

To go up or down across zero, count the steps to zero first, then the
rest. To find the gap across zero, add the two parts.

Next, the practice.

```figure
(still (nu1-thermo 90 40 170 -20 20 10 -8))
(if (>= (said) 0)
  (begin
    (text 170 80 "-8 is below -3" 'left 'small)
    (text 170 100 "colder, or more owed" 'left 'small)))
(if (>= (said) 1) (text 170 150 "count to 0 first" 'left 'body 'bold))
```
