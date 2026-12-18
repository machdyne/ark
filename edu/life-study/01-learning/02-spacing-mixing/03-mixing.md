# Mix it up

```lesson
(objective "Explain what the mixed math practice experiment found, and why mixing helps.")
(minutes 20)
(keywords "interleaving" "blocked practice")
```

Mixing different kinds of problems in one practice session can teach
more than doing one kind at a time, even though it feels harder. The
best evidence for this comes from math.

Doing many problems of one kind in a row, then many of the next kind,
is **blocked practice**. Mixing the kinds together, so you never know
which kind comes next, is **interleaving**.

In the figure, each letter is one kind of problem.

```figure
(st-seq 40 60 "AAABBBCCC" "Blocked")
(st-seq 40 140 "ABCBACCAB" "Interleaved")
(caption "The same 9 problems, in 2 orders")
```

```check
(choice
  (ask "A worksheet has 10 adding problems, then 10 subtracting, then 10 multiplying. What kind of practice is it?")
  (right "Blocked practice")
  (wrong "Interleaving"
    "Interleaving mixes the kinds together. Here each kind comes in one block of 10.")
  (wrong "Spaced practice"
    "Spacing is about time between sessions. This is one session, with the problems in blocks.")
  (hint "Is there any doubt which kind of problem comes next?"))
```

---

## The experiment

In 2007, college students learned to find the volume of 4 kinds of
unusual solid shapes. Each shape had its own formula.

Some students practiced in blocks: all the problems for one shape, then
the next. Others did the same problems, mixed.

During practice, the blocked group got more right. But on a test a
week later, the mixed group did much better.

```sources
(source "Rohrer and Taylor, The Shuffling of Mathematics Problems Improves Learning, Instructional Science 35, 2007")
```

```check
(choice
  (ask "In the experiment, which group did better on the test a week later?")
  (right "The group that practiced the problems mixed")
  (wrong "The group that practiced in blocks"
    "The blocked group did better during practice, but not a week later. Mixing won on the test.")
  (wrong "Both groups did the same"
    "They did the same problems, but in a different order, and the mixed group did much better on the test.")
  (hint "Practice and the test gave different winners."))
```

---

## Why mixing helps

Researchers think one reason is this. In a block, you know which
method to use before you read the problem:
it is the same as the last one. On most tests, the problems are mixed.
You first have to work out what kind each one is.

Interleaving makes you practice that choice. It feels harder and
slower, which makes it another desirable difficulty.

```sources
(source "Rohrer and Taylor, The Shuffling of Mathematics Problems Improves Learning, Instructional Science 35, 2007")
(source "Brown, Roediger and McDaniel, Make It Stick (Harvard University Press, 2014), chapter 3")
```

```check
(choice
  (ask "What does interleaving practice that blocked practice skips?")
  (right "Working out which kind of problem it is and which method to use")
  (wrong "Doing the same method many times quickly"
    "That is what blocked practice gives you. Interleaving adds the step of choosing the method.")
  (wrong "Nothing: it is the same practice in another order"
    "The problems are the same, but mixing means you have to choose the method each time. That is the extra practice.")
  (hint "On a mixed test, what do you have to do before you can solve a problem?"))
```

---

## How learn does it

When you press R for review, learn takes questions from your courses in
turn. So review mixes subjects and lessons, and it also puts a
question's answers in a new order.

```example
(example
  (problem "Your math homework is 5 area problems and 5 perimeter problems. How can you interleave them?")
  (step "Mix the order: area, perimeter, perimeter, area, and so on.")
  (step "Before you solve each one, say which kind it is.")
  (step "Then solve it, and check your answer.")
  (answer "The same 10 problems, mixed, and each one starts with a choice."))
```

