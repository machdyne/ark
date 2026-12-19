# A fraction of an amount

```lesson
(objective "Find a fraction of an amount: divide by the bottom, multiply by the top.")
(minutes 20)
```

"A third of the cost" or "three quarters of the staff": to find a
fraction of an amount, you divide, then multiply.

To find $1/4$ of 60 dollars, cut 60 into 4 equal parts. Each part is
60 ÷ 4 = 15 dollars. So $1/4$ of 60 is 15.

```figure
(frac-bar-at 20 60 280 50 4 1 'warm)
(label 55 140 "15")
(label 125 140 "15")
(label 195 140 "15")
(label 265 140 "15")
(label 160 40 "60 dollars")
(caption "60 cut into 4 equal parts: one part is 15.")
```

```check
(number
  (ask "What is" (math "1/5") "of 40 dollars?")
  (answer 8) (unit "dollars") (from "40 / 5")
  (wrong-if 200 "Taking a fifth makes the amount smaller. Divide 40 by 5 instead of multiplying.")
  (wrong-if 35 "1/5 of 40 is not 40 minus 5. Cut 40 into 5 equal parts: each is 8.")
  (hint "Cut 40 into 5 equal parts. How big is one?"))
```

---

## More than one part

For $3/4$ of 60, find one quarter first (15), then take 3 of them:
3 * 15 = 45.

So the rule is: **divide by the bottom number, then multiply by the
top number.**

$$ 3/4 * 60 = 60 ÷ 4 * 3 = 45 $$

```check
(number
  (ask "What is" (math "2/3") "of 90?")
  (answer 60) (from "90 / 3 * 2")
  (wrong-if 30 "30 is one third of 90. You need two thirds, so take 2 of them: 60.")
  (wrong-if 45 "45 is half of 90. Divide by the bottom number, 3, then multiply by the top, 2.")
  (hint "One third of 90 is 30.")
  (hint "Two thirds is 2 of those."))
```

---

## Worked example

```example
(example
  (problem "A jacket costs 120 dollars. You have saved 5/8 of it. How much have you saved?")
  (step "Divide by the bottom: 120 ÷ 8 = 15. One eighth is 15 dollars.")
  (step "Multiply by the top: 15 * 5 = 75.")
  (answer "75 dollars"))
```

```example
(example
  (problem "A shift is 9 hours. Two thirds of it is at the till. How many hours is that?")
  (step "Divide by the bottom: 9 ÷ 3 = 3. One third is 3 hours.")
  (step (number (ask "Multiply by the top. How many hours?") (answer 6) (from "9 / 3 * 2")
    (wrong-if 3 "3 hours is one third. Two thirds is 2 of them.")))
  (answer "6 hours"))
```

---

## With a calculator

When the numbers are not easy, use a calculator in the same order:
divide by the bottom, then multiply by the top.

```try
(try (app "calc")
  (task "Press Open calc (or open calc from the dock's Desk group). To find 3/8 of 248, type 248 / 8 * 3 and press Enter. Then come back to the lesson.")
  (check (number (ask "What is 3/8 of 248?") (answer 93) (from "248 / 8 * 3"))))
```

```check
(choice
  (ask "Estimate first: about how much is" (math "3/8") "of 248?")
  (right "A bit less than half of 248, so under 124" (true "3/8 < 1/2"))
  (wrong "More than 248" "A fraction with a smaller top than bottom is less than the whole, so the answer must be less than 248.")
  (wrong "About 3 times 248" "3/8 is less than one whole, so the answer is part of 248, not more than it.")
  (hint "Is 3/8 more or less than 4/8, a half?"))
```

---

## Practice

```check
(number
  (ask "A bill is 84 dollars. You pay" (math "1/4") "of it. How much do you pay?")
  (answer 21) (unit "dollars") (from "84 / 4")
  (wrong-if 336 "A quarter is smaller than the whole. Divide 84 by 4.")
  (wrong-if 42 "42 is half of 84. A quarter is half of that again: 21.")
  (hint "Cut 84 into 4 equal parts."))
```

```check
(number
  (ask "A team of 30 people. Three fifths of them work from home. How many is that?")
  (answer 18) (from "30 / 5 * 3")
  (wrong-if 6 "6 is one fifth of 30. Three fifths is 3 of them: 18.")
  (wrong-if 10 "10 is one third of 30. Divide by the bottom number, 5, not the top.")
  (hint "One fifth of 30 is 6."))
```

