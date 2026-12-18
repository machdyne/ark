# Getting ready for a test

```lesson
(objective "Prepare for a test with a plan that starts early and uses practice tests.")
(minutes 20)
```

The best way to get ready for a test is to start early and test
yourself many times before the real one.

Practice tests do 2 jobs. They are retrieval practice, so they make
memories stronger. And they show you what you do not know yet, which
is hard to judge by feeling alone. Then you know where to spend your
time.

```sources
(source "Brown, Roediger and McDaniel, Make It Stick (Harvard University Press, 2014), chapters 2 and 5")
```

```check
(choice
  (ask "What are the 2 jobs of a practice test?")
  (right "It strengthens memory, and it shows what you do not know yet")
  (wrong "It shows your grade, and it saves study time"
    "A practice test is not graded. It is practice that strengthens memory and points out gaps.")
  (wrong "It only shows what you do not know"
    "That is one job. The other is that answering questions is retrieval practice, which strengthens memory.")
  (hint "One job is from the testing effect lesson. The other is about the illusion of knowing."))
```

---

## Make it like the real test

A practice test helps most when it asks what the real test will ask:

- questions of all the kinds, mixed, not in blocks;
- no notes or book open;
- the same kind of answers: written out if the test wants them written
  out.

Afterward, check every answer and work on the ones you missed.

```check
(choice
  (ask "Your test will have mixed fraction and decimal problems. Which practice test is best?")
  (right "Mixed fraction and decimal problems, with no notes")
  (wrong "All the fraction problems first, then all the decimal ones"
    "That is blocked. On the real test, they are mixed, so you also need to practice telling them apart.")
  (wrong "Mixed problems, with your notes open beside you"
    "With notes open, you can look things up instead of recalling them. The real test has no notes.")
  (hint "Make it like the real test."))
```

---

## Plan back from the test day

```example
(example
  (problem "Your science test is in 10 days. It covers 3 topics.")
  (step "Day 1: list the topics and make questions or flashcards for each.")
  (step "Days 2, 4 and 6: a short self-test on all 3 topics, mixed. Work on what you missed.")
  (step "Day 8: a full practice test, like the real one. Check it and fix your gaps.")
  (step "Day 9: a short self-test on the things you missed, then your usual bedtime.")
  (answer "Spaced self-tests, mixed topics, a practice test, and sleep before day 10."))
```

```check
(number
  (ask "In that plan, how many days of study are there before the test on day 10?")
  (answer 6) (unit "days")
  (true "1 + 3 + 1 + 1 = 6")
  (wrong-if 10 "Not every day has study on it: the plan has gaps. Count the days named in the plan.")
  (wrong-if 9 "Count only the days the plan names: day 1; days 2, 4 and 6; day 8; day 9.")
  (hint "List the days: 1, 2, 4, 6, 8, 9.")
  (hint "Count them."))
```

---

## Practice

```check
(choice
  (ask "Lily's test is in 2 weeks. When should she start?")
  (right "This week, with short sessions spread out over the 2 weeks")
  (wrong "The night before, so it is fresh"
    "That is cramming. It is fresh the next morning, but she gets less practice and less sleep, and it fades fast.")
  (wrong "Only after she feels ready"
    "Feeling ready is not a good guide. Practice tests will show her what she knows, so she should start them early.")
  (hint "Think about spacing, and about the illusion of knowing."))
```

```check
(choice
  (ask "After a practice test, what should you do with the answers?")
  (right "Check every one, and work on the ones you missed")
  (wrong "Look only at your score"
    "The score is not the useful part. The questions you missed tell you exactly what to study.")
  (wrong "Throw the test away, since it did not count"
    "It counted for your learning. The mistakes on it show you what to work on.")
  (hint "Feedback."))
```

---

## This week

For your next test, write a plan back from the test day: when you make
questions, when you test yourself, and when you take a practice test.

So: start early, test yourself often in mixed practice tests, check
every answer, and sleep before the day.

# Lecture

## Test before the test

The best way to get ready for a test is simple to say. Start early,
and test yourself many times before the real one.

This lesson puts together everything in the course so far: recall,
spacing, mixing, feedback and sleep.

By the end, you will have a plan you can use for any test.

```figure
(still (text 160 50 "test before the test" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 100 "recall    spacing    mixing" 'centre 'small)
    (text 160 124 "feedback    sleep" 'centre 'small)))
(if (>= (said) 2) (text 160 180 "one plan, for any test" 'centre 'body 'bold))
```

---

## Two jobs

A practice test does two jobs at once.

First, it is retrieval practice. Each answer you pull out of memory
makes that memory stronger.

Second, it shows you what you do not know yet. That is hard to judge
by feeling alone, because familiar can feel like known.

```figure
(still (text 160 40 "a practice test" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (frame 30 64 120 70 'ink 1.5)
    (text 90 92 "job 1" 'centre 'small 'bold)
    (text 90 114 "makes it stronger" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (frame 170 64 120 70 'ink 1.5)
    (text 230 92 "job 2" 'centre 'small 'bold)
    (text 230 114 "shows the gaps" 'centre 'small)
    (text 160 176 "feeling ready is not a guide" 'centre 'small)))
```

---

## Where to spend your time

That second job saves you time. Without a test, you might spend an
hour on things you already know.

With one, you can see the gaps. Then you spend your time there.

Think of it like a map of what you know, with the empty parts marked.