```check
(choice
  (ask "Why does learn's review take questions from your courses in turn?")
  (right "To mix the kinds of questions, so you practice choosing each answer fresh")
  (wrong "To make sure every course gets the same time"
    "That is a side effect. The point is the mixing, which makes review work better.")
  (wrong "Because it cannot keep the courses apart"
    "learn knows which course each question comes from. It mixes them on purpose.")
  (hint "Which kind of practice is in this lesson's title?"))
```

---

## Practice

```check
(choice
  (ask "Interleaving feels harder than blocked practice. What does that mean?")
  (right "Nothing bad: the extra effort is part of why it works")
  (wrong "It is a worse way to practice"
    "In the experiment, the mixed group did worse during practice, but much better a week later.")
  (wrong "You should switch back to blocks when it feels hard"
    "Feeling hard is not a sign that it is failing. Choosing the method each time is the useful part.")
  (hint "Think of desirable difficulties."))
```

```check
(choice
  (ask "Which practice set is interleaved?")
  (right "Fractions, decimals, percents, decimals, fractions, percents")
  (wrong "6 fraction problems, then 6 decimal problems"
    "Each kind comes in its own block. Interleaving mixes them.")
  (wrong "12 fraction problems, from easy to hard"
    "That is all one kind. Interleaving needs different kinds, mixed.")
  (hint "Look for a list where the kind changes from one problem to the next."))
```

---

## This week

The next time you have practice problems of 2 or more kinds, mix them
up. Before each one, say what kind it is.

So: mixing kinds of problems makes you practice choosing the method,
and that helps you on a real test.

# Lecture

## Two orders

Here are nine practice problems. Each letter is one kind of problem:
say, A for adding, B for subtracting, C for multiplying.

In the top row, they come in blocks: all the A's, then all the B's,
then all the C's.

In the bottom row, the same nine problems are mixed.

Which order teaches more? Most people would guess the top one. This
lesson is about why the bottom one often wins.

```figure
(still (st-seq 40 70 "AAABBBCCC" "in blocks"))
(if (>= (said) 2) (st-seq 40 150 "ABCBACCAB" "mixed"))
(if (>= (said) 3) (text 160 206 "the same 9 problems" 'centre 'small 'bold))
```

---

## Blocked and interleaved

Doing many problems of one kind in a row, then many of the next kind,
is called blocked practice. Most worksheets work this way.

Mixing the kinds together, so you never know which kind comes next, is
called interleaving.

In a block, you always know what is coming. Mixed, you have to look
each time.

```figure
(define i (modulo (floor (seconds)) 9))
(still
  (st-seq 40 60 "AAABBBCCC" "blocked")
  (st-seq 40 140 "ABCBACCAB" "interleaved"))
(frame (+ 38 (* 26 i)) 58 28 28 'warm 2.5)
(if (>= (said) 1) (frame (+ 38 (* 26 i)) 138 28 28 'warm 2.5))
(if (>= (said) 2)
  (begin
    (text 160 110 "next: you know" 'centre 'small)
    (text 160 190 "next: look and choose" 'centre 'small 'bold)))
```

---

## The experiment

The clearest evidence comes from math. In 2007, college students
learned to find the volume of four kinds of unusual solid shapes.

Each shape had its own formula. So for each problem, the students had
to use the right one.

Some students practiced in blocks: all the problems for one shape,
then the next. Others did the same problems, mixed.

```figure
(still
  (text 160 36 "4 shapes, 4 formulas" 'centre 'body 'bold)
  (for-range 0 4 (lambda (k)
    (frame (+ 34 (* 66 k)) 52 54 40 'ink 1.5)
    (text (+ 61 (* 66 k)) 78 (list-ref '("A" "B" "C" "D") k) 'centre 'body 'bold))))
(if (>= (said) 1) (text 160 118 "each needs the right formula" 'centre 'small))
(if (>= (said) 2)
  (begin
    (st-seq 30 160 "AAABBBCCC" "group 1: blocks")
    (text 160 210 "group 2: the same, mixed" 'centre 'small 'bold)))
```

---

## Practice and test

During practice, the blocked group got more problems right. Blocks
looked like the better way.

