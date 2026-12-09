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
