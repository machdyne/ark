# A quiz

```lesson
(objective "Build and test a number quiz that asks questions and keeps a score.")
(standards "1B-AP-09" "1B-AP-10" "1B-AP-15")
(minutes 30)
```

In this lesson you build a quiz, one part at a time, and test it.

This BASIC keeps only numbers. So every answer in your quiz is a
number: a sum, or a fact like the legs on a spider.

Part 1 sets the score, S, to 0. Part 2 is the first question:

```basic
10 REM A NUMBER QUIZ
20 S = 0
30 REM QUESTION 1
40 INPUT "3 * 4"; A
50 IF A = 12 THEN PRINT "RIGHT!": S = S + 1 ELSE PRINT "IT IS 12"
```

A colon, :, puts 2 instructions on one line. Here, after THEN, the
program prints RIGHT! and also adds 1 to the score.

```check
(choice
  (ask "The user types 12. What happens in line 50?")
  (right "It prints RIGHT! and S grows by 1")
  (wrong "It prints RIGHT! only"
    "After THEN there are 2 instructions, joined by a colon. Both run: PRINT and S = S + 1.")
  (wrong "It prints IT IS 12"
    "12 = 12 is true, so the THEN part runs. IT IS 12 is the ELSE part, for a wrong answer.")
  (hint "Is A = 12 true? What comes after THEN?"))
```

```sources
(source "Machdyne BASIC 1 reference (sw/ext/basic/docs/basic1.md), sections 1 (the colon) and 5 (IF ... THEN ... ELSE)")
```

---

## More questions

Each question is the same pattern: a REM, an INPUT, and an IF.

```basic
60 REM QUESTION 2
70 INPUT "10 - 7"; A
80 IF A = 3 THEN PRINT "RIGHT!": S = S + 1 ELSE PRINT "IT IS 3"
90 REM QUESTION 3
100 INPUT "LEGS ON A SPIDER"; A
110 IF A = 8 THEN PRINT "RIGHT!": S = S + 1 ELSE PRINT "IT IS 8"
120 PRINT "YOU GOT "; S; " OUT OF 3"
```

Every question can use A for the answer. Each IF checks A before the
next INPUT puts a new answer in it.

```check
(choice
  (ask "Why can all 3 questions use the same variable, A?")
  (right "Each answer is checked before the next question puts a new one in A")
  (wrong "Because A can hold 3 numbers at once"
    "A variable holds one number at a time. It works because each answer is checked before the next one comes.")
  (wrong "They cannot: it is a bug"
    "It is fine here. A is checked right after each INPUT, so no answer is lost before it is used.")
  (hint "When is each answer checked?"))
```

---

## Testing

To test a program, try it with input whose result you know. For a quiz,
try:

| Test | Answers | Score |
|---|---|---|
| all right | 12, 3, 8 | 3 |
| all wrong | 1, 2, 3 | 0 |
| mixed | 7, 3, 6 | 1 |

```figure
(cs1-shows '("3 * 4? 7" "IT IS 12" "10 - 7? 3" "RIGHT!" "LEGS ON A SPIDER? 6" "IT IS 8" "YOU GOT 1 OUT OF 3"))
(caption "The test with 7, 3 and 6")
```

```check
(number
  (ask "You test with the answers 12, 2 and 8. What score should the quiz show?")
  (answer 2) (from "1 + 0 + 1")
  (wrong-if 3 "10 - 7 is 3, not 2. So the second answer is wrong.")
  (hint "Check each answer: 3 * 4, 10 - 7, legs on a spider."))
```

---

## A bug in the quiz

Max wrote question 2 like this:

```basic
80 IF A = 3 THEN PRINT "RIGHT!" ELSE PRINT "IT IS 3"
```

He tests with 12, 3 and 8. The quiz says RIGHT! 3 times, but then
YOU GOT 2 OUT OF 3.

