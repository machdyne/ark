# Hidden premises

```lesson
(objective "Find the unstated premise an argument needs.")
(minutes 15)
(keywords "hidden premise")
```

You can find the premise an argument leaves unsaid, and then ask
whether it is true.

Many arguments skip a step. "This bike is cheap, so I should buy it."
That only works if you also accept: "I should buy cheap things." A
premise the argument needs but does not say is a **hidden premise**.

Hidden premises are where weak arguments often hide, because nobody
looks at them.

```check
(choice
  (ask "\"Kai is a teacher, so Kai must be patient.\" What hidden premise does this need?")
  (right "All teachers are patient.")
  (wrong "Kai is a teacher."
    "That premise is stated already. The hidden one is the step that gets you from \"teacher\" to \"patient\".")
  (wrong "Kai is patient."
    "That is the conclusion. A hidden premise is a reason the argument needs, not the point it makes.")
  (hint "What links \"teacher\" to \"patient\"?"))
```

---

## Fill the gap

To find a hidden premise, look at the stated premise and the
conclusion. Then ask: "What must also be true for this to follow?"

- Stated: The shop is out of bread.
- Conclusion: We will have rice tonight.
- Hidden: If there is no bread, we will have rice.

Once it is said aloud, you can ask whether it is true. Maybe there is
pasta in the cupboard.

```check
(choice
  (ask "\"This restaurant is always full, so its food must be good.\" What is the hidden premise?")
  (right "A full restaurant always has good food.")
  (wrong "The restaurant is always full."
    "That is stated. You need the step that turns \"full\" into \"good food\".")
  (wrong "The food is cheap."
    "Nothing in the argument depends on price. The gap is between being full and having good food.")
  (hint "What would turn \"full\" into \"good food\"?"))
```

---

## Is it true?

Once you find a hidden premise, test it. "A full restaurant always has
good food" is doubtful: it might be full because it is cheap, new or
near a station. The argument is only as strong as its hidden premise.

```check
(choice
  (ask "\"Ana got top marks, so she must have studied all night.\" The hidden premise is \"Top marks come only from studying all night.\" Is that likely true?")
  (right "No: people get top marks in other ways too")
  (wrong "Yes: top marks always take a lot of work"
    "Work helps, but \"only from studying all night\" is a much stronger claim. Ana may have studied a little each day for weeks.")
  (hint "Is there any other way to get top marks?"))
```

---

## Worked example

```example
(example
  (problem "\"It is a sports drink, so it is good for you.\" Find the hidden premise and test it.")
  (step "Stated premise: it is a sports drink. Conclusion: it is good for you.")
  (step "Gap: what gets you from \"sports drink\" to \"good for you\"?")
  (step "Hidden premise: every sports drink is good for you.")
  (answer "\"Every sports drink is good for you\" is a big claim that would need checking, so the argument is weak until it is."))
```

```example
(example
  (problem "\"The game was on TV, so Jo watched it.\" Find the hidden premise.")
  (step "Stated: the game was on TV. Conclusion: Jo watched it.")
  (step (choice (ask "What is the hidden premise?")
    (right "Jo watches every game that is on TV.")
    (wrong "The game was on TV." "That is stated. Find the step from \"on TV\" to \"Jo watched\".")))
  (answer "Jo watches every game that is on TV -- which may well not be true."))
```

---

## Practice

```check
(choice
  (ask "\"That phone is the newest model, so it must be the best.\" What is the hidden premise?")
  (right "The newest model is always the best.")
  (wrong "The phone is the newest model."
    "That is the stated premise. The hidden one joins \"newest\" to \"best\".")
  (wrong "The phone is expensive."
    "The argument says nothing about price. Look for the link between newest and best.")
  (hint "What joins \"newest\" to \"best\"?"))
```

---

