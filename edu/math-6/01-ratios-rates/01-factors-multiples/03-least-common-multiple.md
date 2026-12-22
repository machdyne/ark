# The least common multiple

```lesson
(objective "Find the least common multiple of two whole numbers up to 12 by listing multiples, such as 24 for 8 and 6.")
(standards "6.NS.B.4")
(minutes 25)
(keywords "least common multiple")
```

You can find the least number that is a multiple of two numbers.

A reminder: a common multiple of two numbers is a multiple of both.
The multiples of 4 are 4, 8, 12, 16, 20, 24 and so on. The multiples of
6 are 6, 12, 18, 24, 30 and so on. 12 and 24 are common multiples.

```check
(choice
  (ask "Which number is a common multiple of 4 and 6?")
  (right "36" (true "36 ÷ 4 = 9") (true "36 ÷ 6 = 6"))
  (wrong "16" (true "16 ÷ 6 = 8/3") "16 is a multiple of 4, but 6 does not divide it: 6 × 2 = 12 and 6 × 3 = 18.")
  (wrong "2" "2 is a common factor of 4 and 6, not a common multiple. Apart from 0, a multiple of 4 is 4 or more, so 2 is not one.")
  (wrong "10" (true "4 + 6 = 10") "10 is 4 + 6. Adding does not give a common multiple: 4 does not divide 10.")
  (hint "Is the number in the list 4, 8, 12, ... and in the list 6, 12, 18, ...?"))
```

---

## The least one

The **least common multiple** of two whole numbers is the least number,
greater than 0, that is a multiple of both. Its short form is LCM.

For 8 and 6, list multiples of each until one is in both lists:

- 8, 16, **24**, 32, 40, 48
- 6, 12, 18, **24**, 30, 36

The first number in both lists is 24. So the least common multiple of
8 and 6 is 24.

```figure
(number-line 30 290 95 0 48 8 8)
(for-each (lambda (k) (nl-jump (* 8 k) (* 8 (+ k 1)) 'warm)) '(0 1 2 3 4 5))
(number-line 30 290 185 0 48 6 6)
(for-each (lambda (k) (nl-jump (* 6 k) (* 6 (+ k 1)) 'cool)) '(0 1 2 3 4 5 6 7))
(line 160 30 160 200 'grey 1)
(text 30 30 "jumps of 8" 'left 'small)
(text 30 125 "jumps of 6" 'left 'small)
(caption "Both land on 24 first")
```

```check
(number
  (ask "What is the least common multiple of 4 and 6?")
  (answer 12) (from "4 * 3")
  (true "12 ÷ 6 = 2")
  (wrong-if 24 "24 is a common multiple, but 12 is less and is in both lists too.")
  (wrong-if 2 "2 is the greatest common factor. Apart from 0, a multiple of 4 is 4 or more.")
  (wrong-if 10 "10 is 4 + 6, and 4 does not divide 10.")
  (hint "Multiples of 6: 6, 12, 18 ... Which is the first one 4 divides?"))
```

---

## The product is not always least

8 × 6 = 48 is always a common multiple of 8 and 6. But it is not the
least: 24 is less. Sometimes the product is the least, as for 3 and 5:
the multiples of 5 are 5, 10, 15, and 15 is the first one 3 divides.

```check
(choice
  (ask "Is the product of two numbers always their least common multiple?")
  (right "No. It is always a common multiple, but sometimes a smaller one exists, as 24 for 8 and 6.")
  (wrong "Yes, always." (true "8 * 6 = 48") "8 × 6 = 48, but 24 is also a multiple of 8 and of 6, and it is less.")
  (wrong "No. The product is never a common multiple." "The product is always a common multiple: 8 × 6 is 6 eights and 8 sixes.")
  (hint "Think of 8 and 6."))
```

---

## A multiple of the other

If one number divides the other, the greater number is their least
common multiple. 4 divides 12, so the least common multiple of 4 and 12
is 12.

```check
(number
  (ask "What is the least common multiple of 3 and 9?")
  (answer 9) (from "3 * 3")
  (wrong-if 27 "27 is 3 × 9, a common multiple. But 9 is a multiple of 3 already, and it is less.")
  (wrong-if 3 "3 is not a multiple of 9. The least common multiple is not less than the greater number.")
  (hint "Is 9 a multiple of 3?"))
```

---

## Worked example

```example
(example
  (problem "Find the least common multiple of 9 and 12.")
  (step "List multiples of the greater number, 12: 12, 24, 36, 48.")
  (step "Test each with 9: 12 and 24 are not multiples of 9.")
  (step "36 = 9 × 4, so 36 is a multiple of 9.")
  (answer "The least common multiple of 9 and 12 is 36."))
```

