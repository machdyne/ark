# If ... then

```lesson
(objective "Make a step happen only when a condition is true, with IF ... THEN.")
(standards "1B-AP-10")
(minutes 20)
(keywords "condition (in a program)")
```

In this lesson your program makes a choice.

So far, every line of a program ran every time. With IF, a program can
choose: do this step, or skip it.

```basic
10 INPUT "PICK A NUMBER"; N
20 IF N = 7 THEN PRINT "LUCKY 7!"
30 PRINT "THANKS"
```

`N = 7` is a **condition**: a question about the values that is either
true or false. If it is true, the part after THEN runs. If it is false,
the computer skips it and goes on to the next line.

```figure
(cs1-shows '("PICK A NUMBER? 7" "LUCKY 7!" "THANKS"))
(caption "The user typed 7")
```

```check
(choice
  (ask "You run this program and type 3. What does it show after PICK A NUMBER? 3?")
  (right "Only THANKS")
  (wrong "LUCKY 7! and THANKS"
    "The condition N = 7 is false when N is 3. So the PRINT after THEN is skipped.")
  (wrong "Nothing at all"
    "Only the part after THEN is skipped. Line 30 is not part of the IF, so it always runs.")
  (hint "Is 3 = 7 true or false?"))
```

```sources
(source "Machdyne BASIC 1 reference (sw/ext/basic/docs/basic1.md), section 5: IF")
(source "Timeless Computing (docs/tc.md), Thinking in Programs: Control Flow")
```

---

## True or false

A condition is always true or false, never in between.

| N is | N = 7 is | LUCKY 7! is |
|---|---|---|
| 7 | true | shown |
| 3 | false | skipped |
| 70 | false | skipped |

```check
(choice
  (ask "N holds 10. Is the condition N = 10 true or false?")
  (right "True")
  (wrong "False"
    "N holds 10, and 10 = 10. So the condition is true.")
  (hint "Put 10 in place of N."))
```

---

## Only the IF line

IF decides only about the rest of its own line. The next line runs
anyway.

```basic
10 INPUT "HOW MANY PETS"; P
20 IF P = 0 THEN PRINT "NO PETS"
30 PRINT "PETS ARE FUN"
```

```check
(number
  (ask "You type 0. How many lines does the program print after the question?")
  (answer 2)
  (explain "P = 0 is true, so line 20 prints NO PETS. Line 30 always prints PETS ARE FUN.")
  (wrong-if 1 "Line 30 always runs too. And P = 0 is true here, so line 20 prints as well.")
  (hint "Line 20 prints when P is 0. Line 30 prints every time."))
```

---

## Worked example

```example
(example
  (problem "Write a program that asks for a number and says WOW if it is 100.")
  (step "Ask: 10 INPUT \"NUMBER\"; N.")
  (step "The condition is N = 100.")
  (step "20 IF N = 100 THEN PRINT \"WOW\"")
  (answer "10 INPUT \"NUMBER\"; N, 20 IF N = 100 THEN PRINT \"WOW\""))
```

```example
(example
  (problem "Write a line that prints ZERO only when Z is 0.")
  (step "The condition is Z = 0.")
  (step (choice (ask "Which line is it?")
    (right "IF Z = 0 THEN PRINT \"ZERO\"")
    (wrong "PRINT \"ZERO\"" "This line prints ZERO every time. An IF makes it happen only when Z is 0.")
    (wrong "IF Z = 0 THEN Z = 0" "This sets Z but prints nothing. The step after THEN must be the PRINT.")))
  (answer "IF Z = 0 THEN PRINT \"ZERO\""))
```

---

## Practice

```check
(choice
  (ask "10 A = 5, 20 IF A = 5 THEN PRINT \"FIVE\", 30 PRINT \"DONE\". What does it show?")
  (right "FIVE, then DONE")
  (wrong "Only DONE"
    "A holds 5, so A = 5 is true and FIVE is printed.")
  (wrong "Only FIVE"
    "Line 30 is not part of the IF, so DONE is printed too.")
  (hint "Is A = 5 true?"))
```

```check
(choice
  (ask "What is a condition?")
  (right "A question about values that is true or false")
  (wrong "A line that always runs"
    "A condition decides whether a step runs. It is true or false.")
  (wrong "The number of times a loop runs"
    "That is what FOR ... TO says. A condition is true or false, and IF uses it to choose.")
  (hint "IF looks at it to decide."))
```

---

```try
(try (app "basic")
  (task "In BASIC, type NEW. Type the LUCKY 7 program above. Run it 2 times: type 7 the first time and 8 the second time. Come back.")
  (check (choice
    (ask "When you typed 8, what did it show?")
    (right "Only THANKS")
    (wrong "LUCKY 7! and THANKS" "8 = 7 is false, so LUCKY 7! is skipped. Check line 20.")
    (hint "Is 8 = 7 true?"))))
```

So: IF ... THEN runs the rest of its line only when the condition is true.

# Lecture

## Making a choice

So far, every line of a program ran every time. First line ten, then line twenty, then line thirty.

Now your program can make a choice. With IF, it can do a step, or skip it.

