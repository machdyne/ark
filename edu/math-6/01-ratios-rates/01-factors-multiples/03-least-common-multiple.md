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
