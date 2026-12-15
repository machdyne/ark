# Straw man and ad hominem

```lesson
(objective "Spot a straw man and an ad hominem in a short exchange.")
(minutes 20)
(keywords "fallacy" "straw man" "ad hominem")
```

You can spot 2 common ways an argument dodges what the other person
really said.

A **fallacy** is a mistake in reasoning: an argument that seems to
work but does not. People use fallacies by accident as often as on
purpose. Naming one helps you see the gap.

This unit teaches 12 of them, 2 or 3 a lesson.

```sources
(source "Internet Encyclopedia of Philosophy, \"Fallacies\"")
```

```check
(choice
  (ask "What is a fallacy?")
  (right "A mistake in reasoning that can seem convincing")
  (wrong "Any claim that is false"
    "A false claim is just false. A fallacy is a flaw in how a conclusion is reached, even when some claims in it are true.")
  (wrong "A rude remark"
    "Rudeness is not a mistake in reasoning. A polite argument can contain a fallacy, and a rude one can be valid.")
  (hint "It is about reasoning, not facts or manners."))
```

---

## Straw man

A **straw man** twists the other person's view into a weaker one, then
attacks that instead. A straw figure is easy to knock down.

> Ali: I think the school should add one more vegetable option at lunch.

> Bea: So you want to ban pizza and make everyone eat salad? That's silly.

Ali never said to ban pizza. Bea attacks a view nobody holds.

```check
(choice
  (ask "Why is Bea's reply a straw man?")
  (right "She answers a stronger, sillier claim that Ali did not make")
  (wrong "She disagrees with Ali"
    "Disagreeing is fine. The fallacy is changing Ali's view into one that is easier to attack.")
  (wrong "She mentions pizza"
    "Talking about pizza is not the problem. Claiming Ali wants to ban it is.")
  (hint "Compare what Ali said with what Bea attacks."))
```

---

## Ad hominem

An **ad hominem** (Latin for "to the person") attacks the person
making an argument instead of the argument.

> Cal: The bus timetable has an error: the 9:10 bus does not run on Sundays.

> Dev: You failed math at school, so why should anyone listen to you?

Whether Cal failed math says nothing about the timetable. Check the
timetable.

Not every remark about a person is a fallacy. If a claim rests only on
someone's word, it is fair to ask whether they were there or are paid
to say it.

```check
(choice
  (ask "What should Dev have done instead?")
  (right "Checked whether the 9:10 bus runs on Sundays")
  (wrong "Found a better reason to doubt Cal"
    "Doubting Cal is still aiming at the person. The claim about the bus can be checked on its own.")
  (wrong "Agreed with Cal to be polite"
    "You do not have to agree. You have to answer the claim, not the person.")
  (hint "The claim is about a bus, not about Cal."))
```

---

## Worked example

```example
(example
  (problem "Eli: \"The park should have more bins; there is litter by the pond.\" Fay: \"Eli just wants the town to waste money on bins everywhere.\" Name the fallacy.")
  (step "Eli asked for more bins in one park, because of litter.")
  (step "Fay attacks \"bins everywhere\" and \"waste money\": a bigger, weaker claim.")
  (answer "A straw man: Fay attacks a view Eli did not hold."))
```

```example
(example
  (problem "Gus: \"This recipe needs less salt.\" Hal: \"You can't even cook, so you're wrong.\" Name the fallacy.")
  (step "Hal does not talk about the salt at all.")
  (step (choice (ask "What does Hal attack?")
    (right "Gus himself" )
    (wrong "Gus's argument about salt" "Hal says nothing about the salt. He talks about Gus's cooking.")))
  (answer "An ad hominem: Hal attacks the person, not the claim."))
```

---

## Practice

```check
(choice
  (ask "Ivy: \"We could start the meeting 10 minutes later.\" Jon: \"So you think time doesn't matter and we should never start on time?\" Name the fallacy.")
  (right "Straw man")
  (wrong "Ad hominem"
    "Jon does not attack Ivy as a person. He turns her small suggestion into an extreme view she never held.")
  (hint "Did Ivy say time does not matter?"))
```

---

