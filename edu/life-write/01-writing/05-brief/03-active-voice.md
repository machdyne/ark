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