Now one to finish: 10 and 12. Multiples of 12: 12, 24, 36, 48, 60, 72.

```check
(number
  (ask "What is the least common multiple of 10 and 12?")
  (answer 60) (from "10 * 6")
  (true "60 ÷ 12 = 5")
  (wrong-if 120 "120 = 10 × 12 is a common multiple, but 60 is less and also in both lists.")
  (wrong-if 2 "2 is the greatest common factor of 10 and 12.")
  (hint "Which multiple of 12 ends in 0?"))
```

---

## Practice

```check
(number
  (ask "What is the least common multiple of 5 and 7?")
  (answer 35) (from "5 * 7")
  (wrong-if 12 "12 is 5 + 7, and 5 does not divide 12.")
  (wrong-if 1 "1 is the greatest common factor. Apart from 0, a common multiple of 5 and 7 is 7 or more.")
  (hint "Multiples of 7: 7, 14, 21, 28, 35. Which does 5 divide?"))
```

```check
(number
  (ask "What is the least common multiple of 6 and 9?")
  (answer 18) (from "6 * 3")
  (true "18 ÷ 9 = 2")
  (wrong-if 54 "54 = 6 × 9 is a common multiple, but 18 is less and in both lists.")
  (wrong-if 3 "3 is the greatest common factor of 6 and 9.")
  (hint "Multiples of 9: 9, 18, 27 ..."))
```

---

```check
(choice
  (ask "What is the least common multiple of 8 and 12?")
  (right "24" (true "24 ÷ 8 = 3") (true "24 ÷ 12 = 2"))
  (wrong "96" (true "8 * 12 = 96") "96 is a common multiple, but 24 is less and both numbers divide it.")
  (wrong "4" "4 is the greatest common factor of 8 and 12.")
  (wrong "12" (true "12 ÷ 8 = 3/2") "8 does not divide 12, so 12 is not a multiple of 8.")
  (hint "Multiples of 12: 12, 24, 36 ... Which does 8 divide?"))
```

```check
(number
  (ask "What is the least common multiple of 2 and 11?")
  (answer 22) (from "2 * 11")
  (wrong-if 13 "13 is 2 + 11, and it is odd, so 2 does not divide it.")
  (hint "Multiples of 11: 11, 22 ..."))
```

So: list multiples of the greater number until the other number divides one; that first common one is the least common multiple.

# Lecture

## Two frogs

Two frogs sit at 0 on a long number line. The first frog always
jumps 8. The second frog always jumps 6.

The first frog lands on 8, 16, 24 and so on. The second lands on 6,
12, 18, 24 and so on.

Is there a spot where both frogs land? Which one comes first? By the
end, you will know how to find it fast.

```figure
(define n (floor (/ (seconds) 0.7)))
(define a (min 6 n))
(define b (min 8 n))
(text 30 36 "jumps of 8" 'left 'small)
(number-line 30 290 80 0 48 8 8)
(for-range 0 a (lambda (k) (nl-jump (* 8 k) (* 8 (+ k 1)) 'warm)))
(nl-mark (* 8 a) 'warm)
(text 30 125 "jumps of 6" 'left 'small)
(number-line 30 290 160 0 48 6 12)
(for-range 0 b (lambda (k) (nl-jump (* 6 k) (* 6 (+ k 1)) 'cool)))
(nl-mark (* 6 b) 'cool)
(if (>= (said) 2) (text 160 210 "where do both land first?" 'centre 'small 'bold))
```

---

## Multiples

You met multiples in earlier grades. The multiples of 4 are the
numbers you say when you count by fours: 4, 8, 12, 16, 20 and on.

Each one is 4 times a whole number. 20 is 4 times 5, so 20 is a
multiple of 4.

Here is a big difference from factors. The factors of 12 stop: 1, 2,
3, 4, 6 and 12, and that is all. Multiples never stop. You can always
count one more four.

```figure
(still (text 160 30 "counting by fours" 'centre 'body 'bold))
(define n (min 5 (+ 1 (floor (seconds)))))
(for-range 0 n (lambda (k)
  (dot-array (+ 52 (* 52 k)) 60 2 2 14 'ink)
  (text (+ 59 (* 52 k)) 100 (* 4 (+ k 1)) 'centre 'body 'bold)))
(if (>= (said) 1) (text 160 136 "20 = 4 x 5" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 160 172 "factors of 12: 1, 2, 3, 4, 6, 12" 'centre 'small)
    (text 160 196 "multiples of 4: they never stop" 'centre 'small 'bold)))
```

---

## Common multiples

