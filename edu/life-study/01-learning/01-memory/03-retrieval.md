# Testing yourself

```lesson
(objective "Explain retrieval practice and what the testing effect experiment found.")
(minutes 20)
(keywords "retrieval practice" "testing effect")
```

Testing yourself is one of the best ways to learn, not only a way to
find out what you know.

To **retrieve** something is to get it back. **Retrieval practice**
means pulling what you learned out of your memory, without looking,
again and again. Answering a question, writing what you remember, and
saying an answer before you check it are all retrieval practice.

```sources
(source "Brown, Roediger and McDaniel, Make It Stick (Harvard University Press, 2014), chapter 2")
```

```check
(choice
  (ask "Which of these is retrieval practice?")
  (right "Covering a list of words and trying to say what each one means")
  (wrong "Reading the list of words and their meanings again"
    "Reading puts the answer in front of you. Retrieval means getting it out of your own memory first.")
  (wrong "Copying the list of words neatly into a notebook"
    "Copying keeps the answer in view the whole time. Nothing is pulled from memory.")
  (hint "Which one makes you get the answer from your own memory?"))
```

---

## The experiment

In a study from 2006, college students read a short text for 7 minutes.
Then they either read it again, or wrote down all they could remember
of it. They wrote without looking and were not told what they got
right.

Some students took a final test 5 minutes later. Reading again did a
little better.

Others took the test 2 days or a week later. Then writing down what
they remembered did better.

```sources
(source "Roediger and Karpicke, Test-Enhanced Learning, Psychological Science 17(3), 2006, experiment 1")
```

```check
(choice
  (ask "In the experiment, when did testing beat reading again?")
  (right "On the tests 2 days and a week later")
  (wrong "On the test 5 minutes later"
    "Five minutes later, reading again did a little better. Testing pulled ahead when the final test came days later.")
  (wrong "Never: reading again was always better"
    "Reading again won only right away. For remembering over days, testing yourself won.")
  (hint "There were 3 times for the final test. Which ones did the testing group win?"))
```

---

## The testing effect

Remembering something after a test on it, better than after studying
it again for the same time, is called the **testing effect**.

Notice 2 things about the experiment:

- The students got no answers back, and testing still helped.
- Reading again looked better at first. The gain from testing showed up
  later, which is when you need it.

A test is not only a way to measure what you know. Taking one is
practice that makes the memory stronger.

```sources
(source "Roediger and Karpicke, Test-Enhanced Learning, Psychological Science 17(3), 2006")
(source "Dunlosky and others, Improving Students' Learning With Effective Learning Techniques, Psychological Science in the Public Interest 14(1), 2013: practice testing")
```

```check
(choice
  (ask "Lee says: \"Tests only measure what you know. They do not teach you anything.\" What does the testing effect say?")
  (right "Taking a test is itself practice that helps you remember")
  (wrong "Lee is right: tests only measure"
    "The students who wrote down what they remembered recalled more a week later. The test itself helped them learn.")
  (wrong "Tests help only if you get the answers back"
    "In the experiment, the students got no answers back and testing still helped. Checking your answers helps more, as the next lesson shows.")
  (hint "What happened a week later to the students who were tested?"))
```

---

## How learn does it

Every question in learn asks you before it shows you the answer. When
questions come back for review, learn shows each question on its own,
without the teaching words around it. You have to pull the answer from
memory.

```check
(choice
  (ask "Why does learn show a review question without the lesson's words?")
  (right "So you have to recall the answer, not read it")
  (wrong "To save space on the screen"
    "There is room for the words. Leaving them out is on purpose: recalling is what makes the memory stronger.")
  (wrong "Because review is only to check up on you"
    "Review is practice, not a check-up. Each question you recall strengthens that memory.")
  (hint "What is the name of the kind of practice in this lesson?"))
```

---

## Practice

```check
(choice
  (ask "You have 20 minutes to study a page for a test next week. Which plan uses retrieval practice?")
  (right "Read it once, then write down all you remember, and check")
  (wrong "Read it slowly 3 times"
    "That is all reading. It will feel familiar, but you never practice getting it out of your memory.")
  (wrong "Highlight the key sentences, then read the highlights"
    "Both steps keep the page in front of you. Retrieval means getting the ideas back without looking.")
  (hint "Which plan has a part where you do not look at the page?"))
```