```check
(choice
  (ask "\"Ravi is from a big city, so he must love noise.\" Why is this argument weak?")
  (right "Its hidden premise, that everyone from a big city loves noise, is false")
  (wrong "Its stated premise could be false"
    "Even if Ravi is from a big city, the argument fails, because the step it hides is not true of everyone.")
  (wrong "It has no conclusion"
    "It does: \"he must love noise\". The problem is the unstated link.")
  (hint "Say the hidden premise aloud. Is it true of everyone?"))
```

So: when an argument skips a step, say the hidden premise aloud and
ask whether it is true.

# Lecture

## A skipped step

Your friend Tess points at a bike in a shop window. "This bike is
cheap, so I should buy it."

It sounds fine. But look closely. Being cheap and being worth buying
are not the same thing.

The argument only works if Tess also believes something she did not
say: "I should buy cheap things." That unsaid step is what this lesson
is about.

```figure
(still (th-node 160 60 180 "I should buy it"))
(th-node 160 170 160 "the bike is cheap")
(arrow 160 157 160 73 'ink 1.5)
(if (>= (said) 1) (text 146 118 "?" 'centre 'big 'bold))
(if (>= (said) 2)
  (begin
    (rect 176 100 124 24 'paper)
    (frame 176 100 124 24 'cool 1)
    (text 238 116 "buy cheap things" 'centre 'small)
    (text 160 210 "a step nobody said" 'centre 'small 'bold)))
```

---

## The hidden premise

A premise the argument needs, but does not say, is called a hidden
premise.

Here the stated premise is "the bike is cheap". The conclusion is "I
should buy it". The hidden premise is the bridge between them: "I
should buy cheap things."

Draw it with a dashed box. It is part of the argument, even though
nobody said it aloud.

```figure
(still
  (th-node 160 56 160 "I should buy it")
  (th-node 85 160 130 "it is cheap"))
(if (>= (said) 1)
  (begin
    (text 85 196 "stated" 'centre 'small)
    (arrow 85 147 140 69 'ink 1.5)))
(if (>= (said) 2)
  (begin
    (rect 170 148 130 24 'paper)
    (frame 170 148 130 24 'cool 1)
    (text 235 164 "buy cheap things" 'centre 'small)
    (text 235 196 "hidden" 'centre 'small 'bold)
    (arrow 235 147 180 69 'cool 1.5)))
```

---

## Where weak arguments hide

Why does this matter? Because a hidden premise is the part nobody
looks at.

When a premise is said aloud, people can check it. When it is left
out, it slips past. The argument feels complete, and you nod along.

That makes hidden premises the favourite hiding place of weak
arguments. If a step is doubtful, leaving it unsaid is the easiest way
to get it past you.

```figure
(still
  (th-node 160 56 160 "the conclusion")
  (th-node 85 150 130 "stated")
  (arrow 85 137 140 69 'ink 1.5))
(if (>= (said) 1) (text 85 186 "checked" 'centre 'small))
(rect 170 138 130 24 'paper)
(frame 170 138 130 24 'cool 1)
(text 235 154 "hidden" 'centre 'small)
(arrow 235 137 180 69 'cool 1.5)
(if (>= (said) 1) (text 235 186 "slips past" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 212 "look here first" 'centre 'body 'bold))
```

---

## How to find one

To find a hidden premise, put the stated premise next to the
conclusion. Then ask: "What must also be true for this to follow?"

"The shop is out of bread, so we will have rice tonight." Stated: no
bread. Conclusion: rice.

The gap is between them. Hidden: if there is no bread, we will have
rice.

Once it is said aloud, you can question it. Maybe there is pasta in
the cupboard.

```figure
(still
  (text 30 46 "stated:" 'small)
  (text 120 46 "out of bread" 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 30 76 "conclusion:" 'small)
    (text 120 76 "rice tonight" 'small 'bold)))
(if (>= (said) 2)
  (begin
    (rect 30 100 260 44 'paper)
    (frame 30 100 260 44 'cool 1)
    (text 160 118 "hidden: if there is no bread," 'centre 'small)
    (text 160 136 "we will have rice" 'centre 'small)))
(if (>= (said) 3) (text 160 186 "pasta in the cupboard?" 'centre 'body 'bold))
```

