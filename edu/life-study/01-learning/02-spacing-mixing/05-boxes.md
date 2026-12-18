# Leitner boxes

```lesson
(objective "Run a set of Leitner boxes, on paper or in learn's review.")
(minutes 20)
(keywords "Leitner box")
```

A row of boxes can do the spacing for you: each card waits in a box
until it is time to see it again.

In the 1970s, Sebastian Leitner described a way to use flashcards with
boxes. A **Leitner box** is one of a row of boxes for flashcards: you
look at the cards in each box less often than those in the box before.
A card you get right moves up to the next box, where it waits longer.
A card you miss goes back to the first box.

Move the slider to follow one card that you keep getting right.

```figure
(define b (slider 'box 1 5 1 "Box" 1))
(st-boxes 70 b)
(path '(306 160 7 160) 'ink 1.2)
(arrow 7 160 7 100 'ink 1.2)
(text 160 180 "A miss, from any box: back to box 1" 'small 'centre)
(caption "learn's 5 boxes and their gaps")
```

```sources
(source "Sebastian Leitner, So lernt man lernen (1972)")
(source "Zeitlos docs, learn.md: Review")
```

```check
(choice
  (ask "A card in box 2 is answered wrong. Where does it go?")
  (right "Back to box 1")
  (wrong "To box 3"
    "Cards move up only when you get them right. A wrong answer sends it back to the start.")
  (wrong "It stays in box 2"
    "In Leitner boxes, a missed card goes all the way back to box 1, so you see it soon.")
  (hint "Missed cards need to be seen soon."))
```

---

## learn's boxes

learn keeps every question you answer in 5 boxes. The gaps are 1, 3, 7,
16 and 35 days.

- Right the first time, with no hint: the question moves up a box.
- Missed, or right only after a hint: back to box 1, and it comes back
  the next day.
- A new question you get right the first time starts in box 2.

When questions are due, press R on learn's home screen. It reviews up
to 20 of them, the ones that have waited longest first.

```sources
(source "Zeitlos docs, learn.md: Review")
```

```check
(number
  (ask "A question is in box 3 and you get it right the first time, with no hint. After how many days does it come back?")
  (answer 16) (unit "days")
  (wrong-if 7 "7 days is box 3's gap. A right answer moves the question up to box 4.")
  (wrong-if 1 "1 day is for questions you miss. This one was right, so it moves up.")
  (hint "A right answer moves it up one box.")
  (hint "Box 4's gap is in the figure on the step before."))
```

---

## Boxes on paper

You can make Leitner boxes with envelopes or rubber bands. A simple
paper version uses 3 boxes:

| Box | Look at its cards |
|---|---|
| 1 | every day |
| 2 | every 3 days |
| 3 | once a week |

```example
(example
  (problem "You make 20 flashcards of new science words and start them all in box 1.")
  (step "Day 1: go through box 1. Say each answer, then check it.")
  (step "Right cards move to box 2. Missed cards stay in box 1.")
  (step "Each day, do box 1. When box 2 or 3 is due, do it too.")
  (step "A card you miss, from any box, goes back to box 1.")
  (answer "Hard cards come up often and easy ones rarely, so your time goes where it is needed."))
```

```check
(number
  (ask "You have 30 cards in box 1. On day 1 you get 18 of them right. How many cards are still in box 1?")
  (answer 12) (unit "cards") (from "30 - 18")
  (wrong-if 18 "18 cards were right, so they moved up to box 2. The ones left are the ones you missed.")
  (wrong-if 48 "Cards move out of box 1 when they are right. Take away the right ones.")
  (hint "The right cards move to box 2.")
  (hint "30 take away 18."))
```

---

## Practice

```check
(choice
  (ask "Why do Leitner boxes save time?")
  (right "You see the cards you know less often and the hard ones more often")
  (wrong "You stop studying the cards you got right once"
    "Right cards are not dropped. They come back after a longer gap, so you keep remembering them.")
  (wrong "You look at every card every day"
    "That is what the boxes avoid. Each box has its own gap.")
  (hint "Where do easy cards end up, and how often do you see them?"))
```

```check
(choice
  (ask "In learn, a question you answered right only after taking a hint goes to which box?")
  (right "Box 1, and it comes back the next day")
  (wrong "Up one box, because the answer was right"
    "A right answer after a hint does not count as known yet. It goes back to box 1.")
  (wrong "It stays in the box it was in"
    "learn sends it to box 1, so you get to recall it on your own soon.")
  (hint "Did you recall it on your own?"))
```

