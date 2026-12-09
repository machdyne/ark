# Values that make an inequality true

```lesson
(objective "Decide which values from a given set make an inequality true by substituting each one, such as which of 2, 5 and 8 make n + 3 > 7 true.")
(standards "6.EE.B.5")
(minutes 20)
```

You can test numbers in an inequality the same way as in an equation:
substitute each one and see if the statement is true.

An inequality with a variable, such as $n + 3 > 7$, asks: which values
of n make the left side greater than 7?

| n | n + 3 | Greater than 7? |
|---|---|---|
| 2 | 5 | no |
| 5 | 8 | yes |
| 8 | 11 | yes |

A value that makes an inequality true is a solution of it. Here 5 and
8 are solutions, and 2 is not.

```check
(choice
  (several)
  (ask "Which of 1, 4 and 6 make" (math "x + 2 > 5") "true? Choose all that do.")
  (right "4" (true "4 + 2 > 5"))
  (right "6" (true "6 + 2 > 5"))
  (wrong "1" (false "1 + 2 > 5") "1 + 2 = 3, and 3 is not greater than 5.")
  (hint "Substitute each and compare with 5."))
```

---

## Less than

The sign < says "is less than". For $3y < 12$, test 2, 4 and 6:

- $3 * 2 = 6$, and $6 < 12$: true.
- $3 * 4 = 12$, and 12 is not less than 12: false.
- $3 * 6 = 18$: false.

```figure
(define y (slider 'y 2 6 2 "y" 2))
(number-line 30 290 130 0 20 1 4)
(nl-mark (* 3 y) 'cool)
(text (nl-x 12) 112 "12" 'centre 'small 'bold)
(text (nl-x (* 3 y)) 172 (string-append "3y = " (fmt (* 3 y) 0)) 'centre 'small)
(label 160 60 (if (< (* 3 y) 12) "3y < 12 is true" "3y < 12 is false") 'body 'bold)
(caption "Less than 12: to the left of 12")
```

```check
(choice
  (ask "Is 4 a solution of" (math "3y < 12") "?")
  (right "No: 3 · 4 = 12, and 12 is not less than 12." (false "3 * 4 < 12"))
  (wrong "Yes: 3 · 4 = 12." "12 is equal to 12, not less than it. A value that makes both sides equal does not make < true.")
  (hint "Is 12 less than 12?"))
```

---

## Worked example

```example
(example
  (problem "Which of 0.5, 1.5 and 2.5 make $2w > 3$ true?")
  (step "$w = 0.5$: $2 * 0.5 = 1$. Is $1 > 3$? No.")
  (step "$w = 1.5$: $2 * 1.5 = 3$. Is $3 > 3$? No: they are equal.")
  (step "$w = 2.5$: $2 * 2.5 = 5$. Is $5 > 3$? Yes.")
  (answer "Only 2.5 makes it true."))
```

Now you test a set: which of 10, 20 and 30 make $k ÷ 5 < 5$ true?

```check
(choice
  (several)
  (ask "Choose all the values that make" (math "k ÷ 5 < 5") "true.")
  (right "10" (true "10 ÷ 5 < 5"))
  (right "20" (true "20 ÷ 5 < 5"))
  (wrong "30" (false "30 ÷ 5 < 5") "30 ÷ 5 = 6, and 6 is not less than 5.")
  (hint "Divide each by 5, then compare with 5."))
```

---

## Practice

```check
(choice
  (several)
  (ask "Which of 2, 5 and 8 make" (math "n + 3 > 7") "true? Choose all that do.")
  (right "5" (true "5 + 3 > 7"))
  (right "8" (true "8 + 3 > 7"))
  (wrong "2" (false "2 + 3 > 7") "2 + 3 = 5, which is less than 7.")
  (hint "Find n + 3 for each."))
```

```check
(choice
  (ask "Which of 3, 4 and 5 make" (math "m^2 > 20") "true?")
  (right "5 only" (true "5^2 > 20") (false "4^2 > 20"))
  (wrong "4 and 5" (false "4^2 > 20") "4 squared is 16, which is less than 20.")
  (wrong "all three" (false "3^2 > 20") "3 squared is 9 and 4 squared is 16: both less than 20.")
  (hint "Square each number."))
```

---

```check
(choice
  (ask "Which of 1/4, 1/2 and 1 make" (math "x + 1/2 < 1") "true?")
  (right "1/4 only" (true "1/4 + 1/2 < 1") (false "1/2 + 1/2 < 1"))
  (wrong "1/4 and 1/2" (false "1/2 + 1/2 < 1") "1/2 + 1/2 = 1, and 1 is not less than 1.")
  (wrong "none of them" (true "1/4 + 1/2 = 3/4") "1/4 + 1/2 = 3/4, which is less than 1.")
  (hint "Add 1/2 to each, then compare with 1."))
```

So: to find which values in a set make an inequality true, substitute each one and check the comparison.
