# When hard is good

```lesson
(objective "Explain why effort and mistakes, followed by feedback, help learning.")
(minutes 20)
(keywords "desirable difficulty" "feedback (on an answer)")
```

Study that takes effort often works better than study that feels easy.
Struggling a little to recall something is a sign that you are
learning, not that you are failing.

Something that makes learning feel harder and slower, but helps you
remember better later, is a **desirable difficulty**. Testing yourself
instead of rereading is one. You meet 2 more in the next unit.

Not every difficulty is desirable. If something is so hard that you
cannot do it at all, even with effort, you need to learn the steps
before it first.

```sources
(source "Brown, Roediger and McDaniel, Make It Stick (Harvard University Press, 2014), chapter 4")
```

```check
(choice
  (ask "Jo finds testing herself harder than rereading. What does that mean?")
  (right "The effort is part of why testing works so well")
  (wrong "Testing must be the wrong way for her"
    "Feeling harder is not a sign that it is wrong. The effort of recalling is what makes the memory stronger.")
  (wrong "She should only study in ways that feel easy"
    "Easy study, like rereading, feels good but helps less. A little struggle is often a good sign.")
  (hint "What is a desirable difficulty?"))
```

---

## Mistakes

When you try to recall something, sometimes you get it wrong. That is
fine, as long as you then find out what is right.

Being told whether your answer was right, and what the right answer
is, is called **feedback**. A mistake followed by feedback is part of
learning. A mistake nobody corrects can stay with you.

```sources
(source "Brown, Roediger and McDaniel, Make It Stick (Harvard University Press, 2014), chapter 4")
(source "Dunlosky and others, Improving Students' Learning With Effective Learning Techniques, Psychological Science in the Public Interest 14(1), 2013: practice testing")
```

```check
(choice
  (ask "Ben gets 4 of 10 quiz questions wrong. What is most useful?")
  (right "Find out the right answers, and try those questions again another day")
  (wrong "Forget about it: those 4 were too hard for him"
    "Those 4 are just what he needs to work on. With feedback, the mistakes show him what to learn.")
  (wrong "Stop doing quizzes until he knows everything"
    "Quizzes are how he finds out what he does not know yet. Mistakes on them are useful, if he checks them.")
  (hint "What should follow a mistake?"))
```

---

## How learn does it

In learn, a wrong answer usually gets feedback that explains the
mistake, and you get a second try. After 2 wrong tries (or 1, when
there are only 2 answers to pick from), learn shows you the answer.

F5 gives a hint, and there can be up to 3. A question you answer after
a hint, or miss, counts as not known yet. It comes back for review the
next day, so you get to recall it on your own.

```check
(choice
  (ask "Why does learn count an answer given after a hint as not known yet?")
  (right "Getting it with help is not the same as recalling it on your own")
  (wrong "To punish you for using hints"
    "It is not a punishment. The question just comes back sooner, so you get to practice recalling it alone.")
  (wrong "Because hints always give the answer away"
    "The first hint is only a nudge. But any help means you did not recall it completely alone.")
  (hint "When does a memory get stronger: when you are helped, or when you recall it yourself?"))
```

---

## Using hints well

A hint is most useful after you have really tried.

```example
(example
  (problem "A question asks for the capital of Kenya, and you are not sure.")
  (step "Try first. Give the best answer you can, even a guess.")
  (step "If you are stuck after trying, take one hint, not all of them.")
  (step "Look at the answer and the feedback. Notice why the answer is what it is.")
  (answer "The question comes back the next day, and you try it again on your own."))
```

```check
(choice
  (ask "You are stuck on a question. What is the best first move?")
  (right "Try to answer it yourself, even if you have to guess")
  (wrong "Press F5 three times right away"
    "Taking every hint at once skips the effort that helps you learn. Try first, then take one hint.")
  (wrong "Skip it, because it is too hard"
    "Trying and getting feedback is how you learn it. Skipping means it never gets practiced.")
  (hint "Effort first, help second."))
```

---

## Practice

```check
(choice
  (ask "Which of these is a desirable difficulty?")
  (right "Trying to recall a list before looking at it again")
  (wrong "Reading in a room so noisy that you cannot think"
    "Noise does not help memory. A desirable difficulty is effort spent on the thing you are learning.")
  (wrong "A book far too hard for you to understand at all"
    "If you cannot do it even with effort, the difficulty is not desirable. Learn the earlier steps first.")
  (hint "A desirable difficulty is effort that you can manage, spent on the thing itself."))
```

```check
(choice
  (ask "What is feedback on an answer?")
  (right "Being told whether you were right, and what the right answer is")
  (wrong "Your score at the end of a test"
    "A score tells you how many you got right, but not which ones or why. Feedback tells you what is right.")
  (wrong "A hint before you answer"
    "A hint comes before your answer. Feedback comes after it.")
  (hint "Feedback comes after you answer."))
```

---

## This week

The next time a question feels hard, try it before you look anything
up. Then check, and write down the right answer next to your try.

So: effort that you can manage, followed by feedback on your mistakes,
makes learning last.

# Lecture

## Hard can be good

Here is something that sounds wrong at first. Study that takes effort
often works better than study that feels easy.

When you struggle a little to recall something, it can feel like
failing. It is not. It is a sign that you are learning.

This lesson is about which kind of hard is good, and what to do with
your mistakes.

```figure
(still (text 160 50 "easy is not always best" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 100 "a little struggle:" 'centre 'small)
    (text 160 120 "learning, not failing" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 100 180 "good hard" 'centre 'small)
    (text 220 180 "mistakes" 'centre 'small)))
```

---

## A desirable difficulty

