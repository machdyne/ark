# Changing a value

```lesson
(objective "Follow a program that changes a variable's value, such as A = A + 1.")
(standards "1B-AP-09")
(minutes 20)
```

In this lesson you change the value in a variable, and follow a program
step by step.

Look at this line:

```basic
20 A = A + 1
```

In math, A = A + 1 can never be true. In BASIC it is not a math
sentence. It is an instruction with two parts:

1. Work out A + 1, using the value A has now.
2. Put the answer into A.

So if A is 5, the line makes A 6.

```check
(number
  (ask "A holds 5. Then the line A = A + 1 runs. What is the value of A now?")
  (answer 6) (from "5 + 1")
  (wrong-if 5 "The line changes A. It works out 5 + 1 and puts the answer back into A.")
  (wrong-if 1 "A = A + 1 does not put 1 in A. It adds 1 to the value A has now.")
  (hint "Work out A + 1 first, with A = 5."))
```

```sources
(source "Timeless Computing (docs/tc.md), Thinking in Programs: State")
```

---

## Step by step

Here a program adds 5 to S two times. Move the slider to follow it one
line at a time. The arrow shows the line that just ran.

```basic
10 S = 0
20 S = S + 5
30 S = S + 5
40 PRINT S
```

```figure
(cs1-trace '("10 S = 0" "20 S = S + 5" "30 S = S + 5" "40 PRINT S")
  '((0 "S = 0" () "S starts at 0")
    (1 "S = 5" () "0 + 5 is 5")
    (2 "S = 10" () "5 + 5 is 10")
    (3 "S = 10" ("10") "PRINT shows S")
    (-1 "S = 10" ("10") "the program ends")))
```

```check
(number
  (ask "What does this program show?")
  (answer 10) (from "0 + 5 + 5")
  (wrong-if 5 "Line 30 adds 5 again. After line 20 S is 5, and after line 30 it is 10.")
  (hint "Follow S line by line: 0, then 5, then ..."))
```

---

## Other changes

A variable can change in other ways too.

| Line | Does |
|---|---|
| A = A - 1 | makes A 1 less |
| A = A * 2 | doubles A |
| A = A + B | adds the value of B to A |

```basic
10 X = 3
20 X = X * 2
30 PRINT X
```

This shows 6: X was 3, and line 20 doubled it.

```check
(number
  (ask "10 N = 10, 20 N = N - 3, 30 PRINT N. What does it show?")
  (answer 7) (from "10 - 3")
  (wrong-if 10 "Line 20 changes N. It takes 3 away from 10, and puts 7 back into N.")
  (wrong-if 3 "N = N - 3 does not put 3 in N. It takes 3 away from the value N has.")
  (hint "Work out 10 - 3."))
```

---

## Keep a table

To follow a program on paper, make a table. Write each line, and the
value of each variable after it runs.

| Line | A |
|---|---|
| 10 A = 2 | 2 |
| 20 A = A + 3 | 5 |
| 30 A = A * 2 | 10 |

```check
(number
  (ask "One more line comes after line 30: 40 A = A - 4. What is A after line 40?")
  (answer 6) (from "10 - 4")
  (wrong-if 2 "Use the value A has after line 30, which is 10, not the first value 2.")
  (hint "After line 30, A is 10."))
```

---

## Worked example

```example
(example
  (problem "What does this show? 10 B = 1, 20 B = B * 2, 30 B = B * 2, 40 B = B * 2, 50 PRINT B")
  (step "Line 10: B is 1.")
  (step "Line 20: B is 1 * 2 = 2.")
  (step "Line 30: B is 2 * 2 = 4.")
  (step "Line 40: B is 4 * 2 = 8.")
  (answer "8"))
```

```example
(example
  (problem "What does this show? 10 C = 20, 20 C = C - 5, 30 C = C - 5, 40 PRINT C")
  (step "Line 10: C is 20.")
  (step "Line 20: C is 20 - 5 = 15.")
  (step (number (ask "What is C after line 30?") (answer 10) (from "15 - 5")
    (wrong-if 15 "Line 30 takes 5 away again, from 15.")))
  (answer "10"))
```

---

## Practice

```check
(number
  (ask "10 A = 4, 20 A = A + A, 30 PRINT A. What does it show?")
  (answer 8) (from "4 + 4")
  (wrong-if 4 "Line 20 changes A: it works out 4 + 4 and puts 8 back.")
  (hint "A + A with A = 4 is 4 + 4."))
```

```check
(number
  (ask "10 X = 5, 20 Y = 2, 30 X = X + Y, 40 PRINT X. What does it show?")
  (answer 7) (from "5 + 2")
  (wrong-if 5 "Line 30 adds the value of Y to X, so X changes.")
  (hint "Line 30 adds Y, which is 2, to X."))
```

---

