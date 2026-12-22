# Solving px = q

```lesson
(objective "Solve equations of the form px = q by dividing both sides by p, such as 4x = 28, and check the solution.")
(standards "6.EE.B.7")
(minutes 25)
```

You can solve an equation such as $4x = 28$ by dividing both sides by
the same number.

$4x = 28$ says that 4 equal parts, each x, make 28. A tape diagram
shows it: one bar of 28, cut into 4 equal parts.

```figure
(m6p3-tape 20 80 280 44 4 "x" "28")
(label 160 170 "each part: 28 ÷ 4 = 7" 'body 'bold)
(caption "4 equal parts make 28")
```

```check
(number
  (ask "4 equal parts make 28. How much is each part, x?")
  (answer 7) (from "28 ÷ 4")
  (wrong-if 24 "24 is 28 - 4. The 4 multiplies x, so divide by 4.")
  (wrong-if 112 "112 is 28 · 4. Each part is a quarter of 28: 28 ÷ 4.")
  (hint "28 ÷ 4 = ?"))
```

---

## Divide both sides by p

To solve $px = q$, divide both sides by p. Dividing undoes multiplying,
so x is left alone.

$$ 4x ÷ 4 = 28 ÷ 4 $$

$$ x = 7 $$

p must not be 0: you cannot divide by 0.

```check
(number
  (ask "Solve" (math "6y = 54") ".")
  (answer 9) (from "54 ÷ 6")
  (wrong-if 48 "48 is 54 - 6. 6y is 6 times y: divide both sides by 6.")
  (wrong-if 324 "324 is 54 · 6. To undo multiplying by 6, divide by 6.")
  (hint "Divide both sides by 6.")
  (hint "54 ÷ 6 = ?"))
```

---

## Check the solution

Put the solution back: for $x = 7$, $4 * 7 = 28$. True.

Checking catches the mistake of subtracting: $4x = 28$ does not give
$x = 24$, because $4 * 24 = 96$.

```check
(choice
  (ask "Which value is a solution of" (math "5n = 35") "?")
  (right "7, because 5 · 7 = 35" (true "5 * 7 = 35"))
  (wrong "30, because 35 - 5 = 30" (false "5 * 30 = 35") "5n is 5 times n. Check: 5 · 30 = 150, not 35.")
  (wrong "175, because 35 · 5 = 175" (false "5 * 175 = 35") "That multiplies again. Check: 5 · 175 is far more than 35.")
  (hint "Check each by multiplying by 5."))
```

---

## Worked example

```example
(example
  (problem "Solve $72 = 8m$ and check.")
  (step "Read it either way round: $8m = 72$.")
  (step "Divide both sides by 8: $m = 72 ÷ 8 = 9$.")
  (step "Check: $8 * 9 = 72$. True.")
  (answer "$m = 9$"))
```

Now you finish one: $12k = 300$. Divide both sides by 12.

```check
(number
  (ask "What is k?")
  (answer 25) (from "300 ÷ 12")
  (wrong-if 288 "288 is 300 - 12. Divide both sides by 12.")
  (hint "12 · 25 = 300?"))
```

---

## Practice

```check
(number
  (ask "Solve" (math "4x = 28") ".")
  (answer 7) (from "28 ÷ 4")
  (wrong-if 24 "24 is 28 - 4. Divide by 4, the coefficient.")
  (hint "28 ÷ 4."))
```

```check
(number
  (ask "Solve" (math "9w = 0") ".")
  (answer 0) (from "0 ÷ 9")
  (wrong-if 9 "9 · 9 = 81, not 0. 0 ÷ 9 = 0.")
  (hint "What times 9 gives 0?"))
```

---

```check
(choice
  (ask "Which step solves" (math "15a = 45") "?")
  (right "Divide both sides by 15.")
  (wrong "Subtract 15 from both sides." "15a is 15 times a. Subtracting undoes adding; dividing undoes multiplying.")
  (wrong "Divide only the left side by 15." "Do the same to both sides, or they are no longer equal.")
  (hint "What operation is between 15 and a?"))
```

```check
(number
  (ask "Solve" (math "10d = 650") ".")
  (answer 65) (from "650 ÷ 10")
  (wrong-if 6500 "6500 is 650 · 10. Divide by 10.")
  (wrong-if 640 "640 is 650 - 10. 10d is 10 times d: divide.")
  (hint "650 ÷ 10."))
```

So: to solve $px = q$, divide both sides by p, so $x = q ÷ p$, then check by multiplying.

# Lecture

## When x is multiplied

Last time, you solved x plus 7 equals 15 by subtracting 7 from both
sides. Subtracting undid the adding.

Now look at this balance. On the left are 3 blocks, and each one weighs
x. On the right are 12 unit weights. The balance is level.

So 3 times x equals 12: 3x equals 12. This time x is multiplied, not
added. Subtracting will not help.

```figure
(still (m6p3-balance 3 0 0 12 4))
(if (>= (said) 1)
  (begin
    (text 55 40 "3x" 'centre 'body 'bold)
    (text 265 40 "12" 'centre 'body 'bold)))
(if (>= (said) 2) (math 160 85 "3x = 12"))
```

