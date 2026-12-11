# Doing it again

```lesson
(objective "Make steps run several times with FOR ... NEXT.")
(standards "1B-AP-10")
(minutes 20)
(keywords "loop")
```

In this lesson you make the computer do something again and again.

To print HELLO 3 times, you could write 3 PRINT lines. To print it 100
times, you would need 100 lines! There is a better way.

```basic
10 FOR I = 1 TO 3
20 PRINT "HELLO"
30 NEXT
40 PRINT "DONE"
```

The lines between FOR and NEXT run 3 times. Then the program goes on to
line 40.

A part of a program that runs again and again is a **loop**.

```figure
(cs1-shows '("HELLO" "HELLO" "HELLO" "DONE"))
(caption "What RUN shows")
```

```check
(number
  (ask "Line 10 is changed to 10 FOR I = 1 TO 5. How many times is HELLO printed?")
  (answer 5)
  (wrong-if 3 "The 3 in line 10 is now a 5, so the loop runs 5 times.")
  (wrong-if 6 "DONE is printed once, after the loop. HELLO is printed 5 times.")
  (hint "The number after TO says how many times."))
```

```sources
(source "Machdyne BASIC 1 reference (sw/ext/basic/docs/basic1.md), section 5: FOR and NEXT")
```

---

## Follow the loop

Move the slider to follow the program one line at a time. I counts the
times round the loop: 1, 2, 3.

```figure
(cs1-trace '("10 FOR I = 1 TO 3" "20 PRINT \"HELLO\"" "30 NEXT" "40 PRINT \"DONE\"")
  '((0 "I = 1" () "the loop starts with I = 1")
    (1 "I = 1" ("HELLO") "print HELLO")
    (2 "I = 2" ("HELLO") "NEXT: I is 2, back to 20")
    (1 "I = 2" ("HELLO" "HELLO") "print HELLO")
    (2 "I = 3" ("HELLO" "HELLO") "NEXT: I is 3, back to 20")
    (1 "I = 3" ("HELLO" "HELLO" "HELLO") "print HELLO")
    (2 "I = 3" ("HELLO" "HELLO" "HELLO") "NEXT: 3 times done, go on")
    (3 "I = 3" ("HELLO" "HELLO" "HELLO" "DONE") "print DONE")
    (-1 "I = 3" ("HELLO" "HELLO" "HELLO" "DONE") "the program ends")))
```

At NEXT, the computer works out I + 1. If that is not past 3, I gets
it, and the program goes back to the line after FOR. If it is past 3,
the loop is done and I stays 3.

```check
(choice
  (ask "What does NEXT do?")
  (right "It goes back to the start of the loop, until the loop has run enough times")
  (wrong "It goes to the next program"
    "NEXT works inside one program. It sends the computer back to the line after FOR.")
  (wrong "It ends the program"
    "After NEXT the program goes on. It goes back into the loop, or on to the line after NEXT.")
  (hint "Watch the arrow when it reaches line 30."))
```

---

## Inside and outside the loop

Only the lines between FOR and NEXT repeat. A line before FOR or after
NEXT runs once.

```basic
10 PRINT "START"
20 FOR I = 1 TO 4
30 PRINT "HOP"
40 NEXT
50 PRINT "STOP"
```

```check
(number
  (ask "How many lines does this program print in all?")
  (answer 6) (from "1 + 4 + 1")
  (wrong-if 4 "HOP is printed 4 times. START and STOP are printed once each, too.")
  (wrong-if 12 "Only line 30 is inside the loop. START and STOP are printed only once.")
  (hint "START once, HOP 4 times, STOP once."))
```

---

## Worked example

```example
(example
  (problem "Write a program that prints GO TEAM 4 times.")
  (step "The line to repeat: PRINT \"GO TEAM\".")
  (step "Put it inside a loop that runs 4 times: 10 FOR I = 1 TO 4.")
  (step "20 PRINT \"GO TEAM\"")
  (step "30 NEXT")
  (answer "10 FOR I = 1 TO 4, 20 PRINT \"GO TEAM\", 30 NEXT"))
```

```example
(example
  (problem "Write a program that prints CLAP 10 times, then THE END once.")
  (step "10 FOR I = 1 TO 10, 20 PRINT \"CLAP\", 30 NEXT.")
  (step (choice (ask "Where does PRINT \"THE END\" go?")
    (right "40 PRINT \"THE END\", after NEXT")
    (wrong "25 PRINT \"THE END\", before NEXT" "Line 25 is inside the loop, so THE END would be printed 10 times.")
    (wrong "5 PRINT \"THE END\", before FOR" "Line 5 runs first, before the claps.")))
  (answer "40 PRINT \"THE END\""))
```

---

## Practice

```check
(number
  (ask "10 FOR I = 1 TO 7, 20 PRINT \"YES\", 30 NEXT. How many times is YES printed?")
  (answer 7)
  (hint "Look at the number after TO."))
```

