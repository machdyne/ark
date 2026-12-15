# Remainders

```lesson
(objective "Divide when a total does not share out equally, and name what is left over as the remainder.")
(standards "4.NBT.B.6")
(minutes 20)
(keywords "remainder")
```

You can divide even when the groups do not come out even.

Put 17 counters in groups of 5. You make 3 groups, which use 15
counters. 2 counters are left over, too few for another group.

What is left over is the **remainder**. You write 17 ÷ 5 = 3 R 2, and
say "3 remainder 2".

Move the slider to try other numbers of counters.

```figure
(define n (slider 'n 10 29 17 "Counters" 1))
(define q (floor (/ n 5)))
(define r (- n (* 5 q)))
(for-range 0 q
  (lambda (i) (frame 14 (+ 14 (* i 30)) 120 26 'ink 1) (dot-array 30 (+ 27 (* i 30)) 1 5 22 'ink)))
(for-range 0 r (lambda (i) (ring (+ 190 (* 22 i)) 27 7 'ink 2)))
(if (> r 0) (label 223 60 "left over" 'small))
(label 160 205 (string-append (fmt n 0) " ÷ 5 = " (fmt q 0) " R " (fmt r 0)) 'big 'bold)
```

```check
(number
  (ask "23 ÷ 4 = 5 R ?")
  (answer 3) (from "23 - 4 * 5") (true "23 = 4 * 5 + 3")
  (wrong-if 5 "5 is the number of groups. The remainder is what is left: 5 groups of 4 use 20, and 23 - 20 = 3.")
  (wrong-if 20 "20 is what the 5 groups use. The remainder is what is left over: 23 - 20.")
  (hint "5 groups of 4 use 20 counters.")
  (hint "How many of the 23 are left?"))
```

---

## Less than the divisor

The remainder is always less than the divisor. If it were not, you
could make one more group.

29 ÷ 6 is not 3 R 11. 11 is more than 6, so there is room for another
group of 6. 29 ÷ 6 = 4 R 5.

```check
(choice
  (ask "Max says 38 ÷ 7 = 4 R 10. What is wrong?")
  (right "10 is more than 7, so he can make 1 more group: 5 R 3." (true "38 = 7 * 5 + 3"))
  (wrong "Nothing: 7 × 4 + 10 = 38." (true "7 * 4 + 10 = 38")
    "The numbers add up, but 10 left over is enough for another group of 7. The remainder must be less than 7.")
  (wrong "The remainder can never be more than 1."
    "A remainder can be any number less than the divisor. Here it can be 0 to 6.")
  (hint "Is 10 enough for another group of 7?"))
```

---

## Use a fact

To divide 38 ÷ 7, find the biggest product of 7 that is not more than
38. 7 × 5 = 35 and 7 × 6 = 42, so it is 35.

- The quotient is 5.
- The remainder is 38 - 35 = 3.

So 38 ÷ 7 = 5 R 3.

```check
(number
  (ask "50 ÷ 8 = ? R 2. What is the quotient?")
  (answer 6) (from "(50 - 2) / 8") (true "50 = 8 * 6 + 2")
  (wrong-if 7 "8 × 7 = 56, which is more than 50. The biggest product of 8 that fits is 8 × 6 = 48.")
  (wrong-if 48 "48 is 8 × 6, what the groups use. The quotient is the number of groups: 6.")
  (hint "Which product of 8 is just below 50?"))
```

```check
(number
  (ask "What is the remainder of 50 ÷ 8?")
  (answer 2) (from "50 - 8 * 6")
  (wrong-if 6 "6 is the quotient. The remainder is 50 - 48.")
  (hint "8 × 6 = 48. How many are left?"))
```

---

## A remainder of 0

Sometimes nothing is left over. 24 ÷ 6 = 4, with a remainder of 0.
The groups come out even.

```check
(number
  (ask "What is the remainder of 63 ÷ 9?")
  (answer 0) (from "63 - 9 * 7")
  (wrong-if 7 "7 is the quotient: 9 × 7 = 63. Nothing is left over.")
  (wrong-if 9 "9 is the divisor. 9 × 7 = 63 exactly, so nothing is left over.")
  (hint "9 × 7 = ?"))
```

---

## Worked example

```example
(example
  (problem "Divide 45 ÷ 6.")
  (step "6 × 7 = 42 and 6 × 8 = 48. 48 is too big.")
  (step "So the quotient is 7.")
  (step "45 - 42 = 3 is left over.")
  (answer "45 ÷ 6 = 7 R 3"))
```

```example
(example
  (problem "Divide 31 ÷ 4.")
  (step "4 × 7 = 28 and 4 × 8 = 32. 32 is too big.")
  (step "So the quotient is 7.")
  (step (number (ask "What is the remainder?") (answer 3) (from "31 - 4 * 7")
    (wrong-if 1 "4 × 8 = 32 is more than 31, so you cannot make 8 groups. 31 - 28 = 3.")))
  (answer "31 ÷ 4 = 7 R 3"))
```

---

## Practice

