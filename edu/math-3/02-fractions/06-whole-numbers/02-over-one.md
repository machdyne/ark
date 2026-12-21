# Wholes over 1

```lesson
(objective "Write a whole number as a fraction over 1, such as 3 = 3/1.")
(standards "3.NF.A.3c")
(minutes 15)
```

You can write a whole number as a fraction with denominator 1:
$3 = 3/1$.

A denominator of 1 means each whole is in just 1 part: it is not cut.
So $3/1$ is 3 parts, each 1 whole. That is 3.

```figure
(define k (slider 'k 1 4 3 "Wholes" 1))
(for-range 0 k (lambda (i) (frac-bar-at (+ 30 (* 66 i)) 40 60 40 1 1 'warm)))
(fr-line 30 294 150 4 1 'whole)
(for-range 1 (+ k 1) (lambda (i) (nl-mark i 'warm)))
(math 160 205 (string-append (fmt k 0) " = " (fr-s k 1)) 24)
```

```check
(fraction
  (ask "Write 5 as a fraction with denominator 1.")
  (answer 5 1) (true "5/1 = 5")
  (wrong-if (1 5) "1/5 is a small part of 1 whole. 5 wholes, each in 1 part, is 5/1.")
  (wrong-if (5 5) "5/5 is 1 whole, not 5. The denominator must be 1.")
  (hint "The numerator counts the wholes. The denominator is 1."))
```

---

## Do not mix them up

$4/1$ and $1/4$ look alike, but they are far apart. $4/1$ is 4 wholes.
$1/4$ is 1 small part of 1 whole.

```figure
(fr-line 30 294 110 4 4 'whole)
(fr-point 1 4 'cool)
(nl-mark 4 'warm)
(math (nl-x 4) (- (nl-y) 26) "4/1" 15)
(caption "1/4 is near 0. 4/1 is at 4.")
```

```check
(choice
  (ask "Which is greater:" (math "4/1") "or" (math "1/4") "?")
  (right "4/1" (true "4/1 > 1/4"))
  (wrong "1/4" (false "1/4 > 4/1")
    "1/4 is less than 1 whole. 4/1 is 4 whole ones, so it is much greater.")
  (wrong "They are equal" (false "4/1 = 1/4")
    "They use the same digits in a different order. 4/1 is 4 and 1/4 is a fourth.")
  (hint "Look at the number line."))
```

---

## Worked example

```example
(example
(problem "Write 2 as a fraction over 1.")
(step "2 is 2 wholes.")
(step "Each whole is 1 part, so the denominator is 1.")
(answer "2 = 2/1."))
```

```example
(example
(problem "What whole number is 6/1?")
(step "The denominator 1 means each whole is not cut.")
(step (choice (ask "How many wholes are there?")
  (right "6")
  (wrong "1"
    "The 1 is below the line: each whole is 1 part. The numerator, 6, counts the wholes.")))
(answer "6/1 = 6."))
```

---

## Practice

```check
(number
  (ask "What whole number is" (math "7/1") "?")
  (answer 7) (from "7/1")
  (wrong-if 1 "The 1 is the denominator: each whole is not cut. There are 7 wholes.")
  (hint "7 wholes, each in 1 part."))
```

```check
(choice
  (ask "Which fraction is equal to 3?")
  (right "3/1" (true "3/1 = 3"))
  (wrong "1/3" (false "1/3 = 3")
    "1/3 is 1 part of a whole cut into 3. It is less than 1.")
  (wrong "3/3" (false "3/3 = 3")
    "3/3 is 3 of 3 parts: 1 whole, not 3.")
  (hint "Which fraction has 3 wholes, each not cut?"))
```

So: any whole number can be written over 1, like $3 = 3/1$.

# Lecture

## More than 1 whole

You know that 4 fourths is 1 whole. All the parts make the whole.

Now take 3 wholes. These wholes are not cut at all.

How can you write 3 as a fraction?

```figure
(if (= (said) 0)
  (begin
    (frac-bar-at 40 60 240 44 4 4 'warm)
    (math 160 170 "4/4 = 1" 28)))
(if (>= (said) 1)
  (for-range 0 3
    (lambda (i)
      (frac-bar-at (+ 50 (* 80 i)) 60 60 44 1 1 'warm)
      (text (+ 80 (* 80 i)) 126 "1 whole" 'centre 'small))))
(if (>= (said) 2) (text 160 185 "3 = ?" 'centre 'big 'bold))
```

---

## Not cut: 1 part

Remember what the denominator counts. It counts the equal parts in 1 whole.

These wholes are not cut. Each whole is just 1 part. So the denominator is 1.

The numerator counts the parts you have. There are 3 parts, so the numerator is 3.

So 3 is the same as 3 over 1.

