# Expressions for real situations

```lesson
(objective "Write an expression with a variable for a real-world quantity, such as the cost of t tickets at 7.50 dollars each plus a 3-dollar fee, 7.5t + 3.")
(standards "6.EE.B.6" "6.EE.A.2a")
(minutes 25)
```

You can write an expression for a quantity in a real situation, with a
variable for the number that can change.

Tickets cost 7.50 dollars each, and there is a 3-dollar fee for the
whole order. Let $t$ be the number of tickets.

- The tickets cost $7.5t$ dollars: 7.50 dollars for each ticket.
- The fee is added once: $7.5t + 3$.

```figure
(define t (slider 't 1 6 4 "Tickets t" 1))
(for-range 0 t (lambda (i)
  (frame (+ 20 (* 40 i)) 60 36 50 'ink 1.5)
  (label (+ 38 (* 40 i)) 90 "7.50" 'tiny)))
(rect (+ 20 (* 40 t)) 70 34 30 'cool)
(frame (+ 20 (* 40 t)) 70 34 30 'ink 1.5)
(label (+ 37 (* 40 t)) 125 "fee 3" 'tiny)
(label 160 170 "7.5t + 3" 'big 'bold)
(label 160 200 (string-append "= " (fmt (+ (* 7.5 t) 3) 2) " dollars") 'body)
(caption "One fee, however many tickets")
```

```check
(choice
  (ask "Which expression gives the cost in dollars of t tickets at 7.50 dollars each, plus a 3-dollar fee?")
  (right "7.5t + 3")
  (wrong "3t + 7.5" "This charges 3 dollars for each ticket. Each ticket costs 7.50 dollars; the fee of 3 is added once.")
  (wrong "7.5(t + 3)" "This charges 7.50 dollars for 3 extra tickets. The fee is 3 dollars, added once.")
  (hint "What do you pay for each ticket? What do you pay once?"))
```

---

## What stays and what changes

In a situation, a number that is the same for each item multiplies the
variable. A number paid or added once is a term on its own.

A gym charges 20 dollars to join, and 15 dollars for each month. For
$m$ months, that is $15m + 20$ dollars.

```check
(text
  (ask "A taxi charges 4 dollars to start and 2 dollars for each mile. Write an expression for the cost of a ride of d miles. Use no times sign, such as 5d.")
  (accept "2d+4") (accept "2d + 4") (accept "4+2d") (accept "4 + 2d")
  (accept "2*d+4") (accept "2 * d + 4") (accept "4 + 2 * d") (accept "4+2*d")
  (wrong-if "4d+2" "4d + 2 charges 4 dollars a mile. Each mile costs 2: 2d. The 4 is paid once.")
  (wrong-if "4d + 2" "4d + 2 charges 4 dollars a mile. Each mile costs 2: 2d. The 4 is paid once.")
  (hint "Each mile costs 2 dollars: 2d.")
  (hint "Add the 4 dollars paid once."))
```

---

## Rates as coefficients

A unit rate is a natural coefficient. A car moves at a constant speed
of 60 miles per hour. In $h$ hours it goes $60h$ miles.

```check
(choice
  (ask "A printer prints 12 pages per minute. Which expression gives the pages printed in m minutes?")
  (right "12m")
  (wrong "m + 12" "m + 12 adds 12 once. The printer prints 12 pages each minute, so multiply.")
  (wrong "m ÷ 12" "Dividing gives a smaller number. In more minutes the printer prints more pages: 12 for each minute.")
  (hint "12 pages for each minute."))
```

---

## Worked example

```example
(example
  (problem "Ana has 50 dollars. She spends 6 dollars each week. Write an expression for what she has after w weeks, and use it for 5 weeks.")
  (step "Each week takes away 6 dollars: after w weeks, $6w$ dollars.")
  (step "Take that from 50: $50 - 6w$.")
  (step "For 5 weeks: $50 - 6 * 5 = 50 - 30 = 20$.")
  (answer "$50 - 6w$ dollars; 20 dollars after 5 weeks."))
```

Now you finish one. Use the ticket expression $7.5t + 3$.

```check
(number
  (ask "What do 4 tickets cost with the fee, in dollars?")
  (answer 33) (from "7.5 * 4 + 3") (unit "dollars")
  (wrong-if 30 "30 is the tickets alone. Add the 3-dollar fee.")
  (wrong-if 52.5 "52.5 is 7.5 · (4 + 3): that pays for 3 more tickets. The fee is 3 dollars: 7.5 · 4 + 3.")
  (hint "7.5 · 4 = 30."))
```

---

## Practice

```check
(choice
  (ask "Lee is a years old. Sam is 3 years older than Lee. Which is Sam's age?")
  (right "a + 3")
  (wrong "3a" "3a is 3 times Lee's age. Sam is 3 years older: add 3.")
  (wrong "a - 3" "a - 3 is 3 years younger. Older is more: add 3.")
  (hint "Older is more."))
```

```check
(choice
  (ask "p slices of pizza are shared equally by 4 friends. Which expression gives the slices for each friend?")
  (right "p ÷ 4")
  (wrong "4p" "4p is 4 times as many slices. Sharing splits p into 4 equal parts.")
  (wrong "4 ÷ p" "4 ÷ p shares 4 among p. Here p slices are shared among 4.")
  (hint "Sharing equally is dividing. What is divided?"))
```

---

```check
(text
  (ask "Pens cost 1.25 dollars each. Write an expression for the cost of n pens. Use no times sign.")
  (accept "1.25n") (accept "1.25 n") (accept "1.25*n") (accept "1.25 * n") (accept "n*1.25") (accept "n * 1.25")
  (wrong-if "n+1.25" "n + 1.25 adds 1.25 once. Each pen costs 1.25: multiply.")
  (wrong-if "n + 1.25" "n + 1.25 adds 1.25 once. Each pen costs 1.25: multiply.")
  (hint "The price of 1 pen is the coefficient."))
```

```check
(number
  (ask "A gym costs 15m + 20 dollars for m months. What does it cost for 6 months?")
  (answer 110) (from "15 * 6 + 20") (unit "dollars")
  (wrong-if 90 "90 is the months alone. Add the 20 dollars paid to join.")
  (wrong-if 390 "390 is 15 · (6 + 20). Multiply 15 · 6 first, then add 20.")
  (hint "15 · 6 = 90."))
```

So: in an expression for a situation, a rate for each item is a coefficient, and an amount paid once is a term on its own.
