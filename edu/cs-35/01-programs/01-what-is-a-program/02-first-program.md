# Your first program

```lesson
(objective "Type a program of numbered PRINT lines into BASIC and run it.")
(standards "1B-AP-10")
(minutes 20)
(keywords "BASIC" "line number" "run (a program)")
```

In this lesson you write your first program and make the computer
follow it.

You write a program in a language the computer knows. **BASIC** is a
language for writing programs. It is old and simple, and good for
learning.

Your computer has a BASIC computer of its own, in a window. Open it
from the dock: it is in the Tools group. It shows its name, and then
it waits for you.

```try
(try (app "basic")
  (task "Open BASIC. Read what it shows under its name. Then come back to this lesson.")
  (check (text
    (ask "BASIC shows its name, then one short word. What is the word?")
    (accept "READY") (accept "READY.")
    (hint "It means BASIC is waiting for you.")
    (hint "It starts with R: R....."))))
```

```sources
(source "docs/basic_app.md, the start of the page")
(source "sw/data/wm.cfg: basic is in the Tools group")
```

---

## A line of a program

Type this line into BASIC, then press Enter:

```basic
10 PRINT "HELLO"
```

The 10 at the start is the **line number**. Every line of a program
starts with one. BASIC keeps the line and waits for the next one.

`PRINT` is an instruction. It tells the computer to show the words in
the quotes on the screen.

You can type small letters: `print` works too.

```check
(choice
  (ask "In the line 20 PRINT \"CAT\", which part is the line number?")
  (right "20")
  (wrong "PRINT"
    "PRINT is the instruction: it says what to do. The line number is the number at the start.")
  (wrong "CAT"
    "CAT is the word the line will show on the screen. The line number comes first, before PRINT.")
  (hint "Look at the very start of the line."))
```

---

## Running the program

Typing a line does not do it yet. The computer only keeps it.

To **run** a program is to make the computer follow its instructions.
Type `RUN` and press Enter. RUN has no line number.

This program has 3 lines:

```basic
10 PRINT "HELLO"
20 PRINT "I AM A PROGRAM"
30 PRINT "GOODBYE"
```

When you run it, the screen shows:

```figure
(cs1-shows '("HELLO" "I AM A PROGRAM" "GOODBYE"))
(caption "What RUN shows")
```

```check
(choice
  (ask "You typed 10 PRINT \"HELLO\" and pressed Enter. Nothing is printed yet. Why?")
  (right "The computer keeps the line, and does it only when you type RUN")
  (wrong "The line is wrong"
    "The line is fine. A line with a line number is kept for later. RUN makes the computer follow it.")
  (wrong "You must press Enter again"
    "Pressing Enter once is enough to keep the line. To follow the program, type RUN.")
  (hint "What do you type to make the computer follow the program?"))
```

---

## Try it

```try
(try (app "basic")
  (task "In BASIC, type the 3 lines above, pressing Enter after each one. Then type RUN and press Enter. Come back when you have seen what it shows.")
  (check (number
    (ask "How many lines did the program print?")
    (answer 3)
    (wrong-if 1 "Each PRINT line prints one line. Did you type all 3 lines before RUN?")
    (hint "Count the PRINT lines in the program."))))
```

```sources
(source "Machdyne BASIC 1 reference (sw/ext/basic/docs/basic1.md), sections 1, 5 and 9")
```

---

## Smallest number first

The computer runs the lines in order of their line numbers, smallest
first. Line 10 runs, then line 20, then line 30.

People often number lines in tens: 10, 20, 30. You see why in a later
lesson.

A line with no line number is not kept. `PRINT "HI"` alone, with no
number, makes BASIC say SYNTAX ERROR.

```check
(choice
  (ask "A program has lines 20 PRINT \"B\" and 10 PRINT \"A\". You run it. What is printed first?")
  (right "A")
  (wrong "B"
    "Line 20 is above in the list, but lines run in order of their numbers. 10 is smaller than 20, so line 10 runs first.")
  (wrong "Nothing: the lines are in the wrong order"
    "The order you type the lines in does not matter. The computer sorts them by line number.")
  (hint "Which line number is smaller?"))
```

```sources
(source "Machdyne BASIC 1 reference (sw/ext/basic/docs/basic1.md), section 1")
```

---

## Worked example

```example
(example
  (problem "Write a program that prints MY NAME on one line and then IS SAM on the next.")
  (step "Each line printed needs its own PRINT line.")
  (step "The first: 10 PRINT \"MY NAME\".")
  (step "The second, with a bigger number: 20 PRINT \"IS SAM\".")
  (step "Type RUN to see it.")
  (answer "10 PRINT \"MY NAME\" and 20 PRINT \"IS SAM\""))
```

