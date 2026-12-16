# Spread it out

```lesson
(objective "Explain why practice spread over days beats the same practice all at once.")
(minutes 20)
(keywords "spaced practice" "massed practice")
```

The same amount of study helps you remember more when you spread it
over several days than when you do it all at once.

Doing all your practice on a topic in one long go is
**massed practice**. Cramming the night before a test is massed practice.

Splitting the same practice into shorter sessions, with time between
them, is **spaced practice**.

In the figure, each square is a day, and a shaded day has study on it.
Both plans have the same total time.

```figure
(st-days 52 50 9 '(8) "All at once: 1 session of 60 minutes")
(st-days 52 120 9 '(0 2 5 8) "Spread out: 4 sessions of 15 minutes")
(st-day-numbers 52 160 9)
(text 160 180 "day" 'small 'centre)
(caption "The same 60 minutes, planned 2 ways")
```

```check
(choice
  (ask "Which plan is spaced practice?")
  (right "20 minutes on Monday, Wednesday and Friday")
  (wrong "60 minutes on Friday night"
    "That is all the practice in one go: massed practice, like cramming.")
  (wrong "60 minutes on Friday, in a quiet room"
    "A quiet room is nice, but all the practice is still in one session. Spacing is about time between sessions.")
  (hint "Spaced practice has time between sessions."))
```

---

## What the research found

In 2006, a team of researchers put together the results of hundreds of
experiments on spacing. They found that spaced practice beat massed
practice for remembering over time, again and again.

A 2013 review of 10 ways of studying rated spaced practice as one of
the 2 most useful, with testing yourself.

```sources
(source "Cepeda, Pashler, Vul, Wixted and Rohrer, Distributed Practice in Verbal Recall Tasks, Psychological Bulletin 132(3), 2006")
(source "Dunlosky and others, Improving Students' Learning With Effective Learning Techniques, Psychological Science in the Public Interest 14(1), 2013: distributed practice")
```

```check
(choice
  (ask "What did the 2006 review of spacing experiments find?")
  (right "Spaced practice helped people remember more over time than massed practice")
  (wrong "Massed practice was better, because it is all in one go"
    "It was the other way around. Spreading the same practice out helped people remember more.")
  (wrong "It made no difference how practice was spread"
    "Across many experiments, spacing made a clear difference: spaced practice won.")
  (hint "The review was about spacing. Which way did it point?"))
```

---

## Why cramming feels like it works

Cramming can get you through a test the next morning. Everything is
fresh. But what you learn in one go also fades fast. A week later,
much of it is gone.

With spaced practice, some of it fades between sessions. Getting it
back takes effort. Researchers think that this effort is one reason
spacing works: it is a desirable difficulty.

```sources
(source "Brown, Roediger and McDaniel, Make It Stick (Harvard University Press, 2014), chapter 3")
```

```check
(choice
  (ask "Tom crammed for a quiz and did well. Why might cramming still be a poor plan?")
  (right "What he crammed will fade fast, and he may need it later")
  (wrong "It is not a poor plan: he did well on the quiz"
    "Cramming can work for the next morning. But school builds on itself, and what was crammed fades quickly.")
  (wrong "Cramming never works, even for the next day"
    "It can work for a test right after. The trouble is how fast it fades afterward.")
  (hint "Think about a week after the quiz, not the quiz itself."))
```

---

## How learn does it

learn spreads out your review for you. Questions come back after gaps
of 1, 3, 7, 16 or 35 days. The gap grows each time you get a question
right the first time, without a hint.

```example
(example
  (problem "You have 60 minutes to study for a test next week. Plan it with spacing.")
  (step "Split the time into 4 sessions of 15 minutes.")
  (step "Put them on different days: Monday, Wednesday, Friday and Sunday.")
  (step "In each session, test yourself first, then check and study what you missed.")
  (answer "4 sessions of 15 minutes over a week, each one starting with a self-test."))
```

```check
(number
  (ask "You have 90 minutes of study for a test. You split them into 3 equal sessions on different days. How many minutes is each session?")
  (answer 30) (unit "minutes") (from "90 / 3")
  (wrong-if 90 "That is all the time in one session. Split it into 3 equal parts.")
  (wrong-if 270 "That multiplies by 3. Splitting into 3 sessions means dividing.")
  (hint "Share 90 minutes equally among 3 days.")
  (hint "90 divided by 3."))
```

---

## Practice

