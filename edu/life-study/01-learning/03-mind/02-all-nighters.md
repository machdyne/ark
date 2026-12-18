# Staying up to cram

```lesson
(objective "Explain why staying up late to cram costs more than it gains.")
(minutes 15)
```

Staying up late to cram loses twice: you get massed practice instead of
spaced practice, and you lose the sleep that helps you keep it.

Here is what each part costs:

- **Cramming** is massed practice. It can feel like it works the next
  morning, but it fades fast.
- **Losing sleep** takes away time for consolidation. Regular short
  sleep also goes with problems in attention and learning.

```sources
(source "Brown, Roediger and McDaniel, Make It Stick (Harvard University Press, 2014), chapter 3")
(source "Paruthi and others, Recommended Amount of Sleep for Pediatric Populations, Journal of Clinical Sleep Medicine 12(6), 2016")
(source "Diekelmann and Born, The Memory Function of Sleep, Nature Reviews Neuroscience 11(2), 2010")
```

```check
(choice
  (ask "Why is staying up late to cram a poor plan?")
  (right "It is massed practice, and it takes away sleep that helps memory")
  (wrong "It is a fine plan if you drink something sweet to stay awake"
    "Staying awake is not the problem it solves. The practice is still massed, and the sleep is still lost.")
  (wrong "Studying at night is always worse than in the day"
    "The time of day is not the main problem. Cramming it all in one go, and losing sleep, are.")
  (hint "The lesson named 2 costs."))
```

---

## The fix: start earlier

The way out is not to study less. It is to start sooner, so that the
night before the test is light.

```example
(example
  (problem "Rosa has a history test on Friday. She has a list of 15 dates and events.")
  (step "Monday: she learns the list and tests herself until each one is right once.")
  (step "Wednesday: she tests herself on the whole list, mixed up, and practices the ones she missed.")
  (step "Thursday evening: one short self-test, then bed at her usual time.")
  (answer "Spaced practice, a short check the night before, and a full night's sleep."))
```

```check
(choice
  (ask "What is the best thing to do the night before a test?")
  (right "A short self-test, then go to bed at your usual time")
  (wrong "Read all your notes from the start, however late it gets"
    "Rereading late into the night is massed practice and costs sleep. A short self-test shows what to look at, then sleep.")
  (wrong "Nothing at all, not even a quick check"
    "A short self-test is useful: it shows you what still needs a look. Just keep it short and sleep on time.")
  (hint "Think about both practice and sleep."))
```

---

## When you are already behind

Sometimes you start late anyway. Then, test yourself instead of
rereading, so your time goes where it helps most. Work on what you got
wrong, and still keep most of your night's sleep.

```check
(choice
  (ask "Leo has 1 evening left before a test, and has not studied. What is his best plan?")
  (right "Test himself, work on what he got wrong, and still sleep most of the night")
  (wrong "Reread the whole chapter twice, however long it takes"
    "Rereading is slow and works poorly. Testing himself shows him what to work on, and leaves time for sleep.")
  (wrong "Give up, because it is too late to do anything"
    "One evening of testing himself is much better than nothing. He can still learn a good amount.")
  (hint "Use the best method for the time he has, and protect his sleep."))
```

---

## Practice

```check
(choice
  (ask "Sara stayed up until 2:00 cramming and did well on the test the next day. What is likely to happen later?")
  (right "Much of what she crammed will fade quickly")
  (wrong "She will remember it all, because she did well"
    "Doing well the next morning does not mean it will last. Massed practice fades fast.")
  (wrong "Nothing: cramming and spacing work the same in the end"
    "Spacing helps people remember more over time. Cramming fades faster.")
  (hint "What happens to massed practice over the following weeks?"))
```

```check
(choice
  (ask "Which plan for a test in a week protects sleep best?")
  (right "Three 20-minute sessions on different days")
  (wrong "One 60-minute session the night before, after the usual bedtime"
    "That is massed practice and costs an hour of sleep. Spread it out instead.")
  (wrong "No study, and an extra hour of sleep every night"
    "Sleep helps keep what you studied, but there must be something to keep.")
  (hint "Look for spacing and normal bedtimes."))
```

---

## This week

Look at your next test or project. Put 3 short study sessions on the
calendar before the day, and write your usual bedtime next to the last
one.

So: start early, space it out, and keep your sleep, instead of
cramming late.

# Lecture

## The night before

Mateo has a test tomorrow, and he has hardly studied. So he stays up
past midnight with his notes.

When he finally goes to bed, he feels he has done all he could.

He worked hard. But staying up late to cram is a poor deal, and this
lesson shows why.

```figure
(still
  (frame 110 50 100 70 'ink 1.5)
  (for-range 0 3 (lambda (i) (line 124 (+ 70 (* 14 i)) 196 (+ 70 (* 14 i)) 'grey 2))))
(define t (seconds))
(text 160 150 (list-ref '("10 pm" "11 pm" "midnight" "1 am") (modulo (floor (/ t 2)) 4)) 'centre 'body 'bold)
(if (>= (said) 1) (text 160 180 "he did all he could?" 'centre 'small))
(if (>= (said) 2) (text 160 206 "a poor deal" 'centre 'body 'bold))
```

---

## It loses twice

Staying up late to cram loses twice.

First, it is massed practice instead of spaced practice.

Second, it takes away the sleep that helps you keep what you learned.

