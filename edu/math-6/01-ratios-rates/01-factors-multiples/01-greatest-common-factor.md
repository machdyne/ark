# The greatest common factor

```lesson
(objective "Find the greatest common factor of two whole numbers up to 100 by listing the factors of each, such as 12 for 36 and 48.")
(standards "6.NS.B.4")
(minutes 25)
(keywords "greatest common factor")
```

You can find the greatest number that is a factor of two numbers.

A reminder: a common factor of two numbers is a factor of both. The
factors of 12 are 1, 2, 3, 4, 6 and 12. The factors of 18 are 1, 2,
3, 6, 9 and 18. Their common factors are 1, 2, 3 and 6.

To list the factors of a number, find its factor pairs. For 18: 1 × 18,
2 × 9, 3 × 6.

```check
(choice
  (ask "Which number is NOT a common factor of 12 and 18?")
  (right "4" (true "18 ÷ 4 = 4.5"))
  (wrong "6" (true "12 ÷ 6 = 2") (true "18 ÷ 6 = 3")
    "6 divides 12 and 18 with nothing left over, so it is a common factor. Look for a number that does not divide one of them.")
  (wrong "3" (true "18 ÷ 3 = 6")
    "12 = 3 × 4 and 18 = 3 × 6, so 3 is a factor of both.")
  (wrong "1" "1 is a factor of every whole number, so it is always a common factor.")
  (hint "Try to divide 18 by each number."))
```

---

## The greatest one

The **greatest common factor** of two whole numbers is the greatest
number that is a factor of both. Its short form is GCF.

For 36 and 48, list the factors of each. Ring the numbers in both
lists. The greatest ringed number is 12, so the greatest common factor
of 36 and 48 is 12.

```figure
(m6p1-table 15 60 30 26 '(("36" "1" "2" "3" "4" "6" "9" "12" "18" "36") ("48" "1" "2" "3" "4" "6" "8" "12" "16" "24" "48")))
(for-each (lambda (i)
  (ring (+ 45 (* 26 (+ i 0.5))) 73 11 'ink 1.5)
  (ring (+ 45 (* 26 (+ i 0.5))) 99 11 'ink 1.5)) '(0 1 2 3 4 6))
(label 160 150 "common: 1, 2, 3, 4, 6, 12" 'small)
(label 160 175 "greatest common factor: 12" 'body 'bold)
(caption "The factors of 36 and of 48")
```

```check
(number
  (ask "What is the greatest common factor of 18 and 24?")
  (answer 6) (from "18 ÷ 3")
  (true "18 ÷ 6 = 3") (true "24 ÷ 6 = 4")
  (wrong-if 3 "3 is a common factor, but not the greatest. 6 also divides both 18 and 24.")
  (wrong-if 2 "2 is a common factor, but 6 is greater and divides both too.")
  (wrong-if 72 "72 is a common multiple: 18 and 24 both divide it. A common factor divides both numbers, so it is not greater than either.")
  (hint "Factors of 18: 1, 2, 3, 6, 9, 18.")
  (hint "Which of those also divide 24?"))
```

---

## A factor of the other

Sometimes one number is a factor of the other. 12 is a factor of 36,
and no factor of 12 is greater than 12. So the greatest common factor
of 12 and 36 is 12 itself.

```check
(number
  (ask "What is the greatest common factor of 15 and 45?")
  (answer 15) (from "45 ÷ 3")
  (true "45 ÷ 15 = 3")
  (wrong-if 5 "5 is a common factor, but 15 is greater. 15 divides itself, and 45 = 15 × 3.")
  (wrong-if 3 "3 is a common factor, but 15 divides both too, and it is greater.")
  (wrong-if 45 "45 is not a factor of 15. A common factor cannot be greater than the smaller number.")
  (hint "Is 15 a factor of 45?"))
```

---

## Only 1 in common

Every whole number has 1 as a factor. So the greatest common factor of
two whole numbers is 1 or more.

8 and 15 have only 1 as a common factor. The factors of 8 are 1, 2, 4
and 8; the factors of 15 are 1, 3, 5 and 15. Their greatest common
factor is 1.

```check
(number
  (ask "What is the greatest common factor of 9 and 14?")
  (answer 1) (from "9 - 8")
  (wrong-if 0 "1 divides every whole number, so 9 and 14 always share 1. The greatest common factor is never 0.")
  (wrong-if 126 "126 = 9 × 14 is a common multiple, not a factor. 9 and 14 share no factor but 1.")
  (wrong-if 7 "7 divides 14 but not 9: 9 ÷ 7 leaves 2.")
  (hint "Factors of 9: 1, 3, 9. Factors of 14: 1, 2, 7, 14."))
```

---

## Worked example

```example
(example
  (problem "Find the greatest common factor of 40 and 56.")
  (step "Factors of 40: 1, 2, 4, 5, 8, 10, 20, 40.")
  (step "Factors of 56: 1, 2, 4, 7, 8, 14, 28, 56.")
  (step "In both lists: 1, 2, 4, 8.")
  (answer "The greatest common factor is 8."))
```

Now one to finish: 30 and 42. Factors of 30: 1, 2, 3, 5, 6, 10, 15, 30.
Factors of 42: 1, 2, 3, 6, 7, 14, 21, 42.

```check
(number
  (ask "What is the greatest common factor of 30 and 42?")
  (answer 6) (from "30 ÷ 5")
  (true "42 ÷ 6 = 7")
  (wrong-if 3 "3 is in both lists, but so is 6, and 6 is greater.")
  (wrong-if 2 "2 is in both lists, but 6 is greater and in both too.")
  (hint "Ring the numbers in both lists. Which is greatest?"))
```

---

## Practice

```check
(number
  (ask "What is the greatest common factor of 45 and 60?")
  (answer 15) (from "45 ÷ 3")
  (true "60 ÷ 15 = 4")
  (wrong-if 5 "5 divides both, but 15 does too: 45 = 15 × 3 and 60 = 15 × 4.")
  (wrong-if 3 "3 divides both, but 15 is greater and divides both.")
  (hint "Is 15 a factor of 60?"))
```

```check
(number
  (ask "What is the greatest common factor of 72 and 90?")
  (answer 18) (from "72 ÷ 4")
  (true "90 ÷ 18 = 5")
  (wrong-if 9 "9 divides both, but 18 does too: 72 = 18 × 4 and 90 = 18 × 5.")
  (wrong-if 6 "6 divides both, but 18 is greater and divides both.")
  (hint "Both numbers are even, and both are multiples of 9.")
  (hint "Try 18."))
```

---

```check
(choice
  (ask "What is the greatest common factor of 16 and 24?")
  (right "8" (true "16 ÷ 8 = 2") (true "24 ÷ 8 = 3"))
  (wrong "4" "4 divides both, but 8 does too, and 8 is greater.")
  (wrong "48" "48 is a common multiple of 16 and 24. A common factor divides both numbers, so it is not greater than 16.")
  (wrong "2" "2 is a common factor, but not the greatest one.")
  (hint "List the factors of 16: 1, 2, 4, 8, 16."))
```

```check
(number
  (ask "What is the greatest common factor of 27 and 64?")
  (answer 1) (from "27 - 26")
  (wrong-if 3 "3 divides 27 but not 64: 64 ÷ 3 leaves 1.")
  (wrong-if 2 "2 divides 64 but not 27, which is odd.")
  (hint "Factors of 27: 1, 3, 9, 27. Which divide 64?"))
```

So: list the factors of both numbers, and the greatest number in both lists is the greatest common factor.