```check
(choice
  (ask "A program should print A, then B 3 times, then C. Which is right?")
  (right "10 PRINT \"A\", 20 FOR I = 1 TO 3, 30 PRINT \"B\", 40 NEXT, 50 PRINT \"C\"")
  (wrong "10 FOR I = 1 TO 3, 20 PRINT \"A\", 30 PRINT \"B\", 40 NEXT, 50 PRINT \"C\""
    "Here PRINT \"A\" is inside the loop too, so A is printed 3 times.")
  (wrong "10 PRINT \"A\", 20 FOR I = 1 TO 3, 30 PRINT \"B\", 40 PRINT \"C\", 50 NEXT"
    "Here PRINT \"C\" is inside the loop, so C is printed 3 times.")
  (hint "Only B should be between FOR and NEXT."))
```

---

```try
(try (app "basic")
  (task "In BASIC, type NEW. Write a loop that prints your favorite animal 6 times, in capitals. Run it, then come back.")
  (check (number
    (ask "How many times did the word show?")
    (answer 6)
    (hint "Use 10 FOR I = 1 TO 6, then a PRINT line, then NEXT."))))
```

So: a loop runs the lines between FOR and NEXT again and again, as many times as FOR says.

# Lecture

## Saying it again

Say you want the computer to print HELLO three times. You could write three PRINT lines. That works.

But what if you want HELLO a hundred times? You would need a hundred lines! That is a lot of typing.

There is a better way. You tell the computer to do one line again and again.

```figure
(still
  (text 40 34 "10 PRINT \"HELLO\"" 'body)
  (text 40 56 "20 PRINT \"HELLO\"" 'body)
  (text 40 78 "30 PRINT \"HELLO\"" 'body))
(if (>= (said) 1)
  (begin
    (text 40 100 "40 PRINT \"HELLO\"" 'body)
    (text 40 122 "..." 'body)
    (text 160 170 "100 lines? Too many!" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 214 "a better way: do it again" 'centre 'body))
```

---

## FOR and NEXT

Here is the better way. Line ten says FOR I equals 1 TO 3. Line thirty says NEXT.

The lines between FOR and NEXT run three times. Here, that is the PRINT HELLO line.

Then the program goes on to line forty, and prints DONE once.

A part of a program that runs again and again is called a loop.

```figure
(still
  (text 40 40 "10 FOR I = 1 TO 3" 'body)
  (text 40 66 "20 PRINT \"HELLO\"" 'body)
  (text 40 92 "30 NEXT" 'body)
  (text 40 118 "40 PRINT \"DONE\"" 'body))
(if (>= (said) 1)
  (begin
    (path '(200 60 216 60 216 88 200 88) 'ink 2)
    (text 224 78 "3 times" 'small 'bold)))
(if (>= (said) 2) (text 200 114 "once" 'small 'bold))
(if (>= (said) 3) (text 160 190 "a loop" 'centre 'big 'bold))
```

---

## Follow the loop

Let's follow the loop, one line at a time. The computer keeps count in the variable I.

FOR puts 1 in I. Then HELLO is printed. At NEXT, I goes up to 2, and the computer goes back. HELLO again. Then I is 3, and HELLO a third time.

Now the loop has run three times. So the computer goes on to line forty and prints DONE.

```figure
(define lines '("10 FOR I = 1 TO 3" "20 PRINT \"HELLO\"" "30 NEXT" "40 PRINT \"DONE\""))
(define states '((0 "I = 1" 0) (1 "I = 1" 1) (2 "I = 2" 1) (1 "I = 2" 2)
                 (2 "I = 3" 2) (1 "I = 3" 3) (2 "I = 3" 3) (3 "I = 3" 4)))
(define k (if (>= (said) 1) (min 7 (modulo (floor (/ (seconds) 1.5)) 10)) 0))
(define s (cs1-nth states k))
(define at (car s))
(define n (car (cdr (cdr s))))
(for-range 0 4
  (lambda (i) (text 34 (+ 30 (* 22 i)) (cs1-nth lines i) 'body (if (= i at) 'bold 'ink))))
(arrow 6 (+ 25 (* 22 at)) 28 (+ 25 (* 22 at)) 'ink 2)
(text 20 150 "Variables" 'small)
(text 20 176 (car (cdr s)) 'big)
(text 176 114 "Screen" 'small)
(frame 176 120 136 90 'ink 1)
(for-range 0 (min n 3) (lambda (i) (text 182 (+ 137 (* 13 i)) "HELLO" 'small)))
(if (>= n 4) (text 182 176 "DONE" 'small))
```

---

## What NEXT does

NEXT is where the computer decides. It works out I plus 1.

If that is not past the number after TO, I gets it, and the loop goes round again.

If it is past, the loop is done. I stays at 3, and the program goes on.

```figure
(still
  (frame 100 30 120 36 'ink 2)
  (text 160 54 "PRINT \"HELLO\"" 'centre 'small)
  (arrow 160 66 160 110 'ink 2)
  (frame 100 110 120 36 'ink 2)
  (text 160 134 "NEXT: I + 1" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (path '(100 128 60 128 60 48) 'ink 2)
    (arrow 60 48 98 48 'ink 2)
    (text 60 172 "not past 3:" 'centre 'small)
    (text 60 188 "again" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (arrow 220 128 290 128 'ink 2)
    (text 255 172 "past 3:" 'centre 'small)
    (text 255 188 "go on" 'centre 'small 'bold)))
```

