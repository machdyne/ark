# Variables

```lesson
(objective "Use a letter as a variable for a number that is unknown or can change, such as n for a number of tickets, and read n + 4 and 3n in words.")
(standards "6.EE.A.2" "6.EE.B.6")
(minutes 20)
(keywords "variable")
```

You can use a letter to stand for a number you do not know yet, or a
number that can change.

A class buys tickets for a show. You do not know yet how many. Call
the number of tickets $n$.

A **variable** is a letter that stands for a number. Here $n$ is a
variable: it can be 10 tickets, 25 tickets, or another number.

```check
(choice
  (ask "Maya has some stickers. Which is a good way to name the number of stickers with a variable?")
  (right "Let s be the number of stickers.")
  (wrong "Let s be the stickers." "A variable stands for a number. Say what it counts: the number of stickers.")
  (wrong "s = stickers" "This does not say that s is a number. Write: s is the number of stickers.")
  (hint "A variable stands for a number, so say which number."))
```

---

## Adding to a variable

The teacher buys 4 more tickets than the class. That is $n + 4$
tickets.

You read $n + 4$ as "n plus 4" or "4 more than n". If $n = 10$, then
$n + 4$ is 14.

```figure
(define n (slider 'n 1 12 10 "n" 1))
(frame 30 60 (* n 15) 30 'ink 1.5)
(label (+ 30 (* n 7.5)) 80 "n" 'body 'bold)
(frame (+ 30 (* n 15)) 60 60 30 'ink 1.5)
(label (+ 60 (* n 15)) 80 "4" 'body 'bold)
(label 160 130 (string-append "n = " (fmt n 0)) 'big 'bold)
(label 160 165 (string-append "n + 4 = " (fmt (+ n 4) 0)) 'big 'bold)
(caption "The bar for 4 stays the same; n can change")
```

```check
(number
  (ask "If n = 7, what is n + 4?")
  (answer 11) (from "7 + 4")
  (wrong-if 74 "74 puts the digits side by side. n + 4 adds: 7 + 4.")
  (wrong-if 28 "28 is 7 · 4. The sign is a plus: 7 + 4.")
  (hint "Put 7 in place of n."))
```

---

## Multiplying a variable

Each ticket costs 3 dollars. The cost of $n$ tickets is 3 times $n$.
You write it $3n$.

In $3n$ the times sign is left out: a number written right before a
letter is multiplied by it. So $3n$ stands for $3 * n$.

```check
(number
  (ask "If n = 6, what is 3n?")
  (answer 18) (from "3 * 6")
  (wrong-if 36 "36 puts 3 and 6 side by side. 3n stands for 3 times n: 3 · 6.")
  (wrong-if 9 "9 is 3 + 6. 3n multiplies: 3 · 6.")
  (hint "3n = 3 · n."))
```

---

## Reading expressions in words

| Written | In words |
|---|---|
| $n + 4$ | n plus 4, or 4 more than n |
| $n - 4$ | n minus 4, or 4 less than n |
| $3n$ | 3 times n |
| $n ÷ 4$ or $n/4$ | n divided by 4 |

Both $n ÷ 4$ and $n/4$ stand for n divided by 4.

```check
(choice
  (ask "How do you read" (math "5t") "?")
  (right "5 times t")
  (wrong "5 more than t" "5 more than t is t + 5. With no sign between 5 and t, they are multiplied.")
  (wrong "t divided by 5" "t divided by 5 is t ÷ 5. With no sign between 5 and t, they are multiplied.")
  (hint "What does a number right before a letter do?"))
```

---

## Worked example

```example
(example
  (problem "Each box holds 12 pencils. There are b boxes. How many pencils is that, and how many for 5 boxes?")
  (step "b is a variable: the number of boxes.")
  (step "12 pencils for each box is 12 times b: $12b$.")
  (step "For 5 boxes, put 5 in place of b: $12 * 5 = 60$.")
  (answer "$12b$ pencils; 60 pencils for 5 boxes."))
```

Now you finish one. A bus has $p$ people. At a stop, 6 people get on.

