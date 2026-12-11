# Solutions of equations

```lesson
(objective "Decide which values from a given set make an equation true by substituting each one, such as which of 3, 4 and 5 is a solution of 2n + 1 = 9.")
(standards "6.EE.B.5")
(minutes 20)
(keywords "solution (of an equation)")
```

You can test numbers in an equation to find which ones make it true.

An equation with a variable, such as $2n + 1 = 9$, asks a question:
which value of n makes the two sides equal?

Substitute each value from the set 3, 4, 5:

| n | 2n + 1 | Is it 9? |
|---|---|---|
| 3 | 7 | no |
| 4 | 9 | yes |
| 5 | 11 | no |

```check
(choice
  (ask "Which of 2, 3 and 4 makes" (math "x + 6 = 9") "true?")
  (right "3" (true "3 + 6 = 9"))
  (wrong "2" (false "2 + 6 = 9") "2 + 6 = 8, not 9.")
  (wrong "4" (false "4 + 6 = 9") "4 + 6 = 10, not 9.")
  (hint "Substitute each number and add 6."))
```

---

## A solution

A **solution** of an equation is a value of the variable that makes the
equation true. 4 is a solution of $2n + 1 = 9$, because
$2 * 4 + 1 = 9$.

3 is not a solution: $2 * 3 + 1 = 7$, and 7 is not 9.

```figure
(define n (slider 'n 3 5 3 "n" 1))
(label 160 60 "2n + 1 = 9" 'big 'bold)
(label 160 110 (string-append "2 · " (fmt n 0) " + 1 = " (fmt (+ (* 2 n) 1) 0)) 'big)
(label 160 160 (if (= n 4) "true: a solution" "not 9: not a solution") 'body 'bold)
(caption "Try each value in the set")
```

```check
(choice
  (ask "Is 6 a solution of" (math "3y = 18") "?")
  (right "Yes, because 3 · 6 = 18." (true "3 * 6 = 18"))
  (wrong "No, because 3 + 6 is not 18." "3y is 3 times y, not 3 + y. 3 · 6 = 18, so 6 is a solution.")
  (wrong "No, the solution is 18." "18 is the value of 3y. The solution is the value of y: 6.")
  (hint "Substitute 6 for y."))
```

---

## When no value in the set works

Sometimes no number in the set makes the equation true. Test 1, 2, 3
in $5k = 20$: you get 5, 10 and 15. None is 20.

So the equation has no solution in that set. (Its solution, 4, is not
in the set.)

```check
(choice
  (ask "Which of 1, 2 and 3 is a solution of" (math "m + 10 = 15") "?")
  (right "none of them" (true "5 + 10 = 15"))
  (wrong "3" (false "3 + 10 = 15") "3 + 10 = 13, not 15. 3 is the closest, but not a solution.")
  (wrong "15" "15 is not in the set, and 15 + 10 = 25. Test only 1, 2 and 3.")
  (hint "Test each one. Do any give 15?"))
```

---

## Worked example

```example
(example
  (problem "Which of 0.5, 1 and 1.5 is a solution of $4w - 2 = 4$?")
  (step "$w = 0.5$: $4 * 0.5 - 2 = 2 - 2 = 0$. Not 4.")
  (step "$w = 1$: $4 * 1 - 2 = 2$. Not 4.")
  (step "$w = 1.5$: $4 * 1.5 - 2 = 6 - 2 = 4$. True.")
  (answer "1.5 is the solution in this set."))
```

Now you test one set: which of 6, 7 and 8 is a solution of
$n ÷ 2 = 4$?

```check
(number
  (ask "Type the solution from the set 6, 7, 8.")
  (answer 8) (true "8 ÷ 2 = 4")
  (wrong-if 2 "2 is 4 ÷ 2. Test the numbers in the set: 8 ÷ 2 = 4.")
  (wrong-if 6 "6 ÷ 2 = 3, not 4.")
  (hint "Divide each number by 2."))
```

---

## Practice

```check
(choice
  (ask "Which of 1/2, 1 and 2 is a solution of" (math "6x = 3") "?")
  (right "1/2" (true "6 * (1/2) = 3"))
  (wrong "2" (false "6 * 2 = 3") "6 · 2 = 12, not 3. The solution must give 3.")
  (wrong "1" (false "6 * 1 = 3") "6 · 1 = 6, not 3.")
  (hint "Half of 6 is ..."))
```

```check
(choice
  (ask "Which of 2, 3 and 4 is a solution of" (math "n^2 = 9") "?")
  (right "3" (true "3^2 = 9"))
  (wrong "4" (false "4^2 = 9") "4 squared is 16. Also check that you square, not double.")
  (wrong "2" (false "2^2 = 9") "2 squared is 4, not 9.")
  (hint "Which number times itself is 9?"))
```

---

```check
(choice
  (ask "Which of 10, 12 and 14 make" (math "2(t - 4) = 16") "true?")
  (right "12" (true "2 * (12 - 4) = 16"))
  (wrong "10" (false "2 * (10 - 4) = 16") "2(10 - 4) = 2 · 6 = 12, not 16.")
  (wrong "14" (false "2 * (14 - 4) = 16") "2(14 - 4) = 2 · 10 = 20, not 16.")
  (hint "Work inside the parentheses first."))
```

So: a solution of an equation is a value that makes it true, and you can find one in a set by substituting each value.

# Lecture

## A balance puzzle

Here is a balance. On the left are 2 boxes and 1 small weight. On the
right are 9 small weights.

The boxes weigh the same, but you do not know how much. The balance is
level.