```figure
(define known '(1 1 0 1 0 1 1 1 0 1 1 1))
(still
  (for-range 0 12 (lambda (i)
    (let ((x (+ 70 (* 46 (modulo i 4)))) (y (+ 50 (* 40 (floor (/ i 4))))))
      (frame x y 40 32 'ink 1)))))
(if (>= (said) 1)
  (for-range 0 12 (lambda (i)
    (let ((x (+ 70 (* 46 (modulo i 4)))) (y (+ 50 (* 40 (floor (/ i 4))))))
      (if (= (list-ref known i) 1) (rect (+ x 2) (+ y 2) 36 28 'grey))))))
(if (>= (said) 2) (text 160 196 "empty boxes: study here" 'centre 'small 'bold))
```

---

## Make it like the real test

A practice test helps most when it asks what the real test will ask.

Mix questions of all the kinds, not in blocks. On the real test, you
have to tell the kinds apart.

Keep your notes and book closed. On the real test, they will be.

And give the same kind of answers. If the test wants answers written
out, write them out.

```figure
(still (text 160 40 "like the real test" 'centre 'body 'bold))
(if (>= (said) 1) (text 40 86 "all kinds, mixed" 'small))
(if (>= (said) 2) (text 40 116 "notes and book closed" 'small))
(if (>= (said) 3) (text 40 146 "the same kind of answers" 'small))
(if (>= (said) 1) (st-seq 180 70 "ABCA" ""))
```

---

## Then check

Afterward, check every answer. A practice test you never check is only
half used.

Look at what you missed. Find out the right answer, and work on it.

The score is not the useful part. The questions you missed tell you
exactly what to study next.

```figure
(still
  (frame 70 40 180 120 'ink 1.5)
  (for-range 0 4 (lambda (i)
    (line 90 (+ 66 (* 24 i)) 200 (+ 66 (* 24 i)) 'grey 2))))
(if (>= (said) 1)
  (begin
    (path '(212 62 218 68 230 54) 'ink 2.5)
    (line 212 82 228 96 'bad 2.5) (line 228 82 212 96 'bad 2.5)
    (path '(212 110 218 116 230 102) 'ink 2.5)
    (path '(212 134 218 140 230 126) 'ink 2.5)))
(if (>= (said) 2) (text 160 196 "the misses: what to study" 'centre 'small 'bold))
```

---

## Plan back from the day

Now the plan. Start with the test day, and plan backward from it.

The night before should be light: a short check, and sleep.

Before that, a full practice test, with time left to fix your gaps.

And before that, short self-tests, spread out, from as early as you
can.

```figure
(still
  (line 30 110 290 110 'ink 1.5)
  (circle 280 110 6 'ink)
  (text 280 92 "test" 'centre 'small 'bold)
  (arrow 270 180 50 180 'grey 1.5)
  (text 160 200 "plan back from the day" 'centre 'small))
(if (>= (said) 1)
  (begin
    (dot 240 110 'warm)
    (text 240 160 "light" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (dot 180 110 'warm)
    (text 180 136 "practice test" 'centre 'small 'bold)))
(if (>= (said) 3)
  (begin
    (text 70 136 "self-tests" 'centre 'small)
    (dot 50 110 'ink) (dot 80 110 'ink) (dot 110 110 'ink)))
```

---

## An example, slowly

Here is an example. Your science test is in ten days, and it covers
three topics.

On day one, list the topics, and make questions or flashcards for
each.

On days two, four and six, take a short self-test on all three topics,
mixed. Work on what you missed.

On day eight, take a full practice test, like the real one. Check it,
and fix your gaps.

On day nine, a short self-test on the things you missed, then your
usual bedtime.

```figure
(define s (said))
(define marks
  (if (>= s 4) '(0 1 3 5 7 8)
    (if (>= s 3) '(0 1 3 5 7)
      (if (>= s 2) '(0 1 3 5)
        (if (>= s 1) '(0) '())))))
(still
  (for-range 0 10 (lambda (d) (text (+ 52 (* 24 d)) 138 (number->string (+ d 1)) 'small 'centre)))
  (text 268 62 "test" 'centre 'small 'bold)
  (arrow 268 66 268 94 'ink 1))
(st-days 40 100 10 marks "")
(if (= s 1) (text 160 180 "day 1: make questions" 'centre 'small 'bold))
(if (= s 2) (text 160 180 "days 2, 4, 6: mixed self-tests" 'centre 'small 'bold))
(if (= s 3) (text 160 180 "day 8: a full practice test" 'centre 'small 'bold))
(if (>= s 4) (text 160 180 "day 9: short check, then bed" 'centre 'small 'bold))
```

---

## Everything together

Look at what that plan uses. The self-tests are retrieval practice.

They are spread out, so it is spaced. The topics are mixed. Every
answer is checked, so you get feedback.

And the night before ends with sleep, not cramming. Each idea from
this course has a place in it.

```figure
(still
  (text 160 40 "the plan uses it all" 'centre 'body 'bold)
  (text 40 80 "self-tests: recall" 'small))
(if (>= (said) 1)
  (begin
    (text 40 106 "spread out: spacing" 'small)
    (text 40 132 "topics mixed: mixing" 'small)
    (text 40 158 "answers checked: feedback" 'small)))
(if (>= (said) 2) (text 40 184 "the night before: sleep" 'small 'bold))
```

---

## This week

So: start early, take mixed practice tests, check every answer, and
sleep.

This week, plan back from your next test day: questions, self-tests, a
practice test.

```figure
(still (text 160 60 "plan back from the day" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 116 "your next test" 'centre 'body)
    (text 160 166 "questions, self-tests, practice test" 'centre 'small 'bold)))
```

```sources
(source "Brown, Roediger and McDaniel, Make It Stick (2014)")
(source "Dunlosky and others, Improving Students' Learning... (2013)")
```
