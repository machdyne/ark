# Your study plan

```lesson
(objective "Make a study plan for a week that uses retrieval, spacing, mixing and sleep.")
(minutes 25)
```

A good study plan uses 4 ideas from this course: test yourself, spread
it out, mix it up, and sleep enough.

```cards
(card "Test yourself" "Recall first, then check: flashcards, a blank page, questions")
(card "Spread it out" "Short sessions on different days, not one long one")
(card "Mix it up" "Mix kinds of problems you must tell apart")
(card "Sleep" "9 to 12 hours a day at ages 6 to 12; 8 to 10 at 13 to 18")
```

```sources
(source "Dunlosky and others, Improving Students' Learning With Effective Learning Techniques, Psychological Science in the Public Interest 14(1), 2013")
(source "Paruthi and others, Recommended Amount of Sleep for Pediatric Populations, Journal of Clinical Sleep Medicine 12(6), 2016")
```

```check
(choice
  (ask "Which plan for learning 30 new words uses all 4 ideas?")
  (right "Flashcards in mixed order, 10 minutes a day on 5 days, and usual bedtimes")
  (wrong "Reading the list for an hour on Sunday night, staying up late"
    "That is rereading, massed, and costs sleep. It uses none of the 4 ideas.")
  (wrong "Flashcards for an hour on Sunday, always in the same order"
    "It uses testing, but it is massed and not mixed. Spread it over days and shuffle the cards.")
  (hint "Look for testing, days apart, mixing and sleep."))
```

---

## A week, planned

Here is one learner's plan for a week with a math quiz on Friday and
new Spanish words to learn.

| Day | Plan |
|---|---|
| Mon | 10 min Spanish flashcards; learn review (R) |
| Tue | 15 min mixed math problems from old homework |
| Wed | 10 min Spanish flashcards; learn review (R) |
| Thu | 15 min math practice quiz, mixed; check it; usual bedtime |
| Fri | Quiz; 10 min Spanish flashcards |
| Sat | Free |
| Sun | Blank page: all I remember from this week; check |

```check
(number
  (ask "How many minutes of Spanish flashcards are in this plan in the week?")
  (answer 30) (unit "minutes") (from "10 + 10 + 10")
  (wrong-if 10 "That is one day. Spanish flashcards are on Monday, Wednesday and Friday.")
  (wrong-if 60 "That adds the math too. Count only the Spanish flashcards.")
  (hint "Find every day with Spanish flashcards.")
  (hint "3 days of 10 minutes."))
```

---

## learn in your plan

learn already does some of this for you:

- Review (R on the home screen) brings questions back after gaps that
  grow: spacing.
- It mixes questions from your courses: interleaving.
- Every question asks before it tells: retrieval.

Your part: press R when review is due, try before you take a hint, and
read the feedback when you miss.

```check
(choice
  (ask "What is your part, when you use learn's review?")
  (right "Do the review when it is due, and try each question before taking a hint")
  (wrong "Nothing: learn does all of it for you"
    "learn plans the spacing and mixing, but only you can do the recalling. Try before you take a hint.")
  (wrong "Do all the reviews at once, once a month"
    "That would be massed practice. Review works because the questions come back when they are due.")
  (hint "learn can space and mix, but who does the recalling?"))
```

---

## Mixed review of the course

```check
(choice
  (ask "Which method did the 2013 review rate low?")
  (right "Highlighting")
  (wrong "Testing yourself"
    "Testing yourself was rated high, one of the 2 most useful methods.")
  (wrong "Spacing out your practice"
    "Spacing was rated high, with testing yourself.")
  (hint "One of these feels useful but does not make you recall anything."))
```

```check
(choice
  (ask "What did the 2007 experiment with solid shapes find, a week after practice?")
  (right "Students who practiced the problems mixed did much better")
  (wrong "Students who practiced in blocks did better"
    "Blocked practice did better during practice, but the mixed group did much better a week later.")
  (wrong "There was no difference"
    "Same problems, different order, and a big difference: mixed won on the later test.")
  (hint "Interleaving."))
```

```check
(choice
  (ask "What does research say about learning styles?")
  (right "There is no good evidence that teaching to your style helps")
  (wrong "Matching teaching to your style helps a lot"
    "The 2008 review found very few proper tests, and several went against the idea.")
  (wrong "Everyone is a seeing learner"
    "People have different preferences. But teaching to them has not been shown to help.")
  (hint "Think of the 2008 review."))
```

---

## This week

Write your own plan for next week, using the table above as a model.
Put in testing, spacing, mixing and your bedtimes. Stick it where you
will see it.

So: test yourself, spread it out, mix it up and sleep enough, and let
learn's review do the spacing and mixing for what you learn here.

# Lecture

## Four ideas

You have met a lot of ideas in this course. A good study plan needs
only four of them.

Test yourself. Spread it out. Mix it up. And sleep enough.

This last lesson puts them into one week, so you can make your own.

```figure
(define names '("test yourself" "spread it out" "mix it up" "sleep enough"))
(still (text 160 40 "four ideas" 'centre 'big 'bold))
(if (>= (said) 1)
  (for-range 0 4 (lambda (i)
    (let ((x (+ 30 (* 140 (modulo i 2)))) (y (+ 64 (* 56 (floor (/ i 2))))))
      (frame x y 120 42 'ink 1.5)
      (text (+ x 60) (+ y 26) (list-ref names i) 'centre 'small 'bold)))))
(if (>= (said) 2) (text 160 196 "into one week" 'centre 'small))
```

---

## Test yourself

The first idea is to test yourself. Recall first, then check.

You know three ways: flashcards, a blank page, and questions.

Each one makes you pull the answer out of memory. And checking each
answer fixes your mistakes.