```figure
(still (text 160 50 "staying up to cram" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (frame 30 80 120 70 'ink 1.5)
    (text 90 110 "cost 1" 'centre 'small 'bold)
    (text 90 130 "massed" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (frame 170 80 120 70 'ink 1.5)
    (text 230 110 "cost 2" 'centre 'small 'bold)
    (text 230 130 "less sleep" 'centre 'small)))
```

---

## Cost one: massed practice

Cramming is all your practice in one long go. That is massed practice.

It can feel like it works the next morning. Everything is fresh.

But what you learn in one go fades fast. A week later, much of it is
gone, and school keeps building on it.

```figure
(define (pts)
  (let loop ((t 1.0) (acc '()))
    (if (< t 0.299) acc
        (loop (- t 0.02) (cons (+ 30 (* 260 t)) (cons (- 180 (* 126 (exp (* -6 (- t 0.3))))) acc))))))
(still
  (arrow 30 180 30 34 'ink 1.5)
  (arrow 30 180 296 180 'ink 1.5)
  (text 40 44 "how much you remember" 'small)
  (text 290 198 "time" 'right 'small))
(if (>= (said) 1)
  (begin
    (circle 108 54 4 'warm)
    (text 120 70 "fresh in the morning" 'small)))
(if (>= (said) 2)
  (begin
    (path (pts) 'ink 2)
    (text 200 150 "fades fast" 'centre 'small 'bold)))
```

---

## Cost two: lost sleep

Sleep is part of learning. While you sleep, your brain works on what
you learned that day and helps you keep it. That is called
consolidation.

So the hours you take from sleep are the hours that would have helped
you keep your cramming.

And regular short sleep, night after night, goes with problems in
attention and learning.

```figure
(still
  (text 40 66 "a usual night" 'small 'bold)
  (rect 40 74 22 20 'warm)
  (rect 62 74 218 20 'cool)
  (frame 40 74 240 20 'ink 1)
  (text 60 186 "study" 'small)
  (text 180 186 "sleep" 'small)
  (rect 40 176 14 10 'warm)
  (rect 160 176 14 10 'cool)
  (text 40 212 "8 pm" 'centre 'small)
  (text 280 212 "7 am" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 40 126 "staying up to cram" 'small 'bold)
    (rect 40 134 109 20 'warm)
    (rect 149 134 131 20 'cool)
    (frame 40 134 240 20 'ink 1)
    (text 280 126 "less sleep" 'right 'small 'bold)))
(if (>= (said) 2) (text 200 36 "night after night: worse" 'centre 'small))
```

---

## The fix: start earlier

So what should you do? The way out is not to study less.

It is to start sooner, so that the night before the test is light.

The same study time, spread over a few days, works better and lets you
sleep.

```figure
(still (text 160 50 "not less, but sooner" 'centre 'big 'bold))
(if (>= (said) 1) (st-days 76 100 7 '(0 2 5) "start sooner"))
(if (>= (said) 2) (text 160 176 "the night before: light" 'centre 'body 'bold))
```

---

## An example, slowly

Here is an example. Rosa has a history test on Friday. She has a list
of fifteen dates and events.

On Monday, she learns the list, and tests herself until each one is
right once.

On Wednesday, she tests herself on the whole list, mixed up, and
practices the ones she missed.

On Thursday evening: one short self-test, then bed at her usual time.

That is spaced practice, a short check the night before, and a full
night's sleep.

```figure
(define names '("Mon" "Tue" "Wed" "Thu" "Fri"))
(define marks (if (>= (said) 3) '(0 2 3) (if (>= (said) 2) '(0 2) (if (>= (said) 1) '(0) '()))))
(still
  (for-range 0 5 (lambda (d) (text (+ 112 (* 24 d)) 132 (list-ref names d) 'small 'centre)))
  (text 208 60 "test" 'centre 'small 'bold)
  (arrow 208 64 208 84 'ink 1))
(st-days 100 96 5 marks "")
(if (>= (said) 3) (text 160 170 "Thursday: short test, then bed" 'centre 'small))
(if (>= (said) 4) (text 160 200 "spaced, checked, slept" 'centre 'body 'bold))
```

---

## When you are already behind

Sometimes you start late anyway. It happens. Then use the best method
for the time you have.

Test yourself instead of rereading, so your time goes where it helps
most. Work on what you got wrong.

And still keep most of your night's sleep. One evening of testing
yourself, then sleep, beats a whole night of rereading.

```figure
(still (text 160 50 "one evening left?" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 60 100 "test yourself, not reread" 'small)
    (text 60 124 "work on the misses" 'small)))
(if (>= (said) 2) (text 60 160 "then sleep" 'body 'bold))
```

---

## This week

So: start early, space it out, and keep your sleep.

This week, put three short sessions before your next test. Write your
usual bedtime by the last one.

```figure
(still
  (st-days 76 100 7 '() "your calendar")
  (text 160 50 "early, spaced, slept" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (rect 77 101 22 20 'warm) (rect 125 101 22 20 'warm) (rect 197 101 22 20 'warm)
    (text 208 156 "+ usual bedtime" 'centre 'small 'bold)))
```

```sources
(source "Cepeda and others, Distributed Practice in Verbal Recall Tasks (2006)")
(source "Diekelmann and Born, The Memory Function of Sleep (2010)")
```
