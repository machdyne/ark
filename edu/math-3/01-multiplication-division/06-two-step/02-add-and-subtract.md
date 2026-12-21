# Two steps: add and subtract

```lesson
(objective "Solve two-step word problems by adding and subtracting.")
(standards "3.OA.D.8")
(minutes 25)
```

You can solve a story that needs 2 steps, one after the other.

Some stories need 2 steps. Find the first answer. Then use it in the
second step.

A bus has 34 people. At a stop, 12 get off and 9 get on. How many are
on the bus now?

- Step 1: 12 get off. 34 - 12 = 22.
- Step 2: 9 get on. 22 + 9 = ?

```check
(number
  (ask "How many people are on the bus now?")
  (answer 31) (from "34 - 12 + 9")
  (wrong-if 22 "22 is only the first step. Then 9 people get on: 22 + 9.")
  (wrong-if 13 "That takes away the 9 too. The 9 people get on, so add them: 22 + 9.")
  (wrong-if 55 "The 12 people get off, so take them away. 34 - 12 = 22, then 22 + 9.")
  (hint "First 34 - 12. Then add 9."))
```

---

## Find the hidden question

Many 2-step stories hide the first question. Find it before you start.

Mia has 45 stamps. Leo has 18 more than Mia. How many do they have
together?

The hidden question: how many does Leo have? 45 + 18 = 63.

```check
(number
  (ask "How many stamps do Mia and Leo have together?")
  (answer 108) (from "45 + (45 + 18)")
  (wrong-if 63 "63 is how many Leo has. Add Mia's 45 too: 45 + 63.")
  (wrong-if 81 "45 + 18 + 18 adds Leo's extra twice. Leo has 63. Mia has 45. 45 + 63.")
  (hint "Leo has 63. Add Mia's 45."))
```

---

## Write it with a letter

You can write a 2-step story as one equation. Let $p$ be the people on
the bus at the end: 34 - 12 + 9 = p. Work from left to right.

```check
(number
  (ask "200 - 75 - 50 = t. What is t?")
  (answer 75) (from "200 - 75 - 50")
  (wrong-if 175 "Work left to right: 200 - 75 = 125, then 125 - 50 = 75.")
  (wrong-if 225 "Both are take-aways: 200 - 75 = 125, then take away 50 more.")
  (hint "200 - 75 = 125. Then take away 50."))
```

---

## Worked example

```example
(example
  (problem "A shop had 250 hats. It sold 120 on Monday and 85 on Tuesday. How many hats are left?")
  (step "Step 1: 250 - 120 = 130 hats left after Monday.")
  (step "Step 2: 130 - 85 = 45 hats left after Tuesday.")
  (step "Check: 250 - 100 - 100 = 50. 45 is close.")
  (answer "45 hats are left."))
```

```example
(example
  (problem "Jo read 38 pages on Saturday. On Sunday she read 15 more than on Saturday. How many pages did she read in all?")
  (step "Hidden question: Sunday's pages. 38 + 15 = 53.")
  (step "Now add both days: 38 + 53.")
  (step (number (ask "38 + 53 = ?") (answer 91) (from "38 + 53")
    (wrong-if 53 "53 is Sunday only. Add Saturday's 38 too.")))
  (answer "Jo read 91 pages."))
```

---

## Practice

```check
(number
  (ask "Ty has 120 blocks. He uses 45 for a tower and 38 for a wall. How many blocks are left?")
  (answer 37) (from "120 - 45 - 38")
  (wrong-if 75 "75 is the blocks left after the tower. He also uses 38 for the wall: 75 - 38.")
  (wrong-if 203 "He uses the blocks, so take them away. 120 - 45 = 75, then 75 - 38.")
  (hint "120 - 45 = 75. Then take away 38."))
```

