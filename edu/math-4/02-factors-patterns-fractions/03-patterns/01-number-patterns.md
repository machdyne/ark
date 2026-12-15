# Number patterns

```lesson
(objective "Make the first terms of a number pattern from a rule, such as \"start at 3, add 4\".")
(standards "4.OA.C.5")
(minutes 20)
(keywords "term (of a pattern)")
```

You can make a number pattern from its rule.

A rule says how a pattern starts and how it goes on. "Start at 3. Add
4." gives 3, 7, 11, 15, 19 ...

Each number in a pattern is a **term**. The 1st term is 3. The 2nd
term is 3 + 4 = 7.

```figure
(m4p2-terms 70 '(3 7 11 15 19 23) "+4")
(caption "Start at 3. Add 4.")
```

```check
(number
  (ask "Start at 3. Add 4. What is the 7th term?")
  (answer 27) (from "3 + 6 * 4")
  (wrong-if 31 "31 is the 8th term. The 6th term is 23, so the 7th is 23 + 4.")
  (wrong-if 28 "28 is 7 × 4. But the pattern starts at 3, not at 4. The 7th term is 23 + 4.")
  (hint "The 6th term is 23. Add 4 once more."))
```

---

## Make your own

Choose a start and an amount to add. The figure shows the first 6
terms.

```figure
(define a (slider 'start 0 10 3 "Start at" 1))
(define d (slider 'add 1 9 4 "Add" 1))
(define (terms i) (if (= i 6) '() (cons (+ a (* i d)) (terms (+ i 1)))))
(m4p2-terms 70 (terms 0) (string-append "+" (fmt d 0)))
```

```check
(number
  (ask "Start at 5. Add 6. What is the 4th term?")
  (answer 23) (from "5 + 3 * 6")
  (wrong-if 29 "29 is the 5th term. Count: 5 is the 1st, 11 the 2nd, 17 the 3rd, 23 the 4th.")
  (wrong-if 24 "24 is 4 × 6, but the pattern starts at 5. Write the terms: 5, 11, 17, 23.")
  (hint "Set the sliders to 5 and 6 and read the 4th box."))
```

---

## Patterns that go down

A rule can subtract. "Start at 50. Subtract 7." gives 50, 43, 36, 29 ...
Each term is 7 less than the one before.

```figure
(m4p2-terms 70 '(50 43 36 29 22) "-7")
(caption "Start at 50. Subtract 7.")
```

```check
(number
  (ask "Start at 50. Subtract 7. What is the 6th term?")
  (answer 15) (from "50 - 5 * 7")
  (wrong-if 8 "8 is the 7th term. The 5th term is 22, so the 6th is 22 - 7.")
  (wrong-if 22 "22 is the 5th term. Subtract 7 once more for the 6th.")
  (hint "The 5th term is 22. Subtract 7 once more."))
```

---

## Find the rule

You can also go the other way. In 4, 9, 14, 19, the 1st term is 4.
Each term is 5 more than the one before. So the rule is "Start at 4.
Add 5."

```check
(choice
  (ask "What is the rule of 6, 14, 22, 30 ...?")
  (right "Start at 6. Add 8." (true "14 - 6 = 8"))
  (wrong "Start at 6. Add 6."
    "6 is the 1st term, but the terms grow by 14 - 6 = 8 each time, not 6.")
  (wrong "Start at 0. Add 8."
    "The terms do grow by 8. But the 1st term is 6, so the pattern starts at 6.")
  (hint "Find the 1st term, then how much each term grows."))
```

---

## Worked example

```example
(example
  (problem "Write the first 5 terms of: start at 2, add 9.")
  (step "The 1st term is 2.")
  (step "Add 9 each time: 2 + 9 = 11, 11 + 9 = 20.")
  (step "20 + 9 = 29, 29 + 9 = 38.")
  (answer "2, 11, 20, 29, 38."))
```

```example
(example
  (problem "Write the first 5 terms of: start at 40, subtract 6.")
  (step "The 1st term is 40.")
  (step "Subtract 6 each time: 34, 28, 22.")
  (step (number (ask "What is the 5th term?")
    (answer 16) (from "40 - 4 * 6")
    (wrong-if 10 "10 is the 6th term. The 4th is 22, so the 5th is 22 - 6.")))
  (answer "40, 34, 28, 22, 16."))
```

---

## Practice

