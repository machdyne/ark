# False dilemma and slippery slope

```lesson
(objective "Spot a false dilemma and a slippery slope in a short exchange.")
(minutes 20)
(keywords "false dilemma" "slippery slope")
```

You can spot an argument that hides the other choices, and one that
jumps to a far-off disaster.

A **false dilemma** offers only 2 choices when there are more.

> "Either you join the football team or you don't care about sport."

You could care about sport and swim, run, or watch games. The real
choices are many; the argument shows only 2.

```sources
(source "Internet Encyclopedia of Philosophy, \"Fallacies\"")
```

```check
(choice
  (ask "\"We either buy the most expensive tent or we'll be cold all night.\" Why is this a false dilemma?")
  (right "There are other choices, like a cheaper warm tent or more blankets")
  (wrong "Expensive tents are not warmer"
    "That may or may not be so. The fallacy is that only 2 choices are offered when there are more.")
  (wrong "It is not a fallacy: it gives a reason"
    "It does give a reason, but the reason rests on there being only 2 options, which is false.")
  (hint "Are there only 2 choices?"))
```

---

## Not every either-or is false

Some choices really are only 2: a light switch is on or off; a whole
number is even or odd. A false dilemma is when other choices exist but
are left out. Ask: "Is there a third way?"

```check
(choice
  (ask "Which is a FALSE dilemma?")
  (right "\"You either love this band or you have no taste in music.\"")
  (wrong "\"The door is either locked or not locked.\""
    "A door really is locked or not: there is no third state. That is a true either-or.")
  (hint "Where is a third possibility left out?"))
```

---

## Slippery slope

A **slippery slope** claims one small step will lead, step by step, to
something extreme, without good reason to think each step will follow.

> "If we let the class have 5 minutes of music, next they'll want music
> all lesson, then no lessons at all, and the school will close."

Each step is far from sure. Some chains like this do happen; the
fallacy is to assume the whole chain without evidence for each link.

```check
(choice
  (ask "What is the weakness of a slippery slope argument?")
  (right "It assumes each step will follow without giving reasons that it will")
  (wrong "Small steps never lead to big changes"
    "Sometimes they do. The problem is claiming they will, with no support for each step.")
  (wrong "It talks about the future"
    "Arguments about the future can be good. This one jumps to the end without showing the links.")
  (hint "Look at the links between the steps."))
```

---

## Worked example

```example
(example
  (problem "\"If I let my brother borrow my bike once, he'll take it every day, break it, and I'll never ride again.\" Name the fallacy.")
  (step "One loan is the small first step.")
  (step "Every day, broken, never ride again: each step is assumed, not shown.")
  (answer "A slippery slope."))
```

```example
(example
  (problem "\"You're either with our team on this or you're against us.\" Name the fallacy.")
  (step "Only 2 options are offered.")
  (step (choice (ask "Is there a third option?")
    (right "Yes: being unsure, or agreeing with part of it")
    (wrong "No: you must pick a side" "You could agree with part, or not have decided yet. Those are real options left out.")))
  (answer "A false dilemma."))
```

---

## Practice

```check
(choice
  (ask "\"If we let people bring snacks to the cinema, soon they'll bring whole meals, then cookers, and the place will burn down.\" Name the fallacy.")
  (right "Slippery slope")
  (wrong "False dilemma"
    "This does not offer only 2 choices. It claims a chain of steps will run on to disaster.")
  (wrong "Straw man"
    "No one's view is twisted here. The speaker jumps from snacks to a fire through steps with no support.")
  (hint "Is it a chain of steps?"))
```

---

```check
(choice
  (ask "\"Either we paint the hall blue or it will look awful.\" Name the fallacy.")
  (right "False dilemma")
  (wrong "Slippery slope"
    "There is no chain of steps. There are only 2 choices given, when many colors would be fine.")
  (wrong "Ad hominem"
    "No person is attacked. The problem is leaving out the other colors.")
  (hint "How many choices are offered?"))
```

So: ask "Is there a third way?" for a false dilemma, and "Why would
each step follow?" for a slippery slope.

# Lecture

## Two tricks

This lesson is about two tricks that push you toward a choice.

The first one squeezes your options. It shows you two doors, when
there are really many.

The second one stretches the future. It takes one small step and runs
it all the way to disaster.

Both can feel convincing in the moment. Both fall apart when you ask
the right question.

```figure
(still (text 160 40 "Two tricks" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (frame 50 70 40 60 'ink 1.5)
    (frame 110 70 40 60 'ink 1.5)
    (text 100 150 "only two doors?" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (path '(190 80 220 100 250 120 280 140) 'ink 1.5)
    (dot 190 80 'warm)
    (text 240 170 "small step..." 'centre 'small)
    (text 240 188 "disaster?" 'centre 'small 'bold)))
```

---

## False dilemma

A false dilemma offers only two choices when there are more.

"Either you join the football team, or you don't care about sport."

That leaves out a lot. You could care about sport and swim instead. Or
run, or climb, or play in a park with friends, or just love watching
games.

The real choices are many. The argument shows you only two, and asks
you to pick.

```figure
(still
  (th-node 90 60 120 "join the team")
  (th-node 230 60 120 "don't care"))
(if (>= (said) 1) (text 160 36 "either... or" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (th-node 70 120 80 "swim")
    (th-node 160 120 80 "run")
    (th-node 250 120 80 "climb")
    (th-node 100 170 120 "play in a park")
    (th-node 230 170 120 "watch games")))
(if (>= (said) 3) (text 160 212 "many choices, two shown" 'centre 'small 'bold))
```

---

## Why it works

Why does a false dilemma work? Because it hides a premise: "there are
only two choices".

