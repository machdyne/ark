# Multiplying tens by tens

```lesson
(objective "Multiply two multiples of 10, such as 30 x 40 = 1,200, with place value and the associative property.")
(standards "4.NBT.B.5")
(minutes 20)
```

You can multiply numbers like 30 × 40 with a fact you know.

Ten tens make a hundred: 10 × 10 = 100. So tens times tens give
hundreds.

Look at a rectangle 30 by 40. It is 3 rows of 4 hundreds squares. That
is 12 hundreds, or 1,200.

```figure
(for-range 0 3
  (lambda (r) (for-range 0 4 (lambda (c) (base-ten (+ 92 (* c 34)) (+ 46 (* r 34)) 1 0 0)))))
(label 160 36 "40 = 4 tens" 'body 'bold)
(text 84 102 "30" 'right 'body 'bold)
(text 84 118 "= 3 tens" 'right 'small)
(label 160 172 "3 tens × 4 tens = 12 hundreds" 'body)
(label 160 200 "30 × 40 = 1,200" 'big 'bold)
```

```check
(number
  (ask "20 × 30 = ?")
  (answer 600) (from "20 * 30")
  (wrong-if 60 "2 × 3 = 6, but tens times tens give hundreds. So 6 hundreds: 600.")
  (wrong-if 6000 "2 tens × 3 tens = 6 hundreds, which is 600. There are only 2 zeros.")
  (wrong-if 50 "That adds 20 + 30. Multiply: 2 tens × 3 tens.")
  (hint "2 × 3 = 6. Tens times tens give hundreds.")
  (hint "6 hundreds = ?"))
```

---

## Why it works

30 = 3 × 10 and 40 = 4 × 10. By the associative and commutative
properties, you can group the factors in any order:

30 × 40 = (3 × 4) × (10 × 10) = 12 × 100 = 1,200

```check
(choice
  (ask "Which shows why 60 × 70 = 4,200?")
  (right "(6 × 7) × (10 × 10) = 42 × 100" (true "60 * 70 = (6 * 7) * (10 * 10)"))
  (wrong "(6 × 7) × 10 = 42 × 10" (false "60 * 70 = (6 * 7) * 10")
    "Each factor has a 10 in it: 60 = 6 × 10 and 70 = 7 × 10. So there are 2 tens: 10 × 10 = 100.")
  (wrong "(6 + 7) × 100 = 13 × 100" (false "60 * 70 = (6 + 7) * 100")
    "The 6 and the 7 are multiplied, not added: 6 × 7 = 42.")
  (hint "60 = 6 × 10 and 70 = 7 × 10."))
```

---

## When the fact ends in 0

Count the zeros with care. 50 × 60: the fact 5 × 6 = 30 ends in 0. 30
hundreds is 3,000, with 3 zeros.

```check
(number
  (ask "40 × 50 = ?")
  (answer 2000) (from "40 * 50")
  (wrong-if 200 "4 × 5 = 20, and that is 20 hundreds. 20 hundreds is 2,000.")
  (wrong-if 20000 "20 hundreds is 2,000. The fact's 0 and the 2 zeros of the hundreds make 3 zeros.")
  (hint "4 × 5 = 20. How much is 20 hundreds?"))
```

---

## Worked example

```example
(example
  (problem "Find 80 × 90.")
  (step "80 is 8 tens and 90 is 9 tens.")
  (step "8 × 9 = 72, and tens times tens give hundreds: 72 hundreds.")
  (step "72 hundreds is 7,200.")
  (answer "80 × 90 = 7,200"))
```

```example
(example
  (problem "Find 20 × 50.")
  (step "2 tens times 5 tens.")
  (step "2 × 5 = 10, so 10 hundreds.")
  (step (number (ask "10 hundreds = ?") (answer 1000) (from "20 * 50")
    (wrong-if 100 "10 hundreds is 10 groups of 100: 1,000.")))
  (answer "20 × 50 = 1,000"))
```

---

## Practice

```check
(number
  (ask "90 × 30 = ?")
  (answer 2700) (from "90 * 30")
  (wrong-if 270 "9 × 3 = 27, and tens times tens give hundreds. 27 hundreds is 2,700.")
  (wrong-if 120 "That adds 90 + 30. Multiply: 9 tens × 3 tens.")
  (hint "9 × 3 = 27."))
```

