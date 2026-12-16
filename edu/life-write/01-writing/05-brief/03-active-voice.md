# Active voice

```lesson
(objective "Tell the active voice from the passive, and rewrite a passive sentence so it says who does what.")
(minutes 20)
(keywords "active voice" "passive voice")
```

You can tell an active sentence from a passive one, and make a
sentence say plainly who does what.

## Active

A sentence in the **active voice** names the doer before the action:
"Sam signed the form." Sam is the doer; signing is the action; the
form is what it was done to.

Active sentences are often shorter and clearer, because the reader
meets the doer first, then what the doer did.

```check
(choice
  (ask "\"The manager approved the order.\" Who is the doer?")
  (right "The manager")
  (wrong "The order"
    "The order did nothing: it was approved. The manager is the one who did the approving.")
  (hint "Who did the approving?"))
```

---

## Passive

A sentence in the **passive voice** puts the thing that was acted on
before the action, and the doer after it or not at all: "The form was signed by Sam."
Or just: "The form was signed."

You can spot most passive sentences by a form of "be" (is, are, was,
were, been, being) followed by a word like "signed", "sent" or
"taken", the form of a verb that follows "has" in "has signed".

```check
(choice
  (ask "Which made-up sentence is in the passive voice?")
  (right "\"The boxes were moved to the back room.\"")
  (wrong "\"Lee moved the boxes to the back room.\""
    "Lee, the doer, comes first and does the moving. That is active.")
  (wrong "\"The boxes are in the back room.\""
    "This has \"are\", but no action is done to the boxes: it only says where they are. It is not passive.")
  (hint "Look for \"was\" or \"were\" with a word like \"moved\", and no doer first."))
```

---

## Why it matters

A passive sentence can leave out the doer, so the reader does not
know **who** did it, or who should.

- Passive: "The heater should be turned off at night." (By whom?)
- Active: "The last person to leave at night turns off the heater."

In instructions and in a clear ask, the reader needs to know who acts.
The active voice says it. The *Federal Plain Language Guidelines*
advise using the active voice for this reason.

```check
(choice
  (ask "\"The kitchen must be cleaned on Fridays.\" What does this made-up line not say?")
  (right "Who cleans it")
  (wrong "When it is cleaned"
    "\"On Fridays\" says when. The missing part is who: the passive leaves the doer out.")
  (wrong "What is cleaned"
    "The kitchen is named. Only the doer is missing.")
  (hint "Is anyone named?"))
```

```sources
(source "Federal Plain Language Guidelines, plainlanguage.gov (US Plain Language Action and Information Network): use active voice")
```

---

## Turning passive into active

To turn a passive sentence into an active one:

1. Find the doer. If it is missing, decide who it is.
2. Put the doer first.
3. Give the action next, and then what it was done to.

"The report was checked by Dana" becomes "Dana checked the report."

```check
(choice
  (ask "Which is the active form of \"The invoice was sent by Omar on Monday\"?")
  (right "\"Omar sent the invoice on Monday.\"")
  (wrong "\"On Monday, the invoice was sent by Omar.\""
    "Moving \"on Monday\" changes the order, but the invoice still comes before the doer, with \"was sent\". It is still passive.")
  (wrong "\"The invoice, Omar, Monday: sent.\""
    "This is not a sentence. Put the doer first, then the action: \"Omar sent ...\".")
  (hint "Start with Omar."))
```

---

## When passive is fine

The passive is not wrong. It is useful when the doer is unknown, or
does not matter to the reader: "The building was built in 1990." "Your
order has been shipped." Use it on purpose, not by habit.

```check
(choice
  (ask "In which made-up sentence is the passive voice a good choice?")
  (right "\"The office was painted last year.\" (No one remembers who painted it, and it does not matter.)")
  (wrong "\"The new forms should be handed out by Friday.\" (The reader needs to know who does it.)"
    "When someone must act, the passive hides who. Say it: \"Kim, please hand out the new forms by Friday.\"")
  (wrong "\"A mistake was made in your bill.\" (The shop made it.)"
    "The doer is known: the shop. Saying \"We made a mistake in your bill\" is clearer and more honest.")
  (hint "When does the doer not matter?"))
```

---

## Worked example

```example
(example
  (problem "This is made up. Make active: \"The meeting notes will be sent by Jo after lunch.\"")
  (step "Find the doer: Jo.")
  (step "Put the doer first, then the action: \"Jo will send ...\".")
  (step "Then what was acted on, and the rest: \"... the meeting notes after lunch.\"")
  (answer "\"Jo will send the meeting notes after lunch.\""))
```