```check
(number
  (ask "26 ÷ 3 = 8 R ?")
  (answer 2) (from "26 - 3 * 8") (true "26 = 3 * 8 + 2")
  (wrong-if 8 "8 is the quotient. 3 × 8 = 24, and 26 - 24 is left.")
  (hint "3 × 8 = 24."))
```

```check
(number
  (ask "59 ÷ 7 = ? R 3. What is the quotient?")
  (answer 8) (from "(59 - 3) / 7") (true "59 = 7 * 8 + 3")
  (wrong-if 9 "7 × 9 = 63 is more than 59. The biggest product of 7 that fits is 7 × 8 = 56.")
  (hint "Which product of 7 is just below 59?"))
```

---

```check
(choice
  (ask "Which is right?")
  (right "44 ÷ 5 = 8 R 4" (true "44 = 5 * 8 + 4"))
  (wrong "44 ÷ 5 = 7 R 9" (true "44 = 5 * 7 + 9")
    "9 left over is enough for another group of 5. The remainder must be less than 5.")
  (wrong "44 ÷ 5 = 9 R 1"
    "5 × 9 = 45 is more than 44. You cannot make 9 groups.")
  (hint "Which product of 5 is just below 44?"))
```

```check
(number
  (ask "What is the remainder of 70 ÷ 9?")
  (answer 7) (from "70 - 9 * 7") (true "70 = 9 * 7 + 7")
  (wrong-if 1 "9 × 8 = 72 is more than 70. So the quotient is 7: 9 × 7 = 63, and 70 - 63 = 7.")
  (hint "9 × 7 = 63 and 9 × 8 = 72."))
```

So: the remainder is what is left over, and it is less than the divisor.

# Lecture

## When it does not come out even

You have 17 cookies. You want to put them in bags of 5.

Can every cookie go in a full bag? Let's find out.

Not every sharing comes out even. Today you learn what to do when it does not.

```figure
(for-range 0 17 (lambda (i) (circle (+ 70 (* 20 (modulo i 9))) (+ 70 (* 22 (floor (/ i 9)))) 7 'grey)))
(text 160 150 "17 cookies, bags of 5" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 185 "will they all fit?" 'centre 'small))
```

---

## Making groups

Here are 17 counters. Let's make groups of 5.

Watch them move into groups, five at a time. One group, two groups, three groups.

Now 2 counters are left. That is too few for another group of 5.

```figure
(define k (if (>= (said) 2) 15 (if (= (said) 1) (min 15 (floor (* 2 (seconds)))) 0)))
(still
  (frame 14 20 124 28 'ink 1)
  (frame 14 54 124 28 'ink 1)
  (frame 14 88 124 28 'ink 1))
(for-range 0 17
  (lambda (i)
    (if (< i k)
      (circle (+ 32 (* 22 (modulo i 5))) (+ 34 (* 34 (floor (/ i 5)))) 7 'ink)
      (circle (+ 190 (* 20 (modulo i 6))) (+ 34 (* 20 (floor (/ i 6)))) 7 'grey))))
(text 160 150 (string-append (fmt (floor (/ k 5)) 0) " groups of 5") 'centre 'body)
(if (>= (said) 2)
  (begin
    (ring 250 74 11 'ink 1.5)
    (ring 270 74 11 'ink 1.5)
    (text 260 104 "left over" 'centre 'small)
    (text 160 190 "3 groups, 2 left over" 'centre 'body 'bold)))
```

---

## The remainder

What is left over has a name. It is called the remainder.

You write 17 divided by 5 like this: 3 R 2. The R stands for remainder.

You say it as "3 remainder 2". Three groups, and two left over.

```figure
(still
  (for-range 0 15
    (lambda (i) (circle (+ 32 (* 22 (modulo i 5))) (+ 34 (* 34 (floor (/ i 5)))) 7 'ink)))
  (frame 14 20 124 28 'ink 1)
  (frame 14 54 124 28 'ink 1)
  (frame 14 88 124 28 'ink 1)
  (circle 250 74 7 'grey)
  (circle 270 74 7 'grey))
(if (>= (said) 0) (text 260 104 "remainder" 'centre 'small 'bold))
(if (>= (said) 1) (text 160 165 "17 ÷ 5 = 3 R 2" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 200 "\"3 remainder 2\"" 'centre 'body))
```

---

## Always less than the divisor

Here is a mistake people make. Try 29 divided by 6.

Someone makes 3 groups of 6 and stops. They say 3 R 11. But 11 is more than 6!

With 11 left, there is room for one more group. So make it. Now there are 4 groups, and 5 left over. That is 4 R 5.

So the remainder is always less than the number in each group. That number is the divisor. If the remainder is not less, make another group.

