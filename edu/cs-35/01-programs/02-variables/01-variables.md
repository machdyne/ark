# Variables

```lesson
(objective "Store a number in a variable and print it.")
(standards "1B-AP-09")
(minutes 20)
(keywords "variable" "value (of a variable)")
```

In this lesson you teach the computer to keep a number.

A program can keep a number in a **variable**. A variable is like a box
with a name on it. In BASIC, the names are single letters, A to Z.

This line puts 5 into the variable A:

```basic
10 A = 5
```

The number in a variable is its **value**. Now the value of A is 5.

```figure
(frame 50 50 90 70 'ink 2)
(text 95 40 "A" 'big 'centre)
(text 95 98 "5" 'big 'centre 'bold)
(frame 180 50 90 70 'ink 2)
(text 225 40 "B" 'big 'centre)
(text 225 98 "0" 'big 'centre)
(caption "Two variables: A holds 5, B holds 0")
```

```check
(choice
  (ask "What does the line 10 B = 8 do?")
  (right "It puts 8 into the variable B")
  (wrong "It checks whether B is 8"
    "In BASIC, B = 8 on its own line is an instruction. It puts the value 8 into B.")
  (wrong "It prints B and 8"
    "It does not print anything. Only PRINT shows things on the screen.")
  (hint "Think of B as a box. What goes into it?"))
```

```sources
(source "Machdyne BASIC 1 reference (sw/ext/basic/docs/basic1.md), section 3")
(source "Timeless Computing (docs/tc.md), Thinking in Programs: State")
```

---

## Printing a variable

PRINT can show a variable's value. Look at lines 20 and 30:

```basic
10 A = 5
20 PRINT A
30 PRINT "A"
```

Line 20 has no quotes, so it shows the value of A: 5. Line 30 has
quotes, so it shows the letter A.

```figure
(cs1-shows '("5" "A"))
(caption "What RUN shows")
```

```check
(choice
  (ask "10 B = 4, then 20 PRINT B. What does the program show?")
  (right "4")
  (wrong "B"
    "B has no quotes, so the computer shows the value in B. PRINT \"B\" would show the letter.")
  (wrong "B = 4"
    "PRINT B shows only the value of B, the number in the box.")
  (hint "Are there quotes around B?"))
```

---

## Using two variables

You can use variables in sums, just like numbers.

```basic
10 A = 5
20 B = 3
30 PRINT A + B
```

The computer looks in A and finds 5. It looks in B and finds 3. It
works out 5 + 3 and shows 8.

```check
(number
  (ask "10 X = 6, 20 Y = 7, 30 PRINT X * Y. What does it show?")
  (answer 42) (from "6 * 7")
  (wrong-if 13 "13 is 6 + 7. The star means times.")
  (hint "X holds 6 and Y holds 7. Work out 6 * 7."))
```

---

## A new value takes the place of the old one

A variable holds one value at a time. Put a new value in, and the old
one is gone.

```basic
10 A = 5
20 A = 9
30 PRINT A
```

This shows 9. Line 20 put 9 in A, and the 5 is gone.

A variable you never set has the value 0. RUN sets every variable to 0
at the start.

```check
(number
  (ask "10 N = 2, 20 N = 7, 30 PRINT N. What does it show?")
  (answer 7)
  (wrong-if 2 "Line 20 puts 7 in N. The old value, 2, is gone.")
  (wrong-if 9 "A variable does not add up its values. It holds one at a time: the last one put in.")
  (hint "Which value was put in last?"))
```

```sources
(source "Machdyne BASIC 1 reference (sw/ext/basic/docs/basic1.md), section 3: variables start at 0")
```

---

## Worked example

```example
(example
  (problem "What does this show? 10 A = 4, 20 B = 6, 30 PRINT A + B")
  (step "Line 10: A holds 4.")
  (step "Line 20: B holds 6.")
  (step "Line 30: 4 + 6 is 10.")
  (answer "10"))
```

```example
(example
  (problem "What does this show? 10 C = 3, 20 C = 8, 30 PRINT C * 2")
  (step "Line 10: C holds 3.")
  (step "Line 20: C now holds 8. The 3 is gone.")
  (step (number (ask "What does line 30 show?") (answer 16) (from "8 * 2")
    (wrong-if 6 "6 is 3 * 2. But line 20 put 8 in C, so C holds 8.")))
  (answer "16"))
```

---

## Practice

```check
(number
  (ask "10 P = 9, 20 Q = 4, 30 PRINT P - Q. What does it show?")
  (answer 5) (from "9 - 4")
  (wrong-if 13 "13 is 9 + 4. The sign here is minus.")
  (hint "P holds 9 and Q holds 4."))
```

