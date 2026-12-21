# The loop's counter

```lesson
(objective "Use the loop's variable to count and to print a different number each time.")
(standards "1B-AP-10")
(minutes 20)
```

In this lesson you use the loop's counter to make each time round
different.

In `FOR I = 1 TO 5`, I is a variable. It holds 1 the first time round
the loop, 2 the second time, and so on, up to 5. So printing I counts:

```basic
10 FOR I = 1 TO 5
20 PRINT I
30 NEXT
```

```figure
(cs1-shows '("1" "2" "3" "4" "5"))
(caption "What RUN shows")
```

```check
(choice
  (ask "What does PRINT I show the third time round this loop?")
  (right "3")
  (wrong "I"
    "I has no quotes, so PRINT shows its value. The third time round, the value of I is 3.")
  (wrong "5"
    "5 is the last value of I. The third time round, I is 3.")
  (hint "I is 1 the first time, 2 the second time ..."))
```

```sources
(source "Machdyne BASIC 1 reference (sw/ext/basic/docs/basic1.md), section 5: FOR and NEXT")
```

---

## Start and end

The number after = is where I starts. The number after TO is where it
ends.

```basic
10 FOR N = 3 TO 6
20 PRINT N
30 NEXT
```

This prints 3, 4, 5 and 6. The counter can be any letter: here it is N.

```check
(number
  (ask "How many numbers does FOR N = 3 TO 6 print?")
  (answer 4) (from "6 - 3 + 1")
  (wrong-if 3 "6 - 3 is 3, but both 3 and 6 are printed: 3, 4, 5, 6.")
  (wrong-if 6 "The loop starts at 3, not at 1. Count: 3, 4, 5, 6.")
  (hint "Write them out: 3, 4, ..."))
```

---

## Working with the counter

You can work things out with the counter too.

```basic
10 FOR I = 1 TO 5
20 PRINT I * 2
30 NEXT
```

This prints 2, 4, 6, 8 and 10: the first 5 numbers of the 2 times
table.

```check
(number
  (ask "Line 20 is changed to 20 PRINT I * 3. What is the last number printed?")
  (answer 15) (from "5 * 3")
  (wrong-if 3 "3 is the first number, when I is 1. The last time round, I is 5.")
  (wrong-if 8 "8 is 5 + 3. Line 20 multiplies: 5 * 3.")
  (hint "The last time round, I is 5."))
```

---

## On one line

A semicolon at the end of a PRINT line keeps the next thing on the same
line.

```basic
10 FOR I = 1 TO 5
20 PRINT I; " ";
30 NEXT
```

```figure
(cs1-shows '("1 2 3 4 5"))
(caption "What RUN shows")
```

The " " prints a space after each number.

```check
(choice
  (ask "Without the semicolon at the end of line 20, how are the numbers shown?")
  (right "Each number on its own line")
  (wrong "All on one line, with no spaces"
    "The last semicolon is what keeps the line going. Without it, each PRINT ends its line.")
  (wrong "Only the number 5"
    "The loop still runs 5 times and prints each number. They just go on separate lines.")
  (hint "What does PRINT do at the end of a line with no semicolon?"))
```

```sources
(source "Machdyne BASIC 1 reference (sw/ext/basic/docs/basic1.md), section 5: PRINT")
```

---

## Worked example

```example
(example
  (problem "Write a program that prints the numbers from 1 to 10.")
  (step "The counter goes from 1 to 10: 10 FOR I = 1 TO 10.")
  (step "Print the counter: 20 PRINT I.")
  (step "End the loop: 30 NEXT.")
  (answer "10 FOR I = 1 TO 10, 20 PRINT I, 30 NEXT"))
```

```example
(example
  (problem "Write a program that prints the 10 times table, from 10 to 100.")
  (step "The counter goes from 1 to 10: 10 FOR I = 1 TO 10.")
  (step (choice (ask "What is line 20?")
    (right "20 PRINT I * 10")
    (wrong "20 PRINT I + 10" "I + 10 gives 11, 12, 13 ... The 10 times table is I * 10.")
    (wrong "20 PRINT 10" "That prints 10 every time. Use the counter, I, so each line is different.")))
  (step "30 NEXT")
  (answer "10, 20, 30 ... up to 100"))
```

---

## Practice

```check
(number
  (ask "10 FOR K = 1 TO 4, 20 PRINT K * 5, 30 NEXT. What is the last number printed?")
  (answer 20) (from "4 * 5")
  (hint "The last time round, K is 4."))
```

```check
(number
  (ask "10 FOR I = 1 TO 5, 20 PRINT I, 30 NEXT, 40 PRINT I. What does line 40 print?")
  (answer 5)
  (explain "After the loop, I keeps the last value it had in the loop.")
  (wrong-if 6 "In this BASIC, I keeps the last value used in the loop, 5.")
  (wrong-if 0 "I is not set back to 0 after the loop. It keeps its last value.")
  (hint "What was I the last time round?"))
```