```example
(example
  (problem "Write a program that prints RED, then GREEN, then BLUE, each on its own line.")
  (step "10 PRINT \"RED\"")
  (step "20 PRINT \"GREEN\"")
  (step (choice (ask "What is the last line?")
    (right "30 PRINT \"BLUE\"")
    (wrong "5 PRINT \"BLUE\"" "Line 5 has the smallest number, so it would run first. BLUE must come last.")
    (wrong "30 \"BLUE\"" "Without PRINT, the computer is not told what to do with BLUE.")))
  (answer "10 PRINT \"RED\", 20 PRINT \"GREEN\", 30 PRINT \"BLUE\""))
```

---

## Practice

```check
(number
  (ask "A program has 4 lines, and each one is a PRINT line. How many lines does it print when you run it?")
  (answer 4)
  (hint "Each PRINT line prints one line."))
```

```check
(choice
  (ask "What do you type to make the computer follow your program?")
  (right "RUN")
  (wrong "PRINT"
    "PRINT is an instruction inside a program. RUN starts the whole program.")
  (wrong "Nothing: it follows each line when you press Enter"
    "A line with a line number is only kept. The computer follows the program when you type RUN.")
  (hint "It is a short word with no line number."))
```

---

```check
(choice
  (ask "A program is 30 PRINT \"GO\", 10 PRINT \"READY\", 20 PRINT \"SET\". What does it print, from top to bottom?")
  (right "READY, SET, GO")
  (wrong "GO, READY, SET"
    "That is the order the lines are written in. The computer runs them in order of their numbers: 10, 20, 30.")
  (wrong "GO, SET, READY"
    "The biggest number does not go first. The smallest line number runs first.")
  (hint "Put the lines in order of their numbers: 10, 20, 30."))
```

So: a BASIC program is lines with line numbers, and RUN makes the computer follow them, smallest number first.

# Lecture

## A language for computers

You know that a computer follows a program. But you must write the program in a language the computer knows.

BASIC is one of those languages. It is old and simple. That makes it good for learning.

Your computer has a BASIC computer of its own, in a window. When it opens, it shows its name. Then it shows one short word: READY.

READY means BASIC is waiting for you to type.

```figure
(still
  (frame 38 12 244 160 'ink 1)
  (rect 38 12 244 20 'ink)
  (text 160 27 "BASIC" 'centre 'small 'bold 'paper))
(if (= (said) 0) (text 160 205 "a language the computer knows" 'centre 'body))
(if (= (said) 1) (text 160 205 "BASIC: old and simple" 'centre 'body 'bold))
(if (>= (said) 2) (text 50 56 "READY" 'body))
(if (and (>= (said) 3) (< (modulo (seconds) 1) 0.6)) (rect 50 64 9 14 'ink))
(if (>= (said) 3) (text 160 205 "waiting for you" 'centre 'body 'bold))
```

---

## A line of a program

Now type this line, and press Enter: 10 PRINT "HELLO".

The 10 at the start is the line number. Every line of a program starts with one.

PRINT is an instruction. It tells the computer to show the words in the quotes on the screen.

You can type small letters too. The word print in small letters works just as well.

```figure
(still (text 80 100 "10 PRINT \"HELLO\"" 'big 'bold))
(if (>= (said) 1)
  (begin
    (arrow 90 140 90 108 'ink 1.5)
    (text 90 156 "line number" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (arrow 135 50 135 80 'ink 1.5)
    (text 135 40 "instruction" 'centre 'small)
    (arrow 205 140 205 108 'ink 1.5)
    (text 205 156 "words to show" 'centre 'small)))
(if (>= (said) 3) (text 160 205 "print works too" 'centre 'body))
```

---

## Kept, not done

You press Enter. And nothing is printed. Is something wrong?

No! A line with a line number is not done right away. BASIC only keeps it. Then it waits for the next line.

It is like writing down a recipe. Writing it down does not cook the food yet.

```figure
(still
  (frame 38 12 244 110 'ink 1)
  (text 50 40 "10 PRINT \"HELLO\"" 'body))
(if (< (modulo (seconds) 1) 0.6) (rect 50 46 9 14 'ink))
(if (= (said) 0) (text 160 150 "nothing printed?" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 150 "BASIC keeps the line" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 190 "written down, not done yet" 'centre 'body))
```

---

## Running the program

To run a program is to make the computer follow its instructions.

So type RUN and press Enter. RUN has no line number. It is not a line of the program. It starts the program.

Now the computer does line 10. HELLO appears on the screen.

```figure
(still
  (frame 38 12 244 150 'ink 1)
  (text 50 40 "10 PRINT \"HELLO\"" 'body))
(if (>= (said) 1) (text 50 58 "RUN" 'body 'bold))
(if (>= (said) 2) (text 50 76 "HELLO" 'body))
(if (= (said) 0) (text 160 200 "run: follow the instructions" 'centre 'body))
(if (= (said) 1) (text 160 200 "RUN has no line number" 'centre 'body))
(if (>= (said) 2) (text 160 200 "line 10 is done" 'centre 'body 'bold))
```