```figure
(still (text 160 50 "recall, then check" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (frame 34 80 72 46 'ink 1.5)
    (frame 124 72 72 62 'ink 1.5)
    (frame 214 80 72 46 'ink 1.5)
    (text 250 109 "?" 'centre 'big 'bold)
    (text 70 150 "flashcards" 'centre 'small)
    (text 160 150 "blank page" 'centre 'small)
    (text 250 150 "questions" 'centre 'small)))
(if (>= (said) 2) (text 160 196 "pull it out, then check" 'centre 'small 'bold))
```

---

## Spread it out, mix it up

The second idea: spread it out. Short sessions on different days beat
one long one.

The third: mix it up. Mix kinds of problems that you must learn to
tell apart, so you practice choosing the method.

```figure
(still (st-days 76 70 7 '(0 2 4) "short, on different days"))
(if (>= (said) 1) (st-seq 108 150 "ABBA" "mix the look-alikes"))
```

---

## Sleep enough

The fourth idea is sleep. Sleep helps you keep what you learned during
the day.

Sleep doctors recommend nine to twelve hours a day for ages six to
twelve. For ages thirteen to eighteen, eight to ten hours.

So a plan should have bedtimes in it, not just study times.

```figure
(still (text 160 50 "sleep keeps it" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 40 100 "ages 6 to 12:" 'small)
    (text 200 100 "9 to 12 hours" 'small 'bold)
    (text 40 126 "ages 13 to 18:" 'small)
    (text 200 126 "8 to 10 hours" 'small 'bold)))
(if (>= (said) 2) (text 160 186 "plan bedtimes too" 'centre 'body 'bold))
```

---

## A week, planned

Here is one learner's week. There is a math quiz on Friday, and new
Spanish words to learn.

On Monday, Wednesday and Friday: ten minutes of Spanish flashcards.
On Monday and Wednesday, learn's review too.

On Tuesday, fifteen minutes of mixed math problems from old homework.
On Thursday, a mixed math practice quiz, checked, then the usual
bedtime.

Friday is the quiz. Saturday is free. On Sunday, a blank page: all
they remember from the week, then a check.

```figure
(define s (said))
(define days '("Mon" "Tue" "Wed" "Thu" "Fri" "Sat" "Sun"))
(define plan
  (list (if (>= s 1) "Spanish cards; review" "")
        (if (>= s 2) "mixed math problems" "")
        (if (>= s 1) "Spanish cards; review" "")
        (if (>= s 2) "math practice quiz; bed" "")
        (if (>= s 3) "quiz; Spanish cards" (if (>= s 1) "Spanish cards" ""))
        (if (>= s 3) "free" "")
        (if (>= s 3) "blank page; check" "")))
(still
  (for-range 0 7 (lambda (i)
    (text 40 (+ 52 (* 24 i)) (list-ref days i) 'small 'bold)
    (line 40 (+ 58 (* 24 i)) 280 (+ 58 (* 24 i)) 'grey 1))))
(for-range 0 7 (lambda (i) (text 96 (+ 52 (* 24 i)) (list-ref plan i) 'small)))
```

---

## Why that week works

Look at what is in it. Every session is a test of some kind: cards,
problems, a quiz, a blank page.

The Spanish comes back every other day, so it is spaced. The math is
mixed, and the practice quiz is checked.

And the night before the quiz ends at the usual bedtime. All four
ideas, in short sessions.

```figure
(still
  (text 160 40 "all four ideas" 'centre 'body 'bold)
  (text 40 80 "every session: a test" 'small))
(if (>= (said) 1)
  (begin
    (text 40 108 "Spanish: Mon, Wed, Fri" 'small)
    (text 40 136 "math: mixed, then checked" 'small)))
(if (>= (said) 2) (text 40 164 "Thursday: usual bedtime" 'small 'bold))
```

---

## learn in your plan

learn already does some of this for you.

Review, with R on the home screen, brings questions back after gaps
that grow. That is spacing.

It mixes questions from your courses. That is interleaving.

And every question asks before it tells. That is retrieval.

```figure
(still (text 160 40 "learn does some of it" 'centre 'body 'bold))
(if (>= (said) 1) (text 40 90 "R: gaps that grow" 'small))
(if (>= (said) 2) (text 40 120 "courses mixed" 'small))
(if (>= (said) 3) (text 40 150 "asks before it tells" 'small))
(if (>= (said) 1) (text 280 90 "spacing" 'right 'small 'bold))
(if (>= (said) 2) (text 280 120 "mixing" 'right 'small 'bold))
(if (>= (said) 3) (text 280 150 "recall" 'right 'small 'bold))
```

---

## Your part

But learn cannot do the recalling for you. That part is yours.

Press R when review is due, not all at once a month later.

Try each question before you take a hint. And when you miss, read the
feedback.

```figure
(still (text 160 50 "your part" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 100 "R when review is due" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 136 "try before a hint" 'centre 'body)
    (text 160 166 "read the feedback" 'centre 'body 'bold)))
```

---

## This week

So: test yourself, spread it out, mix it up, and sleep enough.

This week, write your plan for next week, with bedtimes, and stick it
where you will see it.

```figure
(still
  (for-range 0 7 (lambda (i)
    (text 40 (+ 62 (* 22 i)) (list-ref '("Mon" "Tue" "Wed" "Thu" "Fri" "Sat" "Sun") i) 'small)
    (line 76 (+ 66 (* 22 i)) 280 (+ 66 (* 22 i)) 'grey 1)))
  (text 160 36 "your week" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 214 "test, space, mix, sleep" 'centre 'small 'bold))
```

```sources
(source "Dunlosky and others, Improving Students' Learning... (2013)")
(source "Paruthi and others, Recommended Amount of Sleep for Pediatric Populations (2016)")
```