```check
(choice
  (ask "A friend says testing yourself does not work, because she did worse on a quiz right after it. What is the best answer?")
  (right "Testing pays off later, after days, more than right away")
  (wrong "She must have done it wrong"
    "Maybe not. In the experiment, testing also looked worse right away. Its gain showed up days later.")
  (wrong "She is right, so she should go back to rereading"
    "One quiz right away does not show the whole picture. Over days, testing yourself beat rereading.")
  (hint "Think about the 5-minute test and the 1-week test."))
```

---

## This week

At the end of each school day, take 5 minutes. Write down what you
learned in one subject, without looking. Then check your notes.

So: getting what you learned back out of your memory makes it last
longer than reading it again.

# Lecture

## A test that teaches

Most people think a test does one thing: it finds out what you know.

That is true. But a test does something more. Taking one makes what
you know stronger.

So testing yourself is not only a check. It is one of the best ways to
learn.

```figure
(still
  (frame 110 36 100 120 'ink 1.5)
  (text 160 58 "Quiz" 'centre 'body 'bold)
  (for-range 0 4 (lambda (i) (line 124 (+ 80 (* 18 i)) 196 (+ 80 (* 18 i)) 'grey 2)))
  (text 160 182 "it finds out what you know" 'centre 'small))
(if (>= (said) 1) (text 160 200 "and it makes it stronger" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 214 "a way to learn" 'centre 'small))
```

---

## Getting it back

To retrieve something is to get it back. Retrieval practice means
pulling what you learned out of your memory, without looking, again
and again.

Answering a question is retrieval practice. So is writing down what you
remember, or saying an answer out loud before you check it.

Reading the answer, or copying it neatly, is not. The answer is in
front of you the whole time, so nothing comes out of your memory.

```figure
(still (text 160 40 "retrieve: get it back" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 50 80 "answer a question" 'small)
    (text 50 102 "write what you remember" 'small)
    (text 50 124 "say it, then check" 'small)
    (text 36 80 "+" 'small 'bold)
    (text 36 102 "+" 'small 'bold)
    (text 36 124 "+" 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 50 164 "read the answer" 'small)
    (text 50 186 "copy it neatly" 'small)
    (text 36 164 "-" 'small 'bold)
    (text 36 186 "-" 'small 'bold)))
```

---

## The experiment

In a study from 2006, college students read a short text for seven
minutes.

Then they did one of two things. Some read it again. Others wrote down
all they could remember of it, without looking.

The writers were not told what they got right or wrong. They just
wrote, and stopped.

```figure
(still
  (text 70 84 "7 minutes" 'centre 'small)
  (frame 30 92 80 36 'ink 1.5)
  (text 70 115 "read" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (arrow 112 104 148 78 'ink 1.5)
    (arrow 112 116 148 142 'ink 1.5)
    (frame 150 60 140 36 'ink 1.5)
    (text 220 83 "read again" 'centre 'small)
    (frame 150 126 140 36 'ink 1.5)
    (text 220 149 "write from memory" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "no answers given back" 'centre 'small 'bold))
```

---

## Who did better

Then came a final test, at one of three times.

Five minutes later, reading again did a little better.

But two days later, and a week later, the students who had written
down what they remembered did better.

Reading again won only right away. Writing from memory won later, and
later is when you need it: on the day of a real test.

```figure
(still
  (text 30 50 "final test" 'small 'bold)
  (text 170 50 "did better" 'small 'bold)
  (line 30 58 290 58 'ink 1))
(if (>= (said) 1)
  (begin
    (text 30 86 "5 minutes later" 'small)
    (text 170 86 "reading again" 'small)))
(if (>= (said) 2)
  (begin
    (text 30 116 "2 days later" 'small)
    (text 170 116 "writing" 'small 'bold)
    (text 30 146 "1 week later" 'small)
    (text 170 146 "writing" 'small 'bold)))
(if (>= (said) 3) (text 160 196 "later is when it counts" 'centre 'small 'bold))
```

