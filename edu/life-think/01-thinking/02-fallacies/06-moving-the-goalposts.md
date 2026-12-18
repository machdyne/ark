# Moving the goalposts

```lesson
(objective "Spot moving the goalposts, and name any of the 12 fallacies in a mixed set.")
(minutes 25)
(keywords "moving the goalposts" "fallacy fallacy")
```

You can spot someone changing what counts as proof, and then name all
12 fallacies of this unit.

**Moving the goalposts** means asking for new or harder proof each
time the last demand is met, so that no answer is ever enough.

> Rae: Lunch here is too expensive.

> Sid: It's the same price as the cafe next door. Look at the menu.

> Rae: Well, it's too expensive compared with making your own.

Rae first compared with other places. When that was met, she changed
the test. She may still have a point, but the target moved.

```sources
(source "Internet Encyclopedia of Philosophy, \"Fallacies\"")
```

```check
(choice
  (ask "Tia: \"Prove you read the book.\" Uma tells her the plot. Tia: \"Anyone could find that online. Tell me what page 87 says.\" What is Tia doing?")
  (right "Moving the goalposts: each time Uma meets the test, Tia sets a new one")
  (wrong "Asking for fair proof"
    "Asking once for proof is fair. Changing the test each time it is passed means nothing will ever count.")
  (wrong "Using a red herring"
    "Tia does not change the subject: it is still the book. She changes what counts as proof.")
  (hint "Did the test change after it was met?"))
```

---

## The 12 fallacies

| Fallacy | In short |
|---|---|
| straw man | attacks a twisted view |
| ad hominem | attacks the person |
| false dilemma | only 2 choices shown |
| slippery slope | small step, unproven chain |
| appeal to popularity | many believe it |
| appeal to authority | the wrong expert |
| post hoc | after, so because |
| hasty generalization | rule from too few |
| circular reasoning | conclusion as premise |
| red herring | changes the subject |
| moving the goalposts | changes the test |

That is 11. The 12th is a mistake people make about fallacies
themselves: it comes next.

```check
(choice
  (ask "\"Either we cancel the trip or someone will get hurt.\" Which fallacy?")
  (right "False dilemma")
  (wrong "Slippery slope"
    "There is no chain of steps here: just 2 choices, when you could also go with care or change the plan.")
  (hint "How many choices are offered?"))
```

---

## A fallacy does not make the conclusion false

Spotting a fallacy shows the *argument* is weak. It does not show the
*conclusion* is false. Someone can argue badly for something true.
Thinking "your argument has a fallacy, so you are wrong" is itself a
mistake, sometimes called the **fallacy fallacy**.

```check
(choice
  (ask "Vic says: \"This film is great; everyone loves it.\" That is an appeal to popularity. What follows?")
  (right "Vic's reason is weak, but the film might still be great")
  (wrong "The film must be bad"
    "A weak argument does not prove the opposite. The film's quality is still open.")
  (hint "Does a bad reason make the claim false?"))
```

---

## Worked example

```example
(example
  (problem "Wes: \"Show me one study that says sleep helps memory.\" Xia shows one. Wes: \"One isn't enough. Show me ten.\" Xia shows ten. Wes: \"Those were all in other countries.\" Name the fallacy.")
  (step "Wes set a test: one study. It was met.")
  (step "Then ten. It was met. Then a new test again.")
  (answer "Moving the goalposts."))
```

---

## Practice

```check
(choice
  (ask "\"My grandad smoked and lived to 95, so smoking can't be that bad.\" Which fallacy?")
  (right "Hasty generalization")
  (wrong "Post hoc"
    "The claim is not that one thing caused another by coming first. A rule about everyone is drawn from 1 person.")
  (wrong "Appeal to authority"
    "The grandad is not cited as an expert. His one case is used as if it showed a rule.")
  (hint "How many cases?"))
```

---

```check
(choice
  (ask "\"You only say the rules are unfair because you lost.\" Which fallacy?")
  (right "Ad hominem")
  (wrong "Red herring"
    "The subject is still the rules. The reply attacks the speaker's motive instead of whether the rules are fair.")
  (wrong "Circular reasoning"
    "Nothing is restated as its own reason. The speaker's motive is attacked instead of the claim.")
  (hint "What is attacked: the rules, or the person?"))
```

---