Now take two numbers, 4 and 6. A common multiple is a multiple of
both.

List them side by side. The multiples of 4 are 4, 8, 12, 16, 20, 24,
28, 32 and 36. The multiples of 6 are 6, 12, 18, 24, 30 and 36.

The numbers in both lists are 12, 24 and 36. They go on and on, 12
apart.

So there is no greatest common multiple. But there is always a least
one.

```figure
(still (text 160 36 "4 and 6" 'centre 'body 'bold))
(if (>= (said) 1)
  (m6p1-table 20 60 30 27 '(("4" "4" "8" "12" "16" "20" "24" "28" "32" "36") ("6" "6" "12" "18" "24" "30" "36"))))
(if (>= (said) 2)
  (begin
    (for-each (lambda (i) (ring (+ 50 (* 27 (+ i 0.5))) 73 11 'ink 1.5)) '(2 5 8))
    (for-each (lambda (i) (ring (+ 50 (* 27 (+ i 0.5))) 99 11 'ink 1.5)) '(1 3 5))
    (text 160 150 "in both: 12, 24, 36, and on" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 185 "no greatest, but a least" 'centre 'small))
```

---

## The least one

The least common multiple of two whole numbers is the least number,
greater than 0, that is a multiple of both. People call it the LCM for
short.

For 4 and 6, it is 12. Three fours make 12, and so do two sixes.

Why greater than 0? 0 is 0 times any number, so it is a multiple of
every number. It would always win, and it would tell you nothing.

```figure
(still
  (text 160 34 "least common multiple" 'centre 'body 'bold)
  (text 160 56 "LCM" 'centre 'small))
(if (>= (said) 1)
  (begin
    (frac-bar-at 70 80 180 26 3 0 'warm)
    (for-range 0 3 (lambda (i) (text (+ 100 (* 60 i)) 98 "4" 'centre 'small)))
    (frac-bar-at 70 116 180 26 2 0 'warm)
    (for-range 0 2 (lambda (i) (text (+ 115 (* 90 i)) 134 "6" 'centre 'small)))
    (text 62 98 "fours" 'right 'small)
    (text 62 134 "sixes" 'right 'small)
    (text 258 98 "= 12" 'left 'small 'bold)
    (text 258 134 "= 12" 'left 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 180 "0 is a multiple of every number" 'centre 'small)
    (text 160 202 "so the LCM is greater than 0" 'centre 'small 'bold)))
```

---

## Back to the frogs

Back to the frogs. The first lands on 8, 16 and then 24. The second
lands on 6, 12, 18 and then 24.

24 is the first number in both lists. So the LCM of 8 and 6 is 24.

That is the first spot where both frogs land. 3 jumps of 8 make 24,
and so do 4 jumps of 6.

After that, they meet again at 48, and then every 24 after that.

```figure
(define a (if (>= (said) 3) 6 3))
(define b (if (>= (said) 3) 8 4))
(text 30 36 "jumps of 8" 'left 'small)
(number-line 30 290 80 0 48 8 8)
(for-range 0 a (lambda (k) (nl-jump (* 8 k) (* 8 (+ k 1)) 'warm)))
(text 30 125 "jumps of 6" 'left 'small)
(number-line 30 290 160 0 48 6 12)
(for-range 0 b (lambda (k) (nl-jump (* 6 k) (* 6 (+ k 1)) 'cool)))
(if (>= (said) 1)
  (begin
    (ring 160 80 7 'ink 1.5)
    (ring 160 160 7 'ink 1.5)
    (text 168 44 (if (>= (said) 3) "both: 24, then 48" "first in both: 24") 'left 'small 'bold)))
(if (>= (said) 2) (text 160 205 "3 jumps of 8 = 4 jumps of 6 = 24" 'centre 'small))
(if (>= (said) 3)
  (begin
    (ring 290 80 7 'ink 1.5)
    (ring 290 160 7 'ink 1.5)))
```

---

## A faster way

Two long lists take time. Here is a faster way. List the multiples of
the greater number only. Test each one: does the smaller number divide
it?

Try 9 and 12. Is 12 a multiple of 9? No. Is 24? No: 9 times 2 is 18,
and 9 times 3 is 27.

Is 36? Yes: 9 times 4 is 36. So the LCM of 9 and 12 is 36.

Big jumps reach the answer in fewer steps. That is why you count by
the greater number.

