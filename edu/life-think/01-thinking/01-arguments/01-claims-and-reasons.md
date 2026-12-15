# Claims and reasons

```lesson
(objective "Tell a claim from a reason, and an argument from a mere statement.")
(minutes 15)
(keywords "claim" "reason" "argument")
```

You can tell when someone backs up what they say, and when they only
tell you what to think.

A **claim** is a sentence that says something is so. It can be true or
false. "The bus is late" is a claim. "Is the bus late?" is not: it is a
question. "Run!" is not a claim either: it is an order.

```check
(choice
  (ask "Which of these is a claim?")
  (right "Our team scored 3 goals last night.")
  (wrong "Did our team win last night?"
    "A question asks; it does not say that anything is so. A claim can be true or false, and a question cannot.")
  (wrong "Go and watch the game!"
    "An order tells someone to do something. It is not true or false, so it is not a claim.")
  (hint "Which sentence could be true or false?"))
```

---

## Reasons

A **reason** is a claim given to support another claim: to make it
more likely to be true. "You should take a coat, because it is cold
outside." The reason is "it is cold outside". It supports "you should
take a coat".

Words like *because* and *since* often come just before a reason.

```check
(choice
  (ask "\"The shop must be shut, since the lights are off.\" What is the reason?")
  (right "The lights are off.")
  (wrong "The shop must be shut."
    "That is what the speaker wants you to accept. The reason is what is given to support it: the lights being off.")
  (hint "Look at what comes after \"since\"."))
```

---

## Arguments

An **argument** is one or more reasons given to support a claim. An
argument is not a quarrel here: it can be calm and polite.

"This film is great" is a claim alone. "This film is great, because
the story keeps surprising you" is an argument: a claim with a reason.

```check
(choice
  (ask "Which of these is an argument?")
  (right "You should water the plant, because its leaves are drooping.")
  (wrong "This plant is a fern."
    "That is one claim with nothing given to support it. An argument needs at least one reason for a claim.")
  (wrong "I really, really like ferns!"
    "Saying a thing strongly is not giving a reason for it. An argument offers support, not just feeling.")
  (hint "Look for a claim with a reason for it."))
```

---

## Worked example

```example
(example
  (problem "Mia says: \"We should leave at 8, since the road works slow the traffic.\" Is this an argument? If so, find the claim and the reason.")
  (step "Look for a reason word: \"since\".")
  (step "After it comes the reason: the road works slow the traffic.")
  (step "The rest is the claim it supports: we should leave at 8.")
  (answer "Yes, it is an argument: the reason \"the road works slow the traffic\" supports \"we should leave at 8\"."))
```

```example
(example
  (problem "Ben says: \"The cafe is busy because it has the cheapest coffee in town.\" Find the reason.")
  (step "The reason word is \"because\".")
  (step (choice (ask "So what is the reason?")
    (right "It has the cheapest coffee in town.")
    (wrong "The cafe is busy." "That is the claim being explained. The reason comes after \"because\".")))
  (answer "The reason is that it has the cheapest coffee in town."))
```

---

## Practice

```check
(choice
  (ask "Which sentence is NOT a claim?")
  (right "Please pass the salt.")
  (wrong "Salt is made of sodium and chlorine."
    "This says something is so, and it could be checked. That makes it a claim, even if you do not know whether it is true.")
  (wrong "The soup needs more salt."
    "This is a claim. It is a judgment, but it still says something is so, and people can agree or disagree.")
  (hint "A request is not true or false."))
```

---

```check
(choice
  (ask "\"I always win at this game!\" shouts Leo. Is that an argument?")
  (right "No: it is a claim with no reason given")
  (wrong "Yes: he seems very sure"
    "Being sure is not the same as giving a reason. Leo offers nothing to support his claim.")
  (hint "Is any reason given?"))
```

---

```check
(choice
  (ask "\"The park will be muddy, because it rained all night.\" Which part is the reason?")
  (right "It rained all night.")
  (wrong "The park will be muddy."
    "That is the claim. The rain is given to support it, so the rain is the reason.")
  (hint "Which part is used to support the other?"))
```