```figure
(still
  (frame 110 30 100 30 'ink 1.5)
  (text 160 50 "line 10" 'centre 'body)
  (frame 110 90 100 30 'ink 1.5)
  (text 160 110 "line 20" 'centre 'body)
  (frame 110 150 100 30 'ink 1.5)
  (text 160 170 "line 30" 'centre 'body))
(define t (modulo (seconds) 6))
(define skip (and (>= (said) 1) (>= t 3)))
(define u (clamp (/ (modulo t 3) 2.5) 0 1))
(define (along pts u)
  (if (or (null? (cddr (cddr pts))) (<= u 1))
      (list (lerp (car pts) (caddr pts) (clamp u 0 1)) (lerp (cadr pts) (cadddr pts) (clamp u 0 1)))
      (along (cddr pts) (- u 1))))
(define p (if skip (along '(210 45 250 45 250 165 210 165) (* 3 u)) (list 100 (lerp 45 165 u))))
(if skip (path '(210 45 250 45 250 165 212 165) 'ink 1.5))
(circle (car p) (cadr p) 6 'warm)
(if (>= (said) 1) (text 160 222 "IF: do it, or skip it" 'centre 'body 'bold))
```

---

## The lucky seven program

Here is a short program. Line ten asks you to pick a number. INPUT puts the number you type into the variable N.

Line twenty says: IF N equals 7 THEN PRINT LUCKY 7.

Line thirty prints THANKS.

```figure
(text 16 50 "10 INPUT \"PICK A NUMBER\"; N" 'small)
(if (>= (said) 1) (text 16 80 "20 IF N = 7 THEN PRINT \"LUCKY 7!\"" 'small 'bold))
(if (>= (said) 2) (text 16 110 "30 PRINT \"THANKS\"" 'small))
(if (= (said) 0) (text 160 170 "you type a number: it goes in N" 'centre 'small))
```

---

## A condition

The part N equals 7 is called a condition. It is a question about values. Is N 7?

A condition is either true or false. If it is true, the part after THEN runs.

Say you type 7. The condition is true. So you see LUCKY 7, and then THANKS.

```figure
(define (along pts u)
  (if (or (null? (cddr (cddr pts))) (<= u 1))
      (list (lerp (car pts) (caddr pts) (clamp u 0 1)) (lerp (cadr pts) (cadddr pts) (clamp u 0 1)))
      (along (cddr pts) (- u 1))))
(still
  (frame 110 20 100 30 'ink 2)
  (text 160 40 "N = 7 ?" 'centre 'body 'bold)
  (arrow 160 50 160 88 'ink 1.5)
  (text 168 74 "true" 'small)
  (frame 90 90 140 30 'ink 1.5)
  (text 160 110 "PRINT LUCKY 7!" 'centre 'small)
  (arrow 160 120 160 168 'ink 1.5)
  (path '(210 35 270 35 270 150) 'ink 1.5)
  (arrow 270 150 164 150 'ink 1.5)
  (text 276 100 "false" 'small)
  (frame 100 170 120 30 'ink 1.5)
  (text 160 190 "PRINT THANKS" 'centre 'small))
(define p (along '(160 50 160 90 160 120 160 170) (* 3 (clamp (/ (modulo (seconds) 4) 3) 0 1))))
(if (>= (said) 2)
  (begin
    (text 40 40 "N is 7" 'centre 'body)
    (circle (car p) (cadr p) 6 'warm)
    (text 160 228 "LUCKY 7!, then THANKS" 'centre 'small 'bold)))
```

---

## When it is false

Now run it again, and type 3. Is 3 equal to 7? No. So the condition is false.

The computer skips the part after THEN. It goes on to the next line.

So you see only THANKS.

```figure
(define (along pts u)
  (if (or (null? (cddr (cddr pts))) (<= u 1))
      (list (lerp (car pts) (caddr pts) (clamp u 0 1)) (lerp (cadr pts) (cadddr pts) (clamp u 0 1)))
      (along (cddr pts) (- u 1))))
(still
  (frame 110 20 100 30 'ink 2)
  (text 160 40 "N = 7 ?" 'centre 'body 'bold)
  (arrow 160 50 160 88 'ink 1.5)
  (text 168 74 "true" 'small)
  (frame 90 90 140 30 'ink 1.5)
  (text 160 110 "PRINT LUCKY 7!" 'centre 'small)
  (arrow 160 120 160 168 'ink 1.5)
  (path '(210 35 270 35 270 150) 'ink 1.5)
  (arrow 270 150 164 150 'ink 1.5)
  (text 276 100 "false" 'small)
  (frame 100 170 120 30 'ink 1.5)
  (text 160 190 "PRINT THANKS" 'centre 'small)
  (text 40 40 "N is 3" 'centre 'body))
(define p (along '(210 35 270 35 270 150 160 150 160 170)
                 (if (>= (said) 1) (* 4 (clamp (/ (modulo (seconds) 4) 3) 0 1)) 0)))
(if (>= (said) 1) (circle (car p) (cadr p) 6 'warm))
(if (>= (said) 2) (text 160 228 "only THANKS" 'centre 'body 'bold))
```