```figure
(define g (if (>= (said) 2) 4 3))
(for-range 0 g (lambda (r) (frame 14 (+ 16 (* 30 r)) 118 24 'ink 1)))
(for-range 0 29
  (lambda (i)
    (if (< i (* 6 g))
      (circle (+ 26 (* 18 (modulo i 6))) (+ 28 (* 30 (floor (/ i 6)))) 6 'ink)
      (let ((j (- i (* 6 g))))
        (circle (+ 180 (* 18 (modulo j 6))) (+ 28 (* 18 (floor (/ j 6)))) 6 'grey)))))
(text 160 155 "29 ÷ 6" 'centre 'body 'bold)
(if (= (said) 1) (text 160 185 "3 R 11? 11 is more than 6!" 'centre 'small))
(if (>= (said) 2) (text 160 185 "29 ÷ 6 = 4 R 5" 'centre 'big 'bold))
(if (>= (said) 3) (text 160 220 "remainder < number in a group" 'centre 'small))
```

---

## Use a fact you know

You do not have to move counters every time. You can use your times facts.

Try 38 divided by 7. Look for the biggest product of 7 that is not more than 38.

7 times 5 is 35. 7 times 6 is 42, and that is too big. So there are 5 groups. The number of groups is the quotient.

Then 38 take away 35 leaves 3. So 38 divided by 7 is 5 R 3.

```figure
(text 160 30 "38 ÷ 7" 'centre 'big 'bold)
(if (>= (said) 1)
  (begin
    (text 160 65 "7 × 4 = 28" 'centre 'body)
    (text 160 88 "7 × 5 = 35" 'centre 'body)
    (text 160 111 "7 × 6 = 42" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (frame 105 72 110 22 'ink 2)
    (text 245 111 "too big" 'small)))
(if (>= (said) 3)
  (begin
    (text 160 150 "38 - 35 = 3" 'centre 'body)
    (text 160 190 "38 ÷ 7 = 5 R 3" 'centre 'big 'bold)))
```

---

## A remainder of zero

Sometimes nothing is left over. Try 24 divided by 6.

6 times 4 is exactly 24. So there are 4 groups and nothing left.

We say the remainder is 0. The groups come out even.

```figure
(still
  (for-range 0 4 (lambda (r) (frame 90 (+ 16 (* 30 r)) 118 24 'ink 1)))
  (for-range 0 24
    (lambda (i) (circle (+ 102 (* 18 (modulo i 6))) (+ 28 (* 30 (floor (/ i 6)))) 6 'ink))))
(text 160 155 "24 ÷ 6" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 185 "4 groups, nothing left" 'centre 'small))
(if (>= (said) 2) (text 160 215 "24 ÷ 6 = 4 R 0" 'centre 'big 'bold))
```

---

## Check your answer

You can always check a division. Multiply the groups by the number in each group. Then add the remainder.

For 17 divided by 5, that is 3 times 5, which is 15. Add the 2 left over, and you get 17. That is where you started.

If you do not get back to the start, look again.

```figure
(text 160 50 "17 ÷ 5 = 3 R 2" 'centre 'big)
(if (>= (said) 1)
  (begin
    (text 160 100 "3 × 5 = 15" 'centre 'body)
    (text 160 130 "15 + 2 = 17" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 180 "back to the start: right!" 'centre 'small))
```

---

## An example, slowly

Let's divide 45 by 6.

Think of the sixes. 6 times 7 is 42. 6 times 8 is 48. And 48 is too big.

So there are 7 groups. They use 42.

45 take away 42 leaves 3. And 3 is less than 6, so we are done. The answer is 7 R 3.

```figure
(text 160 30 "45 ÷ 6" 'centre 'big 'bold)
(if (>= (said) 1)
  (begin
    (text 160 70 "6 × 7 = 42" 'centre 'body)
    (text 160 95 "6 × 8 = 48: too big" 'centre 'body)))
(if (>= (said) 2) (text 160 130 "7 groups" 'centre 'body))
(if (>= (said) 3)
  (begin
    (text 160 160 "45 - 42 = 3, less than 6" 'centre 'small)
    (text 160 200 "45 ÷ 6 = 7 R 3" 'centre 'big 'bold)))
```

---

## In real life

Remainders matter in real life. Say 26 children go on a trip. Each car holds 4 children.

26 divided by 4 is 6 R 2. That is 6 full cars, and 2 children left.

You cannot leave 2 children behind! So you need one more car: 7 cars in all.

```figure
(define (car-at x y) (frame x y 50 24 'ink 1.5) (circle (+ x 10) (+ y 26) 5 'ink) (circle (+ x 40) (+ y 26) 5 'ink))
(define n (if (>= (said) 2) 7 6))
(for-range 0 n (lambda (i) (car-at (+ 20 (* 72 (modulo i 4))) (+ 30 (* 50 (floor (/ i 4)))))))
(text 160 160 "26 children, 4 in a car" 'centre 'small)
(if (>= (said) 1) (text 160 185 "26 ÷ 4 = 6 R 2" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 215 "2 left: one more car, 7 in all" 'centre 'small))
```

---

## In short

When groups do not come out even, what is left over is the remainder.

The remainder is always less than the number in each group.

To check, multiply and add the remainder back. Next, you will practice.

```figure
(text 160 60 "the remainder: what is left" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 110 "always less than a group" 'centre 'body))
(if (>= (said) 2) (text 160 160 "check: groups × size + R" 'centre 'body))
```
