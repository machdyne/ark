# Errors and debugging

```lesson
(objective "Tell syntax, run-time and logic errors apart and use a systematic method to find a bug.")
(standards "3A-CS-03")
(minutes 20)
(keywords "bug" "syntax error" "run-time error" "logic error" "debugging")
```

Almost every program has mistakes when it is first written, and knowing
what kind a mistake is tells you where to look for it.

A mistake in a program is a **bug**. Bugs come in three kinds. The
first is a **syntax error**: the source code is not valid in its
language, like a sentence with its words in the wrong order. The
compiler finds these, before the program runs. Here a semicolon is
missing:

```c
total = price * count
```

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Thinking in Programs: Mistakes")
```

```check
(choice
  (ask "When is a syntax error found?")
  (right "When the source code is compiled, before the program runs")
  (wrong "Only when that line runs"
    "The compiler must understand every line to translate it, so it stops at invalid source before anything runs.")
  (wrong "Never: the program just gives wrong answers"
    "That is another kind of bug. A syntax error cannot get past the compiler.")
  (hint "Who reads the source code first?"))
```

---

## Run-time and logic errors

A **run-time error** happens while the program runs: it is valid, but
it tries something impossible, such as dividing by zero or reading past
the end of a list.

A **logic error** is the worst kind: the program runs without complaint
and gives the wrong answer. Nothing reports it. Here the programmer
meant the average of two numbers:

```c
avg = a + b / 2;
```

Division comes before addition, so this is `a + (b / 2)`.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Thinking in Programs: Mistakes")
```

```check
(number
  (ask "With a = 4 and b = 8, what does avg = a + b / 2; give?")
  (answer 8) (from "4 + 8 / 2")
  (wrong-if 6 "6 is the average the programmer wanted. The division happens first: 8 / 2 is 4, then 4 + 4.")
  (hint "Divide first: b / 2, then add a."))
```

---

## Which kind?

```check
(choice
  (ask "A program computes a price with tax, compiles and runs, but every price is 10 cents too low. What kind of bug is it?")
  (right "A logic error")
  (wrong "A syntax error"
    "It compiled, so the source is valid. The program runs and quietly gives a wrong answer.")
  (wrong "A run-time error"
    "Nothing impossible happened and nothing stopped. The answers are simply wrong.")
  (hint "Did anything report a problem?"))
```

```check
(choice
  (ask "A program stops with an error report when it divides by a number the user typed as 0. What kind of bug is it?")
  (right "A run-time error")
  (wrong "A syntax error"
    "The source compiled. The problem only appears while it runs, with that input.")
  (wrong "A logic error"
    "A logic error gives a wrong answer silently. Here something impossible was tried, and it was reported.")
  (hint "When did the trouble show?"))
```

---

## How zcc reports a mistake

zcc writes each error as `file:line:column: error: text`, which most
editors can read. It stops at the first error. A one-pass compiler that
went on after a mistake would have lost its place, and every report
after the first would be made up. One true report is better than
twenty that look right.

```text
hello.c:7:1: error: ...
```

(The text after `error:` says what is wrong.)

```sources
(source "Zeitlos docs: zcc.md, Diagnostics")
```

```check
(number
  (ask "zcc reports  prog.c:12:5: error: ...  On which line of prog.c is the problem?")
  (answer 12)
  (wrong-if 5 "5 is the column: the position along the line. The line number comes first.")
  (hint "file:line:column."))
```

---

## Debugging

Finding and fixing bugs is **debugging**. The method matters more than
the tools:

1. **Reproduce** the bug, so you can make it happen on purpose.
2. **Observe** instead of guessing: print values, compare them with
   what you expected.
3. **Narrow the search**: find the earliest point where a value is
   wrong. Halving the search each time finds it quickly.
4. **Fix the cause**, not the symptom, then check that the bug is gone
   and nothing else broke.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Thinking in Programs: Mistakes")
```

```example
(example
  (problem "A program reads 100 prices, adds tax and prints a total. The total is wrong.")
  (step "Reproduce: run it with the same 100 prices; the total is wrong every time.")
  (step "Observe and narrow: print the total after 50 prices. It is already wrong, so the bug is in the first half.")
  (step "Print after 25: right. So the bug is between price 26 and price 50.")
  (step "Check next halfway between them, after about 37 prices, and keep halving.")
  (answer "Keep halving until one price is found; then fix its cause."))
```

```check
(choice
  (ask "The total is right after 50 prices and wrong after 100. What should you check next?")
  (right "The total after 75 prices, halfway between 50 and 100")
  (wrong "Rewrite the whole program" "That fixes nothing you understand, and may add new bugs. Keep halving: the search is down to 50 prices.")
  (wrong "The total after 100 prices again" "You know that one is wrong. The question is where it first goes wrong, between 51 and 100.")
  (hint "Halve what is left."))
```

```check
(number
  (ask "Halving each time, how many checks find the bad step among 64 steps?")
  (answer 6) (within 0.01) (from "log(64)/log(2)")
  (wrong-if 32 "32 is half of 64, after one check. Each check halves what is left: 64, 32, 16, 8, 4, 2, 1.")
  (wrong-if 64 "That is checking every step one by one. Halving needs far fewer.")
  (hint "64, 32, 16, 8, 4, 2, 1: count the halvings."))
```

---

## Practice

```check
(choice
  (ask "A bug happens only sometimes. What is the first step of the method?")
  (right "Find a way to make it happen every time")
  (wrong "Change the line you suspect and see if it goes away"
    "If you cannot make it happen on purpose, you cannot tell whether a change fixed it. Reproduce it first.")
  (wrong "Ignore it until it happens more often"
    "A bug that happens sometimes still has a cause. Finding when it happens is the start.")
  (hint "Step 1 of the method."))
```

So: syntax errors stop the compiler, run-time errors show up while the
program runs, logic errors stop nothing; you find them by reproducing, observing,
narrowing and fixing the cause.