So: a claim says something is so, a reason supports a claim, and an
argument is reasons given for a claim.

# Lecture

## Two ways to be told

Imagine a friend says, "Don't eat at Zubbo's Grill." That is all. You
might listen to her, or you might not.

Now imagine she says, "Don't eat at Zubbo's Grill, because I waited an
hour for cold food." Now you have something to weigh.

The second time, she gave you a reason. This lesson is about telling
the two apart: being told what to think, and being given a reason to
think it.

```figure
(still (text 160 30 "Two ways to be told" 'centre 'body 'bold))
(frame 30 48 260 36 'ink 1)
(text 160 71 "Don't eat at Zubbo's Grill." 'centre 'small)
(if (>= (said) 1)
  (begin
    (frame 30 104 260 66 'ink 1)
    (text 160 126 "Don't eat at Zubbo's Grill," 'centre 'small)
    (text 160 144 "because I waited an hour" 'centre 'small)
    (text 160 160 "for cold food." 'centre 'small)))
(if (>= (said) 2) (text 160 205 "the second one gives a reason" 'centre 'small 'bold))
```

---

## Claims

Start with the smallest piece: a claim. A claim is a sentence that says
something is so. It can be true or false.

"The bus is late" is a claim. You could check it, and it might turn out
wrong. That is fine. A false claim is still a claim.

"Is the bus late?" is not a claim. It is a question: it asks, it does
not say. "Run!" is not a claim either. It is an order.

So here is the test. Could this sentence be true or false? If it
could, it is a claim.

```figure
(still (text 30 60 "The bus is late." 'small))
(if (>= (said) 1) (text 290 60 "claim" 'right 'small 'bold))
(if (>= (said) 2)
  (begin
    (text 30 105 "Is the bus late?" 'small)
    (text 290 105 "question" 'right 'small)
    (text 30 150 "Run!" 'small)
    (text 290 150 "order" 'right 'small)))
(if (>= (said) 3) (text 160 205 "true or false? Then a claim." 'centre 'small 'bold))
```

---

## Judgments count

Some claims are hard to check. "The soup needs more salt" is a
judgment, and people can disagree about it.

It is still a claim. It says something is so, and you can agree or
disagree with it.

Some claims are about things you do not know. "Salt is made of sodium
and chlorine" is a claim even if you have never checked it.

A claim does not have to be proved, or even right. It only has to say
that something is so.

```figure
(still (text 160 30 "Still claims" 'centre 'body 'bold))
(frame 30 56 260 34 'ink 1)
(text 160 78 "The soup needs more salt." 'centre 'small)
(if (>= (said) 1) (text 160 108 "a judgment: still a claim" 'centre 'small))
(if (>= (said) 2)
  (begin
    (frame 30 130 260 34 'ink 1)
    (text 160 152 "Salt is sodium and chlorine." 'centre 'small)
    (text 160 182 "not checked: still a claim" 'centre 'small)))
(if (>= (said) 3) (text 160 214 "it says something is so" 'centre 'small 'bold))
```

---

## Reasons

A reason is a claim too, but it has a job. It is given to support
another claim: to make it more likely to be true.

"You should take a coat, because it is cold outside." The reason is
"it is cold outside".

It supports the claim "you should take a coat". Draw it as an arrow,
from the reason up to the claim it holds up.

```figure
(still (th-node 160 72 200 "you should take a coat"))
(if (>= (said) 1)
  (begin
    (th-node 160 168 180 "it is cold outside")
    (text 160 205 "reason" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (arrow 160 154 160 87 'ink 1.5)
    (text 160 44 "claim" 'centre 'small 'bold)))
```

---

## Reason words

Some words tell you a reason is coming. "Because" and "since" usually
come just before one.

"The shop must be shut, since the lights are off." After "since" comes
the reason: the lights are off.

