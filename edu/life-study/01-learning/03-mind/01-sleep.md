# Sleep

```lesson
(objective "Say how much sleep people your age need and why sleep matters for memory.")
(minutes 15)
(keywords "consolidation (of memory)")
```

Sleep is part of learning: it helps your brain keep what you learned
during the day.

A group of sleep doctors, the American Academy of Sleep Medicine, says
how much sleep children and teenagers need each day, on a regular
basis:

| Ages | Sleep each day |
|---|---|
| 6 to 12 | 9 to 12 hours |
| 13 to 18 | 8 to 10 hours |

For adults (18 and older), a separate statement says 7 hours or more.

```figure
(graph 24 30 280 130 0 14 0 2)
(line (gx 0) (gy 0) (gx 14) (gy 0) 'ink 1.5)
(for-range 0 8
  (lambda (i)
    (line (gx (* 2 i)) (gy 0) (gx (* 2 i)) (+ (gy 0) 4) 'ink 1)
    (text (gx (* 2 i)) (+ (gy 0) 16) (number->string (* 2 i)) 'small 'centre)))
(rect (gx 9) (gy 1.7) (- (gx 12) (gx 9)) (- (gy 1.3) (gy 1.7)) 'warm)
(frame (gx 9) (gy 1.7) (- (gx 12) (gx 9)) (- (gy 1.3) (gy 1.7)) 'ink 1)
(rect (gx 8) (gy 0.7) (- (gx 10) (gx 8)) (- (gy 0.3) (gy 0.7)) 'cool)
(frame (gx 8) (gy 0.7) (- (gx 10) (gx 8)) (- (gy 0.3) (gy 0.7)) 'ink 1)
(text (gx 0) (+ (gy 1.5) 4) "ages 6 to 12" 'small)
(text (gx 0) (+ (gy 0.5) 4) "ages 13 to 18" 'small)
(text 160 (+ (gy 0) 34) "hours of sleep each day" 'small 'centre)
(caption "Recommended sleep (AASM, 2016)")
```

```sources
(source "Paruthi and others, Recommended Amount of Sleep for Pediatric Populations, Journal of Clinical Sleep Medicine 12(6), 2016 (American Academy of Sleep Medicine)")
(source "Watson and others, Recommended Amount of Sleep for a Healthy Adult, 2015 (American Academy of Sleep Medicine and Sleep Research Society)")
```

```check
(number
  (ask "Kai is 11. What is the least number of hours of sleep a day the sleep doctors recommend for him?")
  (answer 9) (unit "hours")
  (wrong-if 8 "8 hours is the least for ages 13 to 18. Kai is 11, so look at the row for 6 to 12.")
  (wrong-if 12 "12 hours is the most in the range for his age. The least is the smaller number.")
  (hint "Find the row for ages 6 to 12.")
  (hint "The range is 9 to 12 hours. Which end is the least?"))
```

---

## Why it matters

The same sleep doctors say that sleeping the recommended hours on a
regular basis goes with better attention, learning and memory, and
better health.

Sleeping less than that, regularly, goes with problems in attention,
behavior and learning.

```sources
(source "Paruthi and others, Recommended Amount of Sleep for Pediatric Populations, Journal of Clinical Sleep Medicine 12(6), 2016")
```

```check
(choice
  (ask "What do the sleep doctors link with getting too little sleep, regularly?")
  (right "Problems with attention, behavior and learning")
  (wrong "Nothing, as long as you catch up on weekends"
    "The advice is about sleeping enough on a regular basis. Regular short sleep goes with problems in attention and learning.")
  (wrong "Only feeling a bit tired in the morning"
    "Feeling tired is one part. The doctors also link it with problems in attention, behavior and learning.")
  (hint "The doctors named 3 kinds of problems. One of them is learning."))
```

---

## What sleep does for memory

A new memory starts out fragile. Over time it becomes more stable and
harder to lose. This is called **consolidation**.

Researchers have found that sleep after learning helps consolidation.
People who sleep after learning something usually remember it better
than people who stay awake for the same time.

```sources
(source "Diekelmann and Born, The Memory Function of Sleep, Nature Reviews Neuroscience 11(2), 2010")
```

```check
(choice
  (ask "What is consolidation?")
  (right "A new memory becoming more stable and harder to lose")
  (wrong "Learning something for the first time"
    "Consolidation happens after you learn something. It is the memory becoming stable, not the first learning.")
  (wrong "Forgetting what you do not need"
    "Consolidation is about keeping, not losing. It makes a new memory stronger.")
  (hint "Think of a new memory going from fragile to stable."))
```