```check
(choice
  (ask "\"This town has the friendliest people, because the people here are friendlier than anywhere else.\" Which fallacy?")
  (right "Circular reasoning")
  (wrong "Appeal to popularity"
    "No one says \"many believe it\". The reason just restates the claim.")
  (wrong "Hasty generalization"
    "No cases are given at all. The reason is the conclusion said again.")
  (hint "Is the reason the conclusion again?"))
```

---

```check
(choice
  (ask "Yan: \"We should recycle more at school.\" Zed: \"So you want us to dig through the bins all day?\" Which fallacy?")
  (right "Straw man")
  (wrong "Slippery slope"
    "Zed does not claim a chain of steps. He replaces Yan's view with a silly one and attacks that.")
  (wrong "False dilemma"
    "No 2 options are set up. Zed twists Yan's suggestion.")
  (hint "Did Yan say anything about digging through bins?"))
```

So: name the fallacy to see the weak step, then judge the claim on its
own evidence.

# Lecture

## A target that moves

Rae says: "Lunch here is too expensive."

Sid answers: "It's the same price as the cafe next door. Look at the
menu."

Rae says: "Well, it's too expensive compared with making your own."

Notice what happened. Rae first compared with other places. When Sid
met that test, Rae switched to a new one.

```figure
(still
  (line 40 150 290 150 'ink 1)
  (text 60 60 "Rae" 'small 'bold))
(text 90 60 "too expensive" 'small)
(if (>= (said) 1) (text 60 90 "Sid: same as next door" 'small))
(define gx0 (if (>= (said) 3) 250 140))
(line gx0 110 gx0 150 'ink 2)
(line (+ gx0 30) 110 (+ gx0 30) 150 'ink 2)
(line gx0 110 (+ gx0 30) 110 'ink 2)
(if (>= (said) 2) (text 60 196 "Rae: compared with home?" 'small))
(if (>= (said) 3) (text 160 214 "the goal moved" 'centre 'small 'bold))
```

---

## Moving the goalposts

This is called moving the goalposts. It means asking for new or
harder proof each time the last demand is met.

Picture a football match where, every time the ball heads for the
goal, someone carries the goal somewhere else. Nobody could ever
score.

That is the problem. If the test keeps changing, no answer will ever
be enough.

```figure
(still (line 30 170 290 170 'ink 1))
(define t (modulo (seconds) 4))
(define bx (+ 40 (* 50 t)))
(define gp (if (>= (said) 1) (if (> t 2.5) 260 200) 200))
(circle bx 160 8 'grey)
(line gp 120 gp 170 'ink 2)
(line (+ gp 30) 120 (+ gp 30) 170 'ink 2)
(line gp 120 (+ gp 30) 120 'ink 2)
(if (>= (said) 2) (text 160 70 "no answer is ever enough" 'centre 'small 'bold))
```

---

## Fair or moving?

Asking for proof is fair. Asking once, and saying in advance what
would count, is how careful people talk.

And people do sometimes change their reason honestly. Rae may really
mean that cooking at home is cheaper. She may still have a point.

The fair way is to say so: "You're right about the cafe. What I really
mean is that cooking at home costs less." Then the new claim can be
judged on its own. The fallacy is pretending the first test was never
met.

```figure
(still (text 160 40 "Fair or moving?" 'centre 'body 'bold))
(text 160 80 "fair: ask once, say what counts" 'centre 'small)
(if (>= (said) 1) (text 160 120 "a new reason can be honest" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 160 "\"You're right. What I mean is...\"" 'centre 'small 'bold)
    (text 160 196 "not: pretend it was never met" 'centre 'small)))
```

---

## One example, slowly

Let's take one slowly. Wes says: "Show me one study that says sleep
helps memory." Xia shows one.

Wes says: "One isn't enough. Show me ten." Xia shows ten.

Wes says: "Those were all in other countries."

Count the tests. One study: met. Ten studies: met. Then a third test
appears. Whatever Xia brings next, a fourth may be waiting. That is
moving the goalposts.

```figure
(text 40 60 "1 study" 'small)
(text 260 60 "met" 'right 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 40 100 "10 studies" 'small)
    (text 260 100 "met" 'right 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 40 140 "other countries" 'small)
    (text 260 140 "new test" 'right 'small)))
(if (>= (said) 3) (text 160 200 "a fourth may be waiting" 'centre 'small 'bold))
```

