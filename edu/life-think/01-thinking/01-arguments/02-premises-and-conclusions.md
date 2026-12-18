# Premises and conclusions

```lesson
(objective "Find the premises and the conclusion of a short argument.")
(minutes 15)
(keywords "premise" "conclusion" "indicator word")
```

You can find the parts of an argument, wherever they come in a
sentence.

In an argument, each reason is called a **premise**. The claim the
premises support is the **conclusion**: the point the argument wants
you to accept.

- Premise: Every ticket for Saturday is sold.
- Premise: We do not have a ticket.
- Conclusion: We cannot go on Saturday.

```check
(choice
  (ask "\"The pool closes at 6. It is already 6:30. So the pool is closed.\" What is the conclusion?")
  (right "The pool is closed.")
  (wrong "The pool closes at 6."
    "This is a premise: it is given as support. The conclusion is what the support leads to.")
  (wrong "It is already 6:30."
    "This is a premise too. Ask which claim the other two are there to prove.")
  (hint "Which claim do the other two support?"))
```

---

## Indicator words

**Indicator words** show which part is which.

| Before a conclusion | Before a premise |
|---|---|
| so, therefore, thus | because, since |
| which means, that is why | for, given that |

The conclusion does not have to come last. In "We cannot go, since the
tickets are sold out", it comes first.

```check
(choice
  (ask "\"Since the shop sells only fruit, it does not sell bread.\" What is the conclusion?")
  (right "It does not sell bread.")
  (wrong "The shop sells only fruit."
    "\"Since\" comes before a premise. The conclusion is the other part: it does not sell bread.")
  (hint "\"Since\" marks a premise."))
```

---

## No indicator word

Sometimes there is no indicator word. Then ask: "Which claim is the
point? Which ones are there to support it?" Try putting "therefore" in
front of each claim and see which one reads well.

```check
(choice
  (ask "\"You will need an umbrella. The forecast says heavy rain all afternoon.\" What is the conclusion?")
  (right "You will need an umbrella.")
  (wrong "The forecast says heavy rain all afternoon."
    "The forecast is offered as support. Try \"The forecast says rain; therefore you will need an umbrella\" -- that reads well, so the umbrella is the conclusion.")
  (hint "Put \"therefore\" before each claim. Which one reads well?"))
```

---

## Worked example

```example
(example
  (problem "\"Sam has trained every day for a month, and the race is short. Therefore Sam should finish.\" Find the premises and the conclusion.")
  (step "\"Therefore\" is a conclusion word: the conclusion is \"Sam should finish\".")
  (step "What comes before supports it: Sam has trained every day for a month; the race is short.")
  (answer "2 premises (daily training, a short race) and 1 conclusion (Sam should finish)."))
```

```example
(example
  (problem "\"The library is a good place to study, because it is quiet and it has free desks.\" How many premises are there?")
  (step "\"Because\" is a premise word: what comes after it is support.")
  (step (number (ask "How many separate reasons come after \"because\"?") (answer 2)
    (wrong-if 1 "Look again: \"it is quiet\" and \"it has free desks\" are 2 separate reasons.")))
  (answer "2 premises: it is quiet; it has free desks."))
```

---

## Practice

```check
(choice
  (ask "\"Given that the bridge is closed, the trip will take longer.\" Which is a premise?")
  (right "The bridge is closed.")
  (wrong "The trip will take longer."
    "This is the point being made: the conclusion. \"Given that\" marks the premise.")
  (hint "\"Given that\" comes before a premise."))
```

---

```check
(choice
  (ask "\"This phone is the better buy. It costs less and its battery lasts longer.\" What is the conclusion?")
  (right "This phone is the better buy.")
  (wrong "It costs less."
    "Costing less is a reason to buy it. The claim the reasons support is that it is the better buy.")
  (wrong "Its battery lasts longer."
    "A longer battery life is offered as support. The conclusion is the point it supports.")
  (hint "Which claim do the other two support?"))
```

---

```check
(text
  (ask "Type the indicator word in: \"The milk smells sour, so it has gone off.\"")
  (accept "so")
  (wrong-if "sour" "\"Sour\" is part of a premise. Look for the small word that joins the premise to the conclusion.")
  (hint "It is a 2-letter word."))
```

So: premises are the reasons, the conclusion is the point, and
indicator words help you tell them apart.

# Lecture

## Three sentences

Every ticket for Saturday's concert is sold. We do not have a ticket.
So we cannot go on Saturday.

Those three sentences make an argument. But they do not all do the
same job. Two of them hold something up, and one is held up.

This lesson gives those jobs names. It also shows you how to find
them, wherever they sit in a sentence.

```figure
(still
  (text 30 44 "Every ticket is sold." 'small)
  (text 30 62 "We do not have a ticket." 'small)
  (text 30 80 "So we cannot go on Saturday." 'small))
(if (>= (said) 1)
  (begin
    (th-node 160 120 150 "we cannot go")
    (th-node 85 180 130 "all tickets sold")
    (th-node 235 180 130 "we have none")
    (arrow 85 167 140 133 'ink 1.5)
    (arrow 235 167 180 133 'ink 1.5)))
(if (>= (said) 2) (text 160 214 "two jobs: hold up, held up" 'centre 'small 'bold))
```

---

## Premises

Each reason in an argument is called a premise. A premise is a claim
given as support.

Here there are two premises. Every ticket is sold. We do not have a
ticket.

Neither one alone gets you there. Together they do: if all the tickets
are gone and you have none, you cannot get in.

