# Planning a program

```lesson
(objective "Break a program into small parts, write REM comments, and save and load it.")
(standards "1B-AP-11" "1B-AP-17")
(minutes 25)
(keywords "comment (in a program)")
```

In this unit you make a program of your own: a quiz or a drawing. In
this lesson you learn to plan it, label it and keep it.

A big job is easier in small parts. Before you type, write the parts
as a list, in order. Then do one part at a time, and test each part.

A plan for a quiz of 3 questions:

1. Set the score to 0.
2. Ask question 1, check it, add to the score.
3. Ask question 2, check it, add to the score.
4. Ask question 3, check it, add to the score.
5. Show the score.

```check
(choice
  (ask "Why break a program into small parts?")
  (right "Each small part is easy to write and to test")
  (wrong "The computer can only run small programs"
    "BASIC can run long programs. Small parts help you, the programmer: each one is easy to get right.")
  (wrong "Small parts run faster"
    "Speed is not the reason. Small parts are easier to write, test and fix.")
  (hint "Think about finding a bug in 5 lines or in 50."))
```

```sources
(source "Timeless Computing (docs/tc.md), Thinking in Programs: \"divide a task into steps\"")
```

---

## Comments

`REM` starts a **comment**: a note in a program for people to read.
The computer skips it.

```basic
10 REM A NUMBER QUIZ, BY SAM
20 S = 0
30 REM QUESTION 1
40 INPUT "3 * 4"; A
```

Comments say what each part does, and who wrote the program. They help
you, and others, read it later.

```check
(choice
  (ask "What does the computer do with 30 REM QUESTION 1?")
  (right "It skips it: the line is a note for people")
  (wrong "It prints QUESTION 1"
    "REM does not print. Only PRINT shows things on the screen. REM is a note for people reading the program.")
  (wrong "It shows SYNTAX ERROR, because QUESTION 1 is not BASIC"
    "After REM you can write anything. The computer skips the rest of the line.")
  (hint "REM is short for remark: a note."))
```

```sources
(source "Machdyne BASIC 1 reference (sw/ext/basic/docs/basic1.md), section 1: REM")
```

---

## Saving your program

To keep a program for another day, save it to a file. Type `SAVE` and a
name:

```basic
SAVE QUIZ
```

Like RUN, SAVE has no line number. A name is up to 8 letters and
digits.

Later, `LOAD QUIZ` brings the program back. `DIR` lists your saved
files.

```check
(choice
  (ask "You saved your program as QUIZ yesterday. Today BASIC is empty. What do you type?")
  (right "LOAD QUIZ")
  (wrong "RUN QUIZ"
    "RUN runs the program that is in BASIC now, and there is none. LOAD QUIZ brings yours back first.")
  (wrong "SAVE QUIZ"
    "SAVE would save the empty program over your quiz! LOAD QUIZ brings it back.")
  (hint "Which word brings a saved program back?"))
```

```sources
(source "docs/basic_app.md, Files")
(source "Machdyne BASIC 1 reference (sw/ext/basic/docs/basic1.md), section 9: SAVE, LOAD, DIR and file names")
```

---

## Save often

Save each time a part works. SAVE with the same name puts the new
program in place of the old one in the file.

```check
(choice
  (ask "Your quiz has 2 questions that work. You want to add a third. What is a good thing to do first?")
  (right "SAVE QUIZ, so the 2 working questions are kept")
  (wrong "NEW, to start with a clean page"
    "NEW deletes the program. You would lose the 2 questions that work.")
  (wrong "Nothing: saving is only for finished programs"
    "Saving often means a mistake later cannot cost you the parts that work.")
  (hint "What keeps the work you have done?"))
```

---

## Worked example

```example
(example
  (problem "Plan a program that asks for a number and draws that many circles in a row.")
  (step "Part 1: clear the screen. (CLS)")
  (step "Part 2: ask how many circles. (INPUT)")
  (step "Part 3: draw them in a row. (a FOR loop with CIRCLE)")
  (step "Each part gets a REM, then its lines.")
  (answer "3 parts: clear, ask, draw"))
```

```example
(example
  (problem "Plan a program that shows the 5 times table, then says THE END.")
  (step "Part 1: print a title, 5 TIMES TABLE.")
  (step (choice (ask "What is part 2?")
    (right "Print 5, 10, 15 ... 50 with a loop")
    (wrong "Print THE END" "THE END comes last. First comes the table.")
    (wrong "Ask the user for a number" "This program does not need to ask: the table is always the 5s.")))
  (step "Part 3: print THE END.")
  (answer "Title, table, THE END"))
```

---

## Practice

```check
(choice
  (ask "Which line is a comment?")
  (right "10 REM DRAW THE SUN")
  (wrong "10 PRINT \"DRAW THE SUN\""
    "This line prints words on the screen for the user. A comment is a REM line, for people reading the program.")
  (wrong "10 CIRCLE 270, 50, 30"
    "This line draws. A comment starts with REM.")
  (hint "Look for REM."))
```