```example
(example
  (problem "This is made up. Make active: \"The lights must be turned off before you leave.\"")
  (step "The doer is missing. Who should turn them off? The reader: \"you\".")
  (step (choice (ask "Which active version is right?")
    (right "\"You must turn off the lights before you leave.\"")
    (wrong "\"Before you leave, the lights must be turned off.\""
      "The order changed, but \"must be turned off\" is still passive, and the doer is still not named.")))
  (answer "\"You must turn off the lights before you leave.\""))
```

---

## Practice

```check
(choice
  (ask "Is this made-up sentence active or passive? \"Our team won the contract.\"")
  (right "Active")
  (wrong "Passive"
    "The doer, our team, comes first and does the winning. There is no \"was\" or \"were\" with an action word. It is active.")
  (hint "Who does what, and in what order?"))
```

---

```check
(choice
  (ask "Which is the active form of \"The fence was knocked down by the storm\"?")
  (right "\"The storm knocked down the fence.\"")
  (wrong "\"The fence knocked down the storm.\""
    "This swaps the roles: now the fence does the knocking down. The storm is the doer, so it comes first.")
  (wrong "\"The fence was knocked down.\""
    "This is still passive, and now the doer is gone too.")
  (hint "What did the knocking down?"))
```

---

```check
(number
  (ask "\"The form was signed by Sam\" has 6 words. \"Sam signed the form\" has how many?")
  (answer 4)
  (from "6-2")
  (wrong-if 6 "Count again: Sam / signed / the / form. The active form drops \"was\" and \"by\".")
  (hint "Count each word."))
```

So: the active voice puts the doer first and says who does what; use
the passive only when the doer is unknown or does not matter.

# Lecture

## Who does what

Here is a made-up sentence: "Marta signed the lease."

It has three parts. Marta is the doer. Signed is the action. The lease
is what the action was done to.

The doer comes first, then the action, then the thing. This is the
active voice. The reader meets the person first, and then learns what
she did.

```figure
(still (text 160 60 "Marta signed the lease." 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (wr-block 20 100 86 50 "Marta" 'grey)
    (wr-block 117 100 86 50 "signed" 'grey)
    (wr-block 214 100 86 50 "the lease" 'grey)
    (text 63 172 "doer" 'centre 'small)
    (text 160 172 "action" 'centre 'small)
    (text 257 172 "thing" 'centre 'small)))
(if (>= (said) 2) (text 160 205 "doer first: active" 'centre 'small 'bold))
```

---

## The other way round

The passive voice turns this around. The thing comes first: "The lease
was signed by Marta."

Now the doer has moved to the end, after "by".

And the doer can drop out entirely: "The lease was signed." The
sentence is still correct. But who signed it? It no longer says.

```figure
(text 160 60 (if (>= (said) 2) "The lease was signed." "The lease was signed by Marta.") 'centre 'small 'bold)
(wr-block 20 100 86 50 "the lease" 'grey)
(wr-block 117 100 86 50 "was signed" 'grey)
(if (<= (said) 1) (wr-block 214 100 86 50 "by Marta" 'grey))
(if (>= (said) 2)
  (begin
    (frame 214 100 86 50 'grey 1)
    (text 257 130 "?" 'centre 'big 'bold)
    (text 160 196 "the doer is gone" 'centre 'small 'bold)))
```

---

## How to spot it

You can spot most passive sentences by two words together. First, a
form of "be": is, are, was, were, been or being.

Then a word like signed, sent or taken: the form of a verb you would
use after "has", as in "has signed".

But "be" alone is not enough. "The boxes are in the back room" has
"are", but nothing is done to the boxes. It only says where they are.

```figure
(still (text 160 50 "is  are  was  were  been" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 80 "+ signed, sent, taken" 'centre 'body)
    (text 160 116 "The form was sent." 'centre 'body 'bold)
    (text 160 136 "passive" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 176 "The boxes are in the back." 'centre 'body)
    (text 160 196 "not passive: no action" 'centre 'small)))
```

---

## Why it matters

Because the passive can leave out the doer, the reader may not know
who did something, or who should.

"The back gate should be locked at night." By whom? Everyone on the
team can read that and assume someone else will do it.

"The last person to leave locks the back gate." Now there is no doubt.

In instructions, and in any ask, the reader needs to know who acts.
The Federal Plain Language Guidelines advise the active voice for just
this reason.

```figure
(if (>= (said) 1)
  (begin
    (text 30 60 "The back gate should be locked" 'small)
    (text 30 78 "at night." 'small)
    (text 290 100 "by whom?" 'small 'right 'bold)))
(if (>= (said) 2)
  (begin
    (frame 24 124 272 46 'ink 1.5)
    (text 32 142 "The last person to leave" 'small 'bold)
    (text 32 160 "locks the back gate." 'small 'bold)))
(if (>= (said) 3) (text 160 204 "who acts? say it" 'centre 'small))
```