Something that makes learning feel harder and slower, but helps you
remember better later, is called a desirable difficulty. Desirable
means worth wanting.

The scientist Robert Bjork gave the idea this name.

You already know one: testing yourself instead of rereading. You meet
two more in the next unit.

```figure
(still
  (text 160 50 "desirable difficulty" 'centre 'big 'bold)
  (text 160 90 "harder and slower now" 'centre 'small)
  (text 160 108 "remembered better later" 'centre 'small 'bold))
(if (>= (said) 1) (text 160 146 "named by Robert Bjork" 'centre 'small))
(if (>= (said) 2) (text 160 190 "one you know: test yourself" 'centre 'small 'bold))
```

---

## Now and later

Think of two students. Pip rereads a page. It feels smooth, and Pip
feels sure.

Cass closes the page and tries to recall it. It feels slow, and Cass
gets some things wrong.

Today, Pip feels better. But a week later, Cass is likely to remember
more. How study feels today is a poor guide to how well it works.

```figure
(still
  (text 90 46 "Pip" 'centre 'body 'bold)
  (text 230 46 "Cass" 'centre 'body 'bold)
  (line 160 34 160 170 'grey 1)
  (text 90 80 "rereads" 'centre 'small)
  (text 90 100 "today: easy" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 230 80 "recalls" 'centre 'small)
    (text 230 100 "today: hard" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 90 146 "later: less" 'centre 'small)
    (text 230 146 "later: more" 'centre 'small 'bold)
    (text 160 200 "how it feels misleads" 'centre 'small 'bold)))
```

---

## Not every kind of hard

Not every difficulty is desirable. The good kind is effort that you
can manage, spent on the thing you are learning.

Reading in a room so noisy you cannot think is hard, but it does not
help. The effort goes into the noise, not the lesson.

And if something is so hard that you cannot do it at all, even with
effort, step back. Learn the steps before it first.

```figure
(still
  (line 40 110 280 110 'ink 2)
  (text 40 130 "too easy" 'small)
  (text 280 130 "too hard" 'small 'right)
  (rect 120 100 80 20 'grey)
  (text 160 86 "effort you can manage" 'centre 'small 'bold))
(define px (+ 160 (* 20 (sin (* 1.5 (seconds))))))
(circle px 110 6 'warm)
(if (>= (said) 1) (text 160 170 "noise: hard, no help" 'centre 'small))
(if (>= (said) 2) (text 160 196 "too hard: learn the steps first" 'centre 'small 'bold))
```

---

## Mistakes

When you try to recall something, sometimes you get it wrong. That is
fine, as long as you then find out what is right.

Being told whether your answer was right, and what the right answer
is, is called feedback.

A mistake followed by feedback is part of learning. A mistake nobody
corrects can stay with you, and you may keep getting it wrong.

```figure
(still
  (frame 30 60 80 34 'ink 1.5)
  (text 70 82 "try" 'centre 'small 'bold)
  (arrow 112 77 140 77 'ink 1.5)
  (frame 142 60 80 34 'ink 1.5)
  (text 182 82 "wrong" 'centre 'small))
(if (>= (said) 1)
  (begin
    (arrow 224 77 244 77 'ink 1.5)
    (text 270 82 "feedback" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 140 "with feedback: learned" 'centre 'small 'bold)
    (text 160 164 "without: it can stay" 'centre 'small)))
```

---

## How learn does it

learn works this way. A wrong answer usually gets feedback that
explains the mistake, and you get a second try.

After two wrong tries, learn shows you the answer. When there are only
two answers to pick from, it shows it after one.

F5 gives a hint, and a question can have up to three.

A question you answer after a hint, or miss, counts as not known yet.
It comes back for review the next day, so you get to recall it on your
own.

```figure
(still
  (text 160 36 "in learn" 'centre 'body 'bold)
  (text 40 70 "wrong: feedback, try again" 'small))
(if (>= (said) 1) (text 40 98 "2 wrong: the answer is shown" 'small))
(if (>= (said) 2) (text 40 126 "F5: a hint, up to 3" 'small))
(if (>= (said) 3)
  (begin
    (text 40 164 "hint or miss: not known yet" 'small 'bold)
    (text 40 186 "back tomorrow, to try alone" 'small)))
```

---

## An example, slowly

A hint is most useful after you have really tried. Here is how.

A question asks for the capital of Kenya, and you are not sure. First,
try. Give the best answer you can, even a guess.

If you are stuck after trying, take one hint, not all of them.

Then look at the answer and the feedback. The capital is Nairobi.
Notice why your guess was wrong, if it was.

The question comes back the next day, and you try it again on your
own.

```figure
(still (text 160 40 "the capital of Kenya?" 'centre 'body 'bold))
(if (>= (said) 1) (text 40 80 "first: try, even a guess" 'small))
(if (>= (said) 2) (text 40 108 "stuck: one hint, not all" 'small))
(if (>= (said) 3) (text 40 136 "then: Nairobi, and why" 'small 'bold))
(if (>= (said) 4) (text 40 176 "next day: try it alone" 'small))
```

---

## This week

So: effort you can manage, then feedback on mistakes, makes learning
last.

This week, try a hard question before you look it up. Then write the
right answer next to your try.

```figure
(still (text 160 50 "effort, then feedback" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 110 "try before you look it up" 'centre 'body)
    (frame 50 140 100 40 'ink 1)
    (text 100 165 "your try" 'centre 'small)
    (frame 170 140 100 40 'ink 2)
    (text 220 165 "right answer" 'centre 'small 'bold)))
```

```sources
(source "Bjork, Memory and Metamemory Considerations..., in Metacognition (1994)")
(source "Brown, Roediger and McDaniel, Make It Stick (2014)")
```
