# How two patterns are related

```lesson
(objective "Find a relationship between corresponding terms, such as each term of the second pattern is 2 times the term of the first, and explain why it keeps going.")
(standards "5.OA.B.3")
(minutes 25)
```

You can find a rule that links corresponding terms of two patterns.

```figure
(m5p4-table 40 20 80 '(("term" "A: add 3" "B: add 6") ("1st" "0" "0") ("2nd" "3" "6") ("3rd" "6" "12") ("4th" "9" "18") ("5th" "12" "24")))
```

Look across each row: 3 and 6, 6 and 12, 9 and 18. Each term of B is 2 times the term of A.

```check
(choice
  (ask "Which is true for every row of this table?")
  (right "B is 2 times A." (true "2 * 9 = 18"))
  (wrong "B is A + 3." (false "9 + 3 = 18") "3 + 3 = 6 works, but 9 + 3 = 12, not 18. Check every row.")
  (wrong "B is A + 6." (false "9 + 6 = 18") "That is B's own rule, from one term to the next. Across a row, 9 and 18: 2 times.")
  (hint "Try the row 9 and 18."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 5, 5.OA.B.3: explain informally why the terms of one sequence are twice the corresponding terms of the other")
```

---

## Why it keeps going

Both start at 0. Each step, A adds 3 and B adds 6, which is 2 groups of 3.

So B grows 2 times as fast as A, step after step. The 2 times never breaks.

```check
(number
  (ask "The 20th term of A is 57. What is the 20th term of B?")
  (answer 114) (from "2 * 57")
  (wrong-if 60 "That adds 3. Each term of B is 2 times the term of A: 2 × 57.")
  (wrong-if 63 "That adds 6, B's own rule. Across the patterns, B is 2 times A.")
  (hint "B = 2 × A."))
```

---

## Other rules

Pattern C: start at 0, add 2. Pattern D: start at 0, add 8. D adds 4 times as much each step.

```figure
(m5p4-table 40 20 80 '(("term" "C: add 2" "D: add 8") ("1st" "0" "0") ("2nd" "2" "8") ("3rd" "4" "16") ("4th" "6" "24")))
```

```check
(choice
  (ask "How is each term of D related to the term of C?")
  (right "D is 4 times C." (true "4 * 6 = 24"))
  (wrong "D is C + 6." (false "6 + 6 = 24") "2 + 6 = 8 works, but 4 + 6 = 10, not 16. Look for a times rule.")
  (wrong "D is 2 times C." (false "2 * 6 = 24") "2 × 2 = 4, not 8. Each term of D is 4 times C: 4 × 2 = 8.")
  (hint "8 ÷ 2 = ?"))
```

---

## A worked example

```example
(example
  (problem "Pattern E: start at 0, add 5. Pattern F: start at 0, add 15. How are they related?")
  (step "E: 0, 5, 10, 15. F: 0, 15, 30, 45.")
  (step "Across: 5 and 15, 10 and 30, 15 and 45.")
  (step (number (ask "Each term of F is how many times the term of E?") (answer 3) (from "15 / 5")
          (wrong-if 10 "15 - 5 = 10 works for one row, but 30 - 10 = 20. Look for a times rule: 15 ÷ 5.")))
  (answer "F is 3 times E, because F adds 3 times as much as E at each step."))
```

---

## Practice

```check
(number
  (ask "Pattern G: start at 0, add 4. Pattern H: start at 0, add 20. Each term of H is how many times the term of G?")
  (answer 5) (from "20 / 4")
  (wrong-if 16 "That is 20 - 4. Compare by times: 20 is 5 times 4.")
  (hint "20 ÷ 4 = ?"))
```

```check
(number
  (ask "For G and H above, a term of G is 36. What is the corresponding term of H?")
  (answer 180) (from "5 * 36")
  (wrong-if 56 "That adds 20. H is 5 times G: 5 × 36.")
  (hint "H = 5 × G."))
```

When two patterns start at 0, and one adds n times as much each step, its terms are n times the other's.

# Lecture

## Look across

Here are two patterns, lined up in a table. Both start at zero. Pattern
A adds three, and pattern B adds six.

Look across each row. Three and six. Six and twelve. Nine and eighteen.

Each term of B is two times its term in A. That is a relationship
between corresponding terms.

```figure
(still (m5p4-table 40 20 80 '(("term" "A: add 3" "B: add 6") ("1st" "0" "0") ("2nd" "3" "6") ("3rd" "6" "12") ("4th" "9" "18") ("5th" "12" "24"))))
(define k (+ 2 (modulo (floor (seconds)) 3)))
(if (>= (said) 1) (frame 36 (+ 18 (* 22 k)) 248 26 'ink 3))
(if (>= (said) 2) (text 160 190 "B is 2 times A" 'centre 'body 'bold))
```

---

## Check every row

Be careful. One row is not enough to find the rule.

Three plus three is six. So is the rule "add three"? Try the next row.
Six plus three is nine, not twelve.

Two times works in every row. So check every row before you decide.

```figure
(still (m5p4-table 40 20 80 '(("term" "A: add 3" "B: add 6") ("1st" "0" "0") ("2nd" "3" "6") ("3rd" "6" "12") ("4th" "9" "18") ("5th" "12" "24"))))
(if (= (said) 0) (frame 36 62 248 26 'ink 3))
(if (>= (said) 1)
  (begin
    (frame 36 84 248 26 'ink 3)
    (text 160 176 "6 + 3 = 9, not 12: not add 3" 'centre 'small)))
(if (>= (said) 2) (text 160 204 "2 times: every row" 'centre 'body 'bold))
```

