# Unit fractions on the line

```lesson
(objective "Place a unit fraction 1/b on a number line.")
(standards "3.NF.A.2a")
(minutes 20)
```

You can put a unit fraction like $1/4$ on a number line.

Cut the interval from 0 to 1 into 4 equal parts. The first part goes
from 0 to the next mark. Its length is $1/4$ of the whole, so that
mark is the point $1/4$.

```figure
(fr-line 40 280 120 1 4 'whole)
(rect 40 152 60 10 'warm)
(frame 40 152 60 10 'ink 1)
(fr-point 1 4 'warm)
(caption "1 part from 0: the point 1/4.")
```

```check
(choice
  (ask "Where is" (math "1/4") "on this number line?")
  (right "At the end of the first part, 1 part from 0")
  (wrong "At the 4th mark from 0"
    "The 4 says the whole has 4 parts. The 1 says go 1 part from 0. So 1/4 is the first mark after 0.")
  (wrong "At 0"
    "0 is where you start. 1/4 is 1 part away from 0.")
  (hint "The numerator says how many parts to go from 0."))
```

---

## Any unit fraction

Choose a denominator. The unit fraction is always 1 part from 0. With
more parts, the parts get shorter, so the point is closer to 0.

```figure
(define c (choice 'b '("2" "3" "4" "6" "8") "Denominator"))
(define b (list-ref '(2 3 4 6 8) c))
(fr-line 40 280 120 1 b 'whole)
(rect 40 152 (/ 240 b) 10 'warm)
(frame 40 152 (/ 240 b) 10 'ink 1)
(fr-point 1 b 'warm)
(caption (string-append (fmt b 0) " equal parts: 1 part from 0 is " (fr-s 1 b) "."))
```

```check
(choice
  (ask "Which point is closer to 0:" (math "1/2") "or" (math "1/8") "?")
  (right "1/8")
  (wrong "1/2"
    "8 is bigger than 2, but it is the number of parts. Eighths are shorter parts, so 1/8 is closer to 0.")
  (hint "Choose 2, then 8, in the figure. Watch the point."))
```

---

## Counting marks is a trap

Do not count the mark at 0 as the first part. 0 is where you start.
The point $1/3$ is at the end of 1 whole part.

```figure
(fr-line 40 280 110 1 3 'whole)
(nl-mark (/ 1 3) 'ink "A")
(nl-mark (/ 2 3) 'ink "B")
(nl-mark 1 'ink "C")
(caption "The interval from 0 to 1 in 3 equal parts.")
```

```check
(choice
  (ask "Which point is" (math "1/3") "?")
  (right "A")
  (wrong "B"
    "B is 2 parts from 0, so it is 2/3. Start at 0 and go just 1 part.")
  (wrong "C"
    "C is 3 parts from 0: it is at 1. The point 1/3 is just 1 part from 0.")
  (hint "Start at 0. Jump 1 part."))
```

---

## Worked example

```example
(example
(problem "Put 1/6 on a number line.")
(step "Draw the interval from 0 to 1.")
(step "The denominator is 6: cut it into 6 equal parts.")
(step "Go 1 part from 0 and mark the point.")
(answer "The point 1 part from 0 is 1/6."))
```

```example
(example
(problem "Put 1/2 on a number line.")
(step "Draw the interval from 0 to 1.")
(step (choice (ask "How many equal parts do you cut it into?")
  (right "2")
  (wrong "1"
    "1 is the numerator: how many parts to go. The denominator, 2, says how many parts to cut.")))
(step "Go 1 part from 0 and mark the point.")
(answer "1/2 is halfway from 0 to 1."))
```

---

## Practice

```figure
(fr-line 40 280 110 1 8 'whole)
(nl-mark (/ 1 8) 'ink "P")
(caption "The interval from 0 to 1 in equal parts.")
```

```check
(fraction
  (ask "What unit fraction is at point P?")
  (answer 1 8) (true "1/8 * 8 = 1")
  (wrong-if (1 9) "9 is the number of tick marks. The interval has 8 equal parts: count the spaces.")
  (wrong-if (1 7) "There are 7 marks inside the interval, but 8 spaces. The denominator counts the spaces.")
  (hint "Count the spaces from 0 to 1.")
  (hint "P is 1 part from 0."))
```

---

```check
(choice
  (ask "Max puts" (math "1/3") "at the 3rd mark after 0. Is he right?")
  (right "No: 1/3 is at the 1st mark after 0")
  (wrong "Yes: the denominator is 3"
    "The denominator says to cut the interval into 3 parts. The numerator, 1, says to go just 1 part from 0.")
  (hint "What does the numerator 1 tell you?"))
```

So: to place $1/6$, cut 0 to 1 into 6 equal parts and go 1 part from
0. Every unit fraction works the same way.

# Lecture

## One part from 0

In the last lesson, you cut the interval from 0 to 1 into equal parts. Now you will name a point.

Here the interval is cut into 4 equal parts. Look at the first part. It goes from 0 to the next mark.

That part is 1 fourth of the whole interval. So the mark at its end is the point one fourth.

```figure
(fr-line 40 280 120 1 4 'whole)
(if (>= (said) 1)
  (begin
    (rect 40 152 60 10 'warm)
    (frame 40 152 60 10 'ink 1)
    (text 70 184 "1 part" 'centre 'small)))
(if (>= (said) 2) (fr-point 1 4 'warm))
```

---

## How far from 0

Think of an ant walking from 0. It walks the length of 1 equal part, and stops.

It stops at one fourth. The point tells how far the ant has gone from 0.

That is what a fraction on a number line means. It is a distance from 0.