```check
(number
  (ask "A red box holds 64 beads. A blue box holds 27 fewer. How many beads are in both boxes?")
  (answer 101) (from "64 + (64 - 27)")
  (wrong-if 37 "37 is the blue box only. Add the red box too: 64 + 37.")
  (wrong-if 91 "64 + 27 adds the difference, not the blue box. The blue box has 64 - 27 = 37.")
  (hint "Blue box: 64 - 27. Then add both boxes."))
```

---

```check
(number
  (ask "A class has 26 children. 4 leave and 7 join. How many children are in the class now?")
  (answer 29) (from "26 - 4 + 7")
  (wrong-if 15 "The 7 children join, so add them. 26 - 4 = 22, then 22 + 7.")
  (wrong-if 37 "The 4 children leave, so take them away. 26 - 4 = 22, then 22 + 7.")
  (hint "26 - 4 first."))
```

So: in a 2-step story, find the first answer, then use it in the second step.

# Lecture

## Two steps

Some stories need 2 steps. You cannot answer them all at once.

Here is one. A bus has 34 people. At a stop, 12 get off and 9 get on.

How many are on the bus now? Find the first answer. Then use it in the second step.

```figure
(still
  (frame 40 70 220 60 'ink 2)
  (for-range 0 5 (lambda (i) (frame (+ 52 (* 40 i)) 80 28 20 'ink 1)))
  (ring 90 132 12 'ink 2)
  (ring 220 132 12 'ink 2))
(if (= (said) 0) (text 160 40 "2 steps" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 150 122 "34 people" 'centre 'small)
    (text 160 176 "12 get off, 9 get on" 'centre 'body)))
(if (>= (said) 2) (text 160 210 "how many now?" 'centre 'body 'bold))
```

---

## Step 1, then step 2

Step 1: 12 people get off. Getting off takes people away, so subtract. 34 minus 12 is 22.

Step 2: 9 people get on. Getting on adds people, so add. 22 plus 9 is 31.

So 31 people are on the bus now. The answer to step 1 was used in step 2.

```figure
(still
  (frame 40 30 220 60 'ink 2)
  (for-range 0 5 (lambda (i) (frame (+ 52 (* 40 i)) 40 28 20 'ink 1)))
  (ring 90 92 12 'ink 2)
  (ring 220 92 12 'ink 2))
(define n (if (= (said) 0) (if (< (seconds) 2.5) 34 22)
          (if (= (said) 1) (if (< (seconds) 2.5) 22 31) 31)))
(text 150 82 (string-append (fmt n 0) " people") 'centre 'small)
(text 160 130 (if (= (said) 0) "12 get off" (if (= (said) 1) "9 get on" "now 31")) 'centre 'body)
(text 160 166 "34 - 12 = 22" 'centre 'body)
(if (>= (said) 1) (text 160 192 "22 + 9 = 31" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 214 "step 1's answer, used in step 2" 'centre 'small))
```

---

## Two slips

Here are two slips to watch for.

Some people stop after step 1 and say 22. But that is only part of the story. 9 people still get on.

Some people add every number. 34 plus 12 plus 9 is 55. But the 12 got off. Getting off means subtract.

So read each step. Ask: does it add, or does it take away?

```figure
(still (text 160 36 "34 people, 12 off, 9 on" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 90 86 "22" 'centre 'big)
    (line 76 80 104 80 'ink 2)
    (text 90 110 "only step 1" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 230 86 "55" 'centre 'big)
    (line 216 80 244 80 'ink 2)
    (text 230 110 "12 got off" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (text 160 166 "add or take away?" 'centre 'big 'bold)
    (text 160 200 "34 - 12 + 9 = 31" 'centre 'body)))
```

---

## The hidden question

Some stories hide the first question. Mia has 45 stamps. Leo has 18 more than Mia.

How many do they have together? First you need Leo's number. That is the hidden question.

Leo has 45 plus 18. That is 63.

Now add them both. 45 plus 63 is 108. They have 108 stamps together.