So 2 boxes and 1 weight weigh the same as 9 weights. How much is each
box?

```figure
(m6p3-balance 2 1 0 9 4)
(if (>= (said) 1) (text 160 40 "each box: x weights" 'centre 'small))
(if (>= (said) 2) (text 160 60 "2x + 1 = 9" 'centre 'big 'bold))
```

---

## An equation asks a question

The balance is an equation: 2x plus 1 equals 9. Any letter works. The
lesson calls it n.

An equation says two sides are equal. With a variable, it asks a
question.

Which value of x makes the two sides equal?

```figure
(math 160 70 "2x + 1 = 9" 30)
(if (>= (said) 1)
  (begin
    (text 95 120 "left side" 'centre 'small)
    (text 225 120 "right side" 'centre 'small)))
(if (>= (said) 2) (text 160 180 "which x makes them equal?" 'centre 'body 'bold))
```

---

## Try each value

Say the box could weigh 3, 4 or 5. Test each one.

Try 3. 2 times 3 plus 1 is 7. That is less than 9, so the left side
rises.

Try 4. 2 times 4 plus 1 is 9. The balance is level!

Try 5. 2 times 5 plus 1 is 11. Too much: the left side sinks.

```figure
(define x (cond ((>= (said) 3) 5) ((>= (said) 2) 4) ((>= (said) 1) 3) (else 4)))
(if (>= (said) 1)
  (begin
    (m6p3-balance 2 1 0 9 x)
    (text 160 40 (string-append "x = " (fmt x 0) ":  2 x " (fmt x 0) " + 1 = " (fmt (+ (* 2 x) 1) 0)) 'centre 'body 'bold)
    (text 160 62 (if (= x 4) "level: true" (if (< x 4) "too light" "too heavy")) 'centre 'small))
  (text 160 100 "test 3, 4 and 5" 'centre 'big 'bold))
```

---

## A solution

A value that makes an equation true is called a solution.

4 is a solution of 2x plus 1 equals 9. It makes both sides equal.

3 and 5 are not solutions. They make the sides different.

```figure
(text 160 50 "solution: a value that makes it true" 'centre 'small 'bold)
(if (>= (said) 1) (text 160 100 "2 x 4 + 1 = 9   true" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 160 140 "2 x 3 + 1 = 7   not 9" 'centre 'body)
    (text 160 165 "2 x 5 + 1 = 11   not 9" 'centre 'body)))
```

---

## Keep it tidy

A table keeps your tests tidy. Write each value. Work out the left
side. Then ask: is it 9?

For 3, you get 7: no. For 4, you get 9: yes. For 5, you get 11: no.

So in the set 3, 4 and 5, the solution is 4.

```figure
(m6p3-table 50 50 60 80
  (cond ((>= (said) 1) '(("x" "2x + 1" "is it 9?") ("3" "7" "no") ("4" "9" "yes") ("5" "11" "no")))
        (else '(("x" "2x + 1" "is it 9?")))))
(if (>= (said) 2) (text 160 180 "the solution: 4" 'centre 'body 'bold))
```

---

## Careful with the question

Is 6 a solution of 3y equals 18? Put 6 in place of y. 3 times 6 is 18.
Yes!

Watch for two slips. 3y means 3 times y, not 3 plus y.

And the solution is the value of y: 6. It is not 18. 18 is the value of
3y.

```figure
(math 160 50 "3y = 18" 28)
(text 160 100 "y = 6:  3 x 6 = 18" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 140 "not 3 + 6" 'centre 'small))
(if (>= (said) 2) (text 160 180 "the solution is 6, not 18" 'centre 'body 'bold))
```

---

## No solution in the set

Sometimes no value in the set works. Test 1, 2 and 3 in 5k equals 20.

5 times 1 is 5. 5 times 2 is 10. 5 times 3 is 15. None of them is 20.

So there is no solution in that set. The real solution, 4, is just not
one of the choices.

```figure
(math 160 40 "5k = 20" 24)
(m6p3-table 70 60 60 60
  (cond ((>= (said) 1) '(("k" "5k" "20?") ("1" "5" "no") ("2" "10" "no") ("3" "15" "no")))
        (else '(("k" "5k" "20?")))))
(if (>= (said) 2) (text 160 200 "none in the set" 'centre 'body 'bold))
```

---

## An example, slowly

Which of 0.5, 1 and 1.5 is a solution of 4w minus 2 equals 4?

Try 0.5. 4 times 0.5 is 2. 2 minus 2 is 0. Not 4.

Try 1. 4 times 1 is 4. 4 minus 2 is 2. Not 4.

Try 1.5. 4 times 1.5 is 6. 6 minus 2 is 4. True! So 1.5 is the
solution.

```figure
(math 160 36 "4w - 2 = 4" 24)
(if (>= (said) 1) (text 160 80 "w = 0.5:  2 - 2 = 0" 'centre 'body))
(if (>= (said) 2) (text 160 110 "w = 1:  4 - 2 = 2" 'centre 'body))
(if (>= (said) 3)
  (begin
    (text 160 140 "w = 1.5:  6 - 2 = 4" 'centre 'body 'bold)
    (text 160 190 "solution: 1.5" 'centre 'big 'bold)))
```

---

## In short

A solution of an equation is a value that makes it true.

To find one in a set, put each value in place of the variable. Work
out both sides, and see if they are equal.

Sometimes one value works. Sometimes none in the set does.

```figure
(m6p3-balance 2 1 0 9 4)
(text 160 40 "a solution makes it true" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 64 "test each value" 'centre 'small))
```