```check
(number
  (ask "A loaf costs 4 dollars. What is" (math "3/4") "of the price?")
  (answer 3) (unit "dollars") (from "4 / 4 * 3")
  (wrong-if 1 "1 dollar is one quarter. Three quarters is 3 of them.")
  (hint "One quarter of 4 dollars is 1 dollar."))
```

To find a fraction of an amount, divide by the bottom number, then
multiply by the top.

# Lecture

## A part of the whole

Fractions of amounts are all around. Half the bill. A third of the
cost. Three quarters of the staff. A quarter off the usual time.

Each of these means a part of some whole amount. To find how much the
part is, you do two things: you divide, and then you multiply.

This lecture shows why that works, and which number does which job.

```figure
(still
  (frac-bar-at 40 70 240 40 4 0 'warm)
  (text 160 56 "the whole amount" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (frac-bar-at 40 70 240 40 4 3 'warm)
    (text 130 140 "a part of it" 'centre 'small)))
(if (>= (said) 2) (text 160 190 "divide, then multiply" 'centre 'body 'bold))
```

---

## One quarter

Start with one part. What is a quarter of 60 dollars?

A quarter means the whole is cut into 4 equal parts. So cut 60 into 4
equal parts. 60 divided by 4 is 15.

Each part is 15 dollars. One quarter of 60 is 15.

The bottom number of the fraction tells you how many equal parts to
cut. That is the dividing.

```figure
(still
  (text 160 50 "60 dollars" 'centre 'body 'bold)
  (frame 20 64 280 46 'ink 1.5))
(if (>= (said) 1)
  (begin
    (frac-bar-at 20 64 280 46 4 0 'warm)
    (text 160 166 "60 / 4 = 15" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (rect 20 64 70 46 'warm)
    (frame 20 64 70 46 'ink 1.5)
    (text 55 134 "15" 'centre 'body 'bold)
    (text 125 134 "15" 'centre 'body)
    (text 195 134 "15" 'centre 'body)
    (text 265 134 "15" 'centre 'body)))
(if (>= (said) 3) (text 160 200 "bottom number: how many parts" 'centre 'small 'bold))
```

---

## A part is smaller

What is a fifth of 40 dollars? Cut 40 into 5 equal parts. Each part is
8 dollars.

Two answers come up a lot, and both are wrong. One is 200, from 40
times 5. The other is 35, from 40 take away 5.

A quick check catches both. A fifth is a part of 40, so it must be
less than 40. And a fifth is far less than half of 40, so 35 is far
too big. 8 makes sense.

```figure
(still
  (frac-bar-at 30 60 260 40 5 1 'warm)
  (text 56 128 "8" 'centre 'body 'bold)
  (text 160 46 "40 dollars in 5 parts" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 100 164 "40 x 5 = 200" 'centre 'small)
    (text 220 164 "40 - 5 = 35" 'centre 'small)
    (line 56 160 144 160 'bad 2)
    (line 180 160 260 160 'bad 2)))
(if (>= (said) 2) (text 160 200 "a part is less than the whole" 'centre 'small 'bold))
```

---

## More than one part

Now three quarters of 60. Find one quarter first. That is 15, as
before.

Three quarters is 3 of those parts. 3 times 15 is 45.

So three quarters of 60 dollars is 45 dollars. The top number tells
you how many of the parts to take. That is the multiplying.

```figure
(still
  (frac-bar-at 20 64 280 46 4 0 'warm)
  (text 160 50 "60 dollars" 'centre 'body 'bold)
  (for-range 0 4 (lambda (i) (text (+ 55 (* 70 i)) 136 "15" 'centre 'small))))
(if (>= (said) 1)
  (begin
    (rect 20 64 210 46 'warm)
    (for-range 1 4 (lambda (i) (line (+ 20 (* 70 i)) 64 (+ 20 (* 70 i)) 110 'paper 3)))
    (for-range 1 4 (lambda (i) (line (+ 20 (* 70 i)) 64 (+ 20 (* 70 i)) 110 'ink 1)))
    (frame 20 64 280 46 'ink 1.5)
    (text 160 170 "3 x 15 = 45" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 204 "top number: how many parts to take" 'centre 'small))
```

---

## The rule

So the rule is short. Divide by the bottom number, then multiply by
the top number.

Does the order matter? Not for the answer. 60 times 3 is 180, and 180
divided by 4 is also 45.

But dividing first keeps the numbers small, so it is easier in your
head. And it matches the picture: first cut the parts, then take some.