```check
(choice
  (ask "Which of these is massed practice?")
  (right "Practicing all 30 spelling words for 2 hours on Sunday")
  (wrong "Practicing the 30 words for 20 minutes on 6 different days"
    "That spreads the same 2 hours over 6 days, so it is spaced practice.")
  (wrong "Testing yourself on the 30 words once a day"
    "Once a day, with gaps between, is spaced practice.")
  (hint "Massed practice is all in one go."))
```

```check
(choice
  (ask "Why does a little forgetting between sessions help?")
  (right "Bringing back what has faded takes effort, and that effort seems to make it last")
  (wrong "It does not help: forgetting is always bad"
    "Some forgetting between sessions means you work to recall, and researchers think that effort helps the memory last.")
  (wrong "Forgetting makes room for new things"
    "That is not the reason researchers give. They point to the effort of recalling what has faded.")
  (hint "Think about desirable difficulties."))
```

---

## This week

Pick a test or task you have coming up. Instead of one long session,
plan 3 short ones on different days, and put them on a calendar.

So: the same study time, spread over days, helps you remember more and
for longer.

# Lecture

## The same time, two plans

The same amount of study helps you remember more when you spread it
over several days than when you do it all at once.

In the figure, each square is a day, and a shaded day has study on it.

Both plans have the same total time: sixty minutes. One puts it all on
day nine. The other splits it into four sessions of fifteen minutes.

```figure
(still
  (st-days 52 50 9 '(8) "all at once: 60 minutes")
  (st-days 52 120 9 '(0 2 5 8) "spread: 4 x 15 minutes")
  (st-day-numbers 52 160 9)
  (text 160 180 "day" 'small 'centre))
(if (>= (said) 2) (text 160 208 "the same 60 minutes" 'centre 'small 'bold))
```

---

## Massed and spaced

Doing all your practice on a topic in one long go is called massed
practice. Cramming the night before a test is massed practice.

Splitting the same practice into shorter sessions, with time between
them, is spaced practice.

```figure
(still
  (st-days 52 60 9 '(8) "massed: all in one go")
  (text 160 104 "like cramming" 'centre 'small))
(if (>= (said) 1)
  (begin
    (st-days 52 150 9 '(0 2 5 8) "spaced: time between")
    (st-day-numbers 52 190 9)))
```

---

## What the research found

In 2006, a team of researchers put together the results of hundreds of
experiments on spacing.

Again and again, spaced practice beat massed practice for remembering
over time.

In 2013, a review of ten ways of studying rated spacing as one of the
two most useful. The other was testing yourself.

```figure
(still
  (frame 30 44 260 70 'ink 1.5)
  (text 160 66 "2006: hundreds of experiments" 'centre 'small 'bold))
(if (>= (said) 1) (text 160 94 "spaced beat massed, again and again" 'centre 'small))
(if (>= (said) 2)
  (begin
    (frame 30 134 260 70 'ink 1.5)
    (text 160 156 "2013: ten ways of studying" 'centre 'small 'bold)
    (text 160 184 "most useful: spacing, self-testing" 'centre 'small)))
```

---

## Why cramming feels like it works

Cramming can get you through a test the next morning. Everything is
fresh.

But what you learn in one go also fades fast. A week later, much of it
is gone.

Spaced practice keeps it higher for longer. This is a sketch of the
idea, not real data.

```figure
(define (cram t) (if (< t 0.8) 0 (exp (* -7 (- t 0.8)))))
(define (spaced t)
  (cond ((< t 0.2) (exp (* -7 t)))
        ((< t 0.42) (exp (* -3.18 (- t 0.2))))
        ((< t 0.7) (exp (* -1.45 (- t 0.42))))
        (else (exp (* -0.66 (- t 0.7))))))
(define (pts f)
  (let loop ((t 1.0) (acc '()))
    (if (< t -0.001) acc
        (loop (- t 0.02) (cons (+ 30 (* 260 t)) (cons (- 180 (* 126 (f t))) acc))))))
(still
  (arrow 30 180 30 34 'ink 1.5)
  (arrow 30 180 296 180 'ink 1.5)
  (text 40 44 "how much you remember" 'small)
  (path (pts cram) 'cool 2)
  (text 40 200 "dashed: crammed" 'left 'small))
(text 250 174 "test" 'centre 'tiny)
(if (>= (said) 1) (text 280 174 "later" 'centre 'tiny))
(if (>= (said) 2)
  (begin
    (path (pts spaced) 'ink 2)
    (text 40 216 "solid: spread out" 'left 'small)
    (text 290 216 "a sketch, not data" 'right 'tiny)))
```

---

## A useful kind of hard

With spaced practice, some of what you learned fades between sessions.

So at the start of each session, getting it back takes effort. It feels
harder than doing it all at once.