---

```try
(try (app "basic")
  (task "In BASIC, type NEW. Write a loop that prints the 7 times table, from 7 to 70. Run it, then come back.")
  (check (number
    (ask "What is the 6th number it printed?")
    (answer 42) (from "6 * 7")
    (wrong-if 13 "13 is 6 + 7. Use PRINT I * 7.")
    (hint "10 FOR I = 1 TO 10, 20 PRINT I * 7, 30 NEXT"))))
```

So: the loop's counter takes each value from the start to the end, and you can print it or work with it.

# Lecture

## A variable that counts

In the last lesson, the computer kept count in I. Now you will use that count.

In FOR I equals 1 TO 5, I is a variable. It is a box, just like A or B.

The first time round the loop, I holds 1. The second time, it holds 2. And so on, up to 5.

```figure
(still (text 160 40 "FOR I = 1 TO 5" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (frame 115 80 90 70 'ink 2)
    (text 160 72 "I" 'centre 'big 'bold)))
(define k (+ 1 (modulo (floor (seconds)) 5)))
(if (>= (said) 2)
  (begin
    (text 160 126 (cs1-n k) 'centre 'big 'bold)
    (text 160 190 (string-append "time round the loop: " (cs1-n k)) 'centre 'body)))
```

---

## Printing the counter

Now put PRINT I inside the loop. Line ten is FOR I equals 1 TO 5. Line twenty is PRINT I. Line thirty is NEXT.

Each time round, PRINT I shows the value I has right then.

So the screen shows 1, then 2, then 3, then 4, then 5. The program counts!

```figure
(still
  (text 20 40 "10 FOR I = 1 TO 5" 'body)
  (text 20 64 "20 PRINT I" 'body)
  (text 20 88 "30 NEXT" 'body)
  (frame 40 130 70 56 'ink 2)
  (text 75 122 "I" 'centre 'big 'bold)
  (text 236 20 "Screen" 'centre 'small)
  (frame 196 26 80 124 'ink 1.5))
(define n (if (>= (said) 1) (min 5 (+ 1 (floor (/ (seconds) 1.2)))) 0))
(if (> n 0) (text 75 168 (cs1-n n) 'centre 'big 'bold))
(for-range 0 n (lambda (i) (text 210 (+ 46 (* 20 i)) (cs1-n (+ i 1)) 'body)))
(if (>= (said) 2) (text 160 214 "the program counts!" 'centre 'body 'bold))
```

---

## No quotes

Watch out for quotes here. PRINT I has no quotes, so it shows the value of I.

If you put I inside quotes, PRINT shows the letter I. The program would print the letter I five times, not 1 to 5.

```figure
(still
  (text 90 40 "PRINT I" 'centre 'body 'bold)
  (for-range 0 5 (lambda (i) (text 90 (+ 70 (* 22 i)) (cs1-n (+ i 1)) 'centre 'body)))
  (text 90 196 "the value" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 230 40 "PRINT \"I\"" 'centre 'body 'bold)
    (for-range 0 5 (lambda (i) (text 230 (+ 70 (* 22 i)) "I" 'centre 'body)))
    (text 230 196 "the letter" 'centre 'small)))
```

---

## Start and end

The number after the equals sign is where the counter starts. The number after TO is where it ends.

Look at FOR N equals 3 TO 6. This counter starts at 3 and ends at 6. It prints 3, 4, 5 and 6.

The counter can be any letter. Here it is N.

```figure
(still (text 90 50 "FOR N = 3 TO 6" 'big 'bold))
(arrow 175 80 175 58 'ink 1.5)
(text 175 94 "start" 'centre 'small)
(arrow 225 80 225 58 'ink 1.5)
(text 225 94 "end" 'centre 'small)
(define n (min 4 (+ 1 (floor (seconds)))))
(if (>= (said) 1)
  (for-range 0 n (lambda (i) (text (+ 100 (* 40 i)) 150 (cs1-n (+ i 3)) 'centre 'big 'bold))))
(if (>= (said) 2)
  (begin
    (arrow 100 80 132 58 'ink 1.5)
    (text 80 94 "any letter" 'centre 'small)))
```

---

## How many numbers?

How many numbers does that loop print? Many people say 3, because 6 take away 3 is 3.

But count them: 3, 4, 5, 6. That makes four numbers. Both the start and the end are printed.

So when you are not sure, write the numbers out and count them.

```figure
(still
  (for-range 0 4
    (lambda (i)
      (frame (+ 60 (* 50 i)) 70 40 40 'ink 2)
      (text (+ 80 (* 50 i)) 98 (cs1-n (+ i 3)) 'centre 'big 'bold))))
(if (= (said) 0) (text 160 165 "6 - 3 = 3 numbers?" 'centre 'big))
(if (>= (said) 1)
  (begin
    (for-range 0 4 (lambda (i) (text (+ 80 (* 50 i)) 130 (cs1-n (+ i 1)) 'centre 'small)))
    (text 160 165 "4 numbers" 'centre 'big 'bold)))
(if (>= (said) 2) (text 160 205 "write them out and count" 'centre 'body))
```