---

## A question to ask first

There is a good way to guard against this, in others and in yourself.
Before the evidence comes in, ask: "What would change your mind?"

If someone can answer, the goalposts are set. You both know what
would count.

If the honest answer is "nothing", then no evidence was ever going to
matter. That is worth knowing too.

```figure
(still (text 160 60 "What would change" 'centre 'body 'bold))
(text 160 82 "your mind?" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 140 "an answer: the goal is set" 'centre 'small))
(if (>= (said) 2) (text 160 180 "nothing: evidence won't matter" 'centre 'small))
```

---

## The twelve: part one

Now look back over the unit's fallacies together. The first six are
about people and choices.

A straw man attacks a twisted version of a view. Ad hominem attacks the
person instead of the claim.

A false dilemma shows only two choices. A slippery slope runs a small
step to disaster without proof.

An appeal to popularity says many believe it. An appeal to authority
leans on the wrong expert.

```figure
(still (text 160 36 "The twelve fallacies" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 40 70 "straw man" 'small 'bold)
    (text 160 70 "a twisted view" 'small)
    (text 40 90 "ad hominem" 'small 'bold)
    (text 160 90 "the person" 'small)))
(if (>= (said) 2)
  (begin
    (text 40 120 "false dilemma" 'small 'bold)
    (text 160 120 "only 2 choices" 'small)
    (text 40 140 "slippery slope" 'small 'bold)
    (text 160 140 "unproven chain" 'small)))
(if (>= (said) 3)
  (begin
    (text 40 170 "popularity" 'small 'bold)
    (text 160 170 "many believe it" 'small)
    (text 40 190 "authority" 'small 'bold)
    (text 160 190 "the wrong expert" 'small)))
```

---

## The twelve: part two

The next five are about causes, cases and where the argument goes.

Post hoc says after, so because. A hasty generalization makes a rule
from too few cases.

Circular reasoning uses its conclusion as a premise. A red herring
changes the subject. Moving the goalposts changes the test.

That is eleven. The twelfth is different. It is a mistake people make
about fallacies themselves.

```figure
(if (>= (said) 1)
  (begin
    (text 40 50 "post hoc" 'small 'bold)
    (text 135 50 "after, so because" 'small)
    (text 40 70 "hasty" 'small 'bold)
    (text 135 70 "too few cases" 'small)))
(if (>= (said) 2)
  (begin
    (text 40 100 "circular" 'small 'bold)
    (text 135 100 "its own conclusion" 'small)
    (text 40 120 "red herring" 'small 'bold)
    (text 135 120 "changes the subject" 'small)
    (text 40 140 "goalposts" 'small 'bold)
    (text 135 140 "changes the test" 'small)))
(if (>= (said) 3) (text 160 196 "11 so far. The 12th?" 'centre 'body 'bold))
```

---

## The fallacy fallacy

Spotting a fallacy shows that an argument is weak. It does not show
that the conclusion is false.

Vic says: "This film is great; everyone loves it." That is an appeal
to popularity. Vic's reason is weak.

But the film might still be great. Someone can argue badly for
something true.

Thinking "your argument has a fallacy, so you are wrong" is itself a
mistake. It is sometimes called the fallacy fallacy.

```figure
(still (th-node 160 60 200 "the film is great"))
(th-node 160 150 200 "everyone loves it")
(if (>= (said) 1) (line 70 150 250 150 'bad 2))
(if (>= (said) 1) (arrow 160 137 160 73 'grey 1))
(if (>= (said) 2) (text 160 34 "might still be true" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 205 "the fallacy fallacy" 'centre 'body 'bold))
```

---

## Name it, then judge

So use fallacy names as a tool, not a weapon. A name helps you see
exactly which step is weak.

Take "My grandad smoked and lived to ninety-five, so smoking can't be
that bad." That is a hasty generalization: one person, and a rule for
everyone.

Naming it tells you the argument fails. It does not settle the
question. For that, you look at the evidence about many people.

Next, you will practise naming all twelve.

```figure
(still (text 160 50 "1. name the weak step" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 90 "one grandad: hasty" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 140 "2. judge the claim" 'centre 'body 'bold)
    (text 160 162 "on its own evidence" 'centre 'small)))
```