---

## This week

Make a set of Leitner boxes from 3 envelopes, and put 10 to 20
flashcards in box 1. Run them for a week. In learn, press R whenever
review is due.

So: Leitner boxes space your practice for you, sending hard cards back
and letting easy ones wait.

# Lecture

## Boxes that keep time

Spacing works, but keeping track of it is hard. Which card is due
today? Which one can wait a week?

A row of boxes can do that job for you. Each card waits in a box until
it is time to see it again.

```figure
(define (boxes y)
  (for-range 0 5 (lambda (i)
    (let ((bx (+ 28 (* 54 i))))
      (frame bx y 40 40 'ink 1.5)
      (text (+ bx 20) (- y 6) (string-append "Box " (number->string (+ i 1))) 'centre 'small 'bold)
      (if (< i 4) (arrow (+ bx 41) (+ y 20) (+ bx 53) (+ y 20) 'ink 1.2))))))
(still (text 160 40 "which card is due today?" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (boxes 100)
    (text 160 176 "each card waits its turn" 'centre 'small)))
```

---

## Leitner's idea

In the 1970s, Sebastian Leitner described a way to use flashcards with
boxes.

A Leitner box is one of a row of boxes for flashcards. You look at the
cards in each box less often than those in the box before.

So the first box is checked often, and the last one only now and then.

```figure
(define (boxes y)
  (for-range 0 5 (lambda (i)
    (let ((bx (+ 28 (* 54 i))))
      (frame bx y 40 40 'ink 1.5)
      (text (+ bx 20) (- y 6) (string-append "Box " (number->string (+ i 1))) 'centre 'small 'bold)
      (if (< i 4) (arrow (+ bx 41) (+ y 20) (+ bx 53) (+ y 20) 'ink 1.2))))))
(still
  (text 160 40 "Leitner, 1970s" 'centre 'body 'bold)
  (boxes 90))
(if (>= (said) 1) (text 160 160 "each box: looked at less often" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 48 190 "often" 'centre 'small 'bold)
    (text 250 190 "now and then" 'centre 'small 'bold)))
```

---

## The two rules

There are just two rules.

A card you get right moves up to the next box, where it waits longer.

A card you miss goes all the way back to the first box, from any box.
So you see it again soon.

```figure
(define (boxes y)
  (for-range 0 5 (lambda (i)
    (let ((bx (+ 28 (* 54 i))))
      (frame bx y 40 40 'ink 1.5)
      (text (+ bx 20) (- y 6) (string-append "Box " (number->string (+ i 1))) 'centre 'small 'bold)
      (if (< i 4) (arrow (+ bx 41) (+ y 20) (+ bx 53) (+ y 20) 'ink 1.2))))))
(still (boxes 80))
(define pos (if (>= (said) 1) (modulo (floor (/ (seconds) 1.2)) 5) 0))
(frame (+ 25 (* 54 pos)) 77 46 46 'warm 3)
(if (>= (said) 1) (text 160 40 "right: up one box" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (path '(264 124 264 146 48 146) 'ink 1.5)
    (arrow 48 146 48 126 'ink 1.5)
    (text 160 172 "missed, from any box: back to box 1" 'centre 'small 'bold)))
```

---

## Why it saves time

Follow the cards for a few weeks. The easy ones move up and wait in
the far boxes. You see them only now and then.

The hard ones keep falling back to box one. You see them often, until
they stick.

So your time goes where it is needed: on what you do not know yet. And
it is still spacing, with gaps that grow as you learn.

```figure
(still
  (text 90 50 "easy cards" 'centre 'body 'bold)
  (text 230 50 "hard cards" 'centre 'body 'bold)
  (line 160 34 160 150 'grey 1)
  (text 90 90 "move up, wait" 'centre 'small)
  (text 90 120 "seen rarely" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 230 90 "back to box 1" 'centre 'small)
    (text 230 120 "seen often" 'centre 'small)))
(if (>= (said) 2) (text 160 196 "time goes where it is needed" 'centre 'small 'bold))
```

---

## learn's boxes

learn keeps every question you answer in five boxes. Their gaps are
one day, three, seven, sixteen and thirty-five days.

A question right the first time, with no hint, moves up a box.