```check
(choice
  (ask "Kim: \"This shop overcharged me.\" Lee: \"You're always complaining, so it can't be true.\" Name the fallacy.")
  (right "Ad hominem")
  (wrong "Straw man"
    "Lee does not twist Kim's claim into another one. He attacks Kim's character instead of checking the bill.")
  (hint "Who or what does Lee attack?"))
```

---

```check
(choice
  (ask "Which reply answers the argument instead of committing a fallacy? Max: \"The library should open on Sundays.\"")
  (right "\"Who would staff it, and is there money for that?\"")
  (wrong "\"You never even read books.\""
    "This attacks Max, not his idea: an ad hominem. Whether Max reads says nothing about Sunday opening.")
  (wrong "\"So you want it open all night, every night?\""
    "Max said Sundays, not every night. This is a straw man.")
  (hint "Which reply talks about Sunday opening itself?"))
```

So: a straw man attacks a twisted view, an ad hominem attacks the
person; answer the real claim instead.

# Lecture

## Answering something else

When you make a point, you hope the reply will be about your point.
Often it is not.

Sometimes the reply answers a different, sillier point that you never
made. Sometimes it skips your point and goes after you instead.

Both are common, both can sound convincing, and both dodge what you
really said. This lesson names them, so you can see them coming.

```figure
(still (th-node 160 50 160 "your point"))
(if (>= (said) 1)
  (begin
    (arrow 140 64 80 124 'ink 1.5)
    (th-node 80 140 130 "a sillier point")
    (arrow 180 64 240 124 'ink 1.5)
    (th-node 240 140 100 "you")))
(if (>= (said) 2) (text 160 200 "both miss the real point" 'centre 'small 'bold))
```

---

## What a fallacy is

A fallacy is a mistake in reasoning: an argument that seems to work,
but does not.

A fallacy is not the same as a false claim. A false claim is just
wrong. A fallacy is a flaw in how someone gets from reasons to a
conclusion, even when some of the claims are true.

And a fallacy is not the same as being rude. A polite argument can
hide a fallacy. A rude one can be sound.

People slip into fallacies by accident as often as on purpose. Naming
one helps you see the gap, whoever made it.

```figure
(still (text 160 40 "a fallacy" 'centre 'big 'bold))
(if (>= (said) 0) (text 160 72 "seems to work, but does not" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 40 120 "a false claim?" 'small)
    (text 280 120 "no" 'right 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 40 152 "a rude remark?" 'small)
    (text 280 152 "no" 'right 'small 'bold)))
(if (>= (said) 3) (text 160 200 "a gap in the reasoning" 'centre 'small 'bold))
```

---

## Straw man

The first is the straw man. You twist the other person's view into a
weaker one, then attack that instead. A figure made of straw is easy to
knock down.

Ali says the school should add one more vegetable option at lunch.

Bea replies: "So you want to ban pizza and make everyone eat salad?
That's silly."

Ali never said to ban pizza. Bea knocks down a view that nobody holds,
and it looks as if she won.

```figure
(still (text 160 30 "straw man" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 30 70 "Ali:" 'small 'bold)
    (text 70 70 "one more vegetable option" 'small)))
(if (>= (said) 2)
  (begin
    (text 30 110 "Bea:" 'small 'bold)
    (text 70 110 "ban pizza? all salad?" 'small)))
(if (>= (said) 3)
  (begin
    (arrow 150 118 150 152 'ink 1.5)
    (text 160 176 "a view nobody holds" 'centre 'small 'bold)))
```

---

## A fair test

A straw man often starts with "So you're saying ...". Then comes
something bigger and more extreme than what was said.

It is easy to do by accident. When we disagree, we hear the other view
at its worst.

Here is a fair test. Before you answer, put the other person's view in
your own words. Would they say, "Yes, that's what I mean"? If not, you
are about to fight a straw man.

```figure
(still (frame 30 40 260 40 'ink 1))
(text 160 65 "So you're saying ...?" 'centre 'body)
(if (>= (said) 1) (text 160 110 "we hear the worst version" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 150 "say their view in your words" 'centre 'small)
    (text 160 180 "\"Yes, that's what I mean.\"" 'centre 'small 'bold)))
```