---

## Planning sleep

To get enough sleep, work back from the time you have to get up.

```example
(example
  (problem "Ali gets up at 7:00 in the morning and wants 10 hours of sleep.")
  (step "Count back 10 hours from 7:00 in the morning.")
  (step "7 hours back is midnight. 3 more hours back is 9:00 in the evening.")
  (step "Falling asleep takes a little time, so he goes to bed a bit before 9:00.")
  (answer "Ali goes to bed a little before 9:00 in the evening."))
```

```check
(number
  (ask "Zoe falls asleep at 9:30 in the evening and wakes up at 7:00 in the morning. How many hours does she sleep?")
  (answer 9.5) (unit "hours") (from "2.5 + 7")
  (wrong-if 2.5 "That is only from 9:30 to midnight. Add the hours from midnight to 7:00.")
  (wrong-if 10.5 "Count again: 9:30 to midnight is 2 and a half hours, then 7 more.")
  (hint "First count from 9:30 to midnight.")
  (hint "2.5 hours to midnight, then 7 hours to 7:00."))
```

---

## Practice

```check
(choice
  (ask "Max has a test tomorrow. Which plan is better for his memory?")
  (right "Review a little in the evening, then sleep his usual hours")
  (wrong "Stay up 2 hours later than usual to study more"
    "Losing sleep works against him: sleep helps memories become stable, and short sleep goes with attention problems.")
  (wrong "Skip studying and sleep 14 hours"
    "Sleep helps keep what he studied, but it cannot keep what he never studied. And 14 hours is more than recommended.")
  (hint "He needs both practice and sleep."))
```

---

## This week

For 5 days, write down the time you fall asleep and the time you wake
up. Work out your hours each night. Are they in the range for your age?

So: sleep helps new memories become stable, and people your age need 9
to 12 hours (ages 6 to 12) or 8 to 10 hours (ages 13 to 18).

# Lecture

## Part of learning

Sleep is part of learning.

While you sleep, your brain is busy. It helps keep what you learned
during the day.

So sleep is not time taken away from learning. It is one of the ways
learning happens.

```figure
(still
  (circle 70 56 10 'ink) (ring 70 56 16 'ink 1)
  (circle 250 56 12 'ink) (circle 256 52 11 'paper)
  (frame 40 80 120 60 'ink 1.5)
  (text 100 116 "day: you learn" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (rect 160 80 120 60 'cool) (frame 160 80 120 60 'ink 1.5)
    (rect 172 102 96 20 'paper)
    (text 220 116 "night: kept" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 186 "sleep is part of learning" 'centre 'small 'bold))
```

---

## How much sleep

A group of sleep doctors, the American Academy of Sleep Medicine, says
how much sleep young people need each day, on a regular basis.

From ages six to twelve, it is nine to twelve hours. From thirteen to
eighteen, it is eight to ten hours.

For adults, a separate statement says seven hours or more.

```figure
(still
  (graph 40 50 240 100 0 14 0 2)
  (line (gx 0) (gy 0) (gx 14) (gy 0) 'ink 1.5)
  (for-range 0 8
    (lambda (i)
      (line (gx (* 2 i)) (gy 0) (gx (* 2 i)) (+ (gy 0) 4) 'ink 1)
      (text (gx (* 2 i)) (+ (gy 0) 16) (number->string (* 2 i)) 'small 'centre)))
  (text 160 184 "hours of sleep each day" 'small 'centre))
(if (>= (said) 1)
  (begin
    (rect (gx 9) (gy 1.7) (- (gx 12) (gx 9)) (- (gy 1.3) (gy 1.7)) 'warm)
    (frame (gx 9) (gy 1.7) (- (gx 12) (gx 9)) (- (gy 1.3) (gy 1.7)) 'ink 1)
    (text (gx 0) (+ (gy 1.5) 4) "ages 6 to 12" 'small)
    (rect (gx 8) (gy 0.7) (- (gx 10) (gx 8)) (- (gy 0.3) (gy 0.7)) 'cool)
    (frame (gx 8) (gy 0.7) (- (gx 10) (gx 8)) (- (gy 0.3) (gy 0.7)) 'ink 1)
    (text (gx 0) (+ (gy 0.5) 4) "ages 13 to 18" 'small)))
(if (>= (said) 2) (text 160 208 "adults: 7 hours or more" 'centre 'small))
```