---

## Three lines

A program can have many lines. This one has three. Line 10 prints HELLO. Line 20 prints I AM A PROGRAM. Line 30 prints GOODBYE.

Type all three lines, and press Enter after each one. Then type RUN.

The screen shows three lines: HELLO, I AM A PROGRAM, and GOODBYE. Each PRINT line prints one line.

```figure
(still
  (text 40 34 "10 PRINT \"HELLO\"" 'body)
  (text 40 52 "20 PRINT \"I AM A PROGRAM\"" 'body)
  (text 40 70 "30 PRINT \"GOODBYE\"" 'body))
(if (>= (said) 1) (text 40 94 "RUN" 'body 'bold))
(if (>= (said) 2)
  (begin
    (frame 38 108 244 76 'ink 1)
    (text 50 132 "HELLO" 'body)
    (text 50 150 "I AM A PROGRAM" 'body)
    (text 50 168 "GOODBYE" 'body)
    (text 160 210 "3 PRINT lines, 3 lines printed" 'centre 'small 'bold)))
```

---

## Smallest number first

The computer runs the lines in order of their line numbers. The smallest number goes first.

Say you type the lines in a jumble. First you type line 30, which prints THREE. Then line 10, which prints ONE. Then line 20, which prints TWO.

BASIC sorts them for you. Line 10 runs first, then line 20, then line 30. The screen shows ONE, TWO, THREE.

People often number lines in tens: 10, 20, 30. You will find out why in a later lesson.

```figure
(still (text 160 212 "smallest line number first" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 24 40 "you typed" 'small 'bold)
    (text 24 64 "30 PRINT \"THREE\"" 'small)
    (text 24 84 "10 PRINT \"ONE\"" 'small)
    (text 24 104 "20 PRINT \"TWO\"" 'small)))
(if (>= (said) 2)
  (begin
    (text 180 40 "it runs" 'small 'bold)
    (text 180 64 "10 PRINT \"ONE\"" 'small)
    (text 180 84 "20 PRINT \"TWO\"" 'small)
    (text 180 104 "30 PRINT \"THREE\"" 'small)
    (text 160 146 "ONE   TWO   THREE" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 178 "count in tens: 10, 20, 30" 'centre 'small))
```

---

## A common mistake

Here is a mistake many people make. They type PRINT "HI" with no line number.

BASIC does not keep that line. It says SYNTAX ERROR. That means the line is not written the way BASIC needs.

Every line of your program needs a line number. RUN is different. It starts the program, so it has no number.

```figure
(still
  (frame 38 12 244 110 'ink 1)
  (text 50 40 "PRINT \"HI\"" 'body))
(if (= (said) 0) (text 160 150 "no line number!" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 150 "BASIC says: SYNTAX ERROR" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 60 180 "10 PRINT \"HI\"" 'body)
    (text 250 180 "kept" 'right 'body)
    (text 60 204 "RUN" 'body)
    (text 250 204 "starts it" 'right 'body)))
```

---

## An example, slowly

Let's write one together. It prints RED, then GREEN, then BLUE, each on its own line.

Each line printed needs its own PRINT line. The first one is 10 PRINT "RED".

The next one gets a bigger number: 20 PRINT "GREEN".

The last one is 30 PRINT "BLUE". If you gave it line 5, BLUE would come first!

Now type RUN. Three colors appear, in order.

```figure
(still (text 160 212 "RED, then GREEN, then BLUE" 'centre 'body))
(if (>= (said) 1) (text 40 40 "10 PRINT \"RED\"" 'body))
(if (>= (said) 2) (text 40 58 "20 PRINT \"GREEN\"" 'body))
(if (>= (said) 3)
  (begin
    (text 40 76 "30 PRINT \"BLUE\"" 'body)
    (text 280 76 "not 5!" 'right 'small 'bold)))
(if (>= (said) 4)
  (begin
    (text 40 100 "RUN" 'body 'bold)
    (frame 38 110 244 76 'ink 1)
    (text 50 134 "RED" 'body)
    (text 50 152 "GREEN" 'body)
    (text 50 170 "BLUE" 'body)))
```

---

## In short

BASIC is a language for writing programs.

Every line of a program starts with a line number. RUN makes the computer follow the lines, smallest number first.

Next, you will type your first program yourself.

```figure
(still
  (text 160 50 "BASIC" 'centre 'big 'bold)
  (text 160 74 "a language for programs" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 120 "10 PRINT \"HELLO\"" 'centre 'body)
    (text 160 144 "a line number on every line" 'centre 'small)
    (text 160 180 "RUN: smallest number first" 'centre 'body 'bold)))
```