---

## Why it keeps going

Why does it always work? Both patterns start at zero.

Each step, A adds one three. B adds six, which is two threes. After
three steps, A has three threes and B has six.

So after any number of steps, B has twice as many threes as A. The two
times never breaks.

```figure
(define k (if (>= (said) 1) (+ 1 (modulo (floor (/ (seconds) 1.2)) 5)) 1))
(define (blocks y n role)
  (for-range 0 n
    (lambda (i)
      (rect (+ 60 (* 20 i)) y 20 22 role)
      (frame (+ 60 (* 20 i)) y 20 22 'ink 1)
      (text (+ 70 (* 20 i)) (+ y 16) "3" 'centre 'small))))
(still
  (text 40 86 "A" 'right 'body 'bold)
  (text 40 146 "B" 'right 'body 'bold))
(text 160 40 (string-append "after " (fmt k 0) (if (= k 1) " step" " steps")) 'centre 'body)
(blocks 70 k 'paper)
(blocks 130 (* 2 k) 'cool)
(if (>= (said) 2) (text 160 200 "B: twice as many 3s" 'centre 'body 'bold))
```

---

## A shortcut

This rule is a shortcut. You do not have to list every term.

Say the fiftieth term of A is one hundred forty-seven.

Then the fiftieth term of B is two times that: two hundred ninety-four.

```figure
(still (text 160 50 "a shortcut: B = 2 x A" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 110 "50th term of A: 147" 'centre 'body))
(if (>= (said) 2) (text 160 150 "50th term of B: 2 x 147 = 294" 'centre 'small 'bold))
```

---

## Another pair

Try another pair. E starts at zero and adds four. F starts at zero and
adds twelve.

Look across the rows: four and twelve, eight and twenty-four, twelve
and thirty-six.

Each term of F is three times its term in E. That is because twelve is
three times four.

```figure
(still (m5p4-table 40 20 80 '(("term" "E: add 4" "F: add 12") ("1st" "0" "0") ("2nd" "4" "12") ("3rd" "8" "24") ("4th" "12" "36"))))
(define k (+ 2 (modulo (floor (seconds)) 3)))
(if (>= (said) 1) (frame 36 (+ 18 (* 22 k)) 248 26 'ink 3))
(if (>= (said) 2)
  (begin
    (text 160 160 "F is 3 times E" 'centre 'body 'bold)
    (text 160 186 "12 is 3 times 4" 'centre 'small)))
```

---

## Find the times number

Here is a quick way to find the times number. Divide one step by the
other.

Twelve divided by four is three. So F is three times E.

Do not subtract. Twelve minus four is eight, but F is not E plus eight.
Eight plus eight is sixteen, not twenty-four.

```figure
(still (text 160 40 "F adds 12, E adds 4" 'centre 'body))
(if (>= (said) 1) (text 160 90 "12 ÷ 4 = 3: F is 3 times E" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 160 150 "12 - 4 = 8: E + 8?" 'centre 'body)
    (line 90 145 230 145 'bad 2)
    (text 160 178 "8 + 8 = 16, not 24" 'centre 'small)))
```

---

## Start at zero

There is one catch. Both patterns must start at zero.

Start both at one instead. Adding three gives one, four, seven. Adding
six gives one, seven, thirteen.

Seven is not two times four, so the two-times rule breaks. Starting at
zero is what makes it work.

```figure
(still (text 160 40 "start at 0" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 90 "start 1, add 3: 1, 4, 7, 10" 'centre 'body)
    (text 160 118 "start 1, add 6: 1, 7, 13, 19" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (text 160 168 "7 is not 2 x 4" 'centre 'body 'bold)
    (text 160 196 "a times rule needs a start at 0" 'centre 'small)))
```

---

## One example, slowly

Kim walks two kilometers each day. Lou rides a bike ten kilometers each
day. Both start at zero.

Their totals make two patterns. Kim has zero, two, four, six. Lou has
zero, ten, twenty, thirty.

Ten divided by two is five. So Lou's total is always five times Kim's.

When Kim has walked fourteen kilometers, Lou has gone five times as
far: seventy kilometers.

Check: Kim takes seven days to walk fourteen. In seven days, Lou rides
ten times seven, which is seventy.

```figure
(still (text 160 30 "Kim: add 2 km     Lou: add 10 km" 'centre 'small))
(if (>= (said) 1)
  (m5p4-table 40 40 80 '(("day" "Kim (km)" "Lou (km)") ("start" "0" "0") ("1" "2" "10") ("2" "4" "20") ("3" "6" "30"))))
(if (>= (said) 2) (text 160 164 "10 ÷ 2 = 5: Lou is 5 x Kim" 'centre 'body))
(if (>= (said) 3) (text 160 188 "Kim 14 km: Lou 5 x 14 = 70 km" 'centre 'small 'bold))
(if (>= (said) 4) (text 160 210 "7 days: 10 x 7 = 70" 'centre 'small))
```

---

## In short

Look across the rows to find how two patterns are related. Check every
row.

When both start at zero, divide the steps to find the times number.

The rule keeps going, so you can use it far down the patterns. Next,
you will try some yourself.

```figure
(still (m5p4-table 40 20 80 '(("term" "A: add 3" "B: add 6") ("1st" "0" "0") ("2nd" "3" "6") ("3rd" "6" "12"))))
(text 160 130 "check every row" 'centre 'body)
(if (>= (said) 1) (text 160 160 "start at 0: divide the steps" 'centre 'body))
(if (>= (said) 2) (text 160 196 "the rule keeps going" 'centre 'body 'bold))
```