```check
(choice
  (ask "10 A = 5, then 20 PRINT \"A\". What does it show?")
  (right "A")
  (wrong "5"
    "A is in quotes, so the computer shows the letter A, not the value of A.")
  (hint "Look for quotes."))
```

---

```check
(number
  (ask "A program has only one line: 10 PRINT Z. What does it show?")
  (answer 0)
  (wrong-if 26 "Z is the 26th letter, but that is not its value. A variable you never set holds 0.")
  (hint "What is in a variable you never put anything in?"))
```

```try
(try (app "basic")
  (task "In BASIC, type NEW. Write a program that puts 12 in A, puts 3 in B, and prints A * B. Run it, then come back.")
  (check (number
    (ask "What did it show?")
    (answer 36) (from "12 * 3")
    (wrong-if 15 "15 is 12 + 3. Did you use the star, *, for times?")
    (hint "10 A = 12, 20 B = 3, 30 PRINT A * B"))))
```

So: a variable is a box with a letter for a name, and it holds one value at a time.

# Lecture

## A box with a name

A program often needs to keep a number. It keeps it in a variable.

Think of a variable as a box with a name on it. In BASIC, the name is one letter, from A to Z.

Here are two boxes. One is named A, and one is named B.

```figure
(define (box x name)
  (frame x 80 90 70 'ink 2)
  (text (+ x 45) 70 name 'big 'centre 'bold))
(if (= (said) 1) (box 115 "A"))
(if (>= (said) 2)
  (begin
    (box 60 "A")
    (box 170 "B")
    (text 160 200 "two variables" 'centre 'body)))
(if (= (said) 0) (text 160 120 "keep a number" 'centre 'big))
```

---

## Putting a number in

Here is a line of BASIC: ten, A equals 5. The ten is the line's number. The rest puts 5 into the box named A.

Watch the 5 go into the box. Now A holds 5.

The number in a variable is called its value. The value of A is 5.

```figure
(still
  (text 160 34 "10 A = 5" 'centre 'big 'bold)
  (frame 115 90 90 70 'ink 2)
  (text 160 82 "A" 'centre 'big 'bold))
(define f (if (= (said) 1) (clamp (/ (modulo (seconds) 3) 1.5) 0 1) (if (>= (said) 2) 1 0)))
(if (>= (said) 1) (text (lerp 210 160 f) (lerp 34 134 f) "5" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 200 "the value of A is 5" 'centre 'body 'bold))
```

---

## Showing a value

To see a value, you use PRINT. Line twenty says PRINT A. It shows what is in A.

The computer looks inside the box named A. It finds 5, and it shows 5 on the screen.

```figure
(still
  (text 20 34 "10 A = 5" 'body)
  (text 20 56 "20 PRINT A" 'body)
  (frame 40 110 80 60 'ink 2)
  (text 80 102 "A" 'centre 'big 'bold)
  (text 80 150 "5" 'centre 'big 'bold)
  (text 190 94 "Screen" 'small)
  (frame 190 100 110 80 'ink 1.5))
(if (>= (said) 1)
  (begin
    (arrow 126 140 184 140 'ink 2)
    (text 245 148 "5" 'centre 'big 'bold)))
```

---

## Quotes make a difference

Now look at line thirty. It says PRINT, then the letter A inside quotes.

Quotes mean: show these letters just as they are. So line thirty shows the letter A, not the 5.

No quotes, and you get the value. Quotes, and you get the letters. Mixing these up is a common mistake.

```figure
(still
  (text 40 40 "20 PRINT A" 'body)
  (text 40 70 "30 PRINT" 'body)
  (text 130 70 "A" 'body)
  (line 123 58 123 63 'ink 1.5)
  (line 126 58 126 63 'ink 1.5)
  (line 142 58 142 63 'ink 1.5)
  (line 145 58 145 63 'ink 1.5)
  (text 190 94 "Screen" 'small)
  (frame 190 100 110 80 'ink 1.5)
  (text 206 128 "5" 'big))
(if (>= (said) 1)
  (begin
    (text 206 160 "A" 'big)
    (text 60 140 "quotes:" 'centre 'small)
    (text 60 160 "the letter" 'centre 'small)))
(if (>= (said) 2) (text 160 220 "no quotes: the value" 'centre 'body 'bold))
```

---

## Sums with variables

You can use variables in sums, just like numbers. Put 5 in A and 3 in B. Then PRINT A plus B.

The computer looks in A and finds 5. It looks in B and finds 3.

It works out 5 plus 3, and it shows 8.