Researchers think this effort is one reason spacing works. They call it
a desirable difficulty: hard in a useful way.

So a session that feels a bit hard is not failing. It is doing its job.

```figure
(still (st-curve 30 30 270 150 3))
(if (>= (said) 1)
  (begin
    (ring 84 146 5 'ink 1.5) (ring 143 112 5 'ink 1.5) (ring 219 90 5 'ink 1.5)
    (text 200 160 "each dip: work to recall" 'centre 'small)))
(if (>= (said) 2) (text 200 135 "a desirable difficulty" 'centre 'small 'bold))
```

---

## How learn spreads it

learn spreads out your reviews for you.

A question comes back after a gap of one day, then three, seven,
sixteen, or thirty-five days.

The gap grows each time you get the question right the first time,
without a hint. So things you know well come back less often.

```figure
(define gaps '("1 day" "3 days" "7 days" "16 days" "35 days"))
(define t (seconds))
(define sel (if (>= (said) 2) (+ 1 (modulo (floor (/ t 1.2)) 5)) 1))
(still
  (for-range 0 5 (lambda (i)
    (let ((bx (+ 28 (* 54 i))))
      (frame bx 90 40 40 'ink 1.5)
      (text (+ bx 20) 82 (string-append "Box " (number->string (+ i 1))) 'tiny 'centre 'bold)
      (if (< i 4) (arrow (+ bx 41) 110 (+ bx 53) 110 'ink 1.2))))))
(rect (+ 29 (* 54 (- sel 1))) 91 38 38 'warm)
(if (>= (said) 1)
  (for-range 0 5 (lambda (i) (text (+ 48 (* 54 i)) 148 (list-ref gaps i) 'tiny 'centre))))
(if (>= (said) 2) (text 160 190 "right first time: a longer gap" 'centre 'small 'bold))
```

---

## An example, slowly

Here is an example. You have eighty minutes to study for a test next
week.

Split the time into four sessions. Eighty divided by four is twenty
minutes each.

Put them on different days: Monday, Wednesday, Friday and Sunday.

In each session, test yourself first. Then check, and study what you
missed.

```figure
(define days '("M" "T" "W" "T" "F" "S" "S"))
(still
  (text 160 50 "80 minutes, test next week" 'centre 'small)
  (for-range 0 7 (lambda (i) (text (+ 88 (* 24 i)) 150 (list-ref days i) 'tiny 'centre))))
(if (>= (said) 1) (text 160 72 "80 / 4 = 20 minutes each" 'centre 'small 'bold))
(st-days 76 110 7 (if (>= (said) 2) '(0 2 4 6) '()) "one week")
(if (>= (said) 3) (text 160 186 "each time: test first, then check" 'centre 'small))
```

---

## Spot the plan

Watch out for plans that only look spaced. Sixty minutes on Friday in a
quiet room is still one session: massed.

Spacing is about time between sessions, not where you study.

Twenty minutes on Monday, Wednesday and Friday is spaced. So is testing
yourself for a few minutes once a day.

```figure
(still (st-days 76 60 7 '(4) "Friday, quiet room: massed"))
(if (>= (said) 1) (text 160 104 "it is the gaps that count" 'centre 'small))
(if (>= (said) 2)
  (begin
    (st-days 76 136 7 '(0 2 4) "Mon, Wed, Fri: spaced")
    (st-days 76 188 7 '(0 1 2 3 4 5 6) "once a day: spaced")))
```

---

## This week

Pick a test or a task you have coming up.

Instead of one long session, plan three short ones on different days.

Put them on a calendar, and start each one by testing yourself. The
same time, spread out, helps you remember more, and for longer.

```figure
(still
  (st-days 76 70 7 '() "week 1")
  (st-days 76 130 7 '() "week 2"))
(if (>= (said) 1)
  (begin
    (rect 101 71 22 20 'warm) (rect 149 71 22 20 'warm) (rect 197 71 22 20 'warm)))
(if (>= (said) 2) (text 160 196 "each one starts with a test" 'centre 'small))
```

```sources
(source "Cepeda, Pashler, Vul, Wixted and Rohrer, Distributed Practice in Verbal Recall Tasks: A Review and Quantitative Synthesis, Psychological Bulletin 132(3), 2006")
(source "Dunlosky and others, Improving Students' Learning With Effective Learning Techniques, Psychological Science in the Public Interest 14(1), 2013: distributed practice and practice testing")
(source "Elizabeth L. Bjork and Robert A. Bjork, Making Things Hard on Yourself, But in a Good Way: Creating Desirable Difficulties to Enhance Learning, in Psychology and the Real World (2011)")
```