```figure
(fr-line 40 280 120 1 4 'whole)
(define x (lerp 40 100 (clamp (/ (seconds) 2.5) 0 1)))
(rect 40 152 (- x 40) 10 'warm)
(circle x 112 4 'ink)
(circle (- x 7) 113 3 'ink)
(if (>= (said) 1) (fr-point 1 4 'warm))
(if (>= (said) 2) (text 160 204 "a distance from 0" 'centre 'body 'bold))
```

---

## Cut, then go

Here is how to place any unit fraction. Look at the denominator first.

The denominator says how many equal parts to cut. For one third, cut the interval into 3 parts.

The numerator, 1, says how many parts to go from 0. So go 1 part, and mark the point.

```figure
(still (math 250 50 "1/3" 26))
(fr-line 40 280 120 1 (if (>= (said) 1) 3 1) 'whole)
(if (>= (said) 1) (text 160 186 "cut 3 equal parts" 'centre 'small))
(if (>= (said) 2)
  (begin
    (rect 40 152 80 10 'warm)
    (frame 40 152 80 10 'ink 1)
    (fr-point 1 3 'warm)
    (text 160 208 "go 1 part from 0" 'centre 'small 'bold)))
```

---

## Every unit fraction

Every unit fraction works the same way. Watch.

For one half, cut 2 parts and go 1. For one eighth, cut 8 parts and go 1.

See how the point moves. With more parts, each part is shorter. So the point gets closer to 0.

```figure
(define t (floor (/ (seconds) 2)))
(define b (if (= (said) 1) (if (even? t) 2 8) (list-ref '(2 3 4 6 8) (modulo t 5))))
(fr-line 40 280 120 1 b 'whole)
(rect 40 152 (/ 240 b) 10 'warm)
(frame 40 152 (/ 240 b) 10 'ink 1)
(fr-point 1 b 'warm)
(text 160 196 (string-append (fmt b 0) " parts, go 1") 'centre 'body)
(if (>= (said) 2) (text 160 216 "more parts: closer to 0" 'centre 'small 'bold))
```

---

## Is 8 far?

Here is a slip people make. They think one eighth is far from 0, because 8 is a big number.

But 8 counts the parts. Eighths are short parts. So one eighth is close to 0.

One half is 1 long part from 0. It is right in the middle. One eighth is much closer to 0.

```figure
(fr-line 40 280 70 1 2 'whole)
(if (>= (said) 2) (fr-point 1 2 'warm))
(fr-line 40 280 160 1 8 'whole)
(if (>= (said) 1) (fr-point 1 8 'warm))
(if (>= (said) 2)
  (begin
    (text 160 208 "1/8 is closer to 0" 'centre 'small 'bold)))
```

---

## Start at 0

Here is another slip. Max puts one third at the 3rd mark after 0.

But that mark is 3 parts from 0. It is at 1, the end of the whole interval.

So start at 0. It is where you begin, not a part. Go just 1 part. That first mark is one third.

```figure
(fr-line 40 280 120 1 3 'whole)
(if (< (said) 2) (nl-mark 1 'ink "Max"))
(if (= (said) 1)
  (begin
    (nl-jump 0 (/ 1 3) 'ink "1")
    (nl-jump (/ 1 3) (/ 2 3) 'ink "2")
    (nl-jump (/ 2 3) 1 'ink "3")))
(if (>= (said) 2)
  (begin
    (nl-jump 0 (/ 1 3) 'warm "1 part")
    (nl-mark (/ 1 3) 'warm)
    (math (nl-x (/ 1 3)) 184 "1/3" 18)))
```

---

## An example, slowly

Let's put one sixth on a number line, step by step.

First, draw the interval from 0 to 1.

The denominator is 6. So cut the interval into 6 equal parts. That takes 5 new marks.

The numerator is 1. So go 1 part from 0, and mark the point. That point is one sixth.

```figure
(still (math 250 50 "1/6" 26))
(if (>= (said) 1) (fr-line 40 280 120 1 (if (>= (said) 2) 6 1) 'whole))
(if (>= (said) 2) (text 160 186 "6 equal parts" 'centre 'small))
(if (>= (said) 3)
  (begin
    (rect 40 152 40 10 'warm)
    (frame 40 152 40 10 'ink 1)
    (fr-point 1 6 'warm)
    (text 160 208 "go 1 part: 1/6" 'centre 'small 'bold)))
```

---

## A walk to the park

Fractions on a line help on a walk. Say the path from your home to the park is 1 mile.

Signs cut the path into 4 equal parts. At the first sign, you have walked one fourth of a mile.

You are 1 part of 4 from home. The point tells how far you have gone.

```figure
(still
  (poly '(28 92 52 92 40 78) 'ink)
  (frame 31 92 18 16 'ink 1.5)
  (line 280 92 280 112 'ink 2)
  (circle 280 84 11 'grey)
  (text 40 166 "home" 'centre 'small)
  (text 280 166 "park" 'centre 'small)
  (text 160 196 "1 mile" 'centre 'body))
(fr-line 40 280 120 1 4 'whole)
(if (>= (said) 1)
  (begin
    (for-range 1 4 (lambda (i) (rect (+ 37 (* 60 i)) 128 6 12 'grey)))
    (fr-point 1 4 'warm)))
(if (>= (said) 2) (text 160 216 "1 part of 4" 'centre 'small 'bold))
```

---

## In short

To place a unit fraction, cut the interval from 0 to 1 into equal parts.

The denominator says how many parts. Then go 1 part from 0, and mark the point.

The more parts there are, the closer the point is to 0.

```figure
(fr-line 40 280 120 1 8 'whole)
(if (>= (said) 1) (fr-point 1 4 'warm))
(if (>= (said) 2)
  (begin
    (fr-point 1 8 'cool)
    (text 160 196 "1/8 is closer to 0 than 1/4" 'centre 'small 'bold)))
```