```figure
(define (box x name v)
  (frame x 50 80 60 'ink 2)
  (text (+ x 40) 42 name 'centre 'big 'bold)
  (text (+ x 40) 90 v 'centre 'big 'bold))
(still
  (box 60 "A" "5")
  (box 180 "B" "3")
  (text 160 150 "PRINT A + B" 'centre 'body))
(if (>= (said) 1)
  (begin
    (arrow 100 116 140 176 'ink 1.5)
    (arrow 220 116 180 176 'ink 1.5)))
(if (>= (said) 2) (text 160 200 "5 + 3 = 8" 'centre 'big 'bold))
```

---

## One value at a time

A variable holds only one value at a time.

Put 5 in A. Then, on the next line, put 9 in A.

The 9 takes the place of the 5. The 5 is gone for good. So PRINT A shows 9.

Some people think A now holds 14, or both numbers. It does not. It keeps only the last value put in.

```figure
(still
  (frame 160 60 90 70 'ink 2)
  (text 205 52 "A" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 20 80 "10 A = 5" 'body)
    (text 20 108 "20 A = 9" 'body)))
(if (= (said) 1) (text 205 104 "5" 'centre 'big 'bold))
(if (>= (said) 2)
  (begin
    (text 205 104 "9" 'centre 'big 'bold)
    (text 280 170 "5" 'centre 'big)
    (line 270 166 290 154 'ink 2)
    (text 280 190 "gone" 'centre 'small)))
(if (>= (said) 3) (text 120 220 "not 14!" 'centre 'big 'bold))
```

---

## A box never filled

What about a box you never put anything in? When a program runs, every variable starts at 0.

So a program with just one line, PRINT Z, shows 0.

```figure
(still
  (frame 60 80 80 60 'ink 2)
  (text 100 72 "Z" 'centre 'big 'bold)
  (text 100 120 "0" 'centre 'big 'bold)
  (text 160 190 "every variable starts at 0" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 245 60 "10 PRINT Z" 'centre 'small)
    (frame 190 80 110 60 'ink 1.5)
    (text 245 120 "0" 'centre 'big 'bold)))
```

---

## An example, slowly

Let's try one together. Line ten puts 4 in A. Line twenty puts 6 in B. Line thirty puts 2 in A. Line forty prints A plus B.

After line twenty, A holds 4 and B holds 6.

Line thirty puts 2 in A. The 4 is gone.

So A plus B is 2 plus 6. It shows 8, not 10.

```figure
(still
  (text 26 40 "10 A = 4" 'body)
  (text 26 64 "20 B = 6" 'body)
  (text 26 88 "30 A = 2" 'body)
  (text 26 112 "40 PRINT A + B" 'body)
  (frame 180 40 56 50 'ink 2)
  (text 208 32 "A" 'centre 'big 'bold)
  (frame 250 40 56 50 'ink 2)
  (text 278 32 "B" 'centre 'big 'bold))
(define line-at (if (>= (said) 3) 3 (if (>= (said) 2) 2 1)))
(if (>= (said) 1)
  (begin
    (arrow 4 (+ 35 (* 24 line-at)) 20 (+ 35 (* 24 line-at)) 'ink 2)
    (text 208 74 (if (>= (said) 2) "2" "4") 'centre 'big 'bold)
    (text 278 74 "6" 'centre 'big 'bold)))
(if (>= (said) 3)
  (begin
    (frame 80 150 160 50 'ink 1.5)
    (text 160 182 "2 + 6 = 8" 'centre 'big 'bold)
    (text 160 224 "not 10" 'centre 'body)))
```

---

## Variables everywhere

Variables are in almost every program. A game can keep your score in a variable.

Each time you win a point, the program puts a new number in the box. The old score is gone, and the new one takes its place.

```figure
(still
  (frame 115 70 90 70 'ink 2)
  (text 160 60 "S" 'centre 'big 'bold)
  (text 160 170 "your score" 'centre 'body))
(text 160 116 (cs1-n (if (>= (said) 1) (modulo (floor (seconds)) 10) 0)) 'centre 'big 'bold)
```

---

## In short

A variable is a box with a name. In BASIC, the name is one letter.

The number in it is its value. PRINT with no quotes shows the value.

A variable holds one value at a time. A new value takes the place of the old one.

```figure
(still
  (frame 115 40 90 60 'ink 2)
  (text 160 32 "A" 'centre 'big 'bold)
  (text 160 80 "5" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 140 "PRINT A shows 5" 'centre 'body))
(if (>= (said) 2) (text 160 180 "one value at a time" 'centre 'body 'bold))
```
