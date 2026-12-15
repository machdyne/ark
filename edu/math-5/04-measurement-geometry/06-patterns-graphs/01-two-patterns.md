# Two patterns side by side

```lesson
(objective "Make two number patterns from two rules with the same start, such as \"start at 0, add 3\" and \"start at 0, add 6\", and line up their terms in a table.")
(standards "5.OA.B.3")
(minutes 20)
(keywords "corresponding terms")
```

You can make two patterns and line up their terms in a table.

Pattern A: start at 0, add 3. Its terms are 0, 3, 6, 9, 12, ...

```check
(number
  (ask "Pattern A: start at 0, add 3. What is the term after 12?")
  (answer 15) (from "12 + 3")
  (wrong-if 13 "That adds 1. The rule is add 3: 12 + 3.")
  (wrong-if 24 "That doubles 12. The rule adds 3 each time.")
  (hint "Add 3 to 12."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 5, 5.OA.B.3: generate two numerical patterns using two given rules; identify relationships between corresponding terms")
```

---

## A second pattern

Pattern B: start at 0, add 6. Its terms are 0, 6, 12, 18, ...

```check
(number
  (ask "Pattern B: start at 0, add 6. What is its fifth term? (0 is the first.)")
  (answer 24) (from "0 + 6 + 6 + 6 + 6")
  (wrong-if 30 "30 is the sixth term. Count: 0 is the first, 6 the second, 12 the third, 18 the fourth.")
  (wrong-if 18 "18 is the fourth term. Add 6 once more.")
  (hint "0, 6, 12, 18, ..."))
```

---

## Line them up

Write the two patterns in a table, term by term. Terms in the same row are **corresponding terms**: they are in the same place in each pattern.

```figure
(m5p4-table 40 20 80 '(("term" "A: add 3" "B: add 6") ("1st" "0" "0") ("2nd" "3" "6") ("3rd" "6" "12") ("4th" "9" "18") ("5th" "12" "24")))
(caption "Each row: corresponding terms")
```

The 3rd terms, 6 and 12, are corresponding terms.

```check
(number
  (ask "In pattern B, which term corresponds to 9 in pattern A?")
  (answer 18) (from "4 * 6 - 6")
  (wrong-if 9 "9 is in pattern A. Look across the same row, to pattern B.")
  (wrong-if 12 "12 is in pattern B, but it is in the 3rd row. 9 is the 4th term of A.")
  (hint "Find 9 in column A, then look across the row."))
```

---

## A worked example

```example
(example
  (problem "Make a table of 4 terms: pattern C, start at 0, add 2; pattern D, start at 0, add 10.")
  (step "C: 0, 2, 4, 6.")
  (step "D: 0, 10, 20, 30.")
  (step (number (ask "Which term of D corresponds to 4 in C?") (answer 20) (from "10 + 10")
          (wrong-if 10 "4 is the 3rd term of C. The 3rd term of D is 20.")))
  (answer "Rows: 0 and 0, 2 and 10, 4 and 20, 6 and 30."))
```

---

## Practice

```check
(number
  (ask "Pattern E: start at 0, add 4. Pattern F: start at 0, add 12. What is the 4th term of F?")
  (answer 36) (from "0 + 12 + 12 + 12")
  (wrong-if 48 "48 is the 5th term. 0 is the 1st, 12 the 2nd, 24 the 3rd.")
  (hint "0, 12, 24, ..."))
```

```check
(number
  (ask "For E and F above, which term of F corresponds to 8 in E?")
  (answer 24) (from "12 + 12")
  (wrong-if 12 "8 is the 3rd term of E: 0, 4, 8. The 3rd term of F is 24.")
  (hint "E: 0, 4, 8. Which place is 8 in?"))
```

Two patterns in a table put their corresponding terms side by side, in the same row.

# Lecture

## Two jars

Ana and Ben each have an empty jar. They both start with no money.

Each week, Ana puts in three dollars. Ben puts in six dollars.

How do their savings compare, week by week? Two number patterns can
tell us.