---

## Then test it

Finding the hidden premise is half the job. The other half is asking
whether it is true.

"This restaurant is always full, so its food must be good." Hidden: a
full restaurant always has good food.

That is doubtful. A place might be full because it is cheap, because
it is new, or because it is next to a busy station.

An argument is only as strong as its hidden premise. If that step
fails, the whole thing fails, however true the stated premise is.

```figure
(still (th-node 160 50 160 "the food is good"))
(rect 60 100 200 24 'paper)
(frame 60 100 200 24 'cool 1)
(text 160 116 "full means good food" 'centre 'small)
(arrow 160 99 160 63 'cool 1.5)
(if (>= (said) 2)
  (begin
    (text 70 160 "cheap?" 'centre 'small)
    (text 160 160 "new?" 'centre 'small)
    (text 250 160 "by a station?" 'centre 'small)))
(if (>= (said) 3) (text 160 205 "weak link, weak argument" 'centre 'small 'bold))
```

---

## One example, slowly

Let's take one slowly. Pia hears her dog bark and says, "Someone must
be at the door."

Stated premise: the dog barked. Conclusion: someone is at the door.

What gets you from one to the other? The hidden premise: the dog barks
only when someone is at the door.

Now test it. Dogs bark at cats, at the post van, at nothing at all. So
the hidden premise is false, and the conclusion does not follow. Pia
may still be right, but this argument does not show it.

```figure
(still (th-node 160 50 200 "someone is at the door"))
(if (>= (said) 1)
  (begin
    (th-node 85 150 130 "the dog barked")
    (arrow 85 137 140 63 'ink 1.5)))
(if (>= (said) 2)
  (begin
    (rect 170 138 130 24 'paper)
    (frame 170 138 130 24 'cool 1)
    (text 235 154 "barks only then" 'centre 'small)
    (arrow 235 137 180 63 'cool 1.5)))
(if (>= (said) 3)
  (begin
    (line 175 150 295 150 'bad 2)
    (text 225 190 "cats? the post van?" 'centre 'small)
    (text 160 212 "does not follow" 'centre 'small 'bold)))
```

---

## Be fair to the speaker

There is a slip to avoid. Do not name a premise that is already
stated, or the conclusion itself. The hidden one is the missing link
between them.

And be fair. "Kai is a teacher, so Kai must be patient" needs "all
teachers are patient". That is easy to knock down.

But maybe the speaker only meant "Kai is probably patient". Then
"most teachers are patient" would be enough. Find the link the speaker
most likely meant, and test that one.

```figure
(still (text 160 44 "Kai is a teacher, so patient" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 30 90 "all teachers are patient" 'small)
    (text 290 90 "too strong?" 'right 'small)))
(if (>= (said) 2)
  (begin
    (text 30 130 "most teachers are patient" 'small)
    (text 160 150 "fits \"probably patient\"" 'centre 'small)
    (text 160 200 "test the link they meant" 'centre 'small 'bold)))
```

---

## In ads and in life

Hidden premises are everywhere. An ad says, "It's natural, so it's
good for you." Hidden: everything natural is good for you. Poison ivy
is natural.

"It's the newest model, so it's the best." Hidden: newer is always
better.

So when an argument skips a step, say the step aloud and ask whether
it is true. Next, you will practise finding hidden premises yourself.

```figure
(still (text 160 40 "natural, so good for you" 'centre 'small))
(text 160 60 "hidden: all natural is good" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 160 110 "newest, so best" 'centre 'small)
    (text 160 130 "hidden: newer is better" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 190 "say it aloud. Is it true?" 'centre 'body 'bold))
```