```try
(try (app "basic")
  (task "In BASIC, type NEW. Type 10 REM MY FIRST SAVE and 20 PRINT \"I WAS SAVED\". Type SAVE MYSAVE. Then type NEW, then LOAD MYSAVE, then RUN. Come back.")
  (check (choice
    (ask "What did RUN show after LOAD?")
    (right "I WAS SAVED")
    (wrong "MY FIRST SAVE" "Line 10 is a comment, so it is not shown. Line 20 prints I WAS SAVED.")
    (wrong "Nothing" "Did you type LOAD MYSAVE before RUN? NEW empties BASIC, and LOAD brings the program back.")
    (hint "The REM line is skipped."))))
```

So: plan a program as small parts in order, label the parts with REM comments, and SAVE your work often.

# Lecture

## Small parts

Soon you will make a program of your own. It could be a quiz, or a drawing.

A big job can feel hard. So you break it into small parts. Each small part is easy.

Think of cleaning a messy room. You do not do it all at once. First the toys, then the books, then the clothes.

```figure
(still
  (frame 100 30 120 50 'ink 2)
  (text 160 60 "a big job" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (arrow 130 82 70 118 'ink 1.5)
    (arrow 160 82 160 118 'ink 1.5)
    (arrow 190 82 250 118 'ink 1.5)
    (frame 30 120 80 36 'ink 1.5)
    (frame 120 120 80 36 'ink 1.5)
    (frame 210 120 80 36 'ink 1.5)))
(if (= (said) 1)
  (begin
    (text 70 143 "part 1" 'centre 'small)
    (text 160 143 "part 2" 'centre 'small)
    (text 250 143 "part 3" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 70 143 "toys" 'centre 'small)
    (text 160 143 "books" 'centre 'small)
    (text 250 143 "clothes" 'centre 'small)
    (text 160 200 "one part at a time" 'centre 'body 'bold)))
```

---

## A plan, in order

Before you type, write the parts as a list, in order. That list is your plan.

Here is a plan for a quiz with three questions. First, set the score to 0.

Next, ask question one, check the answer, and add to the score. Do the same for questions two and three.

Last, show the score. Five parts, and each one is small.

```figure
(still (text 160 24 "Plan: a quiz" 'centre 'body 'bold))
(if (>= (said) 1) (text 30 60 "1  Set the score to 0." 'small))
(if (>= (said) 2)
  (begin
    (text 30 90 "2  Ask question 1, check, add." 'small)
    (text 30 120 "3  Ask question 2, check, add." 'small)
    (text 30 150 "4  Ask question 3, check, add." 'small)))
(if (>= (said) 3)
  (begin
    (text 30 180 "5  Show the score." 'small)
    (text 160 222 "5 small parts" 'centre 'body 'bold)))
```

---

## Test each part

Now do one part at a time. When a part is done, run it. Does it work?

Why test each part? Think about finding a mistake. In five lines, it is quick to find. In fifty lines, it is much harder.

So you test a small part, fix it, and then go on to the next.

```figure
(define parts '("score = 0" "question 1" "question 2" "question 3" "show score"))
(define k (if (>= (said) 2) (min 5 (floor (/ (seconds) 1.2))) 0))
(for-range 0 5
  (lambda (i)
    (frame 40 (+ 20 (* 32 i)) 140 26 'ink (if (= i k) 2.5 1))
    (text 50 (+ 38 (* 32 i)) (cs1-nth parts i) 'small)
    (if (< i k) (text 200 (+ 38 (* 32 i)) "works" 'small 'bold))))
(if (= (said) 1) (text 250 100 "5 lines: quick" 'centre 'small))
(if (= (said) 1) (text 250 130 "50 lines: hard" 'centre 'small))
(if (>= (said) 2) (text 160 196 "test, fix, go on" 'centre 'body 'bold))
```

---

## Notes for people

A program can hold notes for people to read. In BASIC, a note starts with REM. It is called a comment.

REM is short for remark. You can write anything after it.

Comments say what each part does, and who wrote the program. They help you read it later. They help other people too.

```figure
(still
  (text 20 44 "10 REM A NUMBER QUIZ, BY SAM" 'small 'bold)
  (text 20 68 "20 S = 0" 'small)
  (text 20 92 "30 REM QUESTION 1" 'small 'bold)
  (text 20 116 "40 INPUT \"3 * 4\"; A" 'small))
(if (>= (said) 1) (text 160 170 "REM: a remark, a note" 'centre 'body))
(if (>= (said) 2) (text 160 206 "what it does, who wrote it" 'centre 'body 'bold))
```

---

## The computer skips it

When the program runs, the computer skips every REM line. It does not print the note.