---

## The testing effect

Remembering something better after a test on it than after studying it
again for the same time has a name. It is called the testing effect.

A test is not only a way to measure what you know. Taking one is
practice. Each time you pull an answer out, it gets easier to find the
next time.

```figure
(still (text 160 60 "the testing effect" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 116 "a test measures" 'centre 'body)
    (text 160 144 "and a test is practice" 'centre 'body 'bold)
    (text 160 190 "pull it out: easier next time" 'centre 'small)))
```

---

## Two things to notice

Notice two things about the experiment.

First, the students got no answers back, and testing still helped.
Checking your answers helps even more, as the next lesson shows.

Second, reading again looked better at first. The gain from testing
showed up later.

```figure
(still (text 160 40 "two things to notice" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (frame 30 64 260 44 'ink 1)
    (text 160 84 "no answers back, and it" 'centre 'small)
    (text 160 100 "still helped" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (frame 30 128 260 44 'ink 1)
    (text 160 148 "rereading looked better at first;" 'centre 'small)
    (text 160 164 "testing won later" 'centre 'small 'bold)))
```

---

## The mistake

That second point leads to a common mistake.

Say Nell tries testing herself for the first time. She takes a quiz
right after, and does a bit worse than usual. So she decides it does
not work, and goes back to rereading.

But she judged it too soon. In the experiment too, testing looked worse
right away. Its gain showed up days later, so she gave up just before
it would pay off.

```figure
(still
  (text 90 60 "right away" 'centre 'small 'bold)
  (text 230 60 "days later" 'centre 'small 'bold)
  (line 160 44 160 150 'grey 1))
(if (>= (said) 1) (text 90 100 "a bit worse" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 230 100 "better" 'centre 'small 'bold)
    (text 160 196 "do not judge it too soon" 'centre 'small 'bold)))
```

---

## An example, slowly

You have twenty minutes to study a page for a test next week. Here is
a plan that uses retrieval practice.

First, read the page once, carefully.

Then close it, and write down all you remember. It will feel hard. That
is fine.

Now open it and check. Mark what you missed.

If time is left, close it and try again, the missed parts first.

```figure
(still
  (text 160 50 "20 minutes" 'centre 'small 'bold)
  (frame 40 70 240 30 'ink 1.5))
(if (>= (said) 1)
  (begin (rect 41 71 70 28 'grey) (text 76 124 "read" 'centre 'small)))
(if (>= (said) 2)
  (begin (line 112 70 112 100 'ink 1.5) (text 156 124 "write" 'centre 'small 'bold)))
(if (>= (said) 3)
  (begin (line 200 70 200 100 'ink 1.5) (text 240 124 "check" 'centre 'small)))
(if (>= (said) 4) (text 160 176 "then again: missed parts first" 'centre 'small 'bold))
```

---

## How learn does it

Every question in learn asks you before it shows you the answer.

When questions come back for review, learn shows each one on its own,
without the teaching words around it.

That is on purpose. You have to pull the answer from your memory,
and that is what makes it stronger.

```figure
(still
  (frame 50 50 220 110 'ink 1.5)
  (text 160 72 "a review question" 'centre 'small 'bold)
  (text 160 120 "?" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 186 "no lesson words around it" 'centre 'small))
(if (>= (said) 2) (text 160 208 "you pull it from memory" 'centre 'small 'bold))
```

---

## This week

So: getting it back out of your memory makes it last longer than
reading it again.

This week, after school, write down what you learned in one subject,
without looking. Then check.

```figure
(still (text 160 60 "get it out, do not read it in" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 160 110 "5 minutes, one subject," 'centre 'small)
    (text 160 128 "without looking" 'centre 'small)
    (text 160 176 "then check" 'centre 'body 'bold)))
```

```sources
(source "Roediger and Karpicke, Test-Enhanced Learning, Psychological Science (2006)")
(source "Dunlosky and others, Improving Students' Learning... (2013)")
```