---

## Never in between

A condition is always true or false. It is never a little bit true.

If N is 7, then N equals 7 is true. LUCKY 7 is shown.

If N is 3, it is false. If N is 70, it is false too. Close to 7 is not enough. Having a 7 in it is not enough either.

```figure
(still
  (text 60 40 "N is" 'centre 'body 'bold)
  (text 160 40 "N = 7 is" 'centre 'body 'bold)
  (text 260 40 "LUCKY 7!" 'centre 'body 'bold)
  (line 20 50 300 50 'ink 1))
(if (>= (said) 1)
  (begin
    (text 60 80 "7" 'centre 'big)
    (text 160 80 "true" 'centre 'body 'bold)
    (text 260 80 "shown" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (text 60 120 "3" 'centre 'big)
    (text 160 120 "false" 'centre 'body)
    (text 260 120 "skipped" 'centre 'body)
    (text 60 160 "70" 'centre 'big)
    (text 160 160 "false" 'centre 'body)
    (text 260 160 "skipped" 'centre 'body)
    (text 160 210 "true or false, nothing else" 'centre 'small 'bold)))
```

---

## Only its own line

IF decides only about the rest of its own line. The next line runs anyway.

Here is another program. It asks how many pets you have. If P equals 0, it prints NO PETS.

Line thirty, PETS ARE FUN, has no IF. So it prints every time, whatever you type.

```figure
(still
  (text 16 34 "10 INPUT \"HOW MANY PETS\"; P" 'small)
  (text 16 56 "20 IF P = 0 THEN PRINT \"NO PETS\"" 'small)
  (text 16 78 "30 PRINT \"PETS ARE FUN\"" 'small))
(if (>= (said) 1)
  (begin
    (text 85 110 "you type 0" 'centre 'small 'bold)
    (frame 16 118 138 60 'ink 1)
    (text 24 140 "NO PETS" 'small)))
(if (>= (said) 2)
  (begin
    (text 24 160 "PETS ARE FUN" 'small)
    (text 235 110 "you type 2" 'centre 'small 'bold)
    (frame 166 118 138 60 'ink 1)
    (text 174 140 "PETS ARE FUN" 'small)
    (text 160 214 "line 30 runs every time" 'centre 'body 'bold)))
```

---

## Two jobs for one sign

Look closely at the equals sign. In BASIC it has two jobs.

On its own line, A equals 5 puts 5 into A. It changes A.

After IF, N equals 7 does not change N. It only asks a question: is N 7 right now?

```figure
(still (text 160 40 "=" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 80 90 "10 A = 5" 'centre 'body)
    (text 80 120 "puts 5 in A" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 240 90 "IF N = 7" 'centre 'body)
    (text 240 120 "asks: is N 7?" 'centre 'small 'bold)
    (text 160 190 "N stays as it is" 'centre 'body)))
```

---

## An example, slowly

Let's write one together. The program should ask for a number. It should say TEN only when the number is 10.

First, ask for the number. Line ten is INPUT, and the number goes into N.

The condition is N equals 10.

So line twenty is: IF N equals 10 THEN PRINT TEN. Type 10, and you see TEN. Type 9, and TEN is skipped.

```figure
(if (= (said) 0) (text 160 60 "say TEN only when N is 10" 'centre 'body 'bold))
(if (>= (said) 1) (text 16 50 "10 INPUT \"NUMBER\"; N" 'small))
(if (= (said) 2) (text 160 110 "N = 10" 'centre 'big 'bold))
(if (>= (said) 3)
  (begin
    (text 16 76 "20 IF N = 10 THEN PRINT \"TEN\"" 'small 'bold)
    (text 85 130 "type 10" 'centre 'small 'bold)
    (frame 16 138 138 50 'ink 1)
    (text 24 166 "TEN" 'small)
    (text 235 130 "type 9" 'centre 'small 'bold)
    (frame 166 138 138 50 'ink 1)
    (text 174 166 "(skipped)" 'small)))
```

---

## Choices everywhere

Programs make choices like this all the time.

In a game, the program keeps asking: is the ball touching the wall? When that is true, the ball bounces back.

```figure
(still
  (rect 30 60 8 100 'ink)
  (rect 282 60 8 100 'ink))
(define t (modulo (seconds) 4))
(define x (if (< t 2) (+ 48 (* 112 t)) (- 272 (* 112 (- t 2)))))
(circle x 110 10 'warm)
(if (>= (said) 1)
  (begin
    (text 160 196 "IF it touches a wall" 'centre 'body)
    (text 160 218 "THEN it bounces" 'centre 'body 'bold)))
```

---

## In short

A condition is a question about values. It is true or false.

IF runs the rest of its line only when the condition is true. When it is false, that part is skipped.

The next line runs either way.

```figure
(still (text 160 50 "IF condition THEN step" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 100 "true: the step runs" 'centre 'body)
    (text 160 130 "false: it is skipped" 'centre 'body)))
(if (>= (said) 2) (text 160 190 "the next line runs anyway" 'centre 'body 'bold))
```
