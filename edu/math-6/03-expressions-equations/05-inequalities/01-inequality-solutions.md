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

# Lecture

## Winning a prize

At a fair, you have 3 tickets. To get a prize, you need more than 7
tickets.

You play one more game and win n tickets. Then you have n plus 3.

You get the prize if n plus 3 is greater than 7. That is an
inequality: a statement that one side is greater or less than the
other.

```figure
(for-range 0 3 (lambda (i) (frame (+ 40 (* 30 i)) 60 24 36 'ink 1.5)))
(text 160 40 "3 tickets" 'centre 'small)
(if (>= (said) 1)
  (begin
    (frame 140 60 60 36 'warm 2)
    (text 170 84 "n" 'centre 'body 'bold)))
(if (>= (said) 2) (math 160 150 "n + 3 > 7" 28))
(if (>= (said) 2) (text 160 205 "an inequality" 'centre 'body 'bold))
```

---

## Testing values

You test an inequality the same way as an equation. Put in each value,
and see if the statement is true.

Say you could win 2, 5 or 8 tickets. 2 plus 3 is 5. That is not more
than 7.

5 plus 3 is 8. That is more than 7: true. And 8 plus 3 is 11: true.

```figure
(m6p3-table 40 50 60 90
  (cond ((>= (said) 2) '(("n" "n + 3" "more than 7?") ("2" "5" "no") ("5" "8" "yes") ("8" "11" "yes")))
        ((>= (said) 1) '(("n" "n + 3" "more than 7?") ("2" "5" "no")))
        (else '(("n" "n + 3" "more than 7?")))))
(if (>= (said) 2) (text 160 180 "5 and 8 work; 2 does not" 'centre 'small 'bold))
```

---

## More than one solution

A value that makes an inequality true is a solution of it. Here, 5 and
8 are both solutions.

That is different from most equations you have seen. An inequality
often has many solutions.

On a number line, n plus 3 is more than 7 for every n greater than 4.
That is every number to the right of 4.

```figure
(define n (+ 1 (modulo (floor (seconds)) 9)))
(if (>= (said) 2)
  (begin
    (m6p3-ineq 30 290 120 0 10 2 4 1)
    (text 160 60 "n > 4" 'centre 'big 'bold)
    (text (nl-x 4) 150 "open: 4 does not work" 'centre 'tiny)))
(if (< (said) 2)
  (begin
    (number-line 30 290 120 0 10 1 2)
    (nl-mark n (if (> n 4) 'cool 'paper) "")
    (text 160 60 (string-append "n = " (fmt n 0) ":  " (fmt (+ n 3) 0) (if (> n 4) " > 7  yes" " > 7  no")) 'centre 'body 'bold)))
```

---

## Less than

The sign that opens to the right means "is less than". Try 3y is less
than 12, with 2, 4 and 6.

3 times 2 is 6. 6 is less than 12: true.

3 times 4 is 12. Is 12 less than 12? No! They are equal.

3 times 6 is 18. That is not less than 12 either. So only 2 works.

```figure
(define y (cond ((>= (said) 3) 6) ((>= (said) 2) 4) (else 2)))
(number-line 30 290 130 0 20 1 4)
(math 160 40 "3y < 12" 24)
(if (>= (said) 1)
  (begin
    (nl-mark (* 3 y) 'cool "")
    (text (nl-x 12) 112 "12" 'centre 'small 'bold)
    (text (nl-x (* 3 y)) 172 (string-append "3y = " (fmt (* 3 y) 0)) 'centre 'small)
    (text 160 80 (if (< (* 3 y) 12) "true" "false") 'centre 'body 'bold)))
```

---

## Equal is not less

This is a place where people often slip. When y is 4, 3y is exactly 12.

But "less than 12" means smaller than 12. 12 is not smaller than
itself. So 4 is not a solution.

The same goes for greater than. 3 is not greater than 3. Equal is not
enough.

```figure
(text 160 60 "12 < 12 ?" 'centre 'big 'bold)
(if (>= (said) 1) (text 160 110 "equal, not smaller: false" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 160 "3 > 3 ?  false" 'centre 'body)
    (text 160 200 "equal is not enough" 'centre 'small 'bold)))
```

---

## An example, slowly

Which of 0.5, 1.5 and 2.5 make 2w greater than 3?

Try 0.5. 2 times 0.5 is 1. Is 1 greater than 3? No.

Try 1.5. 2 times 1.5 is 3. Is 3 greater than 3? No, they are equal.

Try 2.5. 2 times 2.5 is 5. Is 5 greater than 3? Yes. So only 2.5 works.

```figure
(math 160 36 "2w > 3" 24)
(if (>= (said) 1) (text 160 80 "w = 0.5:  1 > 3?  no" 'centre 'body))
(if (>= (said) 2) (text 160 110 "w = 1.5:  3 > 3?  no" 'centre 'body))
(if (>= (said) 3)
  (begin
    (text 160 140 "w = 2.5:  5 > 3?  yes" 'centre 'body 'bold)
    (text 160 190 "only 2.5" 'centre 'big 'bold)))
```

---

## Where you see it

Inequalities show up wherever there is a limit or a goal to pass.

At the fair, you needed more than 7 tickets for a prize. Many values
can work, not just one.

Each time, you test a value and ask: is the statement true?

```figure
(m6p3-ineq 30 290 120 0 10 2 7 1)
(text 160 60 "more than 7" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 175 "many values work" 'centre 'small))
(if (>= (said) 2) (text 160 205 "test: is it true?" 'centre 'small 'bold))
```

---

## In short

An inequality says one side is greater than or less than the other.

To find which values in a set make it true, put each one in and check.

Often many values work. But a value that makes the sides equal does not
make greater than or less than true.

```figure
(math 160 50 "n + 3 > 7" 26)
(if (>= (said) 1) (text 160 100 "put in each value, and check" 'centre 'body))
(if (>= (said) 2)
  (begin
    (m6p3-ineq 30 290 150 0 10 2 4 1)
    (text 160 205 "equal does not count" 'centre 'small 'bold)))
```