Some people think REM shows words on the screen. It does not. Only PRINT does that.

```figure
(still
  (text 34 44 "10 REM A NUMBER QUIZ, BY SAM" 'small)
  (text 34 68 "20 S = 0" 'small)
  (text 34 92 "30 REM QUESTION 1" 'small)
  (text 34 116 "40 INPUT \"3 * 4\"; A" 'small))
(define k (modulo (floor (seconds)) 2))
(define at (if (= k 0) 1 3))
(arrow 6 (- (+ 44 (* 24 at)) 5) 28 (- (+ 44 (* 24 at)) 5) 'ink 2)
(text 160 160 "runs line 20, then line 40" 'centre 'body)
(if (>= (said) 1) (text 160 200 "REM never prints" 'centre 'body 'bold))
```

---

## Saving your program

You want to keep your program for another day. So you save it to a file.

Type SAVE and a name, like SAVE QUIZ. Like RUN, SAVE has no line number.

A name can have up to 8 letters and digits.

```figure
(still
  (frame 30 60 100 80 'ink 2)
  (text 80 54 "BASIC" 'centre 'small 'bold)
  (text 40 84 "10 REM QUIZ" 'small)
  (text 40 104 "20 S = 0" 'small)
  (text 40 124 "..." 'small))
(if (>= (said) 1)
  (begin
    (text 160 40 "SAVE QUIZ" 'centre 'body 'bold)
    (arrow 136 100 206 100 'ink 2)
    (poly '(212 70 262 70 276 84 276 134 212 134) 'paper)
    (path '(212 70 262 70 276 84 276 134 212 134 212 70) 'ink 2)
    (text 244 110 "QUIZ" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 196 "up to 8 letters and digits" 'centre 'body))
```

---

## Getting it back

Another day, BASIC starts empty. To get your program back, type LOAD QUIZ. DIR lists all the files you saved.

Be careful here. If you type SAVE QUIZ by mistake, the empty program is saved over your quiz! You want LOAD.

```figure
(still
  (frame 30 60 100 80 'ink 2)
  (text 80 54 "BASIC" 'centre 'small 'bold)
  (poly '(212 70 262 70 276 84 276 134 212 134) 'paper)
  (path '(212 70 262 70 276 84 276 134 212 134 212 70) 'ink 2)
  (text 244 110 "QUIZ" 'centre 'small 'bold))
(define f (clamp (/ (modulo (seconds) 3) 2) 0 1))
(text 160 40 "LOAD QUIZ" 'centre 'body 'bold)
(arrow 206 100 136 100 'ink 2)
(if (>= f 1)
  (begin
    (text 40 84 "10 REM QUIZ" 'small)
    (text 40 104 "20 S = 0" 'small)))
(if (>= (said) 1) (text 160 196 "SAVE now: an empty program over QUIZ!" 'centre 'small 'bold))
```

---

## Save often

Save each time a part works. SAVE with the same name puts the new program in place of the old one.

Then if you make a big mistake later, the parts that work are safe in the file.

```figure
(define parts '("score = 0" "question 1" "question 2"))
(define k (min 3 (floor (/ (seconds) 1.5))))
(for-range 0 3
  (lambda (i)
    (if (< i k)
        (begin
          (frame 30 (+ 30 (* 40 i)) 120 28 'ink 1.5)
          (text 40 (+ 49 (* 40 i)) (cs1-nth parts i) 'small)
          (text 170 (+ 49 (* 40 i)) "works: SAVE" 'small 'bold)))))
(if (>= (said) 1) (text 160 210 "the working parts stay safe" 'centre 'body))
```

---

## An example, slowly

Let's plan a drawing together: a house with a sun.

Part one: clear the screen, with CLS. Then test it.

Part two: draw the house, a box with a roof. Test it, and save.

Part three: draw the sun, with a circle. Test it, and save again. Each part gets a REM, so you know where it starts.

```figure
(still (cs1-screen))
(if (>= (said) 2)
  (begin
    (cs1-box 60 120 160 220)
    (cs1-line 60 120 110 70)
    (cs1-line 110 70 160 120)))
(if (>= (said) 3) (cs1-circle 260 50 25))
(if (= (said) 1) (text 160 222 "REM CLEAR" 'centre 'body))
(if (= (said) 2) (text 160 222 "REM HOUSE" 'centre 'body))
(if (>= (said) 3) (text 160 222 "REM SUN" 'centre 'body))
```

---

## In short

Plan a big program as small parts, in order. Do one part at a time, and test each one.

Label each part with a REM comment. The computer skips it. It is for people.

SAVE your work often, and LOAD it to get it back.

```figure
(still (text 160 50 "plan: small parts, in order" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 100 "REM: notes for people" 'centre 'body))
(if (>= (said) 2) (text 160 150 "SAVE often, LOAD to get it back" 'centre 'body))
```