```check
(number
  (ask "Fill in the missing number: 70 × ? = 5,600")
  (answer 80) (from "5600 / 70") (true "70 * 80 = 5600")
  (wrong-if 800 "70 × 800 is 56,000. 5,600 is 56 hundreds, so you need 7 tens × 8 tens.")
  (wrong-if 8 "70 × 8 is only 560. You need 8 tens: 80.")
  (hint "5,600 is 56 hundreds. 7 × 8 = 56."))
```

---

```check
(number
  (ask "A garden has 40 rows of 60 plants. How many plants is that?")
  (answer 2400) (unit "plants") (from "40 * 60")
  (wrong-if 240 "4 × 6 = 24, and tens times tens give hundreds. 24 hundreds is 2,400.")
  (wrong-if 100 "That adds 40 + 60. 40 rows of 60 is 40 × 60.")
  (hint "4 tens × 6 tens = ? hundreds"))
```

```check
(number
  (ask "60 × 50 = ?")
  (answer 3000) (from "60 * 50")
  (wrong-if 300 "6 × 5 = 30, and that is 30 hundreds. 30 hundreds is 3,000.")
  (wrong-if 30000 "30 hundreds is 3,000. Count the zeros: 1 from the fact and 2 from the hundreds.")
  (hint "6 × 5 = 30. How much is 30 hundreds?"))
```

So: tens times tens give hundreds, so the fact tells you how many hundreds.

# Lecture

## A big garden

A garden has 40 rows of plants. Each row has 60 plants. How many plants is that?

You could count them one by one. But that would take a very long time.

There is a much faster way. It starts with a fact you already know.

```figure
(define (row y n) (for-range 0 n (lambda (i) (dot (+ 46 (* 12 i)) y 'plant))))
(define shown (min 10 (+ 1 (floor (* 3 (seconds))))))
(for-range 0 shown (lambda (r) (row (+ 40 (* 13 r)) 20)))
(text 160 180 "a small part of the garden" 'centre 'tiny)
(text 160 200 "40 rows of 60" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 225 "too many to count!" 'centre 'small))
```

---

## Ten tens make a hundred

Here is a square made of 100 little squares.

Each column is one ten. Watch the columns fill up, one ten at a time.

Ten tens make a hundred. So 10 times 10 is 100.

```figure
(define n (if (>= (said) 1) (min 10 (floor (seconds))) 0))
(if (> n 0) (rect 110 30 (* 10 n) 100 'grey))
(for-range 0 11
  (lambda (i)
    (line (+ 110 (* 10 i)) 30 (+ 110 (* 10 i)) 130 'ink 1)
    (line 110 (+ 30 (* 10 i)) 210 (+ 30 (* 10 i)) 'ink 1)))
(if (>= (said) 1) (text 160 160 (string-append (fmt n 0) (if (= n 1) " ten" " tens")) 'centre 'body))
(if (>= (said) 2) (text 160 200 "10 × 10 = 100" 'centre 'big 'bold))
```

---

## Tens times tens

So when you multiply a ten by a ten, you get a hundred.

That means tens times tens give hundreds. This one idea does most of the work.

```figure
(text 160 80 "1 ten × 1 ten = 1 hundred" 'centre 'body)
(if (>= (said) 1) (text 160 140 "tens × tens = hundreds" 'centre 'big 'bold))
```

---

## A rectangle 30 by 40

Look at a rectangle 30 by 40. That is 3 tens by 4 tens.

Cut it into squares 10 by 10. Each square is a hundred. There are 3 rows of 4 squares.

3 times 4 is 12. So there are 12 hundreds, which is 1,200.