```check
(choice
  (ask "Which tells how many people are on the bus now?")
  (right "p + 6")
  (wrong "6p" "6p is 6 times p. 6 people get on, so you add 6.")
  (wrong "p - 6" "People get on, so there are more, not fewer: add 6.")
  (hint "Are there more people or fewer?"))
```

---

## Practice

```check
(choice
  (ask "How do you read" (math "x - 2") "?")
  (right "2 less than x")
  (wrong "x less than 2" "x less than 2 is 2 - x. Here you start with x and take away 2.")
  (wrong "2 times x" "2 times x is 2x. The sign here is a minus.")
  (hint "Start with x. What happens to it?"))
```

```check
(number
  (ask "If y = 20, what is y ÷ 4?")
  (answer 5) (from "20 ÷ 4")
  (wrong-if 80 "80 is 20 · 4. The sign is divided by.")
  (wrong-if 16 "16 is 20 - 4. y ÷ 4 divides 20 into 4 equal parts.")
  (hint "20 ÷ 4."))
```

---

```check
(choice
  (ask "In the expression 8w, w is the number of weeks. Which is true?")
  (right "w can be different numbers, such as 2 or 10.")
  (wrong "w is always 1, because there is no number in front of it." "A letter has no fixed value. w can be any number of weeks.")
  (wrong "w stands for the word \"weeks\"." "A variable stands for a number, not a word: here, the number of weeks.")
  (hint "Why use a letter instead of a number?"))
```

```check
(number
  (ask "Tickets cost 3 dollars each. What is 3n when n = 25?")
  (answer 75) (from "3 * 25") (unit "dollars")
  (wrong-if 28 "28 is 3 + 25. 3n is 3 times n.")
  (hint "3 · 25."))
```

So: a variable is a letter that stands for a number, and $3n$ stands for 3 times n.

# Lecture

## A number you do not know yet

Your class is buying tickets for a show. But not everyone has said yes
yet. So you do not know how many tickets you need.

You still want to talk about that number. So you give it a name: n.

n is the number of tickets. Later, when everyone has answered, you will
know what n is.

```figure
(still (text 160 30 "tickets for the show" 'centre 'body 'bold))
(for-range 0 6 (lambda (i)
  (frame (+ 40 (* 40 i)) 60 34 20 'ink 1.5)
  (text (+ 57 (* 40 i)) 75 "?" 'centre 'small 'bold)))
(if (>= (said) 1) (text 160 140 "n" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 180 "n = the number of tickets" 'centre 'body))
```

---

## A variable

A letter that stands for a number is called a variable.

Be careful to say what number it is. "n is the number of tickets" is
good. "n is tickets" is not quite right.

A variable always stands for a number. Here it counts something.

```figure
(text 160 50 "variable: a letter for a number" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 160 100 "n is the number of tickets" 'centre 'body)
    (text 160 130 "n is tickets" 'centre 'body)
    (line 100 126 220 126 'bad 2)))
(if (>= (said) 2) (text 160 190 "always a number" 'centre 'small 'bold))
```

---

## It can change

A variable can stand for a number that changes, too.

If 10 students say yes, n is 10. If 25 say yes, n is 25.

That is why it is called a variable. Its value can vary.

```figure
(define n (if (>= (said) 1) (if (< (modulo (seconds) 4) 2) 10 25) 10))
(frame 30 80 (* n 10) 30 'ink 1.5)
(label (+ 30 (* n 5)) 100 "n" 'body 'bold)
(label 160 160 (string-append "n = " (fmt n 0)) 'big 'bold)
(if (>= (said) 2) (text 160 210 "its value can vary" 'centre 'small 'bold))
```

---

## Adding to a variable

The teacher buys 4 more tickets than the class. How many is that?

You do not know n. But you can still write it: n plus 4.

You can read it as "n plus 4" or "4 more than n". If n is 10, then n
plus 4 is 14. If n is 12, it is 16.