But a week later, both groups took a test. The mixed group did much
better.

Practice and the test gave different winners. How well practice goes
today is not a good guide to what you will know next week.

```figure
(still
  (text 170 60 "blocked" 'centre 'small 'bold)
  (text 250 60 "mixed" 'centre 'small 'bold)
  (line 30 68 290 68 'ink 1)
  (text 30 100 "in practice" 'small)
  (text 30 140 "a week later" 'small)
  (text 170 100 "more right" 'centre 'small))
(if (>= (said) 1) (text 250 140 "much better" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 196 "different winners" 'centre 'body 'bold))
```

---

## Why mixing helps

Researchers think one reason is this. In a block, you know which method
to use before you even read the problem. It is the same as the last
one.

On most tests, the problems are mixed. Before you can solve one, you
first have to work out what kind it is.

Blocked practice skips that step. Interleaving makes you practice it,
every single time.

```figure
(still
  (st-seq 40 70 "AAA" "in a block")
  (text 130 87 "same as the last one" 'small))
(if (>= (said) 1)
  (begin
    (st-seq 40 140 "BCA" "on a test")
    (text 130 157 "which kind is this?" 'small 'bold)))
(if (>= (said) 2) (text 160 206 "mixing practices the choice" 'centre 'small 'bold))
```

---

## Another desirable difficulty

Interleaving feels harder and slower. You make more mistakes while you
practice.

That makes it another desirable difficulty: hard now, better later.

The mistake is to switch back to blocks because mixing feels hard. The
hard part, choosing the method, is the useful part.

```figure
(still (text 160 60 "feels harder, works better" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 110 "a desirable difficulty" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 160 "do not switch back to blocks:" 'centre 'small)
    (text 160 178 "the choosing is the point" 'centre 'small 'bold)))
```

---

## How learn does it

learn mixes for you. When you press R for review, it takes questions
from your courses in turn.

So review mixes subjects and lessons. A history question might follow
a fraction question.

It also puts a question's answers in a new order, so you choose each
answer fresh, not by where it was last time.

```figure
(define subj '("math" "history" "science" "math" "words"))
(still (text 160 40 "R: review" 'centre 'body 'bold))
(if (>= (said) 1)
  (for-range 0 5 (lambda (k)
    (frame 40 (+ 56 (* 24 k)) 120 20 'ink 1)
    (text 100 (+ 71 (* 24 k)) (list-ref subj k) 'centre 'small))))
(if (>= (said) 2)
  (begin
    (text 240 100 "answers in" 'centre 'small)
    (text 240 116 "a new order" 'centre 'small 'bold)))
```

---

## An example, slowly

Here is an example. Your math homework is five area problems and five
perimeter problems.

First, mix the order: area, perimeter, perimeter, area, and so on.

Before you solve each one, say which kind it is. Is it asking for the
space inside, or the distance around?

Then solve it, and check your answer.

The same ten problems, mixed, and each one starts with a choice.

```figure
(still (text 160 36 "A = area     P = perimeter" 'centre 'small))
(if (>= (said) 1) (st-seq 30 80 "APPAPAAPPA" "mixed"))
(if (>= (said) 2) (text 160 136 "first: which kind is it?" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 160 "then: solve and check" 'centre 'small))
(if (>= (said) 4) (text 160 200 "each one starts with a choice" 'centre 'small 'bold))
```

---

## This week

So: mixing makes you practice choosing the method, as a real test does.

This week, mix up practice problems of two or more kinds. Before each
one, say what kind it is.

```figure
(still (text 160 60 "mix, then choose" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (st-seq 82 110 "ABBA" "mix two kinds")
    (text 160 190 "say the kind, then solve" 'centre 'small 'bold)))
```

```sources
(source "Rohrer and Taylor, The Shuffling of Mathematics Problems... (2007)")
(source "Brown, Roediger and McDaniel, Make It Stick (2014)")
```