```figure
(define w (if (>= (said) 1) (modulo (floor (/ (seconds) 1.5)) 5) 0))
(still
  (frame 70 60 60 130 'ink 2)
  (frame 190 60 60 130 'ink 2)
  (text 100 210 "Ana" 'centre 'body)
  (text 220 210 "Ben" 'centre 'body))
(if (> w 0)
  (begin
    (rect 72 (- 188 (* 4 3 w)) 56 (* 4 3 w) 'cool)
    (rect 192 (- 188 (* 4 6 w)) 56 (* 4 6 w) 'warm)))
(if (>= (said) 1)
  (begin
    (text 100 48 (string-append (fmt (* 3 w) 0) " dollars") 'centre 'small)
    (text 220 48 (string-append (fmt (* 6 w) 0) " dollars") 'centre 'small)
    (text 160 24 (string-append "week " (fmt w 0)) 'centre 'body 'bold)))
```

---

## Pattern A

Ana's savings make a pattern. Its rule is: start at zero, add three.

Its terms are zero, three, six, nine, twelve, and so on.

Each term is three more than the one before it.

```figure
(define n (if (>= (said) 1) (min 4 (floor (seconds))) 0))
(number-line 30 290 120 0 24 3 3)
(nl-mark 0 'cool)
(for-range 0 n (lambda (i) (nl-jump (* 3 i) (* 3 (+ i 1)) 'cool "+3")))
(text 30 40 "A: start at 0, add 3" 'body 'bold)
(if (>= (said) 1)
  (text 30 190 (list-ref '("0" "0, 3" "0, 3, 6" "0, 3, 6, 9" "0, 3, 6, 9, 12") n) 'body))
(if (>= (said) 2) (text 30 216 "each term: 3 more" 'small))
```

---

## Pattern B

Ben's savings make a second pattern. Its rule is: start at zero, add six.

Its terms are zero, six, twelve, eighteen, twenty-four, and so on.

The hops of B are twice as long as the hops of A.

```figure
(define n (if (>= (said) 1) (min 4 (floor (seconds))) 0))
(number-line 30 290 90 0 24 3 3)
(for-range 0 4 (lambda (i) (nl-jump (* 3 i) (* 3 (+ i 1)) 'cool)))
(text 296 60 "A" 'right 'body 'bold)
(number-line 30 290 190 0 24 3 3)
(nl-mark 0 'warm)
(for-range 0 n (lambda (i) (nl-jump (* 6 i) (* 6 (+ i 1)) 'warm "+6")))
(text 296 130 "B" 'right 'body 'bold)
(if (>= (said) 2) (text 160 234 "B's hops are twice as long" 'centre 'small 'bold))
```

---

## A table

Now write the two patterns in a table, side by side.

Each row holds one term from each pattern. The first row has the first
terms: zero and zero.

The next row has the second terms: three and six. And so on, down the
table.

```figure
(define (take l n) (if (or (= n 0) (not (pair? l))) '() (cons (car l) (take (cdr l) (- n 1)))))
(define rows '(("term" "A: add 3" "B: add 6") ("1st" "0" "0") ("2nd" "3" "6") ("3rd" "6" "12") ("4th" "9" "18") ("5th" "12" "24")))
(define n
  (cond ((>= (said) 2) (min 6 (+ 3 (floor (/ (seconds) 1.5)))))
        ((= (said) 1) 2)
        (else 1)))
(m5p4-table 40 20 80 (take rows n))
```

---

## Corresponding terms

Terms in the same row are called corresponding terms.

They are in the same place in each pattern. Six is the third term of A.
Twelve is the third term of B.

So six and twelve are corresponding terms.

```figure
(still (m5p4-table 40 20 80 '(("term" "A: add 3" "B: add 6") ("1st" "0" "0") ("2nd" "3" "6") ("3rd" "6" "12") ("4th" "9" "18") ("5th" "12" "24"))))
(if (>= (said) 1) (frame 36 84 248 26 'ink 3))
(if (>= (said) 2) (text 160 186 "6 and 12: the same row" 'centre 'body 'bold))
```

---

## Look across

Look across each row. What do you see?

Each term of B is twice its term in A. Three and six. Six and twelve.
Nine and eighteen.

Why? B adds six each time, and six is twice three. So B grows twice as
fast.

