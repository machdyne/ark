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

# Lecture

## Party bags

Say you have 36 pencils and 48 erasers. You want to make party bags
that are all the same. Every pencil and every eraser must go in a bag.

How many bags can you make? Two bags works. So does three. But what is
the most?

The answer is a number that divides 36 and also divides 48. By the
end, you will know how to find it.

```figure
(still
  (text 160 28 "36 pencils, 48 erasers" 'centre 'body 'bold)
  (dot-array 40 60 4 9 12 'ink)
  (dot-array 40 130 4 12 12 'cool)
  (text 200 82 "pencils" 'left 'small)
  (text 200 152 "erasers" 'left 'small))
(if (>= (said) 1) (text 160 205 "2 bags? 3 bags? the most?" 'centre 'small))
(if (>= (said) 2) (text 160 226 "it must divide 36 and 48" 'centre 'small 'bold))
```

---

## Factor pairs

A factor of a number divides it with nothing left over. 3 is a factor
of 18, because 18 divided by 3 is 6.

Factors come in pairs. Think of 18 chairs set out in neat rows. You can
make one row of 18, two rows of 9, or three rows of 6.

So the factors of 18 are 1, 2, 3, 6, 9 and 18. Start at 1 and go up.
When the pairs meet in the middle, you have them all.

```figure
(still (text 160 24 "18 chairs in rows" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (dot-array 30 52 1 18 12 'ink)
    (text 250 56 "1 x 18" 'left 'small)
    (dot-array 30 84 2 9 12 'ink)
    (text 250 94 "2 x 9" 'left 'small)
    (dot-array 30 124 3 6 12 'ink)
    (text 250 140 "3 x 6" 'left 'small)))
(if (>= (said) 2)
  (begin
    (text 160 192 "factors of 18:" 'centre 'small)
    (text 160 214 "1, 2, 3, 6, 9, 18" 'centre 'body 'bold)))
```

---

## Common factors

Now take two numbers, 12 and 18. A common factor is a factor of both.

The factors of 12 are 1, 2, 3, 4, 6 and 12. The factors of 18 are 1,
2, 3, 6, 9 and 18.

The numbers in both lists are 1, 2, 3 and 6. Those are the common
factors.

Notice that 1 is always there. 1 divides every whole number.

```figure
(still (text 160 36 "12 and 18" 'centre 'body 'bold))
(if (>= (said) 1)
  (m6p1-table 30 70 30 40 '(("12" "1" "2" "3" "4" "6" "12") ("18" "1" "2" "3" "6" "9" "18"))))
(if (>= (said) 2)
  (begin
    (for-each (lambda (i) (ring (+ 60 (* 40 (+ i 0.5))) 83 11 'ink 1.5)) '(0 1 2 4))
    (for-each (lambda (i) (ring (+ 60 (* 40 (+ i 0.5))) 109 11 'ink 1.5)) '(0 1 2 3))
    (text 160 160 "common factors: 1, 2, 3, 6" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 190 "1 divides every whole number" 'centre 'small))
```

---

## The greatest one

The greatest common factor is the greatest number that is a factor of
both. People call it the GCF for short.

Try 36 and 48. List the factors of each, from small to large.

Ring the numbers in both lists: 1, 2, 3, 4, 6 and 12.

The greatest ringed number is 12. So the GCF of 36 and 48 is 12.

```figure
(still (text 160 36 "36 and 48" 'centre 'body 'bold))
(if (>= (said) 1)
  (m6p1-table 15 60 30 26 '(("36" "1" "2" "3" "4" "6" "9" "12" "18" "36") ("48" "1" "2" "3" "4" "6" "8" "12" "16" "24" "48"))))
(if (>= (said) 2)
  (for-each (lambda (i)
    (ring (+ 45 (* 26 (+ i 0.5))) 73 11 'ink 1.5)
    (ring (+ 45 (* 26 (+ i 0.5))) 99 11 'ink 1.5)) '(0 1 2 3 4 6)))
(if (>= (said) 2) (label 160 150 "common: 1, 2, 3, 4, 6, 12" 'small))
(if (>= (said) 3) (label 160 180 "greatest common factor: 12" 'body 'bold))
```

---

## Back to the bags

Now the bags. 12 divides 36 and 48, so you can make 12 bags.

Each bag gets 36 divided by 12, which is 3 pencils. It also gets 48
divided by 12, which is 4 erasers.

Could you make 13 bags, or 16? No. 12 is the greatest number that
divides both, so 12 bags is the most.

Any time you split two things into equal groups with none left over,
the GCF tells you the most groups.