```check
(choice
  (ask "What is Max's bug?")
  (right "Line 80 does not add 1 to S for a right answer")
  (wrong "The answer to 10 - 7 is wrong"
    "10 - 7 is 3, and the quiz said RIGHT!. The problem is the score: S never grows in line 80.")
  (wrong "PRINT \"YOU GOT\" is in the wrong place"
    "The score line is fine. It shows S, and S is 1 too small.")
  (hint "Compare line 80 with line 50."))
```

---

## Worked example

```example
(example
  (problem "Add a question 4 to the quiz: How many days are in a week?")
  (step "Add a REM: 112 REM QUESTION 4.")
  (step "Ask: 114 INPUT \"DAYS IN A WEEK\"; A.")
  (step "Check: 116 IF A = 7 THEN PRINT \"RIGHT!\": S = S + 1 ELSE PRINT \"IT IS 7\".")
  (step "Change line 120 to say OUT OF 4.")
  (answer "Lines 112, 114 and 116, and OUT OF 4 in line 120"))
```

```example
(example
  (problem "Your quiz should say WELL DONE when the score is 3.")
  (step "The score is in S, after the last question.")
  (step (choice (ask "Which line do you add after line 120?")
    (right "130 IF S = 3 THEN PRINT \"WELL DONE\"")
    (wrong "130 PRINT \"WELL DONE\"" "This prints WELL DONE every time, even for a score of 0.")
    (wrong "15 IF S = 3 THEN PRINT \"WELL DONE\"" "Line 15 runs before any question, when S is still 0.")))
  (answer "130 IF S = 3 THEN PRINT \"WELL DONE\""))
```

---

## Practice

```check
(choice
  (ask "Why does line 20 set S = 0?")
  (right "The score must start at 0 before any question")
  (wrong "Because S must always be 0"
    "S changes: it grows by 1 for each right answer. It only starts at 0.")
  (wrong "To end the quiz"
    "S = 0 does not end anything. It sets the score at the start.")
  (hint "What is your score before you answer anything?"))
```

```try
(try (app "basic")
  (task "In BASIC, type NEW. Type the quiz from this lesson, lines 10 to 120. Run it 3 times, with the 3 tests in the table. Then change the questions to your own, and SAVE QUIZ. Come back.")
  (check (choice
    (ask "Your quiz passed the 3 tests. What does that tell you?")
    (right "It works for those answers; more tests could still find bugs")
    (wrong "It has no bugs at all"
      "Tests show it works for the answers you tried. Other answers could still find a bug, so more tests help.")
    (wrong "Nothing, tests do not help"
      "Tests do help: Max found his bug with a test.")
    (hint "Can 3 tests try every possible answer?"))))
```

So: a quiz asks with INPUT, checks with IF and adds to a score. Test it with answers whose score you know.

# Lecture

## Only numbers

Now you build a real program: a quiz. It asks questions and keeps a score.

This BASIC keeps only numbers. It cannot keep a word. So every answer in your quiz is a number.

That still gives you lots of questions. A sum, like 3 times 4. Or a fact, like the legs on a spider.

```figure
(still (text 160 50 "A NUMBER QUIZ" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 100 "every answer is a number" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 150 "3 * 4: 12" 'centre 'body 'bold)
    (text 160 176 "legs on a spider: 8" 'centre 'body 'bold)))
```

---

## The plan

In the last lesson, you planned a quiz in small parts. Set the score to 0. Ask three questions. Show the score.

Line ten is a REM with the quiz's name. Line twenty sets the score, S, to 0.

Why 0? Before you answer anything, you have no points yet. So the score starts at 0.

```figure
(still
  (text 30 36 "score = 0" 'small)
  (text 30 58 "question 1" 'small)
  (text 30 80 "question 2" 'small)
  (text 30 102 "question 3" 'small)
  (text 30 124 "show the score" 'small))
(if (>= (said) 1)
  (begin
    (text 30 160 "10 REM A NUMBER QUIZ" 'body)
    (text 30 182 "20 S = 0" 'body)
    (frame 230 40 60 46 'ink 2)
    (text 260 34 "S" 'centre 'big 'bold)
    (text 260 74 "0" 'centre 'big 'bold)))
(if (>= (said) 2) (text 250 110 "no points yet" 'centre 'small))
```