---

## Working with the counter

You can work things out with the counter too. Change line twenty to PRINT I times 2.

The first time round, I is 1, and 1 times 2 is 2. Then I is 2, and 2 times 2 is 4.

The whole list is 2, 4, 6, 8, 10. That is the start of the 2 times table!

```figure
(still
  (text 160 30 "20 PRINT I * 2" 'centre 'body 'bold)
  (text 110 60 "I" 'centre 'body 'bold)
  (text 210 60 "I * 2" 'centre 'body 'bold)
  (line 70 68 250 68 'ink 1.5))
(define rows (if (>= (said) 2) 5 (if (= (said) 1) 2 0)))
(for-range 0 rows
  (lambda (i)
    (text 110 (+ 88 (* 22 i)) (cs1-n (+ i 1)) 'centre 'body)
    (text 210 (+ 88 (* 22 i)) (cs1-n (* 2 (+ i 1))) 'centre 'body)))
(if (>= (said) 2) (text 160 210 "the 2 times table" 'centre 'body 'bold))
```

---

## On one line

These lists are long and thin. You can put the numbers on one line instead.

Put a semicolon at the end of the PRINT line. Then the next thing printed stays on the same line.

So line twenty becomes PRINT I, semicolon, a space in quotes, semicolon. The space in quotes goes after each number.

Now the screen shows 1 2 3 4 5, all on one line.

```figure
(if (= (said) 0)
  (for-range 0 5 (lambda (i) (text 60 (+ 70 (* 18 i)) (cs1-n (+ i 1)) 'body))))
(if (>= (said) 1)
  (begin
    (text 160 50 "20 PRINT I; \" \";" 'centre 'body 'bold)
    (arrow 250 80 234 58 'ink 1.5)
    (text 262 94 "semicolon" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (arrow 180 80 204 58 'ink 1.5)
    (text 172 94 "a space" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (frame 40 130 240 50 'ink 1.5)
    (text 52 160 "1 2 3 4 5" 'body)))
```

---

## An example, slowly

Let's write one together. We want the 10 times table, from 10 up to 100.

The counter goes from 1 to 10. So line ten is FOR I equals 1 TO 10.

Line twenty must print I times 10. Not I plus 10: that gives 11, 12, 13, and so on.

Line thirty is NEXT. Run it, and you get 10, 20, 30, and so on, up to 100.

```figure
(still (text 160 205 "10, 20, 30 ... up to 100" 'centre 'body 'bold))
(if (>= (said) 1) (text 20 50 "10 FOR I = 1 TO 10" 'small))
(if (>= (said) 2)
  (begin
    (text 20 72 "20 PRINT I * 10" 'small)
    (text 20 120 "not I + 10" 'small 'bold)))
(if (>= (said) 3)
  (begin
    (text 20 94 "30 NEXT" 'small)
    (frame 176 26 120 144 'ink 1.5)
    (for-range 0 10 (lambda (i) (text 186 (+ 42 (* 13 i)) (cs1-n (* 10 (+ i 1))) 'small)))))
```

---

## After the loop

When the loop is done, what is in I? In this BASIC, I keeps the last value it had in the loop.

So after FOR I equals 1 TO 5, I still holds 5. A PRINT I after NEXT shows 5 one more time.

```figure
(still
  (text 20 34 "10 FOR I = 1 TO 5" 'body)
  (text 20 56 "20 PRINT I" 'body)
  (text 20 78 "30 NEXT" 'body)
  (text 20 100 "40 PRINT I" 'body)
  (frame 40 140 70 50 'ink 2)
  (text 75 132 "I" 'centre 'big 'bold)
  (text 75 174 "5" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (frame 200 26 90 100 'ink 1.5)
    (for-range 0 6
      (lambda (i) (text 212 (+ 42 (* 13 i)) (cs1-n (if (= i 5) 5 (+ i 1))) 'small)))
    (text 245 150 "line 40: 5" 'centre 'small 'bold)))
```

---

## In short

The loop's counter is a variable. It takes each value, from the start to the end.

You can print it, or work with it, like I times 2.

Next, you will make loops that count for you.

```figure
(still
  (text 160 50 "FOR I = 1 TO 5" 'centre 'big 'bold)
  (text 160 90 "I: 1  2  3  4  5" 'centre 'body))
(if (>= (said) 1) (text 160 130 "I * 2: 2  4  6  8  10" 'centre 'body))
(if (>= (said) 2) (text 160 190 "the counter counts for you" 'centre 'body 'bold))
```