---

## Share each side

How do you undo multiplying? You divide. Split each side into 3 equal
groups.

On the left, each group is 1 block. On the right, each group is 4 unit
weights.

Keep just one group from each side. The balance stays level: 1 block
weighs the same as 4 units. So x is 4.

```figure
(define k (if (>= (said) 2) 1 3))
(m6p3-balance k 0 0 (* 4 k) 4)
(text 55 40 (if (= k 3) "3x" "x") 'centre 'body 'bold)
(text 265 40 (if (= k 3) "12" "4") 'centre 'body 'bold)
(if (= (said) 1) (text 160 62 "each group: x and 4 units" 'centre 'small))
(if (>= (said) 2) (text 160 85 "x = 4" 'centre 'big 'bold))
```

---

## Divide both sides

Now in symbols, with bigger numbers: 4x equals 28.

Divide both sides by 4. On the left, 4x divided by 4 is just x. On the
right, 28 divided by 4 is 7.

So x equals 7. Dividing undoes multiplying, just as subtracting undid
adding. They are inverse operations.

For any equation px equals q, divide both sides by p. Then x is q
divided by p.

```figure
(still (math 160 45 "4x = 28"))
(if (>= (said) 1) (math 160 90 "4x ÷ 4 = 28 ÷ 4"))
(if (>= (said) 2) (math 160 135 "x = 7" 24))
(if (>= (said) 3)
  (begin
    (math 100 190 "px = q")
    (math 220 190 "x = q ÷ p")))
```

---

## A tape diagram

A tape diagram shows the same thing. The whole tape is 28. It is cut
into 4 equal parts, and each part is x.

To find one part, share 28 into 4 equal parts. 28 divided by 4 is 7.

Compare this with x plus 7 equals 15. There, you took a part away from
the whole. Here, you share the whole into equal parts.

```figure
(still (m6p3-tape 30 70 260 40 4 "x" "28"))
(if (>= (said) 1)
  (begin
    (m6p3-tape 30 128 260 40 4 "7" "")
    (text 160 192 "each part: 28 ÷ 4 = 7" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 212 "adding: take away; times: share" 'centre 'small))
```

---

## Check it

Always check by putting the solution back. 4 times 7 is 28. True.

A common slip is to subtract the 4 and get 24. Check it: 4 times 24 is
96, not 28.

Another slip is to multiply and get 112. That is far too big: 4 times
112 is 448. The check catches both slips.

```figure
(still
  (math 160 45 "4x = 28")
  (text 160 85 "x = 7:  4 · 7 = 28   true" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 130 "x = 24:  4 · 24 = 96   no" 'centre 'body))
(if (>= (said) 2) (text 160 170 "x = 112:  4 · 112 = 448   no" 'centre 'body))
```

---

## Never by 0

There is one number you can never divide by: 0.

Look at 0x equals 5. Any number times 0 is 0, never 5. So no x works,
and dividing by 0 makes no sense.

That is why p must not be 0. In px equals q, p is a number other
than 0.

```figure
(still (text 160 50 "never divide by 0" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (math 160 110 "0x = 5" 24)
    (text 160 145 "0 times any number is 0" 'centre 'body)))
(if (>= (said) 2) (text 160 195 "in px = q, p is not 0" 'centre 'body 'bold))
```

---

## An example, slowly

Here is one to do slowly: 72 equals 8m.

Read it either way round: 8m equals 72. The 8 multiplies m.

Divide both sides by 8. 72 divided by 8 is 9, so m equals 9.

Check: 8 times 9 is 72. True.

```figure
(still (math 160 50 "72 = 8m" 24))
(if (>= (said) 1) (math 160 95 "8m = 72"))
(if (>= (said) 2) (math 160 140 "m = 72 ÷ 8 = 9"))
(if (>= (said) 3) (text 160 190 "8 · 9 = 72   true" 'centre 'body 'bold))
```

---

## At the shop

Equations like this come up when a cost is shared equally. Say 8 equal
boxes of paint cost 96 dollars.

Let b be the price of one box, in dollars. Then 8b equals 96.

Divide both sides by 8: b equals 12. Check: 8 times 12 is 96. So each
box costs 12 dollars.

```figure
(still (m6p3-tape 30 80 260 40 8 "b" "96 dollars"))
(if (>= (said) 1) (math 160 160 "8b = 96"))
(if (>= (said) 2) (math 160 200 "b = 96 ÷ 8 = 12"))
```

---

## In short

To solve px equals q, divide both sides by p. That keeps the equation
true, like a level balance.

Then x equals q divided by p. Dividing undoes multiplying.

And always check: multiply your solution by p, and see that you get q.

```figure
(still
  (math 160 55 "px = q")
  (text 160 95 "divide both sides by p" 'centre 'body))
(if (>= (said) 1) (math 160 140 "x = q ÷ p" 24))
(if (>= (said) 2) (text 160 195 "check: p times x is q" 'centre 'body 'bold))
```