```figure
(still (text 20 34 "LCM of 9 and 12?" 'body 'bold))
(text 20 62 "count by 12, test with 9" 'body)
(if (>= (said) 1)
  (begin
    (text 20 96 "12: no     24: no" 'body)
    (text 20 116 "9 x 2 = 18     9 x 3 = 27" 'small)))
(if (>= (said) 2)
  (begin
    (text 20 150 "36 = 9 x 4: yes" 'body 'bold)
    (text 20 176 "LCM = 36" 'body 'bold)))
(if (>= (said) 3) (text 20 208 "big jumps: fewer steps" 'small))
```

---

## Just multiply?

Some people just multiply the two numbers. 8 times 6 is 48.

48 is always a common multiple. It is 6 eights, and it is also 8
sixes. But it is not the least: 24 is less.

Sometimes the product is the least. For 3 and 5, count by fives: 5,
10, 15. 3 divides 15, and 15 is 3 times 5.

When two numbers share no factor but 1, their product is the LCM. 3
and 5 are like that. 8 and 6 are not: both are even.

```figure
(still (text 160 50 "8 x 6 = 48" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 80 "48 is a common multiple" 'centre 'small)
    (text 160 100 "but 24 is less" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 140 "3 x 5 = 15" 'centre 'big 'bold)
    (text 160 166 "5, 10, 15: 3 divides 15" 'centre 'small)))
(if (>= (said) 3) (text 160 205 "share only 1? the product is the LCM" 'centre 'small 'bold))
```

---

## When one divides the other

Take 4 and 12. Count by the greater number. The first multiple of 12
is 12 itself.

Does 4 divide 12? Yes: 4 times 3 is 12. So the LCM of 4 and 12 is 12.

This shows something true every time. The LCM is a multiple of the
greater number, so it is never less than the greater number.

```figure
(still
  (text 160 34 "4 and 12" 'centre 'body 'bold)
  (frac-bar-at 70 70 180 26 1 0 'warm)
  (text 160 88 "12" 'centre 'small)
  (text 62 88 "twelves" 'right 'small))
(if (>= (said) 1)
  (begin
    (frac-bar-at 70 110 180 26 3 0 'warm)
    (for-range 0 3 (lambda (i) (text (+ 100 (* 60 i)) 128 "4" 'centre 'small)))
    (text 62 128 "fours" 'right 'small)
    (text 258 128 "= 12" 'left 'small 'bold)
    (text 160 170 "4 x 3 = 12, so the LCM is 12" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 200 "never less than the greater number" 'centre 'small))
```

---

## Two mix-ups

Watch for two mix-ups. Take 6 and 9.

First, mixing up the two words. The greatest common factor of 6 and 9
is 3: it goes into both. The least common multiple is 18: both go into
it.

Here is a check. A common factor is never more than the smaller
number. A common multiple is never less than the greater one.

Second, adding. 6 plus 9 is 15, but 6 does not divide 15. Adding does
not make a common multiple.

```figure
(still (text 160 36 "6 and 9" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 85 70 "GCF" 'centre 'body 'bold)
    (text 235 70 "LCM" 'centre 'body 'bold)
    (text 85 100 "3" 'centre 'big 'bold)
    (text 235 100 "18" 'centre 'big 'bold)
    (text 85 124 "goes into both" 'centre 'small)
    (text 235 124 "both go into it" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 85 152 "at most 6" 'centre 'small 'bold)
    (text 235 152 "at least 9" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 195 "6 + 9 = 15, but 6 does not divide 15" 'centre 'small))
```

---

## One more, slowly

Find the LCM of 10 and 12.

Count by the greater number, 12: 12, 24, 36, 48, 60.

10 divides a whole number only when it ends in 0. The first one here
that does is 60, and 60 is 10 times 6.

Check: 60 is 12 times 5, and 10 times 6. The product, 120, is a common
multiple too, but 60 is less.

```figure
(text 20 30 "LCM of 10 and 12?" 'body 'bold)
(if (>= (said) 1) (text 20 62 "12, 24, 36, 48, 60" 'body))
(if (>= (said) 2) (text 20 92 "ends in 0: 60 = 10 x 6" 'body 'bold))
(if (>= (said) 3)
  (begin
    (text 20 128 "60 = 12 x 5     60 = 10 x 6" 'body)
    (text 20 160 "120 works too, but 60 is less" 'body)))
```

---

## In short

To find the least common multiple, count by the greater number.

Stop at the first multiple that the smaller number divides. That
number is the LCM.

It is never less than the greater number. And it is never more than
the two numbers multiplied.

```figure
(still (text 160 44 "least common multiple" 'centre 'big 'bold))
(text 160 90 "count by the greater number" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 160 120 "stop at the first one" 'centre 'body)
    (text 160 144 "the smaller number divides" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (text 160 186 "at least the greater number" 'centre 'small)
    (text 160 206 "at most the product" 'centre 'small 'bold)))
```