```figure
(still
  (for-range 0 3 (lambda (i) (frac-bar-at (+ 50 (* 80 i)) 30 60 40 1 1 'warm))))
(if (>= (said) 1)
  (begin
    (line 108 138 132 138 'ink 2)
    (text 120 162 "1" 'centre 'big 'bold)
    (text 150 160 "parts in 1 whole" 'left 'small)))
(if (>= (said) 2)
  (begin
    (text 120 130 "3" 'centre 'big 'bold)
    (text 150 128 "parts you have" 'left 'small)))
(if (>= (said) 3) (math 160 212 "3 = 3/1" 24))
```

---

## On the number line

Now put it on a number line. Each jump is 1 whole.

1 jump is 1 over 1. 2 jumps is 2 over 1. 3 jumps is 3 over 1.

3 over 1 lands right on 3. It is the same point.

```figure
(still (fr-line 30 290 140 4 1 'whole))
(define j (if (>= (said) 1) 3 1))
(for-range 0 j
  (lambda (i)
    (nl-jump i (+ i 1) 'warm)
    (math (nl-x (+ i 1)) 100 (fr-s (+ i 1) 1) 15)))
(if (>= (said) 2)
  (begin
    (nl-mark 3 'warm)
    (text 160 205 "3/1 is at 3" 'centre 'body 'bold)))
```

---

## Any whole number

This works for any whole number.

2 is 2 wholes, so 2 is the same as 2 over 1.

5 is 5 wholes, so 5 is the same as 5 over 1.

The whole number goes on top. The 1 goes on the bottom.

```figure
(still (text 160 36 "any whole number" 'centre 'body))
(if (>= (said) 1)
  (begin
    (for-range 0 2 (lambda (i) (frac-bar-at (+ 110 (* 36 i)) 64 30 30 1 1 'warm)))
    (math 60 90 "2 = 2/1" 20)))
(if (>= (said) 2)
  (begin
    (for-range 0 5 (lambda (i) (frac-bar-at (+ 110 (* 36 i)) 124 30 30 1 1 'warm)))
    (math 60 150 "5 = 5/1" 20)))
(if (>= (said) 3) (text 160 205 "the whole number on top, 1 below" 'centre 'small 'bold))
```

---

## Do not mix them up

Here are 2 fractions that look alike: 4 over 1, and 1 over 4.

1 over 4 is 1 fourth. It is a small part of 1 whole, close to 0.

4 over 1 is 4 wholes. It is way over at 4.

Here is one more slip. 3 thirds is not 3. It is all 3 parts of 1 whole, so it is 1.

```figure
(still
  (math 110 60 "4/1" 26)
  (math 210 60 "1/4" 26)
  (fr-line 30 290 120 4 4 'whole))
(if (>= (said) 1) (fr-point 1 4 'cool))
(if (>= (said) 2)
  (begin
    (nl-mark 4 'warm)
    (math (nl-x 4) 94 "4/1" 15)))
(if (>= (said) 3) (text 160 200 "3/3 = 1, not 3" 'centre 'body 'bold))
```

---

## An example, slowly

What whole number is 6 over 1?

Look at the bottom number first. It is 1, so each whole is not cut.

Now look at the top number. It counts the wholes. There are 6.

So 6 over 1 is 6.

Some people answer 1, because they see a 1. But that 1 only says each whole is 1 part.

```figure
(still (math 75 100 "6/1" 40))
(if (>= (said) 1) (text 130 96 "bottom: not cut" 'left 'small))
(if (>= (said) 2)
  (begin
    (text 130 66 "top: 6 wholes" 'left 'small)
    (for-range 0 6 (lambda (i) (frac-bar-at (+ 40 (* 42 i)) 124 36 30 1 1 'warm)))))
(if (>= (said) 3) (text 160 186 "6/1 = 6" 'centre 'body 'bold))
(if (>= (said) 4) (text 160 210 "not 1: that 1 is the bottom" 'centre 'small))
```

---

## Whole pizzas

A shop has 3 whole pizzas. None of them are cut yet.

Each pizza is 1 part. So the shop has 3 over 1 pizzas. That is 3 pizzas.

Now the cook cuts each pizza in half. There are 6 halves. That is still 3 pizzas. You will see more of this soon.

```figure
(define cut (>= (said) 2))
(for-range 0 3
  (lambda (i) (frac-circle (+ 70 (* 90 i)) 100 35 (if cut 2 1) (if cut 2 1) 'warm)))
(if (>= (said) 1) (math 100 195 "3/1 = 3" 22))
(if (>= (said) 2) (math 225 195 "6/2 = 3" 22))
```

---

## In short

A denominator of 1 means each whole is not cut.

So any whole number can be written over 1. 3 is the same as 3 over 1.

Keep the order right. 4 over 1 is 4, but 1 over 4 is just 1 fourth.

```figure
(still
  (for-range 0 3 (lambda (i) (frac-bar-at (+ 50 (* 80 i)) 40 60 40 1 1 'warm))))
(if (>= (said) 1) (math 160 140 "3 = 3/1" 30))
(if (>= (said) 2) (text 160 200 "4/1 = 4, but 1/4 < 1" 'centre 'body 'bold))
```