For Ana and Ben, it means that Ben always has twice as much as Ana.

```figure
(still (m5p4-table 40 20 80 '(("term" "A: add 3" "B: add 6") ("1st" "0" "0") ("2nd" "3" "6") ("3rd" "6" "12") ("4th" "9" "18") ("5th" "12" "24"))))
(define k (+ 2 (modulo (floor (seconds)) 4)))
(if (>= (said) 1)
  (begin
    (frame 36 (+ 18 (* 22 k)) 248 26 'ink 3)
    (text 307 (+ 36 (* 22 k)) "x 2" 'right 'small 'bold)))
(if (>= (said) 2) (text 160 176 "6 is twice 3" 'centre 'body))
(if (>= (said) 3) (text 160 204 "Ben: always twice Ana" 'centre 'body 'bold))
```

---

## Count with care

Be careful when you count terms. Zero is the first term.

So the fifth term of B is twenty-four. Count them: zero, six, twelve,
eighteen, twenty-four.

And match terms by their row, not by their size. Twelve is in both
patterns, but in different rows.

```figure
(define b '("0" "6" "12" "18" "24"))
(define a '("0" "3" "6" "9" "12"))
(still
  (text 30 60 "B:" 'body 'bold)
  (for-range 0 5 (lambda (i) (text (+ 80 (* 50 i)) 60 (list-ref b i) 'centre 'body))))
(text 80 84 "1st" 'centre 'tiny)
(if (>= (said) 1)
  (begin
    (for-range 1 5 (lambda (i) (text (+ 80 (* 50 i)) 84 (list-ref '("1st" "2nd" "3rd" "4th" "5th") i) 'centre 'tiny)))
    (frame 260 44 40 24 'ink 2)))
(if (>= (said) 2)
  (begin
    (text 30 150 "A:" 'body 'bold)
    (for-range 0 5 (lambda (i) (text (+ 80 (* 50 i)) 150 (list-ref a i) 'centre 'body)))
    (frame 160 44 40 24 'warm 2)
    (frame 260 134 40 24 'warm 2)
    (text 160 200 "12: 3rd in B, 5th in A" 'centre 'small 'bold)))
```

---

## One more, slowly

Here is one more, slowly. Pattern C starts at zero and adds two. Pattern
D starts at zero and adds ten.

C goes zero, two, four, six.

D goes zero, ten, twenty, thirty.

Which term of D corresponds to four in C? Four is the third term of C.
The third term of D is twenty.

And each term of D is five times its term in C, because ten is five
times two.

```figure
(define (take l n) (if (or (= n 0) (not (pair? l))) '() (cons (car l) (take (cdr l) (- n 1)))))
(define c (take '("0" "2" "4" "6") (if (>= (said) 1) 4 0)))
(define d (take '("0" "10" "20" "30") (if (>= (said) 2) 4 0)))
(define (row y lab l) (text 30 y lab 'body 'bold) (for-range 0 (length l) (lambda (i) (text (+ 100 (* 50 i)) y (list-ref l i) 'centre 'body))))
(text 160 30 "C: add 2     D: add 10" 'centre 'small)
(row 80 "C" c)
(row 130 "D" d)
(if (>= (said) 3)
  (begin
    (frame 180 64 40 72 'ink 2)
    (text 200 160 "3rd terms" 'centre 'small 'bold)))
(if (>= (said) 4) (text 160 206 "D is 5 times C: 10 is 5 x 2" 'centre 'body))
```

---

## In short

You can make two patterns from two rules with the same start.

Line them up in a table, term by term. Terms in the same row are
corresponding terms.

Then look across the rows to see how the patterns are linked. Next,
you will try some yourself.

```figure
(still (m5p4-table 40 20 80 '(("term" "A: add 3" "B: add 6") ("1st" "0" "0") ("2nd" "3" "6") ("3rd" "6" "12"))))
(if (>= (said) 1) (frame 36 84 248 26 'ink 3))
(if (>= (said) 1) (text 160 140 "same row: corresponding" 'centre 'body))
(if (>= (said) 2) (text 160 170 "look across the rows" 'centre 'body 'bold))
```
