# Forgetting

```lesson
(objective "Explain that memories fade without use, and that bringing them back slows the fading.")
(minutes 15)
(keywords "forgetting curve" "review (of what you learned)")
```

You forget most new things fast, unless you use them. In this course
you learn ways of studying that make what you learn last.

About 140 years ago, Hermann Ebbinghaus learned long lists of made-up
syllables. Then he measured how much he still knew after different
amounts of time. He forgot a lot in the first hours and days. After
that, he forgot more slowly.

A graph of how much you still remember as time goes by is called a
**forgetting curve**. The figure is a sketch of its shape, not real
data.

```figure
(st-curve 30 30 270 150 0)
(caption "A sketch of the idea, not real data")
```

```sources
(source "Hermann Ebbinghaus, Memory: A Contribution to Experimental Psychology (1885; English translation 1913)")
```

```check
(choice
  (ask "When does a forgetting curve fall fastest?")
  (right "Soon after you learn something")
  (wrong "By the same amount every day"
    "The curve is not a straight line. Most of the forgetting happens early, and then it slows down.")
  (wrong "Only after many weeks"
    "Forgetting starts right away. That is why the curve drops most steeply at the start.")
  (hint "Look at the left part of the curve. Is it steep or flat?"))
```

---

## Bringing a memory back

Forgetting is not the end of the story. Each time you bring a memory
back, it gets easier to find again. Coming back to something you
learned is a **review**. After each review, a memory tends to fade more
slowly than before.

Move the slider to add reviews. The dashed line is the same memory
with no reviews.

```figure
(define n (slider 'reviews 0 3 0 "Reviews" 1))
(st-curve 30 30 270 150 n)
(caption "A sketch of the idea, not real data")
```

```sources
(source "Hermann Ebbinghaus, Memory: A Contribution to Experimental Psychology (1885; English translation 1913)")
(source "Brown, Roediger and McDaniel, Make It Stick (Harvard University Press, 2014), chapter 2")
```

```check
(choice
  (ask "Mia learns 10 new words on Monday. Which plan helps her remember them in 2 weeks?")
  (right "Try to recall them again a few times over the 2 weeks")
  (wrong "Learn them very well on Monday, then leave them"
    "Even things learned well fade if they are never used. Coming back to them later slows the fading.")
  (wrong "Wait until the day before she needs them"
    "By then most of the words will have faded. Short reviews along the way keep them from fading so far.")
  (hint "Look at the slider figure. What keeps the curve high?"))
```

---

## How learn does it

learn uses this idea. When you open a lesson, it can start with a
**warm-up**: up to 3 questions from the same course that are due to
come back. You can skip it with Esc, but it is there to bring
old memories back before they fade.

```check
(choice
  (ask "Why does a lesson in learn sometimes start with questions from earlier lessons?")
  (right "To bring back old memories before they fade too far")
  (wrong "To check that you did the earlier lessons"
    "learn already keeps your progress. The old questions are there to help you remember, not to check up on you.")
  (wrong "To fill time before the new lesson"
    "Bringing back what you learned earlier is one of the most useful things a lesson can do. It is not filler.")
  (hint "Think about the forgetting curve. What do reviews do to it?"))
```

---

## Practice

```check
(choice
  (ask "You read a page about volcanoes on Sunday. On Friday you remember only a little of it. What does that show?")
  (right "Normal forgetting: memories fade without use")
  (wrong "You are bad at remembering things"
    "Everyone forgets new things quickly at first. Forgetting like this is normal, not a sign that something is wrong with you.")
  (wrong "The page was too hard to learn"
    "Even easy things fade if you never come back to them. The fix is to bring them back, not to find easier pages.")
  (hint "Does the forgetting curve happen to some people, or to everyone?"))
```

```check
(choice
  (ask "What does a review do to a memory, as the sketch shows it?")
  (right "It brings the memory back up, and then it fades more slowly")
  (wrong "It stops the memory from ever fading again"
    "Memories still fade after a review, only more slowly. That is why more than one review helps.")
  (wrong "Nothing, if you already learned it once"
    "Learning once is a start, but the curve keeps falling. A review lifts it and slows the fall.")
  (hint "Move the slider back to 1 review and look at the curve after it."))
```

