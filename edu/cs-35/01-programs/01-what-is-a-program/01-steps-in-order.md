# Steps in order

```lesson
(objective "Follow and write a list of exact steps in order, and say why a computer needs exact steps.")
(standards "1B-AP-08" "1B-AP-10")
(minutes 20)
(keywords "algorithm" "instruction" "program")
```

In this lesson you follow steps and write your own steps for a robot.

A robot stands on a grid of squares, on the square marked S. It can
move one square at a time: R is right, L is left, U is up, D is down.

A list of steps, in order, that does a job is an **algorithm**. This
algorithm is R, R, D. Move the slider to see each step.

```figure
(define k (slider 'k 0 3 0 "Steps done" 1))
(cs1-walk 6 4 0 0 '("R" "R" "D") k)
(caption "The steps: R, R, D")
```

```check
(choice
  (ask "The robot starts on S and follows R, R, D. Where does it end?")
  (right "2 squares right of S and 1 square down")
  (wrong "1 square right of S and 2 squares down"
    "There are 2 R steps and only 1 D step. Each R moves the robot 1 square right, so it goes 2 right and 1 down.")
  (wrong "Back on S"
    "None of the steps goes left or up. The robot moves away from S and never comes back.")
  (hint "Count the R steps and the D steps."))
```

```sources
(source "Timeless Computing (docs/tc.md), Thinking in Programs: Algorithms")
```

---

## Order matters

The steps of an algorithm happen in order: first step first, then the
next one.

Sometimes the order changes the result. Think of getting dressed. You
put on socks first, then shoes. Shoes first, then socks, does not work!

```check
(choice
  (ask "Which list of steps makes a glass of juice?")
  (right "Take a glass, pour the juice into it, drink")
  (wrong "Pour the juice, take a glass, drink"
    "If you pour before you take the glass, the juice goes on the table. Each step needs the step before it.")
  (wrong "Drink, take a glass, pour the juice"
    "You cannot drink juice that is not poured yet. The steps must come in the right order.")
  (hint "What do you need before you can pour?"))
```

---

## A computer follows steps exactly

A computer is like the robot. It follows its steps exactly. It does not
guess what you meant.

One step for a computer is an **instruction**. A **program** is a list
of instructions for a computer, written in a way the computer can
follow.

If a program has a wrong step, the computer does the wrong step. So
every instruction must say exactly what you mean.

```check
(choice
  (ask "You want the robot to move 2 squares right. By mistake you write R, R, R. What does the robot do?")
  (right "It moves 3 squares right")
  (wrong "It moves 2 squares right, because it knows what you meant"
    "A robot or a computer cannot know what you meant. It follows the steps exactly as they are written: 3 R steps.")
  (wrong "It stops and asks you"
    "The robot does not check your plan. It just follows each step it is given.")
  (hint "Does the robot follow what you meant, or what you wrote?"))
```

```sources
(source "Timeless Computing (docs/tc.md), Thinking in Programs")
```

---

## Reaching a goal

The shaded square is the goal. This algorithm takes the robot there:
R, R, R, D, D.

```figure
(rect 162 80 28 28 'good)
(define k (slider 'k 0 5 0 "Steps done" 1))
(cs1-walk 6 4 0 0 '("R" "R" "R" "D" "D") k)
(caption "The steps: R, R, R, D, D")
```

```check
(number
  (ask "How many steps are in the algorithm R, R, R, D, D?")
  (answer 5) (from "3 + 2")
  (wrong-if 3 "3 is only the R steps. Count the D steps too.")
  (wrong-if 2 "2 is only the D steps. Count every step in the list.")
  (hint "Count each letter in the list."))
```

---

## Two ways to the same place

Here is another algorithm for the same goal: R, D, R, D, R. Move the
slider and watch. It ends on the same square.

```figure
(rect 162 80 28 28 'good)
(define k (slider 'k 0 5 0 "Steps done" 1))
(cs1-walk 6 4 0 0 '("R" "D" "R" "D" "R") k)
(caption "The steps: R, D, R, D, R")
```

There is often more than one algorithm for a job. You can compare them.
One may be shorter, or easier to read.

```check
(choice
  (ask "Algorithm 1 is R, R, R, D, D. Algorithm 2 is R, R, R, R, L, D, D. Both reach the goal. Which is shorter?")
  (right "Algorithm 1: it has 5 steps, and Algorithm 2 has 7" (true "5 < 7"))
  (wrong "Algorithm 2, because it has more R steps"
    "More steps make an algorithm longer, not shorter. Algorithm 2 goes right 4 times, then back left once: 2 steps wasted.")
  (wrong "They are the same length, because they end in the same place"
    "Ending in the same place does not make them the same length. Count the steps: 5 and 7.")
  (hint "Count the steps in each list."))
```