```figure
(define (bag x y)
  (frame x y 44 40 'grey 1)
  (for-range 0 3 (lambda (i) (circle (+ x 8 (* 14 i)) (+ y 11) 4 'ink)))
  (for-range 0 4 (lambda (i) (rect (+ x 3 (* 10 i)) (+ y 22) 8 8 'cool))))
(define nb (min 12 (+ 1 (floor (* 2 (seconds))))))
(for-range 0 nb (lambda (k) (bag (+ 18 (* 48 (modulo k 6))) (+ 40 (* 50 (quotient k 6))))))
(text 160 24 (string-append "bags: " (fmt nb 0)) 'centre 'small 'bold)
(if (>= (said) 1) (text 160 160 "each bag: 3 pencils, 4 erasers" 'centre 'small))
(if (>= (said) 2) (text 160 184 "13 bags? 16 bags? No: 12 is the most." 'centre 'small))
(if (>= (said) 3) (text 160 214 "equal groups, none left: the GCF" 'centre 'small 'bold))
```

---

## When one divides the other

Sometimes the answer comes fast. Take 12 and 36.

12 is a factor of 36, because 12 times 3 is 36.

No factor of 12 is bigger than 12. So the GCF of 12 and 36 is 12
itself.

So check first: does the smaller number divide the bigger one? If it
does, you are done.

```figure
(still (text 160 30 "12 and 36" 'centre 'body 'bold))
(m6p1-tapes 70 60 70 (if (>= (said) 1) '(("12" 1 "12") ("36" 3 "12")) '(("12" 1 "12"))))
(if (>= (said) 2) (text 160 160 "GCF = 12" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 192 "does the smaller divide the bigger?" 'centre 'small))
```

---

## Only 1 in common

Some pairs share almost nothing. The factors of 8 are 1, 2, 4 and 8.

The factors of 15 are 1, 3, 5 and 15.

The only number in both lists is 1. So the GCF of 8 and 15 is 1.

It is never less than 1, and never 0, because 1 divides every whole
number.

```figure
(still (text 160 36 "8 and 15" 'centre 'body 'bold))
(m6p1-table 60 70 30 40 (if (>= (said) 1) '(("8" "1" "2" "4" "8") ("15" "1" "3" "5" "15")) '(("8" "1" "2" "4" "8"))))
(if (>= (said) 2)
  (begin
    (ring 110 83 11 'ink 1.5)
    (ring 110 109 11 'ink 1.5)
    (text 160 160 "GCF = 1" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 190 "never less than 1" 'centre 'small))
```

---

## The mix-up

Here is a mistake to watch for. For 16 and 24, some people answer 48.

But 48 is a common multiple. 16 and 24 both go into 48. A common factor
goes the other way: it goes into 16 and into 24.

So a common factor is never bigger than the smaller number. If your
answer is bigger, look again.

The GCF of 16 and 24 is 8. 8 times 2 is 16, and 8 times 3 is 24.

```figure
(still
  (text 100 125 "16" 'centre 'big 'bold)
  (text 220 125 "24" 'centre 'big 'bold))
(text 160 55 "48" 'centre 'big 'bold)
(if (>= (said) 1)
  (begin
    (arrow 108 104 150 64 'ink 1.5)
    (arrow 212 104 170 64 'ink 1.5)
    (text 190 40 "common multiple" 'left 'small)))
(if (>= (said) 2) (text 160 232 "a factor is not bigger than 16" 'centre 'small))
(if (>= (said) 3)
  (begin
    (text 160 200 "8" 'centre 'big 'bold)
    (arrow 150 184 108 136 'ink 1.5)
    (arrow 170 184 212 136 'ink 1.5)
    (text 182 204 "common factor" 'left 'small)))
```

---

## One more, slowly

Find the GCF of 40 and 56.

Factors of 40, in pairs: 1 and 40, 2 and 20, 4 and 10, 5 and 8.

Factors of 56: 1 and 56, 2 and 28, 4 and 14, 7 and 8.

In both lists: 1, 2, 4 and 8. The greatest is 8.

Check: 40 is 8 times 5, and 56 is 8 times 7. It works.

```figure
(text 20 30 "GCF of 40 and 56?" 'body 'bold)
(if (>= (said) 1) (text 20 62 "40: 1, 2, 4, 5, 8, 10, 20, 40" 'body))
(if (>= (said) 2) (text 20 92 "56: 1, 2, 4, 7, 8, 14, 28, 56" 'body))
(if (>= (said) 3) (text 20 128 "both: 1, 2, 4, 8     GCF = 8" 'body 'bold))
(if (>= (said) 4) (text 20 164 "40 = 8 x 5     56 = 8 x 7" 'body))
```

---

## In short

To find the greatest common factor, list the factors of each number.
Use factor pairs, so you miss none.

Ring the numbers in both lists. The greatest one is the GCF.

It is at least 1, and never more than the smaller number.

```figure
(text 160 50 "greatest common factor" 'centre 'big 'bold)
(text 160 90 "1. list the factors of each" 'centre 'body)
(if (>= (said) 1) (text 160 120 "2. ring the ones in both" 'centre 'body))
(if (>= (said) 1) (text 160 150 "3. take the greatest" 'centre 'body))
(if (>= (said) 2) (text 160 195 "at least 1, at most the smaller" 'centre 'small 'bold))
```