```figure
(define n (if (>= (said) 2) (if (< (modulo (seconds) 4) 2) 10 12) 10))
(frame 30 60 (* n 15) 30 'ink 1.5)
(label (+ 30 (* n 7.5)) 80 "n" 'body 'bold)
(if (>= (said) 1)
  (begin
    (frame (+ 30 (* n 15)) 60 60 30 'ink 1.5)
    (label (+ 60 (* n 15)) 80 "4" 'body 'bold)))
(if (>= (said) 2)
  (begin
    (label 160 130 (string-append "n = " (fmt n 0)) 'big 'bold)
    (label 160 165 (string-append "n + 4 = " (fmt (+ n 4) 0)) 'big 'bold)))
```

---

## Times a variable

Each ticket costs 3 dollars. So n tickets cost 3 times n dollars.

You write it as 3n. A number right in front of a letter means
multiply. The times sign is left out.

So 3n means 3 times n. If n is 10, 3n is 30.

```figure
(define n 10)
(for-range 0 3 (lambda (i)
  (frame 30 (+ 40 (* 36 i)) 180 28 'ink 1.5)
  (label 120 (+ 59 (* 36 i)) "n" 'body 'bold)))
(text 222 99 "3 times n" 'left 'small)
(if (>= (said) 1) (text 160 175 "3n = 3 x n" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 210 "n = 10: 3n = 30" 'centre 'body))
```

---

## Not side by side

Here is the big trap. If n is 6, what is 3n?

Some people write the 3 and the 6 side by side and get 36. But 3n means
3 times n.

So 3n is 3 times 6, which is 18. In the same way, if n is 7, n plus 4
is 11, not 74.

```figure
(text 160 50 "n = 6:  3n = ?" 'centre 'big 'bold)
(if (>= (said) 1)
  (begin
    (text 160 100 "36" 'centre 'big)
    (line 140 94 180 94 'bad 2)))
(if (>= (said) 2) (text 160 150 "3n = 3 x 6 = 18" 'centre 'big 'bold))
(if (>= (said) 3) (text 160 200 "n = 7:  n + 4 = 11, not 74" 'centre 'body))
```

---

## Reading in words

You can read these in words. n plus 4 is "4 more than n". n minus 4 is
"4 less than n".

3n is "3 times n". And n over 4, or n divided by 4, is "n divided by
4".

Each one tells you what to do to the number n.

```figure
(m6p3-table 40 40 100 140
  (cond ((>= (said) 1) '(("n + 4" "4 more than n") ("n - 4" "4 less than n") ("3n" "3 times n") ("n / 4" "n divided by 4")))
        (else '(("n + 4" "4 more than n") ("n - 4" "4 less than n")))))
(if (>= (said) 2) (text 160 175 "what to do to n" 'centre 'small 'bold))
```

---

## An example, slowly

Each box holds 12 pencils. There are b boxes. How many pencils are
there?

b is a variable: the number of boxes. 12 pencils in each box is 12
times b. You write 12b.

Now say there are 5 boxes. Put 5 in place of b.

12 times 5 is 60. So 5 boxes hold 60 pencils.

```figure
(text 160 40 "12 pencils a box, b boxes" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 85 "12b pencils" 'centre 'big 'bold))
(if (>= (said) 2)
  (begin
    (for-range 0 5 (lambda (i) (frame (+ 45 (* 48 i)) 110 40 30 'ink 1.5)
      (text (+ 65 (* 48 i)) 130 "12" 'centre 'small)))
    (text 160 165 "b = 5" 'centre 'body)))
(if (>= (said) 3) (text 160 205 "12 x 5 = 60 pencils" 'centre 'big 'bold))
```

---

## In short

A variable is a letter that stands for a number. The number may be
unknown, or it may change.

n plus 4 is 4 more than n. And 3n means 3 times n.

To find a value, put the number in place of the letter.

```figure
(text 160 50 "a letter for a number" 'centre 'big 'bold)
(if (>= (said) 1)
  (begin
    (text 160 100 "n + 4: 4 more than n" 'centre 'body)
    (text 160 125 "3n: 3 times n" 'centre 'body)))
(if (>= (said) 2) (text 160 180 "put the number in place of n" 'centre 'small 'bold))
```