---

## Worked example

```example
(example
  (problem "The goal is 1 square right of S and 3 squares down. Write an algorithm to reach it.")
  (step "The robot must go right 1 time: R.")
  (step "Then it must go down 3 times: D, D, D.")
  (step "Put the steps in one list, in order.")
  (answer "R, D, D, D. (D, D, D, R reaches the same square too.)"))
```

```example
(example
  (problem "The goal is 2 squares right of S. Then the robot must come back to S.")
  (step "To reach the goal, it goes right 2 times: R, R.")
  (step (choice (ask "Which steps bring it back to S?")
    (right "L, L")
    (wrong "R, R" "R moves right, away from S. To come back, the robot must move left.")
    (wrong "L" "One L moves only 1 square. The robot is 2 squares away.")))
  (answer "R, R, L, L"))
```

---

## Practice

```check
(choice
  (ask "The robot follows U, U, L. Where does it end?")
  (right "2 squares up and 1 square left of where it started")
  (wrong "2 squares down and 1 square left"
    "U means up, not down. Each U moves the robot 1 square up.")
  (wrong "1 square up and 2 squares left"
    "There are 2 U steps and 1 L step, so it goes 2 up and 1 left.")
  (hint "Count the U steps and the L steps."))
```

```check
(number
  (ask "The robot follows R, D, R, D. How many squares right of S does it end?")
  (answer 2) (from "1 + 1")
  (wrong-if 4 "4 is all the steps. Only the R steps move the robot right.")
  (hint "Count only the R steps."))
```

---

```check
(choice
  (ask "Why must a program's instructions be exact?")
  (right "A computer does exactly what the instructions say, even if they are wrong")
  (wrong "A computer guesses the steps you leave out"
    "A computer does not guess. If a step is missing or wrong, the computer does not fix it.")
  (wrong "Long instructions make a computer slow"
    "Being exact is not about speed. It is about the computer doing exactly what it is told.")
  (hint "Think about the robot that was told R, R, R."))
```

```check
(choice
  (ask "Which of these is an algorithm?")
  (right "Fill the pot with water, heat it, put in the pasta, wait 10 minutes")
  (wrong "Pasta"
    "One word is not a list of steps. An algorithm says what to do, in order.")
  (wrong "A pot, water and pasta"
    "This lists things you need, not steps. An algorithm is steps in order that do a job.")
  (hint "Look for steps in order that do a job."))
```

So: an algorithm is a list of steps in order, and a computer follows a program's instructions exactly.

# Lecture

## A robot on a grid

Here is a robot. It stands on a grid of squares. It starts on the square marked S.

The robot moves one square at a time. R moves it right, and L moves it left. U moves it up, and D moves it down.

The robot cannot think for itself. It only does the steps you give it.

```figure
(cs1-walk 6 4 0 0 '() 0)
(if (>= (said) 1)
  (begin
    (text 160 172 "R: right     L: left" 'centre 'body)
    (text 160 194 "U: up     D: down" 'centre 'body)))
(if (>= (said) 2) (text 160 226 "It only does the steps you give it." 'centre 'small 'bold))
```

---

## An algorithm

Now give the robot three steps: R, R, D.

Watch it go. First R, one square right. Then R again. Then D, one square down.

A list of steps, in order, that does a job is called an algorithm. It is a big word for a simple idea.

```figure
(define k (if (>= (said) 1) (min 3 (modulo (floor (seconds)) 5)) 0))
(cs1-walk 6 4 0 0 '("R" "R" "D") k)
(text 160 172 "R, R, D" 'centre 'big 'bold)
(if (>= (said) 1) (text 160 196 (string-append "steps done: " (cs1-n k)) 'centre 'small))
(if (>= (said) 2) (text 160 226 "algorithm: steps in order for a job" 'centre 'small 'bold))
```

---

## Order matters

The steps of an algorithm happen in order. The first step comes first. Then comes the next one.

Sometimes the order changes everything. Think of socks and shoes. Socks first, then shoes, works fine.

But shoes first, then socks? That does not work at all!

Each step can need the step before it. You must take a glass before you pour the juice. Pour first, and the juice spills on the table.

```figure
(still (text 160 34 "Order matters" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 40 80 "socks, then shoes" 'body)
    (text 280 80 "works" 'right 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 40 116 "shoes, then socks" 'body)
    (text 280 116 "no!" 'right 'body 'bold)))
(if (>= (said) 3)
  (begin
    (text 40 168 "glass, then pour" 'body)
    (text 280 168 "works" 'right 'body 'bold)
    (text 40 204 "pour, then glass" 'body)
    (text 280 204 "spills!" 'right 'body 'bold)))
```

---

## Exactly what you say