The reason can also come first. "Since the lights are off, the shop
must be shut." It is the same argument, and the reason is still the
lights.

Not every argument has a reason word. "It rained all night. The park
will be muddy." Then ask which part is used to support the other.

```figure
(still
  (text 110 50 "because" 'centre 'body 'bold)
  (text 210 50 "since" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 30 98 "The shop must be shut," 'small)
    (text 30 116 "since the lights are off." 'small)
    (text 290 116 "reason" 'right 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 30 154 "Since the lights are off," 'small)
    (text 30 172 "the shop must be shut." 'small)
    (text 290 154 "reason" 'right 'small 'bold)))
(if (>= (said) 3) (text 160 212 "No word? Which supports which?" 'centre 'small))
```

---

## Arguments

Put reasons and a claim together and you have an argument: one or more
reasons given to support a claim.

Here, an argument is not a quarrel. It can be calm and polite. Two
friends can trade arguments over lunch without raising their voices.

"This film is great" is a claim alone. "This film is great, because the
story keeps surprising you" is an argument.

Being loud or sure is not a reason. "I always win at this game!",
shouted three times, is still one claim with nothing under it.

```figure
(still (th-node 90 70 130 "the film is great"))
(if (>= (said) 2)
  (begin
    (th-node 90 150 130 "it surprises you")
    (arrow 90 136 90 85 'ink 1.5)
    (text 90 200 "an argument" 'centre 'small 'bold)))
(if (>= (said) 3)
  (begin
    (th-node 230 70 130 "I always win!")
    (text 230 200 "a claim alone" 'centre 'small 'bold)))
```

---

## One example, slowly

Let's take one slowly. Mia says, "We should leave at 8, since the road
works slow the traffic." Is it an argument?

First, look for a reason word. There is one: "since".

After it comes the reason: the road works slow the traffic.

The rest is the claim it supports: we should leave at 8.

So yes, it is an argument, with one reason and one claim. You do not
have to agree with Mia to see that she gave a reason.

```figure
(still
  (text 30 36 "We should leave at 8, since" 'small)
  (text 30 52 "the road works slow the traffic." 'small))
(if (>= (said) 1) (text 30 80 "reason word: since" 'small 'bold))
(if (>= (said) 2) (th-node 160 172 220 "the road works slow traffic"))
(if (>= (said) 3)
  (begin
    (th-node 160 120 170 "we should leave at 8")
    (arrow 160 158 160 134 'ink 1.5)))
(if (>= (said) 4) (text 160 210 "an argument" 'centre 'small 'bold))
```

---

## The usual slip

The usual slip is to pick out the claim and call it the reason.

Take Ben: "The cafe is busy because it has the cheapest coffee in
town." The cafe being busy is not the reason. It is what Ben is
explaining.

The reason is the cheap coffee. To check, ask which part holds up the
other. The part doing the holding up is the reason.

```figure
(still
  (th-node 160 70 160 "the cafe is busy")
  (th-node 160 160 200 "the cheapest coffee"))
(if (= (said) 1) (text 160 112 "not the reason" 'centre 'small))
(if (>= (said) 2)
  (begin
    (arrow 160 146 160 85 'ink 1.5)
    (text 160 42 "claim" 'centre 'small 'bold)
    (text 160 198 "reason" 'centre 'small 'bold)))
```

---

## Asking why

You meet claims all day: in ads, in group chats, from friends and from
teachers. Many come with no reason at all.

A claim with no reason is not wrong because of that. It just gives you
nothing to weigh. You are asked to take it on trust.

So when someone tells you what to think, a good question is a calm
one: "Why?" The answer, if there is one, is the reason.

Next, you will practise finding claims, reasons and arguments
yourself.

```figure
(still (th-node 160 60 200 "Zubbo's Grill is awful"))
(if (>= (said) 1) (text 160 112 "nothing to weigh" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 150 "Why?" 'centre 'big 'bold)
    (text 160 190 "the answer is the reason" 'centre 'small)))
```