```figure
(still (text 160 50 "3/4 of 60" 'centre 'big))
(if (>= (said) 0)
  (begin
    (text 160 90 "60 / 4 = 15" 'centre 'body)
    (text 160 114 "15 x 3 = 45" 'centre 'body 'bold)))
(if (>= (said) 1)
  (begin
    (text 160 154 "or: 60 x 3 = 180" 'centre 'small)
    (text 160 174 "180 / 4 = 45" 'centre 'small)))
(if (>= (said) 2) (text 160 206 "divide first: smaller numbers" 'centre 'small 'bold))
```

---

## Saving for a jacket

A jacket costs 120 dollars. You have saved five eighths of it. How
much is that?

Divide by the bottom: 120 divided by 8 is 15. So one eighth is 15
dollars.

Multiply by the top: 15 times 5 is 75. You have saved 75 dollars.

The picture tells you more. There are 3 eighths still to save, and 3
times 15 is 45. Check: 75 and 45 make 120, the whole price.

```figure
(still
  (text 160 44 "jacket: 120 dollars" 'centre 'body 'bold)
  (frac-bar-at 20 60 280 40 8 0 'warm))
(if (>= (said) 1) (for-range 0 8 (lambda (i) (text (+ 37.5 (* 35 i)) 124 "15" 'centre 'small))))
(if (>= (said) 2)
  (begin
    (rect 20 60 175 40 'warm)
    (for-range 1 5 (lambda (i) (line (+ 20 (* 35 i)) 60 (+ 20 (* 35 i)) 100 'paper 3)))
    (for-range 1 5 (lambda (i) (line (+ 20 (* 35 i)) 60 (+ 20 (* 35 i)) 100 'ink 1)))
    (frame 20 60 280 40 'ink 1.5)
    (text 108 160 "saved: 75" 'centre 'body 'bold)))
(if (>= (said) 3)
  (begin
    (text 248 160 "to go: 45" 'centre 'body)
    (text 160 198 "75 + 45 = 120" 'centre 'small)))
```

---

## Hours in a shift

It works for time too. A shift is 9 hours, and two thirds of it is
spent at the till.

One third of 9 hours is 3 hours. Two thirds is 2 of those: 6 hours.

People sometimes stop at 3. But 3 is one third. Always finish with the
top number.

```figure
(still
  (text 160 44 "a 9-hour shift" 'centre 'body 'bold)
  (frac-bar-at 30 60 260 40 3 0 'warm)
  (for-range 0 3 (lambda (i) (text (+ 73 (* 86.7 i)) 126 "3 h" 'centre 'small))))
(if (>= (said) 1)
  (begin
    (rect 30 60 173.3 40 'warm)
    (line 116.7 60 116.7 100 'paper 3)
    (line 116.7 60 116.7 100 'ink 1)
    (line 203.3 60 203.3 100 'ink 1)
    (frame 30 60 260 40 'ink 1.5)
    (text 160 166 "2 x 3 = 6 hours at the till" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 200 "3 hours is only one third" 'centre 'small))
```

---

## With a calculator

When the numbers are not easy, use a calculator in the same order.
Three eighths of 248: type 248, divide by 8, times 3. The answer
is 93.

Estimate first, so you can trust it. Three eighths is a bit less than
four eighths, which is a half. Half of 248 is 124. So the answer must
be a bit under 124.

93 is under 124, so it looks right. Had the calculator said 744, you
would know at once that you had pressed something wrong.

```figure
(still (text 160 44 "3/8 of 248" 'centre 'big))
(if (>= (said) 0) (text 160 86 "248 / 8 x 3 = 93" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 124 "3/8 is less than 4/8, a half" 'centre 'small)
    (text 160 146 "half of 248 is 124" 'centre 'small)))
(if (>= (said) 2) (text 160 190 "93 is under 124: it fits" 'centre 'body))
```

---

## In short

To find a fraction of an amount, divide by the bottom number, then
multiply by the top. The bottom says how many equal parts. The top
says how many of them you take.

When the top is smaller than the bottom, the answer is less than the
whole. Next, the practice.

```figure
(still
  (frac-bar-at 40 60 240 40 4 3 'warm)
  (text 160 136 "divide by the bottom" 'centre 'body)
  (text 160 162 "multiply by the top" 'centre 'body))
(if (>= (said) 1) (text 160 200 "a part is less than the whole" 'centre 'small 'bold))
```
