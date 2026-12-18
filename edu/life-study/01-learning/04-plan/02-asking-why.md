# Asking why

```lesson
(objective "Ask yourself why a fact is true, and explain each step of a worked example.")
(minutes 20)
(keywords "elaborative interrogation" "self-explanation")
```

Asking yourself "why?" while you study connects a new fact to what you
already know, and that helps you remember it.

**Elaborative interrogation** means asking yourself why a fact is true,
and then answering. For example, you read that camels can go many days
without drinking. You ask: why would that help a camel? You answer:
because it lives in deserts, where water is hard to find.

```sources
(source "Dunlosky and others, Improving Students' Learning With Effective Learning Techniques, Psychological Science in the Public Interest 14(1), 2013: elaborative interrogation")
```

```check
(choice
  (ask "You read: \"Metal spoons get hot in hot soup faster than wooden ones.\" Which is elaborative interrogation?")
  (right "Asking \"Why would metal heat up faster than wood?\" and answering it")
  (wrong "Reading the sentence again, slowly"
    "Rereading does not ask why. Elaborative interrogation means asking why it is true, then answering.")
  (wrong "Writing the sentence 5 times"
    "Writing it out repeats it without thinking about why. The point is to explain it.")
  (hint "Look for the one with the word \"why\"."))
```

---

## How well it works

The 2013 review rated elaborative interrogation as **moderately**
useful. It works best when you already know something about the topic,
so that you have something to connect the fact to.

If you have no idea why, that is fine: look it up, or ask, and you
have learned more.

```sources
(source "Dunlosky and others, Improving Students' Learning With Effective Learning Techniques, Psychological Science in the Public Interest 14(1), 2013: elaborative interrogation")
```

```check
(choice
  (ask "When does asking \"why?\" work best?")
  (right "When you already know a little about the topic")
  (wrong "Only when the topic is brand new to you"
    "With nothing to connect the fact to, it is hard to answer why. It works best when you know something already.")
  (wrong "Always the same, whatever you know"
    "The review found it works better when you have something you already know to connect the fact to.")
  (hint "To answer why, what do you need to connect the fact to?"))
```

---

## Explaining each step

**Self-explanation** means explaining to yourself how new information
fits with what you know, or why each step of a solution works. The
2013 review also rated it **moderately** useful.

When learn shows a worked example, it shows one step at a time. Before
you press for the next step, ask yourself why this step comes next.

```sources
(source "Dunlosky and others, Improving Students' Learning With Effective Learning Techniques, Psychological Science in the Public Interest 14(1), 2013: self-explanation")
```

```example
(example
  (problem "Find the perimeter of a rectangle 5 inches long and 3 inches wide.")
  (step "Add the 2 long sides: 5 + 5 = 10 inches. Why? A rectangle has 2 sides of each length.")
  (step "Add the 2 short sides: 3 + 3 = 6 inches. Why? The same reason, for the other pair.")
  (step "Add the two: 10 + 6 = 16 inches. Why? The perimeter is the whole way around.")
  (answer "The perimeter is 16 inches, and you can say why each step is there. In centimeters, the steps are the same."))
```

```check
(number
  (ask "Use the same steps: a rectangle is 7 inches long and 2 inches wide. What is its perimeter, in inches?")
  (answer 18) (unit "inches") (from "7 + 7 + 2 + 2")
  (wrong-if 9 "That is one long side and one short side. A rectangle has 2 of each, all the way around.")
  (wrong-if 14 "That is only the 2 long sides (or 7 times 2, which is the area). The perimeter adds all 4 sides.")
  (hint "Add the 2 long sides, then the 2 short sides.")
  (hint "7 + 7 + 2 + 2."))
```

---

## Practice

```check
(choice
  (ask "Which of these is self-explanation?")
  (right "Saying why each step of a solved problem is done")
  (wrong "Copying a solved problem into your notebook"
    "Copying keeps the steps but not the reasons. Self-explanation means saying why each step is there.")
  (wrong "Looking at the answer at the back of the book"
    "That tells you the answer, but not why it is right.")
  (hint "Self-explanation is about why each step works."))
```

```check
(choice
  (ask "How do these 2 methods compare with testing yourself, in the 2013 review?")
  (right "They were rated moderately useful; testing yourself was rated highly useful")
  (wrong "They were rated higher than testing yourself"
    "Testing yourself and spacing were the 2 rated highest. Asking why and explaining steps were rated moderate.")
  (wrong "They were rated low, like rereading"
    "Rereading and highlighting were rated low. These 2 did better: moderate.")
  (hint "There were 3 ratings: high, moderate and low."))
```

---

## This week

When you read something new this week, stop after each part and ask
yourself "why is that true?" Say or write your answer, then check it.

So: asking why, and explaining each step, connect new things to what
you know.

# Lecture

## One small word

Here is a study tool that costs nothing: the word why.

When you ask yourself why something is true, you connect the new fact
to what you already know.

And a fact that is connected to other things is easier to remember
than one that stands alone.

```figure
(still (text 160 50 "why?" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (circle 160 120 8 'warm)
    (circle 90 100 6 'ink) (circle 230 100 6 'ink) (circle 110 170 6 'ink) (circle 220 166 6 'ink)
    (line 160 120 90 100 'ink 1.5) (line 160 120 230 100 'ink 1.5)
    (line 160 120 110 170 'ink 1.5) (line 160 120 220 166 'ink 1.5)
    (text 160 146 "new" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 206 "connected: easier to remember" 'centre 'small))
```