```figure
(still
  (th-node 160 70 150 "we cannot go")
  (th-node 85 150 130 "all tickets sold")
  (th-node 235 150 130 "we have none"))
(if (>= (said) 1)
  (begin
    (text 85 186 "premise" 'centre 'small 'bold)
    (text 235 186 "premise" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (arrow 85 137 140 83 'ink 1.5)
    (arrow 235 137 180 83 'ink 1.5)
    (text 160 212 "together they hold it up" 'centre 'small)))
```

---

## The conclusion

The claim the premises support is the conclusion. It is the point:
what the argument wants you to accept.

Here the conclusion is "we cannot go on Saturday". The two premises
are there to get you to it.

Picture it like this. The premises sit at the bottom, and arrows go up
from them to the conclusion they hold up.

```figure
(still
  (th-node 160 80 150 "we cannot go")
  (th-node 85 160 130 "all tickets sold")
  (th-node 235 160 130 "we have none")
  (arrow 85 147 140 93 'ink 1.5)
  (arrow 235 147 180 93 'ink 1.5)
  (text 85 196 "premise" 'centre 'small)
  (text 235 196 "premise" 'centre 'small))
(if (>= (said) 1) (text 160 48 "conclusion: the point" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 124 "support" 'centre 'small))
```

---

## Words before a conclusion

Some small words tell you which part is which. They are called
indicator words.

"So", "therefore" and "thus" come just before a conclusion. So do
"which means" and "that is why".

"The milk smells sour, so it has gone off." After "so" comes the
point: the milk has gone off.

```figure
(still (text 160 40 "Indicator words" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 76 "before a conclusion:" 'centre 'small)
    (text 160 98 "so, therefore, thus" 'centre 'small 'bold)
    (text 160 116 "which means, that is why" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 160 "The milk smells sour, so" 'centre 'small)
    (text 160 178 "it has gone off." 'centre 'small)
    (text 160 208 "conclusion: it has gone off" 'centre 'small 'bold)))
```

---

## Words before a premise

Other indicator words come just before a premise: "because", "since",
"for" and "given that".

"We cannot go, since the tickets are sold out." Here the conclusion
comes first, and the premise comes after "since".

So the conclusion does not have to come last. Look at the words, not
at the order.

```figure
(still (text 160 40 "before a premise:" 'centre 'small))
(text 160 62 "because, since, for, given that" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 160 110 "We cannot go, since" 'centre 'small)
    (text 160 128 "the tickets are sold out." 'centre 'small)
    (text 70 158 "conclusion" 'centre 'small 'bold)
    (text 240 158 "premise" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 205 "words, not order" 'centre 'body 'bold))
```

---

## No indicator word

Sometimes there is no indicator word at all. "You will need an
umbrella. The forecast says heavy rain all afternoon."

Then ask: which claim is the point, and which is there to support it?

A handy test is to put "therefore" in front of each claim. "The
forecast says rain; therefore you will need an umbrella." That reads
well.

Now the other way: "You need an umbrella; therefore the forecast says
rain." That sounds wrong. Your umbrella does not change the weather.
So the umbrella is the conclusion.

```figure
(still
  (text 160 40 "You will need an umbrella." 'centre 'small)
  (text 160 58 "The forecast says heavy rain." 'centre 'small))
(if (>= (said) 1) (text 160 92 "Which is the point?" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 30 136 "rain; therefore umbrella" 'small)
    (text 290 136 "reads well" 'right 'small 'bold)))
(if (>= (said) 3)
  (begin
    (text 30 166 "umbrella; therefore rain" 'small)
    (text 290 166 "sounds wrong" 'right 'small)
    (text 160 208 "conclusion: the umbrella" 'centre 'small 'bold)))
```

---

## One example, slowly

Let's take one slowly. Omar says: "The bakery on Elm Street is the
better choice, because it opens earlier and its bread is cheaper."

First, find the indicator word: "because". What comes after it is
support.

After it come two separate reasons. It opens earlier, and its bread is
cheaper. That makes two premises, not one: the word "and" joined them.

The conclusion is what is left: the bakery on Elm Street is the better
choice.

```figure
(if (>= (said) 1) (text 160 40 "indicator word: because" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (th-node 85 160 130 "opens earlier")
    (th-node 235 160 130 "cheaper bread")
    (text 160 200 "two premises" 'centre 'small 'bold)))
(if (>= (said) 3)
  (begin
    (th-node 160 84 200 "Elm Street is better")
    (arrow 85 147 140 97 'ink 1.5)
    (arrow 235 147 180 97 'ink 1.5)))
```

---

## The usual slip

The usual slip is to take the last sentence as the conclusion, just
because it comes last.

"This phone is the better buy. It costs less, and its battery lasts
longer." The last part is about the battery. But that is a reason.

Ask which claim the others are there to prove. The price and the
battery both point to one claim: this phone is the better buy. That
claim came first.

```figure
(still
  (text 160 40 "This phone is the better buy." 'centre 'small)
  (text 160 58 "It costs less, and its" 'centre 'small)
  (text 160 76 "battery lasts longer." 'centre 'small))
(if (= (said) 1) (text 160 120 "last is not always the point" 'centre 'small))
(if (>= (said) 2)
  (begin
    (th-node 160 120 180 "the better buy")
    (th-node 85 190 120 "costs less")
    (th-node 235 190 120 "battery")
    (arrow 85 177 140 133 'ink 1.5)
    (arrow 235 177 180 133 'ink 1.5)))
```

---

## Where to start

Once you can find the conclusion, you know what you are being asked
to accept. Once you can find the premises, you know what to check.

Every argument you weigh starts with two questions. What is the point?
And what holds it up?

Next, you will practise finding premises and conclusions yourself.

```figure
(still (text 160 50 "What is the point?" 'centre 'body 'bold))
(text 160 72 "the conclusion" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 130 "What holds it up?" 'centre 'body 'bold)
    (text 160 152 "the premises" 'centre 'small)))
```