---

## Inside and outside

Only the lines between FOR and NEXT repeat. A line before FOR runs once. A line after NEXT runs once too.

Here, START is printed once. HOP is printed four times. STOP is printed once.

That makes six lines on the screen: one, plus four, plus one.

```figure
(still
  (text 20 28 "10 PRINT \"START\"" 'body)
  (text 20 50 "20 FOR I = 1 TO 4" 'body)
  (text 20 72 "30 PRINT \"HOP\"" 'body)
  (text 20 94 "40 NEXT" 'body)
  (text 20 116 "50 PRINT \"STOP\"" 'body)
  (path '(184 40 196 40 196 98 184 98) 'ink 2)
  (text 204 74 "repeats" 'small))
(define out '("START" "HOP" "HOP" "HOP" "HOP" "STOP"))
(define n (if (>= (said) 1) (min 6 (floor (seconds))) 0))
(frame 20 136 120 94 'ink 1)
(for-range 0 n (lambda (i) (text 28 (+ 152 (* 13 i)) (cs1-nth out i) 'small)))
(if (>= (said) 2) (text 230 190 "1 + 4 + 1 = 6" 'centre 'body 'bold))
```

---

## A line in the wrong place

A common mistake is to put a line inside the loop when it should be outside.

Say you want JUMP four times, then BYE once. If PRINT BYE comes before NEXT, it is inside the loop.

Then BYE is printed four times too! Move it after NEXT, and it runs only once.

```figure
(still
  (text 10 40 "10 FOR I = 1 TO 4" 'small)
  (text 10 60 "20 PRINT \"JUMP\"" 'small)
  (text 10 80 "30 PRINT \"BYE\"" 'small 'bold)
  (text 10 100 "40 NEXT" 'small))
(if (>= (said) 1) (text 70 140 "BYE is inside" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 70 160 "BYE 4 times" 'centre 'body 'bold)
    (text 170 40 "10 FOR I = 1 TO 4" 'small)
    (text 170 60 "20 PRINT \"JUMP\"" 'small)
    (text 170 80 "30 NEXT" 'small)
    (text 170 100 "40 PRINT \"BYE\"" 'small 'bold)
    (text 230 140 "BYE is after" 'centre 'small)
    (text 230 160 "BYE once" 'centre 'body 'bold)))
```

---

## An example, slowly

Let's write one together. We want STAR five times, then END once.

The line to repeat is PRINT STAR. So it goes inside a loop.

The loop must run five times. So line ten is FOR I equals 1 TO 5.

Line twenty prints STAR. Line thirty is NEXT. Line forty prints END. It is after the loop, so it runs once.

```figure
(if (= (said) 0) (text 160 60 "STAR 5 times, then END" 'centre 'body 'bold))
(if (= (said) 1) (text 40 66 "PRINT \"STAR\"" 'body))
(if (= (said) 2)
  (begin
    (text 40 40 "10 FOR I = 1 TO 5" 'body)
    (text 40 66 "PRINT \"STAR\"" 'body)))
(if (>= (said) 3)
  (begin
    (text 40 40 "10 FOR I = 1 TO 5" 'body)
    (text 40 66 "20 PRINT \"STAR\"" 'body)
    (text 40 92 "30 NEXT" 'body)
    (text 40 118 "40 PRINT \"END\"" 'body)
    (frame 100 136 120 94 'ink 1)))
(define n (if (>= (said) 3) (min 6 (floor (seconds))) 0))
(for-range 0 (min n 5) (lambda (i) (text 110 (+ 150 (* 13 i)) "STAR" 'small)))
(if (>= n 6) (text 110 215 "END" 'small))
```

---

## Loops everywhere

Loops are in almost every program. A loop can draw a row of fifty dots with just three lines.

A game uses loops too. It draws its picture again and again, many times each second. That is how things on the screen seem to move.

```figure
(define n (min 50 (floor (* 10 (seconds)))))
(for-range 0 n (lambda (i) (dot (+ 25 (* 5.5 i)) 60 'ink)))
(text 160 100 (string-append "dots: " (cs1-n n)) 'centre 'body)
(if (>= (said) 1)
  (begin
    (frame 40 130 240 80 'ink 1)
    (circle (+ 55 (* 210 (/ (modulo (seconds) 3) 3))) 170 10 'warm)
    (text 160 230 "drawn again and again" 'centre 'small)))
```

---

## In short

A loop is a part of a program that runs again and again.

In BASIC, the lines between FOR and NEXT repeat. The number after TO says how many times.

Lines before FOR and after NEXT run just once.

```figure
(still
  (text 60 50 "FOR I = 1 TO 3" 'body)
  (text 60 76 "  lines to repeat" 'body 'bold)
  (text 60 102 "NEXT" 'body))
(if (>= (said) 1) (text 160 150 "the number after TO: how many times" 'centre 'small))
(if (>= (said) 2) (text 160 190 "before and after: once" 'centre 'body 'bold))
```