---

## This week

Today, pick one thing you learned at school or in learn. Tomorrow,
before you look at it again, try to say or write what you remember.
Then check.

So: memories fade fast at first, and every time you bring one back, it
fades more slowly.

# Lecture

## Everyone forgets

You forget most new things fast, unless you use them.

That is normal. It happens to everyone, and it is not a sign that
something is wrong with you.

In this course you learn ways of studying that make what you learn
last. It starts with how forgetting works.

```figure
(still
  (st-days 40 100 10 '(0) "you learn it on day 1")
  (st-day-numbers 40 136 10))
(if (>= (said) 1) (text 160 170 "fading is normal" 'centre 'small))
(if (>= (said) 2) (text 160 196 "this course: make it last" 'centre 'small 'bold))
```

---

## A scientist tests himself

About 140 years ago, a German scientist, Hermann Ebbinghaus, tested his
own memory.

He learned long lists of made-up syllables, like dax and bok. They had
no meaning to help him, so he was testing memory alone.

Later, he learned each list again, and timed it. If the second time
was much quicker than the first, he still knew a lot. The less time he
saved, the more he had forgotten.

He forgot a lot in the first hours and days. After that, he forgot
more slowly.

```figure
(define (card i words)
  (let ((x (+ 40 (* 84 (modulo i 3)))) (y (+ 50 (* 50 (floor (/ i 3))))))
    (frame x y 72 36 'ink 1.5)
    (text (+ x 36) (+ y 24) words 'centre 'body 'bold)))
(still (text 160 36 "Ebbinghaus, 1880s" 'centre 'small))
(if (>= (said) 1)
  (begin
    (card 0 "DAX") (card 1 "BOK") (card 2 "ZUP")
    (card 3 "MIV") (card 4 "RUL") (card 5 "TEG")
    (text 160 164 "no meaning to lean on" 'centre 'small)))
(if (>= (said) 2) (text 160 186 "later: how much faster to relearn?" 'centre 'small))
(if (>= (said) 3) (text 160 208 "fast at first, then slowly" 'centre 'small 'bold))
```

---

## The forgetting curve

A graph of how much you still remember, as time goes by, is called a
forgetting curve.

Up the side is how much you remember. Along the bottom is time.

This one is a sketch of its shape, not real data.

```figure
(still (st-curve 30 30 270 150 0))
(if (>= (said) 1)
  (begin
    (text 200 60 "up: how much is left" 'centre 'small)
    (text 200 78 "along: time" 'centre 'small)))
(if (>= (said) 2) (text 200 110 "a sketch, not real data" 'centre 'small 'bold))
```

---

## Steep, then flat

Look at the shape. It falls fastest at the start, soon after you learn
something.

Then it flattens out. What is left fades more slowly.

A common mistake is to think you lose the same amount every day, like
a straight line. You do not: most of the forgetting happens early.

```figure
(still (st-curve 30 30 270 150 0))
(if (< (said) 2) (text 70 80 "fast at first" 'left 'small 'bold))
(if (>= (said) 1) (text 200 168 "then slowly" 'centre 'small))
(if (>= (said) 2)
  (begin
    (line 30 45 300 180 'cool 1.5)
    (text 240 110 "not a straight line" 'centre 'tiny)))
```

---

## Bringing it back

Forgetting is not the end of the story. Each time you bring a memory
back, it gets easier to find again.

Coming back to something you learned is called a review.

After a review, the memory tends to fade more slowly than before. The
dashed line is the same memory with no review.

```figure
(still (st-curve 30 30 270 150 1))
(if (>= (said) 1) (text 200 60 "one review" 'centre 'small 'bold))
(if (>= (said) 2) (text 200 80 "dashed: no review" 'centre 'small))
```

---

## Again and again

A second review lifts it again, and now it fades more slowly still.

A third, and the curve stays higher for longer.

Reviews can be short: a few questions, a few minutes.

When to review, and how far apart, is the next lesson.