---

## Why it matters

The same doctors say that sleeping the recommended hours, regularly,
goes with better attention, learning and memory, and better health.

Sleeping less than that, regularly, goes with problems in attention,
behavior and learning.

Notice the word regularly. It is the habit, night after night, that
counts.

```figure
(still
  (frame 30 44 260 66 'ink 1.5)
  (text 160 66 "enough sleep, regularly" 'centre 'small 'bold)
  (text 160 94 "better attention, learning, memory" 'centre 'small))
(if (>= (said) 1)
  (begin
    (frame 30 126 260 66 'ink 1.5)
    (text 160 148 "too little, regularly" 'centre 'small 'bold)
    (text 160 176 "worse attention, behavior, learning" 'centre 'small)))
(if (>= (said) 2) (text 160 214 "night after night" 'centre 'small 'bold))
```

---

## From fragile to stable

A new memory starts out fragile. It is easy to lose.

Over time, it becomes more stable and harder to lose. This is called
consolidation.

Consolidation is about keeping, not learning for the first time. It
happens after you learn.

```figure
(still
  (frame 40 80 80 60 'cool 2)
  (text 80 114 "new" 'centre 'small)
  (text 80 160 "fragile" 'centre 'small))
(if (>= (said) 1)
  (begin
    (arrow 130 110 190 110 'ink 1.5)
    (text 160 98 "time" 'centre 'tiny)
    (rect 200 80 80 60 'grey) (frame 200 80 80 60 'ink 2.5)
    (rect 214 102 52 18 'paper)
    (text 240 116 "kept" 'centre 'small 'bold)
    (text 240 160 "stable" 'centre 'small)
    (text 160 196 "consolidation" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 216 "after learning, not instead of it" 'centre 'small))
```

---

## Sleep after learning

Researchers have tested this. Some people learn something in the
evening, then sleep, and are tested in the morning.

Others learn it in the morning, stay awake, and are tested in the
evening. The time between is the same.

Those who slept usually remember more. Sleep after learning helps
consolidation.

```figure
(define (row y words mid fill)
  (text 40 (- y 8) words 'left 'small)
  (frame 40 y 40 24 'ink 1.5) (text 60 (+ y 16) "learn" 'centre 'tiny)
  (rect 84 y 152 24 fill) (frame 84 y 152 24 'ink 1)
  (rect 136 (+ y 6) 48 13 'paper)
  (text 160 (+ y 16) mid 'centre 'tiny)
  (frame 240 y 40 24 'ink 1.5) (text 260 (+ y 16) "test" 'centre 'tiny))
(still (row 60 "evening, then sleep" "asleep" 'cool))
(if (>= (said) 1)
  (begin
    (row 140 "morning, then awake" "awake" 'paper)
    (text 160 204 "the same time between" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 104 "usually remember more" 'centre 'small 'bold)
    (text 160 184 "usually remember less" 'centre 'small)))
```

---

## Not instead of study

Sleep is not a way to skip studying. It can only keep what you put in
during the day.

Say Max has a test tomorrow. Staying up two hours later to study more
works against him: he loses sleep that would help him remember.

A better plan: review a little in the evening, then sleep his usual
hours.

```figure
(still
  (text 160 46 "sleep keeps what you studied" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (frame 30 70 120 90 'ink 1.5)
    (text 90 100 "stay up late" 'centre 'small)
    (text 90 120 "to study more" 'centre 'small)
    (line 40 80 140 150 'ink 2)))
(if (>= (said) 2)
  (begin
    (frame 170 70 120 90 'ink 2.5)
    (text 230 100 "review a little," 'centre 'small)
    (text 230 120 "then usual sleep" 'centre 'small)
    (path '(214 140 224 150 246 128) 'ink 3)))
```

---

## Working back from wake-up

To get enough sleep, work back from the time you have to get up. Sam
gets up at half past six, and wants nine and a half hours of sleep.

Count back to midnight first. From midnight to half past six is six and
a half hours.

That leaves three more hours, back to nine o'clock in the evening.

Falling asleep takes a little time, so Sam goes to bed a bit before
nine.