```check
(choice
  (ask "What does 20 T = T + 1 do?")
  (right "It makes T one more than it was")
  (wrong "It puts 1 in T"
    "It adds 1 to the value T has now. If T was 4, it becomes 5.")
  (wrong "Nothing, because T can never equal T + 1"
    "In BASIC this is an instruction, not a math sentence. It works out T + 1 and puts the answer in T.")
  (hint "Work out the right side first, then put it in T."))
```

```try
(try (app "basic")
  (task "In BASIC, type NEW. Type 10 S = 0, then 20 S = S + 5 and 30 S = S + 5. Add a line 35 S = S + 5, and 40 PRINT S. Run it, then come back.")
  (check (number
    (ask "What did it show?")
    (answer 15) (from "5 + 5 + 5")
    (wrong-if 10 "Line 35 adds 5 a third time. Did you type it before RUN?")
    (hint "5 is added 3 times."))))
```

So: A = A + 1 works out A + 1 with the old value, then puts the answer back into A.

# Lecture

## A strange line

Look at this line: twenty, A equals A plus 1.

In math, this can never be true. No number is equal to itself plus 1.

But in BASIC, it is not a math sentence. It is an instruction. It tells the computer to change A.

```figure
(still (text 160 70 "20 A = A + 1" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 120 "in math: never true" 'centre 'body))
(if (>= (said) 2) (text 160 160 "in BASIC: an instruction" 'centre 'body 'bold))
```

---

## Two parts

The line has two parts. The computer does them in order.

First, it works out A plus 1. It uses the value A has now. Say A holds 5. Then A plus 1 is 6.

Second, it puts the answer, 6, into A. The old 5 is gone.

So the line makes A one more than it was.

```figure
(still
  (text 160 34 "A = A + 1" 'centre 'big 'bold)
  (frame 40 80 90 70 'ink 2)
  (text 85 72 "A" 'centre 'big 'bold))
(text 85 124 (if (>= (said) 2) "6" "5") 'centre 'big 'bold)
(if (>= (said) 1)
  (begin
    (text 230 76 "first: work it out" 'centre 'small)
    (text 230 106 "5 + 1 = 6" 'centre 'big 'bold)))
(if (>= (said) 2)
  (begin
    (arrow 200 134 138 134 'ink 2)
    (text 230 164 "then: put it in A" 'centre 'small)))
(if (>= (said) 3) (text 160 205 "one more than before" 'centre 'body 'bold))
```

---

## Right side first

Here is a good way to read the line. Start on the right of the equals sign.

Work out the right side with the old value. Then the answer goes to the left, into the variable.

You can say it like this: A becomes A plus 1.

```figure
(still (text 160 100 "A = A + 1" 'centre 'big 'bold))
(line 155 108 205 108 'ink 2)
(text 180 130 "start here" 'centre 'small)
(if (>= (said) 1)
  (begin
    (arrow 180 72 122 72 'ink 2)
    (text 150 56 "the answer goes here" 'centre 'small)))
(if (>= (said) 2) (text 160 190 "A becomes A + 1" 'centre 'big 'bold))
```

---

## Two mistakes

People often make two mistakes with this line.

Some think it puts 1 into A. It does not. If A holds 5, A becomes 6, not 1.

Some think it does nothing, because it can never be true. But it is not a question. It is an instruction, so the computer does it.

```figure
(still (text 160 40 "A holds 5, then A = A + 1" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 40 100 "A is now 1?" 'body)
    (text 280 100 "no: 6" 'right 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 40 150 "nothing happens?" 'body)
    (text 280 150 "no: 6" 'right 'body 'bold)))
```

---

## Step by step

Here is a program that adds 5 to S two times. Let's follow it one line at a time.

Line ten puts 0 in S.

Line twenty works out 0 plus 5, which is 5. It puts 5 in S.

Line thirty works out 5 plus 5, which is 10. Now S holds 10.

Line forty prints S. The screen shows 10.

```figure
(still
  (text 34 40 "10 S = 0" 'body)
  (text 34 64 "20 S = S + 5" 'body)
  (text 34 88 "30 S = S + 5" 'body)
  (text 34 112 "40 PRINT S" 'body)
  (frame 200 40 80 60 'ink 2)
  (text 240 32 "S" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (arrow 8 (+ 11 (* 24 (said))) 28 (+ 11 (* 24 (said))) 'ink 2)
    (text 240 80 (cs1-nth '("0" "0" "5" "10" "10") (min (said) 4)) 'centre 'big 'bold)))
(if (= (said) 2) (text 240 130 "0 + 5 = 5" 'centre 'big 'bold))
(if (= (said) 3) (text 240 130 "5 + 5 = 10" 'centre 'big 'bold))
(if (>= (said) 4)
  (begin
    (text 40 140 "Screen" 'small)
    (frame 40 146 240 50 'ink 1.5)
    (text 56 178 "10" 'big 'bold)))
```

---

## Other changes