```figure
(define n (if (>= (said) 1) 3 2))
(st-curve 30 30 270 150 n)
(text 240 150 (if (= n 3) "three reviews" "two reviews") 'centre 'small 'bold)
(if (>= (said) 2) (text 240 168 "short is fine" 'centre 'small))
```

---

## Recall first, then check

How you review matters too. Reading your notes again feels easy, but it
does less than you might think.

Trying to recall first, before you look, works better. Then check what
you got right.

Struggling a little to remember is not a sign of failure. That effort
is part of what makes the memory stronger.

```figure
(still
  (text 90 50 "read again" 'centre 'small)
  (frame 30 60 120 110 'ink 1.5)
  (for-range 0 6 (lambda (i) (line 42 (+ 80 (* 14 i)) 138 (+ 80 (* 14 i)) 'grey 2))))
(if (>= (said) 1)
  (begin
    (text 230 50 "recall, then check" 'centre 'small 'bold)
    (frame 170 60 120 110 'ink 2.5)
    (text 230 110 "?" 'centre 'big 'bold)
    (path '(214 140 224 150 246 126) 'ink 3)))
(if (>= (said) 2) (text 160 200 "the effort helps it stick" 'centre 'small 'bold))
```

---

## An example, slowly

Here is an example. Leo learns ten spelling words on day one. His test
is on day ten.

Plan one: he learns them very well on day one, then leaves them. By day
ten, most have faded.

Plan two: he waits, and crams on day nine. The words are fresh for the
test, but only just learned, so they fade fast after it.

Plan three: he learns them on day one, then tries to recall them on
days three, six and nine. Each recall lifts the curve, so the words
last.

```figure
(still
  (st-day-numbers 40 216 10)
  (text 268 36 "test" 'centre 'small 'bold)
  (arrow 268 40 268 50 'ink 1))
(if (>= (said) 1) (st-days 40 60 10 '(0) "learn well, then leave"))
(if (>= (said) 2) (st-days 40 120 10 '(8) "cram the night before"))
(if (>= (said) 3) (st-days 40 180 10 '(0 2 5 8) "learn, then recall 3 times"))
```

---

## How learn does it

learn uses this idea. When you open a lesson, it can start with a
warm-up: up to three questions from the same course that are due to
come back.

You can skip it with the Escape key. But it is there to bring old
memories back before they fade too far.

It is not a check on you. learn already keeps your progress; the
warm-up is there to help you remember.

```figure
(still
  (frame 40 40 240 164 'ink 1.5)
  (text 160 64 "Warm-up" 'centre 'body 'bold)
  (for-range 0 3 (lambda (i)
    (frame 60 (+ 80 (* 32 i)) 200 24 'ink 1)
    (text 160 (+ 96 (* 32 i)) "a question from before" 'centre 'tiny))))
(if (>= (said) 1) (text 160 190 "Esc skips it" 'centre 'small))
(if (>= (said) 2) (text 160 216 "to help, not to check" 'centre 'tiny))
```

---

## This week

So: memories fade fast at first. That is normal, and it happens to
everyone.

Every time you bring one back, it fades more slowly.

This week, pick one thing you learned today. Tomorrow, before you look
at it, try to say or write what you remember. Then check.

```figure
(still (st-curve 40 40 240 110 3))
(if (>= (said) 1) (text 160 190 "each review slows it" 'centre 'small))
(if (>= (said) 2) (text 160 212 "tomorrow: recall, then check" 'centre 'small 'bold))
```

```sources
(source "Hermann Ebbinghaus, Memory: A Contribution to Experimental Psychology (1885; English translation 1913)")
(source "Jaap M. J. Murre and Joeri Dros, Replication and Analysis of Ebbinghaus' Forgetting Curve, PLOS ONE 10(7) (2015)")
(source "Henry L. Roediger III and Jeffrey D. Karpicke, Test-Enhanced Learning: Taking Memory Tests Improves Long-Term Retention, Psychological Science 17(3) (2006)")
(source "John Dunlosky and others, Improving Students' Learning With Effective Learning Techniques, Psychological Science in the Public Interest 14(1) (2013)")
```