A computer is like the robot. It follows its steps exactly. It does not guess what you meant.

Say you want the robot to go two squares right, to the shaded square. But by mistake you write R, R, R.

The robot goes three squares. It does what you wrote, not what you wanted.

This is a very common mistake. People think the computer will fix it. It never does.

```figure
(rect 130 16 28 28 'good)
(define k (if (>= (said) 2) (min 3 (modulo (floor (seconds)) 5)) 0))
(cs1-walk 6 4 0 0 '("R" "R" "R") k)
(if (>= (said) 1)
  (begin
    (text 160 170 "you meant: R, R" 'centre 'body)
    (text 160 192 "you wrote: R, R, R" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 226 "The computer does not fix it." 'centre 'small 'bold))
```

---

## Instructions and programs

One step for a computer is called an instruction.

A program is a list of instructions for a computer. It is written in a way the computer can follow.

Every game and app you use is a program. Someone wrote each step, in order.

```figure
(still
  (frame 40 24 150 96 'ink 1.5)
  (text 54 50 "move right" 'body)
  (text 54 76 "move right" 'body)
  (text 54 102 "move down" 'body))
(arrow 250 46 196 46 'ink 2)
(text 255 66 "an instruction" 'centre 'small)
(if (>= (said) 1) (text 115 144 "a program" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 200 "games and apps are programs too" 'centre 'small))
```

---

## Reaching a goal

Now the robot has a goal: the shaded square. It is three squares right and two squares down.

This algorithm gets there: R, R, R, D, D. That is five steps.

```figure
(rect 162 80 28 28 'good)
(define k (if (>= (said) 1) (min 5 (modulo (floor (seconds)) 7)) 0))
(cs1-walk 6 4 0 0 '("R" "R" "R" "D" "D") k)
(text 160 176 "goal: 3 right, 2 down" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 202 "R, R, R, D, D" 'centre 'big 'bold)
    (text 160 228 (string-append "steps done: " (cs1-n k)) 'centre 'small)))
```

---

## Another way

Here is a different algorithm: R, D, R, D, R.

It zigzags across the grid. But it ends on the same goal square.

There is often more than one algorithm for a job. Both of these work.

```figure
(rect 162 80 28 28 'good)
(define k (min 5 (modulo (floor (seconds)) 7)))
(cs1-walk 6 4 0 0 '("R" "D" "R" "D" "R") k)
(text 160 180 "R, D, R, D, R" 'centre 'big 'bold)
(if (>= (said) 2) (text 160 220 "two algorithms, one goal" 'centre 'body 'bold))
```

---

## Which is better?

When two algorithms both work, you can compare them.

Here is a third one: R, R, R, R, L, D, D. It goes one square too far right. Then it comes back.

It works too. But it has seven steps, and the first one had five. Two steps are wasted.

A shorter algorithm is often easier to read and to check.

```figure
(rect 162 80 28 28 'good)
(define k (if (>= (said) 1) (min 7 (modulo (floor (seconds)) 9)) 0))
(cs1-walk 6 4 0 0 '("R" "R" "R" "R" "L" "D" "D") k)
(if (>= (said) 1) (text 160 176 "R, R, R, R, L, D, D" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 202 "5 steps or 7 steps?" 'centre 'body))
(if (>= (said) 3) (text 160 228 "shorter is easier to check" 'centre 'small 'bold))
```

---

## An example, slowly

Let's write one together. The goal is one square right of S and three squares down.

First, how many times must the robot go right? Just once: R.

Next, how many times must it go down? Three times: D, D, D.

Put them in one list, in order: R, D, D, D. Watch the robot follow it.

```figure
(rect 98 112 28 28 'good)
(define k (if (>= (said) 3) (min 4 (modulo (floor (seconds)) 6)) 0))
(cs1-walk 6 4 0 0 '("R" "D" "D" "D") k)
(if (= (said) 0) (text 160 180 "goal: 1 right, 3 down" 'centre 'body))
(if (= (said) 1) (text 160 180 "R" 'centre 'big 'bold))
(if (= (said) 2) (text 160 180 "R   then   D, D, D" 'centre 'big 'bold))
(if (>= (said) 3) (text 160 180 "R, D, D, D" 'centre 'big 'bold))
```

---

## In short

An algorithm is a list of steps, in order, that does a job.

A program is a list of instructions for a computer. The computer follows them exactly, even the wrong ones.

Next, you will follow steps and write your own for the robot.

```figure
(still (text 160 50 "algorithm" 'centre 'big 'bold))
(text 160 74 "steps in order for a job" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 124 "program" 'centre 'big 'bold)
    (text 160 148 "instructions for a computer" 'centre 'small)
    (text 160 190 "followed exactly" 'centre 'body 'bold)))
```