Adding is not the only change. A equals A minus 1 makes A one less.

A equals A times 2 doubles A. The star means times.

And A equals A plus B adds the value of B to A.

Try this one. X starts at 3. Then X equals X times 2. So X becomes 6, and PRINT X shows 6.

```figure
(text 40 50 "A = A - 1" 'body)
(text 280 50 "one less" 'right 'body)
(if (>= (said) 1)
  (begin
    (text 40 80 "A = A * 2" 'body)
    (text 280 80 "doubles A" 'right 'body)))
(if (>= (said) 2)
  (begin
    (text 40 110 "A = A + B" 'body)
    (text 280 110 "adds B to A" 'right 'body)))
(if (>= (said) 3)
  (begin
    (text 160 160 "X = 3, then X = X * 2" 'centre 'body)
    (text 160 192 "3 * 2 = 6" 'centre 'big 'bold)))
```

---

## Keep a table

When a program changes a variable many times, it is easy to lose track. So keep a table on paper.

Write each line, and the value after it runs. Line ten puts 2 in A. So A is 2.

Line twenty works out 2 plus 3. So A is 5.

Line thirty works out 5 times 2. So A is 10. Always use the newest value, not the first one.

```figure
(still
  (text 50 40 "Line" 'body 'bold)
  (text 240 40 "A" 'centre 'body 'bold)
  (line 30 48 290 48 'ink 1.5)
  (line 200 26 200 140 'ink 1.5))
(if (>= (said) 1)
  (begin
    (text 50 72 "10 A = 2" 'body)
    (text 240 72 "2" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 50 100 "20 A = A + 3" 'body)
    (text 240 100 "5" 'centre 'body 'bold)))
(if (>= (said) 3)
  (begin
    (text 50 128 "30 A = A * 2" 'body)
    (text 240 128 "10" 'centre 'body 'bold)
    (text 160 190 "use the newest value" 'centre 'body 'bold)))
```

---

## An example, slowly

Let's follow one together. B starts at 1. Then three lines each say B equals B times 2. Then line fifty prints B.

Line twenty: 1 times 2 is 2. So B is 2.

Line thirty: 2 times 2 is 4. So B is 4.

Line forty: 4 times 2 is 8. So B is 8.

So the program shows 8. Each line doubled the newest value.

```figure
(still
  (text 30 34 "10 B = 1" 'body)
  (text 30 56 "20 B = B * 2" 'body)
  (text 30 78 "30 B = B * 2" 'body)
  (text 30 100 "40 B = B * 2" 'body)
  (text 30 122 "50 PRINT B" 'body)
  (frame 200 40 80 60 'ink 2)
  (text 240 32 "B" 'centre 'big 'bold))
(define k (min (said) 4))
(arrow 6 (+ 29 (* 22 k)) 24 (+ 29 (* 22 k)) 'ink 2)
(text 240 80 (cs1-nth '("1" "2" "4" "8" "8") k) 'centre 'big 'bold)
(if (= k 1) (text 240 140 "1 * 2 = 2" 'centre 'big 'bold))
(if (= k 2) (text 240 140 "2 * 2 = 4" 'centre 'big 'bold))
(if (= k 3) (text 240 140 "4 * 2 = 8" 'centre 'big 'bold))
(if (= k 4)
  (begin
    (text 40 154 "Screen" 'small)
    (frame 40 160 240 44 'ink 1.5)
    (text 56 190 "8" 'big 'bold)))
```

---

## Keeping score

You saw that a game can keep your score in a variable. Now you know how the score changes.

Each time you win a point, the game can run a line like S equals S plus 1. The score goes up by one.

Lose a life, and a line like L equals L minus 1 takes one away.

```figure
(still
  (frame 50 70 90 70 'ink 2)
  (text 95 60 "S" 'centre 'big 'bold)
  (text 95 160 "score" 'centre 'small))
(text 95 116 (cs1-n (if (>= (said) 1) (modulo (floor (seconds)) 10) 0)) 'centre 'big 'bold)
(if (>= (said) 1) (text 95 190 "S = S + 1" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (frame 180 70 90 70 'ink 2)
    (text 225 60 "L" 'centre 'big 'bold)
    (text 225 160 "lives" 'centre 'small)
    (text 225 116 (cs1-n (- 3 (modulo (floor (seconds)) 3))) 'centre 'big 'bold)
    (text 225 190 "L = L - 1" 'centre 'body 'bold)))
```

---

## In short

A equals A plus 1 is an instruction, not a math sentence.

First the computer works out the right side, with the value A has now. Then it puts the answer back into A.

Next, you will follow programs like these yourself, one line at a time.

```figure
(still (text 160 60 "A = A + 1" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 110 "first: work out A + 1" 'centre 'body)
    (text 160 140 "then: put it in A" 'centre 'body)))
(if (>= (said) 2) (text 160 190 "follow it line by line" 'centre 'body 'bold))
```