---

## Turning it around

To make a passive sentence active, take three steps.

First, find the doer. If the doer is missing, decide who it is.

Second, put the doer first.

Third, give the action, and then what it was done to. "The invoice was
sent by Omar" becomes "Omar sent the invoice."

```figure
(if (>= (said) 1) (text 40 60 "find the doer" 'body))
(if (>= (said) 2) (text 40 90 "put the doer first" 'body))
(if (>= (said) 3)
  (begin
    (text 40 120 "then action, then thing" 'body)
    (text 40 164 "The invoice was sent by Omar." 'small)
    (text 40 188 "Omar sent the invoice." 'small 'bold)))
```

---

## Shorter too

Active sentences are often shorter. Count the words.

"The lease was signed by Marta" is six words. "Marta signed the lease"
is four.

The active version drops "was" and "by". Over a whole report, that
adds up.

```figure
(define (words x y n role) (for-range 0 n (lambda (i) (rect (+ x (* i 38)) y 32 14 role))))
(if (>= (said) 1)
  (begin
    (words 40 70 6 'grey)
    (text 40 110 "6 words" 'small)
    (words 40 140 4 'ink)
    (text 40 180 "4 words" 'small 'bold)))
(if (>= (said) 2) (text 280 180 "no was, no by" 'right 'small))
```

---

## When the passive is right

The passive is not wrong. It is useful when the doer is unknown, or
does not matter to the reader.

"Your parcel has been sent." The customer does not care which worker
packed it.

"The hall was painted last spring." Nobody remembers who painted it,
and it makes no difference.

The point is to choose it on purpose, not by habit.

```figure
(if (>= (said) 1)
  (begin
    (text 30 70 "Your parcel has been sent." 'small 'bold)
    (text 290 90 "who? does not matter" 'small 'right)))
(if (>= (said) 2)
  (begin
    (text 30 130 "The hall was painted last spring." 'small 'bold)
    (text 290 150 "who? unknown" 'small 'right)))
(if (>= (said) 3) (text 160 200 "on purpose, not by habit" 'centre 'small 'bold))
```

---

## Hiding behind it

There is one habit to watch for. "A mistake was made on your bill."

The doer is known: the business that wrote the bill. The passive hides
it.

"We made a mistake on your bill" is clearer, and more honest. Readers
notice the difference.

```figure
(still (text 160 70 "A mistake was made on your bill." 'centre 'small))
(if (>= (said) 1) (text 160 100 "by whom? by us" 'centre 'small))
(if (>= (said) 2)
  (begin
    (frame 34 130 252 36 'ink 1.5)
    (text 160 153 "We made a mistake on your bill." 'centre 'small 'bold)))
```

---

## One example, slowly

A made-up line from a team email: "The new schedule will be posted by
Kofi on Monday."

First, find the doer. Kofi.

Second, put the doer first, then the action: "Kofi will post ..."

Third, add what is acted on, and the rest. "Kofi will post the new
schedule on Monday."

A harder one: "The fridge must be emptied every Friday." No doer at
all. So decide: "The Friday closing shift empties the fridge."

```figure
(text 30 40 "The new schedule will be posted" 'small)
(text 30 58 "by Kofi on Monday." 'small)
(if (>= (said) 1) (text 30 86 "doer: Kofi" 'small))
(if (>= (said) 3)
  (begin
    (text 30 110 "Kofi will post the new schedule" 'small 'bold)
    (text 30 128 "on Monday." 'small 'bold)))
(if (= (said) 2) (text 30 110 "Kofi will post ..." 'small 'bold))
(if (>= (said) 4)
  (begin
    (text 30 156 "The fridge must be emptied." 'small)
    (text 30 180 "The Friday closing shift" 'small 'bold)
    (text 30 198 "empties the fridge." 'small 'bold)))
```

---

## In short

The active voice puts the doer first, and says plainly who does what.

Use the passive only on purpose: when the doer is unknown, or does not
matter.

```figure
(still
  (wr-block 20 70 86 50 "doer" 'grey)
  (wr-block 117 70 86 50 "action" 'grey)
  (wr-block 214 70 86 50 "thing" 'grey))
(if (>= (said) 1) (text 160 180 "passive: only on purpose" 'centre 'body 'bold))
```

```sources
(source "Federal Plain Language Guidelines, plainlanguage.gov (US Plain Language Action and Information Network): use active voice")
```