```figure
(define (hx h) (+ 40 (* 20 (- h 20))))
(still
  (line 40 140 280 140 'ink 1.5)
  (for-range 0 13 (lambda (i) (line (+ 40 (* 20 i)) 140 (+ 40 (* 20 i)) 145 'ink 1)))
  (text (hx 20) 160 "8 pm" 'centre 'tiny) (text (hx 22) 160 "10 pm" 'centre 'tiny)
  (text (hx 24) 160 "midnight" 'centre 'tiny) (text (hx 26) 160 "2 am" 'centre 'tiny)
  (text (hx 28) 160 "4 am" 'centre 'tiny) (text (hx 30) 160 "6 am" 'centre 'tiny)
  (text (hx 32) 160 "8 am" 'centre 'tiny)
  (ring (hx 30.5) 140 5 'ink 2)
  (text (hx 30.5) 70 "up 6:30" 'centre 'small))
(if (>= (said) 1)
  (begin
    (arrow (hx 30.5) 110 (hx 24) 110 'ink 1.5)
    (text (hx 27.25) 102 "6 1/2 h" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (arrow (hx 24) 110 (hx 21) 110 'ink 1.5)
    (text (hx 22.5) 102 "3 h" 'centre 'small)
    (rect (hx 21) 132 (- (hx 30.5) (hx 21)) 8 'cool)))
(if (>= (said) 3)
  (begin
    (ring (hx 20.75) 140 5 'warm 2)
    (text 160 200 "in bed a little before 9 pm" 'centre 'small 'bold)))
```

---

## Counting your hours

Now the other way round. Say you fall asleep at a quarter past ten, and
wake at seven.

From a quarter past ten to midnight is an hour and three quarters. Then
seven more hours to seven o'clock.

That is eight and three quarter hours. For someone aged six to twelve,
that is less than nine, so an earlier bedtime would help.

```figure
(define (hx h) (+ 40 (* 20 (- h 20))))
(still
  (line 40 140 280 140 'ink 1.5)
  (for-range 0 13 (lambda (i) (line (+ 40 (* 20 i)) 140 (+ 40 (* 20 i)) 145 'ink 1)))
  (text (hx 20) 160 "8 pm" 'centre 'tiny) (text (hx 22) 160 "10 pm" 'centre 'tiny)
  (text (hx 24) 160 "midnight" 'centre 'tiny) (text (hx 26) 160 "2 am" 'centre 'tiny)
  (text (hx 28) 160 "4 am" 'centre 'tiny) (text (hx 30) 160 "6 am" 'centre 'tiny)
  (text (hx 32) 160 "8 am" 'centre 'tiny)
  (rect (hx 22.25) 132 (- (hx 31) (hx 22.25)) 8 'cool))
(if (>= (said) 1)
  (begin
    (arrow (hx 22.25) 110 (hx 24) 110 'ink 1.5)
    (text (hx 23.1) 96 "1 3/4 h" 'centre 'small)
    (arrow (hx 24) 110 (hx 31) 110 'ink 1.5)
    (text (hx 27.5) 102 "7 h" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "8 3/4 hours: less than 9" 'centre 'small 'bold))
```

---

## This week

Sleep helps new memories become stable.

From ages six to twelve, people need nine to twelve hours a day. From
thirteen to eighteen, eight to ten.

This week, for five days, write down when you fall asleep and when you
wake. Work out your hours each night. Are they in the range for your
age?

```figure
(still (text 160 40 "sleep keeps what you learn" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 160 66 "6 to 12: 9 to 12 hours" 'centre 'small)
    (text 160 84 "13 to 18: 8 to 10 hours" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 76 116 "asleep" 'centre 'tiny) (text 160 116 "awake" 'centre 'tiny) (text 244 116 "hours" 'centre 'tiny)
    (for-range 0 5 (lambda (i)
      (frame 34 (+ 122 (* 18 i)) 84 18 'ink 1)
      (frame 118 (+ 122 (* 18 i)) 84 18 'ink 1)
      (frame 202 (+ 122 (* 18 i)) 84 18 'ink 1)))))
```

```sources
(source "Paruthi and others, Recommended Amount of Sleep for Pediatric Populations, Journal of Clinical Sleep Medicine 12(6), 2016 (American Academy of Sleep Medicine)")
(source "Watson and others, Recommended Amount of Sleep for a Healthy Adult, Journal of Clinical Sleep Medicine 11(6), 2015 (American Academy of Sleep Medicine and Sleep Research Society)")
(source "Diekelmann and Born, The Memory Function of Sleep, Nature Reviews Neuroscience 11(2), 2010")
```