That is a hidden premise, like the ones you found in the last unit.
Nobody says it aloud, so nobody checks it.

And it puts on pressure. If one door looks bad, you feel pushed
through the other. "We either buy the most expensive tent, or we'll be
cold all night." Who wants to be cold?

But a cheaper warm tent, or more blankets, would do the job.

```figure
(still (th-node 160 56 200 "buy the costly tent"))
(rect 60 100 200 24 'paper)
(frame 60 100 200 24 'cool 1)
(text 160 116 "only two choices" 'centre 'small)
(if (>= (said) 1) (text 160 150 "hidden: so nobody checks it" 'centre 'small))
(if (>= (said) 2) (text 160 180 "or be cold all night!" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 210 "a cheaper tent? blankets?" 'centre 'small))
```

---

## Real either-or

Not every either-or is false. Some choices really do come in twos.

A light switch is on or off. A whole number is even or odd. A door is
locked or not locked. There is no third way.

So the fallacy is not saying "either... or". It is leaving out choices
that exist. The question to ask is: "Is there a third way?" If the
honest answer is no, the either-or is fine.

```figure
(still (text 160 40 "Real either-or" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 40 90 "a switch" 'small)
    (text 280 90 "on / off" 'right 'small 'bold)
    (text 40 120 "a whole number" 'small)
    (text 280 120 "even / odd" 'right 'small 'bold)
    (text 40 150 "a door" 'small)
    (text 280 150 "locked / not" 'right 'small 'bold)))
(if (>= (said) 2) (text 160 205 "Is there a third way?" 'centre 'body 'bold))
```

---

## Slippery slope

The second trick is the slippery slope. It claims that one small step
will lead, step by step, to something extreme, without good reason to
think each step will follow.

"If we let the class have five minutes of music, next they'll want
music all lesson. Then no lessons at all. Then the school will close."

Each step is far from sure. Five minutes of music does not make a
class give up lessons.

```figure
(still (path '(40 50 120 90 200 130 280 170) 'grey 1))
(th-node 70 50 100 "5 min music")
(if (>= (said) 1)
  (begin
    (th-node 130 100 100 "all lesson")
    (th-node 200 140 100 "no lessons")
    (th-node 250 190 100 "school shuts")))
(if (>= (said) 2) (text 160 214 "why would each step follow?" 'centre 'small 'bold))
```

---

## A chain is only as strong as its links

Here is why long chains are weak. Each step has some chance of leading
to the next. Those chances multiply.

Say each step has an even chance of following the one before. Then two
steps in a row have a one in four chance. Four steps in a row have a
one in sixteen chance.

So even if every link looks possible, the whole chain together can be
very unlikely. The slope talks as if the end were sure.

```figure
(still (text 160 36 "each step: 1 in 2" 'centre 'small))
(define n (if (>= (said) 1) 4 1))
(for-range 0 n
  (lambda (i)
    (rect (+ 40 (* 64 i)) 60 48 30 'grey)
    (frame (+ 40 (* 64 i)) 60 48 30 'ink 1)
    (text (+ 64 (* 64 i)) 80 (+ i 1) 'centre 'small 'bold)))
(if (>= (said) 1)
  (begin
    (text 160 130 "two steps: 1 in 4" 'centre 'small)
    (text 160 156 "four steps: 1 in 16" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 206 "the end is far from sure" 'centre 'small))
```

---

## Some slopes are real

To be fair, small steps sometimes do lead to big changes. One missed
payment can lead to a fine, and the fine to more debt.

So a slippery slope is not wrong just because it talks about a chain.
The fallacy is to assume the whole chain, with no evidence for each
link.

A good chain argument shows its links. "If we skip this repair, the
leak will spread, because water is already reaching the beam." That
gives a reason for the step.

```figure
(still
  (th-node 75 70 110 "small step")
  (th-node 245 70 110 "big change"))
(arrow 132 70 188 70 'ink 1.5)
(if (>= (said) 1)
  (begin
    (text 160 120 "assumed, no evidence:" 'centre 'small)
    (text 160 138 "a slippery slope" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 176 "a reason for each link:" 'centre 'small)
    (text 160 194 "a fair argument" 'centre 'small 'bold)))
```

---

## One example, slowly

Let's take one slowly. Dev says: "If I let my brother borrow my bike
once, he'll take it every day, break it, and I'll never ride again."

The small first step is one loan.

Then come three more steps: every day, broken, never ride again. Is
any reason given for them? None. Each one is assumed.

So this is a slippery slope. Dev might still have good reasons to say
no, but this chain is not one of them.

```figure
(still (th-node 160 50 120 "one loan"))
(if (>= (said) 2)
  (begin
    (th-node 160 100 120 "every day")
    (th-node 160 145 120 "broken")
    (th-node 160 190 120 "never ride")
    (arrow 160 63 160 87 'ink 1)
    (arrow 160 113 160 132 'ink 1)
    (arrow 160 158 160 177 'ink 1)
    (text 230 104 "why?" 'small 'bold)
    (text 230 149 "why?" 'small 'bold)
    (text 230 194 "why?" 'small 'bold)))
```

---

## Two questions

So you have two questions to carry with you.

When someone offers you only two choices, ask: "Is there a third way?"

When someone runs a small step to a disaster, ask: "Why would each
step follow?"

Next, you will practise telling the two apart.

```figure
(if (>= (said) 1)
  (begin
    (text 160 70 "two choices only?" 'centre 'small)
    (text 160 94 "Is there a third way?" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 150 "a chain to disaster?" 'centre 'small)
    (text 160 174 "Why would each step follow?" 'centre 'body 'bold)))
```