---

## Asking

Part two is the first question. Line forty says INPUT, then 3 times 4 in quotes, then a semicolon, then A.

When it runs, the screen shows 3 times 4, with a question mark. Then it waits.

The user types a number and presses Enter. That number goes into A.

```figure
(still (text 160 40 "40 INPUT \"3 * 4\"; A" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (frame 40 70 240 60 'ink 1.5)
    (text 52 104 (if (>= (said) 2) "3 * 4? 12" "3 * 4?") 'body)))
(if (and (= (said) 1) (< (modulo (seconds) 1) 0.6)) (rect 115 92 9 14 'ink))
(if (>= (said) 2)
  (begin
    (frame 130 160 60 40 'ink 2)
    (text 160 154 "A" 'centre 'big 'bold)
    (text 160 190 "12" 'centre 'big 'bold)))
```

---

## Checking

Line fifty checks the answer. IF A equals 12, THEN PRINT RIGHT!, colon, S equals S plus 1. ELSE PRINT IT IS 12.

A colon puts two instructions on one line. So when the answer is right, both run. The quiz prints RIGHT!, and the score grows by 1.

When the answer is wrong, the ELSE part runs instead. The quiz prints IT IS 12, and the score stays the same.

```figure
(still
  (text 20 40 "50 IF A = 12 THEN" 'body)
  (text 47 62 "PRINT \"RIGHT!\": S = S + 1" 'body)
  (text 47 84 "ELSE PRINT \"IT IS 12\"" 'body)
  (text 20 108 "(one line in BASIC)" 'small))
(if (>= (said) 1)
  (begin
    (arrow 200 122 179 68 'ink 1.5)
    (text 220 136 "colon: 2 instructions" 'centre 'small)
    (text 80 172 "right: RIGHT!" 'centre 'small 'bold)
    (text 80 192 "S grows by 1" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 240 172 "wrong: IT IS 12" 'centre 'small 'bold)
    (text 240 192 "S stays the same" 'centre 'small)))
```

---

## The same pattern

Each question is the same pattern: a REM, an INPUT, and an IF.

Question two asks 10 take away 7. Question three asks for the legs on a spider. Each one checks its answer, and adds 1 for a right one.

Every question puts its answer in A. That is fine. Each IF checks A before the next INPUT puts a new answer in it.

```figure
(still
  (for-range 0 3
    (lambda (i)
      (text (+ 60 (* 100 i)) 34 (string-append "question " (cs1-n (+ i 1))) 'centre 'small 'bold)
      (frame (+ 20 (* 100 i)) 42 80 84 'ink 1.5)
      (text (+ 60 (* 100 i)) 66 "REM" 'centre 'body)
      (text (+ 60 (* 100 i)) 90 "INPUT" 'centre 'body)
      (text (+ 60 (* 100 i)) 114 "IF" 'centre 'body))))
(if (>= (said) 1)
  (begin
    (text 60 150 "3 * 4" 'centre 'small)
    (text 160 150 "10 - 7" 'centre 'small)
    (text 260 150 "spider legs" 'centre 'small)
    (text 60 172 "12" 'centre 'body 'bold)
    (text 160 172 "3" 'centre 'body 'bold)
    (text 260 172 "8" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 205 "A is checked, then used again" 'centre 'small 'bold))
```

---

## The score

After the three questions, line one hundred twenty shows the score.

It prints YOU GOT, then the value of S, then OUT OF 3. The semicolons keep it all on one line.

If you got two right, it shows: YOU GOT 2 OUT OF 3.

```figure
(still (text 160 50 "120 PRINT \"YOU GOT \"; S; \" OUT OF 3\"" 'centre 'small 'bold))
(if (>= (said) 1) (text 160 90 "words, the value of S, words" 'centre 'small))
(if (>= (said) 2)
  (begin
    (frame 40 120 240 50 'ink 1.5)
    (text 52 150 "YOU GOT 2 OUT OF 3" 'body)))
```

---

## Testing

Now test your quiz. Try it with answers whose result you already know.