---

## Ad hominem

The second is the ad hominem. That is Latin for "to the person". It
attacks the person who makes an argument, instead of the argument.

Cal says the timetable has an error: the 9:10 bus does not run on
Sundays.

Dev replies: "You failed math at school, so why should anyone listen
to you?"

Whether Cal failed math says nothing at all about the bus. The claim
can be checked on its own. Look at the timetable, or wait at the stop
on Sunday.

```figure
(still (text 160 30 "ad hominem" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 30 70 "Cal:" 'small 'bold)
    (text 70 70 "no 9:10 bus on Sundays" 'small)))
(if (>= (said) 2)
  (begin
    (text 30 110 "Dev:" 'small 'bold)
    (text 70 110 "you failed math" 'small)))
(if (>= (said) 3)
  (begin
    (text 160 160 "check the timetable" 'centre 'small 'bold)
    (text 160 185 "not the person" 'centre 'small)))
```

---

## When the person matters

Not every remark about a person is a fallacy. Sometimes a claim rests
only on someone's word.

Say a stranger tells you a used car has never had an accident. You
cannot check it yourself, so you are trusting him.

Then it is fair to ask about him. Was he there? Is he paid to say it?
Is he the seller? Those questions are about how far to trust his word.

The fallacy is using the person to dismiss a claim that could be
checked, or that stands on its own reasons.

```figure
(still (th-node 160 50 220 "the car never crashed"))
(if (>= (said) 1) (text 160 90 "only his word" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 50 130 "was he there?" 'small)
    (text 50 150 "is he paid to say it?" 'small)
    (text 50 170 "is he the seller?" 'small)))
(if (>= (said) 3) (text 160 208 "fair: weighing his word" 'centre 'small 'bold))
```

---

## One example, slowly

Eli says the park should have more bins, because there is litter by
the pond.

Fay replies: "Eli just wants the town to waste money on bins
everywhere."

Look at what Eli asked for: more bins, in one park, because of litter.

Now look at what Fay attacks: bins everywhere, and wasted money. That
is a bigger claim, and a weaker one.

So it is a straw man. A fair reply would be about this park: is the
litter by the pond really a problem, and would a bin there help?

```figure
(still (text 30 36 "Eli: more bins, litter by the pond" 'small))
(if (>= (said) 1) (text 30 60 "Fay: bins everywhere, wasted money" 'small))
(if (>= (said) 2)
  (begin
    (frame 30 84 120 50 'ink 1)
    (text 90 106 "one park" 'centre 'small)
    (text 90 122 "Eli said" 'centre 'tiny)))
(if (>= (said) 3)
  (begin
    (frame 170 84 120 50 'ink 1)
    (text 230 106 "everywhere" 'centre 'small)
    (text 230 122 "Fay attacks" 'centre 'tiny)))
(if (>= (said) 4)
  (begin
    (text 160 168 "straw man" 'centre 'body 'bold)
    (text 160 200 "answer: this park, this litter" 'centre 'small)))
```

---

## A good reply

Here is the test of a good reply. Max says the library should open on
Sundays.

"You never even read books" attacks Max. That is an ad hominem.

"So you want it open all night, every night?" twists his idea. That is
a straw man.

"Who would staff it, and is there money for that?" talks about Sunday
opening itself. It may still disagree, but it answers the real claim.

That is the habit to build: answer what was said, not a twisted
version of it, and not the person who said it.

```figure
(still (th-node 160 40 220 "open the library Sundays"))
(if (>= (said) 1)
  (begin
    (text 30 90 "\"You never read books.\"" 'small)
    (text 290 90 "person" 'right 'small)))
(if (>= (said) 2)
  (begin
    (text 30 125 "\"Open all night?\"" 'small)
    (text 290 125 "straw" 'right 'small)))
(if (>= (said) 3)
  (begin
    (text 30 160 "\"Who would staff it?\"" 'small)
    (text 290 160 "real" 'right 'small 'bold)))
(if (>= (said) 4) (text 160 205 "answer the real claim" 'centre 'small 'bold))
```