```figure
(still
  (text 52 68 "Mia" 'right 'small)
  (frame 60 50 90 26 'ink 1.5)
  (text 105 68 "45" 'centre 'small)
  (text 52 114 "Leo" 'right 'small))
(if (>= (said) 1)
  (begin
    (frame 60 96 90 26 'ink 1.5)
    (text 105 114 "45" 'centre 'small)
    (rect 150 96 36 26 'grey)
    (frame 150 96 36 26 'ink 1.5)
    (text 168 114 "18" 'centre 'small)
    (text 206 114 (if (>= (said) 2) "63" "?") 'left 'body 'bold)))
(if (>= (said) 3)
  (begin
    (line 244 50 244 122 'ink 1.5)
    (line 238 50 244 50 'ink 1.5)
    (line 238 122 244 122 'ink 1.5)
    (text 270 92 "108" 'centre 'body 'bold)
    (text 160 176 "45 + 63 = 108" 'centre 'big 'bold)))
(if (>= (said) 2) (text 160 150 "45 + 18 = 63" 'centre 'body))
```

---

## One equation

You can write a 2-step story as one equation. Let p be the people on the bus at the end.

The equation is 34 minus 12 plus 9 equals p.

Work from left to right. 34 minus 12 is 22. Then 22 plus 9 is 31. So p is 31.

```figure
(if (>= (said) 1) (text 160 60 "34 - 12 + 9 = p" 'centre 'big 'bold))
(if (= (said) 0) (text 160 60 "p: people at the end" 'centre 'body))
(if (>= (said) 2)
  (begin
    (line 85 68 155 68 'ink 1.5)
    (text 120 90 "22" 'centre 'body)
    (text 160 136 "22 + 9 = 31" 'centre 'body)
    (text 160 186 "p = 31" 'centre 'big 'bold)))
```

---

## An example, slowly

A shop had 250 hats. It sold 120 on Monday and 85 on Tuesday. How many hats are left?

Step 1: after Monday, 250 minus 120 is 130 hats.

Step 2: after Tuesday, 130 minus 85 is 45 hats.

Does 45 make sense? Round first: 250 minus 100 minus 100 is 50. 45 is close to 50, so it makes sense.

```figure
(number-line 30 290 120 0 250 10 50)
(nl-mark 250 'ink)
(if (>= (said) 1)
  (begin
    (nl-jump 250 130 'ink "-120")
    (text (nl-x 130) 160 "130" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (nl-jump 130 45 'ink "-85")
    (text (nl-x 45) 160 "45" 'centre 'small 'bold)
    (text 160 186 "45 hats are left" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 210 "about: 250 - 100 - 100 = 50" 'centre 'small))
```

---

## On the train

Two-step stories happen every day. A train has 48 people.

At a station, 15 get off. 48 minus 15 is 33.

Then 20 get on. 33 plus 20 is 53. Now 53 people ride the train.

```figure
(define (wagon x)
  (frame x 50 80 40 'ink 2)
  (frame (+ x 10) 58 24 14 'ink 1)
  (frame (+ x 46) 58 24 14 'ink 1)
  (ring (+ x 18) 94 7 'ink 1.5)
  (ring (+ x 62) 94 7 'ink 1.5))
(still
  (wagon 30) (wagon 120) (wagon 210)
  (line 110 70 120 70 'ink 2)
  (line 200 70 210 70 'ink 2))
(text 160 130 (if (>= (said) 2) "53 people" (if (>= (said) 1) "33 people" "48 people")) 'centre 'body 'bold)
(if (>= (said) 1) (text 160 170 "48 - 15 = 33" 'centre 'body))
(if (>= (said) 2) (text 160 196 "33 + 20 = 53" 'centre 'body))
```

---

## In short

Some stories need 2 steps. Find the first answer. Then use it in the second step.

Look for a hidden question. Then read each step: does it add, or take away?

When you are done, check that the answer makes sense.

```figure
(still (text 160 60 "step 1, then step 2" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 104 "find the hidden question" 'centre 'body)
    (text 160 130 "add or take away?" 'centre 'body)))
(if (>= (said) 2) (text 160 176 "does it make sense?" 'centre 'body 'bold))
```