```figure
(define n (if (>= (said) 1) (min 12 (+ 1 (floor (* 2 (seconds))))) 0))
(still
  (frame 92 46 136 102 'ink 1.5)
  (text 160 36 "40 = 4 tens" 'centre 'body 'bold)
  (text 84 102 "30" 'right 'body 'bold)
  (text 84 118 "= 3 tens" 'right 'small))
(for-range 0 n
  (lambda (i) (base-ten (+ 92 (* 34 (modulo i 4))) (+ 46 (* 34 (floor (/ i 4)))) 1 0 0)))
(if (>= (said) 1) (text 160 172 (string-append (fmt n 0) (if (= n 1) " hundred" " hundreds")) 'centre 'body))
(if (>= (said) 2) (text 160 205 "30 × 40 = 1,200" 'centre 'big 'bold))
```

---

## Why it works

Why does this work? 30 is 3 times 10. And 40 is 4 times 10.

When you multiply, you can move the numbers around and group them any way you like. The commutative and associative properties say so.

So put the small numbers together, and the tens together. 3 times 4 is 12. 10 times 10 is 100.

Then 12 times 100 is 1,200.

```figure
(text 160 45 "30 × 40" 'centre 'big)
(if (>= (said) 1) (text 160 85 "= 3 × 10 × 4 × 10" 'centre 'big))
(if (>= (said) 2) (text 160 130 "= (3 × 4) × (10 × 10)" 'centre 'big))
(if (>= (said) 3) (text 160 180 "= 12 × 100 = 1,200" 'centre 'big 'bold))
```

---

## Two tens, not one

Here is a mistake people make. Try 60 times 70.

6 times 7 is 42. Some people stop at 420. They put on just one zero.

But each number has a ten in it. Ten times ten is a hundred. So the answer is 42 hundreds, which is 4,200.

```figure
(text 160 50 "60 × 70" 'centre 'big 'bold)
(if (>= (said) 1)
  (begin
    (text 160 95 "420" 'centre 'big)
    (line 135 90 185 90 'ink 2)
    (text 160 120 "only one ten" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 160 "6 tens × 7 tens = 42 hundreds" 'centre 'small)
    (text 160 200 "60 × 70 = 4,200" 'centre 'big 'bold)))
```

---

## When the fact ends in zero

Count the zeros with care. Try 50 times 60.

The fact is 5 times 6, which is 30. That fact already ends in a zero.

So the answer is 30 hundreds. 30 hundreds is 3,000, with three zeros.

```figure
(text 160 50 "50 × 60" 'centre 'big 'bold)
(if (>= (said) 1) (text 160 100 "5 × 6 = 30" 'centre 'big))
(if (>= (said) 2)
  (begin
    (text 160 150 "30 hundreds" 'centre 'body)
    (text 160 190 "= 3,000" 'centre 'big 'bold)))
```

---

## An example, slowly

Let's find 80 times 90.

First, name the units. 80 is 8 tens. 90 is 9 tens.

Next, use the fact. 8 times 9 is 72.

Tens times tens give hundreds. So it is 72 hundreds. That is 7,200.

```figure
(text 160 45 "80 × 90" 'centre 'big 'bold)
(if (>= (said) 1) (text 160 90 "8 tens × 9 tens" 'centre 'body))
(if (>= (said) 2) (text 160 130 "8 × 9 = 72" 'centre 'body))
(if (>= (said) 3) (text 160 180 "72 hundreds = 7,200" 'centre 'big 'bold))
```

---

## Back to the garden

Now the garden. It has 40 rows of 60 plants, so you need 40 times 60.

4 times 6 is 24. Tens times tens give hundreds, so that is 24 hundreds.

The garden has 2,400 plants. No counting one by one!

```figure
(text 160 50 "40 × 60" 'centre 'big 'bold)
(if (>= (said) 1)
  (begin
    (text 160 100 "4 × 6 = 24" 'centre 'body)
    (text 160 130 "24 hundreds" 'centre 'body)))
(if (>= (said) 2) (text 160 180 "2,400 plants" 'centre 'big 'bold))
```

---

## In short

Tens times tens give hundreds.

So find the fact first. The fact tells you how many hundreds. And watch the zeros when the fact ends in zero.

Next, you will practice with more tens times tens.

```figure
(text 160 70 "tens × tens = hundreds" 'centre 'big 'bold)
(if (>= (said) 1)
  (begin
    (text 160 120 "the fact tells how many hundreds" 'centre 'small)
    (text 160 150 "watch the fact's own zero" 'centre 'small)))
```