```check
(number
  (ask "Start at 7. Add 7. What is the 10th term?")
  (answer 70) (from "7 + 9 * 7")
  (wrong-if 63 "63 is the 9th term: 7, 14, 21 ... 63. One more 7 makes the 10th.")
  (wrong-if 77 "77 is the 11th term. These are the multiples of 7, so the 10th is 7 × 10.")
  (hint "This pattern is counting by 7s. The 10th term is 7 × 10."))
```

```check
(choice
  (ask "Which list follows the rule \"start at 1, add 3\"?")
  (right "1, 4, 7, 10, 13")
  (wrong "3, 6, 9, 12, 15"
    "That starts at 3. The rule says start at 1, then add 3: 1, 4, 7 ...")
  (wrong "1, 3, 5, 7, 9"
    "That adds 2 each time. The rule adds 3: 1, 4, 7 ...")
  (hint "Write 1 first. Then add 3 each time."))
```

---

```check
(number
  (ask "Start at 100. Subtract 15. What is the 4th term?")
  (answer 55) (from "100 - 3 * 15")
  (wrong-if 40 "40 is the 5th term. The 1st term is 100 itself: 100, 85, 70, 55.")
  (wrong-if 60 "100 - 15 = 85, 85 - 15 = 70, 70 - 15 = 55. Check each step.")
  (hint "Write the terms: 100, 85, ..."))
```

```check
(number
  (ask "A pattern goes 12, 20, 28, 36 ... How much does the rule add each time?")
  (answer 8) (from "20 - 12")
  (wrong-if 12 "12 is the 1st term, where the pattern starts. Each term is 8 more than the one before.")
  (wrong-if 4 "Find the difference of 2 terms next to each other: 20 - 12.")
  (hint "20 - 12 = ?"))
```

So: a rule gives the 1st term and how to get each next term. Follow it
to make the pattern.

# Lecture

## What comes next?

Listen to these numbers. 3, 7, 11, 15. What comes next?

If you said 19, you found the pattern. Each number is 4 more than the one before.

A number pattern grows, or shrinks, by a rule. Today you will make patterns from rules.

```figure
(text 160 80 "3, 7, 11, 15, ?" 'centre 'big 'bold)
(if (>= (said) 1)
  (begin
    (text 160 130 "19" 'centre 'big 'bold)
    (text 160 165 "4 more each time" 'centre 'small)))
(if (>= (said) 2) (text 160 210 "a pattern follows a rule" 'centre 'body))
```

---

## A rule has two parts

A rule tells you two things. It tells you where to start. And it tells you what to do each time.

"Start at 3. Add 4." That is a rule.

The start is 3. The step is add 4. With just those two parts, you can make the whole pattern.

```figure
(text 160 60 "Start at 3. Add 4." 'centre 'big 'bold)
(if (>= (said) 2)
  (begin
    (text 100 120 "the start" 'centre 'small)
    (text 100 145 "3" 'centre 'big 'bold)
    (text 220 120 "the step" 'centre 'small)
    (text 220 145 "+4" 'centre 'big 'bold)))
```

---

## Terms

Let's follow the rule. Start at 3. Then 3 plus 4 is 7. Then 7 plus 4 is 11. And so on.

Each number in a pattern is called a term. The 1st term is 3. The 2nd term is 7. The 3rd term is 11.

Watch the pattern grow, one term at a time.

```figure
(define l '(3 7 11 15 19 23))
(define n (if (>= (said) 2) (min 6 (+ 1 (floor (seconds)))) (if (= (said) 1) 3 1)))
(define (np-row y op n)
  (let* ((sl 50) (w 38))
    (for-range 0 n
      (lambda (i)
        (let* ((x (+ 16 (* i sl))) (cx (+ x (/ w 2))))
          (frame x y w 32 'ink 1.5)
          (text cx (+ y 21) (fmt (list-ref l i) 0) 'centre 'body 'bold)
          (text cx (- y 6) (m4p2-th (+ i 1)) 'centre 'tiny)
          (if (< i (- n 1))
            (begin (arc (+ cx 25) (+ y 34) 25 180 360 'ink 1)
                   (text (+ cx 25) (+ y 73) op 'centre 'small))))))))
(np-row 70 "+4" n)
(text 160 200 "Start at 3. Add 4." 'centre 'body)
```

---

## The 7th term

Here is a mistake people make. What is the 7th term of this pattern?

Some people say 28, because 7 times 4 is 28. But the pattern did not start at 0. It started at 3.

Count the jumps instead. To get from the 1st term to the 7th, you add 4 six times. That is 3 plus 24, which is 27.

Or just go on from the 6th term, 23. Add 4 once more, and you get 27.