First, answer all three right: 12, 3 and 8. The score should be 3.

Then answer all three wrong: 1, 2 and 3. The score should be 0.

Then mix them: 7, 3 and 6. Only the 3 is right, so the score should be 1.

```figure
(still
  (text 50 40 "test" 'centre 'body 'bold)
  (text 160 40 "answers" 'centre 'body 'bold)
  (text 260 40 "score" 'centre 'body 'bold)
  (line 20 48 300 48 'ink 1.5))
(if (>= (said) 1)
  (begin
    (text 50 74 "all right" 'centre 'small)
    (text 160 74 "12, 3, 8" 'centre 'body)
    (text 260 74 "3" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 50 104 "all wrong" 'centre 'small)
    (text 160 104 "1, 2, 3" 'centre 'body)
    (text 260 104 "0" 'centre 'body 'bold)))
(if (>= (said) 3)
  (begin
    (text 50 134 "mixed" 'centre 'small)
    (text 160 134 "7, 3, 6" 'centre 'body)
    (text 260 134 "1" 'centre 'body 'bold)
    (text 160 190 "you know the score before you run it" 'centre 'small)))
```

---

## A bug in the quiz

Tests find bugs. Max wrote question two without S equals S plus 1.

Max tests with 12, 3 and 8. The quiz says RIGHT! three times. But then it says YOU GOT 2 OUT OF 3.

The test shows something is wrong. Compare line eighty with line fifty. The right answer to question two never adds to the score.

Passing tests does not prove a program has no bugs. But each test it passes makes you more sure.

```figure
(still
  (text 20 40 "80 IF A = 3 THEN" 'body)
  (text 47 62 "PRINT \"RIGHT!\"" 'body)
  (text 47 84 "ELSE PRINT \"IT IS 3\"" 'body))
(if (>= (said) 1)
  (begin
    (text 160 126 "RIGHT!   RIGHT!   RIGHT!" 'centre 'small)
    (text 160 152 "YOU GOT 2 OUT OF 3" 'centre 'body 'bold)))
(if (>= (said) 2) (text 190 62 "no S = S + 1!" 'small 'bold))
(if (>= (said) 3) (text 160 200 "more tests, more sure" 'centre 'body))
```

---

## An example, slowly

Let's add a fourth question together: how many days are in a week?

First, a REM: line one hundred twelve, REM QUESTION 4. Its number is between 110 and 120, so it comes before the score line.

Then ask: line one hundred fourteen, INPUT DAYS IN A WEEK, semicolon, A.

Then check: line one hundred sixteen. IF A equals 7, THEN PRINT RIGHT! and add 1 to S. ELSE PRINT IT IS 7.

Last, change line one hundred twenty to say OUT OF 4.

```figure
(if (= (said) 0) (text 160 100 "days in a week?" 'centre 'big 'bold))
(if (>= (said) 1) (text 20 40 "112 REM QUESTION 4" 'small))
(if (= (said) 1) (text 160 205 "between 110 and 120" 'centre 'small 'bold))
(if (>= (said) 2) (text 20 62 "114 INPUT \"DAYS IN A WEEK\"; A" 'small))
(if (>= (said) 3)
  (begin
    (text 20 84 "116 IF A = 7 THEN" 'small)
    (text 54 104 "PRINT \"RIGHT!\": S = S + 1" 'small)
    (text 54 124 "ELSE PRINT \"IT IS 7\"" 'small)))
(if (>= (said) 4)
  (begin
    (text 20 160 "120 PRINT \"YOU GOT \"; S; \" OUT OF 4\"" 'small 'bold)
    (text 160 205 "4 questions now" 'centre 'body)))
```

---

## In short

A quiz asks with INPUT, checks with IF, and adds to a score.

A colon puts two instructions on one line.

Test with answers whose score you know. Then make the quiz your own!

```figure
(still (text 160 50 "INPUT, IF, S = S + 1" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 100 "a colon: 2 instructions, 1 line" 'centre 'small))
(if (>= (said) 2) (text 160 150 "test with answers you know" 'centre 'body 'bold))
```