---

## Elaborative interrogation

Asking yourself why a fact is true, and then answering, has a long
name: elaborative interrogation. Elaborate means adding detail.
Interrogate means asking questions.

Here is how it goes. You read that camels can go many days without
drinking.

You ask: why would that help a camel? You answer: because camels live
in deserts, where water is hard to find.

```figure
(still (text 160 40 "elaborative interrogation" 'centre 'body 'bold))
(if (>= (said) 1) (text 40 90 "fact: camels go days without water" 'small))
(if (>= (said) 2)
  (begin
    (text 40 130 "why would that help?" 'small 'bold)
    (text 40 160 "deserts: water is hard to find" 'small)))
```

---

## Another one

Try another. You read that polar bears have a thick layer of fat under
their skin.

Ask: why would that help a polar bear?

Answer: polar bears live where it is very cold, and fat helps keep
their body's heat in.

Now the fact is not alone. It is tied to what you know about cold
places and keeping warm.

```figure
(still (text 160 40 "polar bears: thick fat" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 90 "why would that help?" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 130 "very cold: fat keeps heat in" 'centre 'small))
(if (>= (said) 3) (text 160 180 "tied to what you know" 'centre 'body 'bold))
```

---

## How well it works

The 2013 review of ten ways of studying rated this method as
moderately useful.

It works best when you already know something about the topic. Then
you have something to connect the fact to.

If you have no idea why, that is fine. Look it up, or ask someone, and
you have learned more.

```figure
(still (text 160 50 "rated: moderate" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 110 "best when you know a little" 'centre 'small))
(if (>= (said) 2) (text 160 160 "no idea? look it up, or ask" 'centre 'small 'bold))
```

---

## Explaining each step

A close cousin is self-explanation. It means explaining to yourself
how new information fits with what you know, or why each step of a
solution works.

The 2013 review also rated it moderately useful.

In learn, a worked example shows one step at a time. Before you press
for the next step, ask yourself why this step comes next.

```figure
(still (text 160 40 "self-explanation" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 84 "also rated: moderate" 'centre 'small))
(if (>= (said) 2)
  (begin
    (frame 50 104 220 28 'ink 1.5)
    (text 160 123 "step 1" 'centre 'small)
    (frame 50 140 220 28 'ink 1.5)
    (text 160 159 "step 2: why this one?" 'centre 'small 'bold)
    (frame 50 176 220 28 'grey 1)))
```

---

## An example, slowly

Here is an example. Find the perimeter of a rectangle six inches long
and four inches wide.

Add the two long sides: six plus six is twelve inches. Why? A
rectangle has two sides of each length.

Add the two short sides: four plus four is eight inches. Why? The same
reason, for the other pair.

Add the two: twelve plus eight is twenty inches. Why? The perimeter is
the whole way around.

```figure
(still
  (frame 90 44 144 96 'ink 1.5)
  (text 162 36 "6 in" 'centre 'small)
  (text 84 96 "4 in" 'right 'small))
(if (>= (said) 1)
  (begin
    (line 90 44 234 44 'warm 4)
    (line 90 140 234 140 'warm 4)
    (text 160 166 "6 + 6 = 12: the long pair" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (line 90 44 90 140 'warm 4)
    (line 234 44 234 140 'warm 4)
    (text 160 186 "4 + 4 = 8: the short pair" 'centre 'small)))
(if (>= (said) 3) (text 160 208 "12 + 8 = 20: all the way around" 'centre 'small 'bold))
```

---

## The trap

The trap is to follow the steps without the reasons. Copying a solved
problem into your notebook keeps the steps, but not the why.

Then a new problem looks a little different, and you are stuck.

If you can say why each step is there, you can change the steps to fit
the new problem.

```figure
(still
  (text 90 50 "copied" 'centre 'body 'bold)
  (text 230 50 "explained" 'centre 'body 'bold)
  (line 160 34 160 150 'grey 1)
  (text 90 90 "steps only" 'centre 'small))
(if (>= (said) 1) (text 90 120 "stuck on a new one" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 230 90 "steps and why" 'centre 'small)
    (text 230 120 "can adapt" 'centre 'small 'bold)))
```

---

## Where they fit

Where do these two methods fit with the others in this course?

Testing yourself and spacing your practice were rated highly useful.
Asking why and explaining steps were rated moderately useful.

So use them alongside testing and spacing, not instead of them. They
work well together: after you ask why, test yourself on the answer
later.

```figure
(still (text 160 40 "the 2013 ratings" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 40 84 "high: testing, spacing" 'small 'bold)
    (text 40 112 "moderate: asking why, explaining" 'small)
    (text 40 140 "low: rereading, highlighting" 'small)))
(if (>= (said) 2) (text 160 190 "together, not instead" 'centre 'body 'bold))
```

---

## This week

So: asking why, and explaining each step, connect new things to what
you know.

This week, stop after each part you read and ask: why is that true?
Answer, then check.

```figure
(still (text 160 60 "why is that true?" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 120 "stop after each part" 'centre 'body)
    (text 160 170 "answer, then check" 'centre 'body 'bold)))
```

```sources
(source "Dunlosky and others, Improving Students' Learning... (2013)")
```