```figure
(m4p2-terms 50 '(3 7 11 15 19 23) "+4")
(if (>= (said) 1) (text 160 160 "7 × 4 = 28? No!" 'centre 'body))
(if (>= (said) 2) (text 160 190 "3 + 6 jumps of 4 = 27" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 220 "23 + 4 = 27" 'centre 'body 'bold))
```

---

## Patterns that go down

A rule can also take away. Try this one. Start at 50. Subtract 7.

The pattern goes 50, 43, 36, 29, 22.

Each term is 7 less than the one before. The pattern goes down, step by step.

```figure
(define l '(50 43 36 29 22))
(define n (if (>= (said) 1) (min 5 (+ 1 (floor (seconds)))) 1))
(define (np-row y op n)
  (for-range 0 n
    (lambda (i)
      (let ((cx (+ 35 (* 50 i))))
        (frame (+ 16 (* 50 i)) y 38 32 'ink 1.5)
        (text cx (+ y 21) (fmt (list-ref l i) 0) 'centre 'body 'bold)
        (text cx (- y 6) (m4p2-th (+ i 1)) 'centre 'tiny)
        (if (< i (- n 1))
          (begin (arc (+ cx 25) (+ y 34) 25 180 360 'ink 1)
                 (text (+ cx 25) (+ y 73) op 'centre 'small)))))))
(np-row 70 "-7" n)
(if (>= (said) 2) (text 160 185 "7 less each time" 'centre 'small))
(text 160 210 "Start at 50. Subtract 7." 'centre 'body)
```

---

## Find the rule

You can also go the other way. Look at 4, 9, 14, 19. What is the rule?

The 1st term is 4. That is the start.

Now find the step. 9 take away 4 is 5. 14 take away 9 is 5 too. So each term is 5 more.

The rule is: start at 4, add 5.

```figure
(m4p2-terms 50 '(4 9 14 19) (if (>= (said) 2) "+5" "?"))
(if (>= (said) 1) (frame 12 46 71 40 'ink 2.5))
(if (>= (said) 3) (text 160 200 "Start at 4. Add 5." 'centre 'big 'bold))
```

---

## An example, slowly

Let's write the first 5 terms of this rule: start at 2, add 9.

The 1st term is 2. Then 2 plus 9 is 11. Then 11 plus 9 is 20.

Then 20 plus 9 is 29. And 29 plus 9 is 38. So the pattern is 2, 11, 20, 29, 38.

Now look closer. The terms go even, odd, even, odd, even. Adding an odd number, like 9, flips even to odd and back again.

```figure
(define n (if (>= (said) 2) 5 (if (= (said) 1) 3 1)))
(define l '(2 11 20 29 38))
(define (np-row y op n)
  (for-range 0 n
    (lambda (i)
      (let ((cx (+ 35 (* 50 i))))
        (frame (+ 16 (* 50 i)) y 38 32 'ink 1.5)
        (text cx (+ y 21) (fmt (list-ref l i) 0) 'centre 'body 'bold)
        (text cx (- y 6) (m4p2-th (+ i 1)) 'centre 'tiny)
        (if (< i (- n 1))
          (begin (arc (+ cx 25) (+ y 34) 25 180 360 'ink 1)
                 (text (+ cx 25) (+ y 73) op 'centre 'small)))))))
(np-row 60 "+9" n)
(text 160 190 "Start at 2. Add 9." 'centre 'body)
(if (>= (said) 3)
  (for-range 0 5
    (lambda (i) (text (+ 35 (* 50 i)) 30 (if (= 0 (modulo i 2)) "even" "odd") 'centre 'tiny 'bold))))
```

---

## Counting is a pattern too

You already know some patterns. Counting by 7s is one of them.

Its rule is: start at 7, add 7. The terms are 7, 14, 21, 28. These are the multiples of 7.

So the 10th term is just 7 times 10, which is 70.

```figure
(m4p2-terms 60 '(7 14 21 28 35) "+7")
(if (>= (said) 1) (text 160 170 "Start at 7. Add 7." 'centre 'body 'bold))
(if (>= (said) 2) (text 160 205 "10th term: 7 × 10 = 70" 'centre 'body))
```

---

## In short

A rule tells you where to start and what to do each time.

Follow the rule, one step at a time, to make each term. To find a rule, find the 1st term and the step.

Next, you will make patterns of your own.

```figure
(text 160 60 "rule = start + step" 'centre 'big 'bold)
(if (>= (said) 1)
  (begin
    (text 160 110 "follow it, one term at a time" 'centre 'small)
    (text 160 135 "find it: 1st term, then the step" 'centre 'small)))
```