A question missed, or right only after a hint, goes back to box one.
It comes back the next day.

And a new question you get right the first time starts in box two.

```figure
(define gaps '("1" "3" "7" "16" "35"))
(define (boxes y)
  (for-range 0 5 (lambda (i)
    (let ((bx (+ 28 (* 54 i))))
      (frame bx y 40 40 'ink 1.5)
      (text (+ bx 20) (- y 6) (string-append "Box " (number->string (+ i 1))) 'centre 'small 'bold)
      (text (+ bx 20) (+ y 26) (list-ref gaps i) 'centre 'body)
      (if (< i 4) (arrow (+ bx 41) (+ y 20) (+ bx 53) (+ y 20) 'ink 1.2))))))
(still
  (boxes 60)
  (text 160 124 "days until it comes back" 'centre 'small))
(if (>= (said) 1) (text 40 160 "right, no hint: up a box" 'small))
(if (>= (said) 2) (text 40 182 "missed or hint: box 1" 'small 'bold))
(if (>= (said) 3) (text 40 204 "new and right: starts in box 2" 'small))
```

---

## Press R

When questions are due, press R on learn's home screen.

It reviews up to twenty of them at a time. The ones that have waited
longest come first.

So you never have to work out what is due. The boxes keep the time;
you do the recalling.

```figure
(still
  (frame 70 40 180 120 'ink 1.5)
  (text 160 62 "R: review" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 96 "up to 20 due" 'centre 'small)
    (text 160 116 "longest waiting first" 'centre 'small)))
(if (>= (said) 2) (text 160 196 "the boxes keep the time" 'centre 'small 'bold))
```

---

## Boxes on paper

You can make Leitner boxes on paper too, with envelopes or rubber
bands.

A simple paper version uses three boxes. Look at box one every day,
box two every three days, and box three once a week.

```figure
(define (env y)
  (frame 40 y 60 36 'ink 1.5)
  (path (list 40 y 70 (+ y 18) 100 y) 'ink 1.2))
(still (text 160 36 "3 envelopes" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (env 56) (env 106) (env 156)
    (text 116 79 "Box 1: every day" 'small)
    (text 116 129 "Box 2: every 3 days" 'small)
    (text 116 179 "Box 3: once a week" 'small)))
```

---

## An example, slowly

Here is an example. You make twenty flashcards of new science words,
and start them all in box one.

On day one, go through box one. Say each answer, then check it. Say
you get thirteen right: they move to box two. The seven you missed stay
in box one.

Each day, do box one. When box two or box three is due, do that too.

A card you miss, from any box, goes back to box one.

Hard cards come up often and easy ones rarely. Your time goes where it
is needed.

```figure
(define n1 (if (>= (said) 1) 7 20))
(define n2 (if (>= (said) 1) 13 0))
(still
  (frame 30 70 70 50 'ink 1.5)
  (frame 125 70 70 50 'ink 1.5)
  (frame 220 70 70 50 'ink 1.5)
  (text 65 62 "Box 1" 'centre 'small 'bold)
  (text 160 62 "Box 2" 'centre 'small 'bold)
  (text 255 62 "Box 3" 'centre 'small 'bold))
(text 65 102 (number->string n1) 'centre 'big 'bold)
(text 160 102 (number->string n2) 'centre 'big 'bold)
(text 255 102 "0" 'centre 'big 'bold)
(if (>= (said) 2) (text 160 150 "every day: box 1, then what is due" 'centre 'small))
(if (>= (said) 3)
  (begin
    (path '(255 122 255 172 65 172) 'ink 1.5)
    (arrow 65 172 65 124 'ink 1.5)
    (text 160 190 "a miss: back to box 1" 'centre 'small 'bold)))
(if (>= (said) 4) (text 160 214 "hard cards often, easy ones rarely" 'centre 'small))
```

---

## This week

So: Leitner boxes space your practice for you, sending hard cards back.

This week, run three envelope boxes with ten to twenty cards. In
learn, press R when review is due.

```figure
(still (text 160 60 "let the boxes keep time" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 116 "3 envelopes, 10 to 20 cards" 'centre 'body)
    (text 160 170 "in learn: press R" 'centre 'body 'bold)))
```

```sources
(source "Sebastian Leitner, So lernt man lernen (1972)")
(source "Zeitlos docs, learn.md: Review")
```
