# The main point first

```lesson
(objective "Find the main point of a message and move it to the start.")
(minutes 20)
(keywords "main point")
```

You can find the one thing a message must say, and put it where the
reader sees it first.

The **main point** of a message is the one thing the reader must take
from it, if they take nothing else. Everything else in the message is
there to support it: reasons, details, the next steps.

Here is a made-up message:

> The van broke down on the way back from the supplier. We called a
> tow truck and it took the van away. So the paint will not arrive today; it
> comes tomorrow at 9.

```check
(choice
  (ask "What is the main point of that message for a painter waiting for the paint?")
  (right "The paint comes tomorrow at 9, not today.")
  (wrong "The van broke down."
    "That is why the paint is late, so it is a reason. The painter's question is when the paint comes, and the answer is tomorrow at 9.")
  (wrong "A tow truck took the van away."
    "That is a detail of the story. It changes nothing the painter does today.")
  (hint "What does the painter need to know to plan the day?"))
```

---

## Where it goes

Many people write in the order things happened, so the main point
comes last. But a busy reader may stop after the first lines, or read
only what shows in a preview. So put the main point **first**, and the
story after it, for those who want it.

The figure shows the same message twice. The solid bar is the main
point. Tick the box to move it.

```figure
(define after (toggle 'after "Move it"))
(wr-page 40 40 110 120 7 (if after 0 6) (if after "Moved" "In story order"))
(wr-page 170 40 110 120 7 0 "Main point first")
(if after
    (caption "Now both start with the main point.")
    (caption "Left: the reader must read to the end to find it."))
```

```check
(choice
  (ask "Why put the main point first?")
  (right "A reader who stops early still gets it")
  (wrong "The story is not true otherwise"
    "Story order is true too. The question is which part the reader sees first, and a busy reader may not reach the end.")
  (wrong "So that the message can leave out all reasons"
    "The reasons can stay. They simply come after the main point, for the readers who want them.")
  (hint "Think of someone reading on a phone between meetings."))
```

---

## Moving it

The same made-up message, main point first:

> The paint will not arrive today; it comes tomorrow at 9. The van broke
> down on the way back from the supplier, and a tow truck took it away.

Nothing is lost. The painter knows what to do after the first
sentence; the reason is still there.

```check
(choice
  (ask "Which made-up message puts its main point first?")
  (right "\"The team lunch is moved to Thursday. Wednesday's room was booked twice, so we changed the day.\"")
  (wrong "\"Wednesday's room was booked twice, so we looked at other days, and the team lunch is now on Thursday.\""
    "Every fact is here, but the change of day comes last. A reader who skims the start learns only about a room.")
  (wrong "\"About the team lunch: there has been a problem with the room, as some of you know.\""
    "This starts with the topic, not the point. The reader still does not know what changed.")
  (hint "Which one says the new day in its first sentence?"))
```

---

## Say it in one sentence

To find your main point, finish this sentence before you write: "If
my reader remembers one thing, it is ..."

If you cannot finish it, you are not ready to write yet. Decide first
what you want to say.

```check
(choice
  (ask "Jo is writing a long made-up message about a new work schedule. Which is the best one-sentence main point?")
  (right "From May 1, everyone works one Saturday a month, as the new schedule shows.")
  (wrong "This message is about the schedule."
    "That names the topic, but not what the reader must know about it. A main point says what is new or what to do.")
  (wrong "There have been many talks about Saturdays this year."
    "That is background. It does not tell anyone what changes for them.")
  (hint "Which one tells the reader what changes, and when?"))
```

---

## Worked example

```example
(example
  (problem "This is made up. Rewrite with the main point first: \"I looked at the numbers for March. Sales of the blue mugs were low again. I think we should stop ordering them.\"")
  (step "Find the main point: the writer thinks the shop should stop ordering blue mugs.")
  (step "Put it first: \"I think we should stop ordering the blue mugs.\"")
  (step "Then the reason: \"Their sales were low again in March.\"")
  (answer "\"I think we should stop ordering the blue mugs. Their sales were low again in March.\""))
```

```example
(example
  (problem "This is made up. Rewrite with the main point first: \"The fire alarm test is every first Monday. This month that is a holiday. So the test will be on Tuesday the 2nd at 10.\"")
  (step "Find the main point: the test is on Tuesday the 2nd at 10.")
  (step (choice (ask "Which version starts with it?")
    (right "\"This month's fire alarm test is on Tuesday the 2nd at 10, as Monday is a holiday.\"")
    (wrong "\"As Monday is a holiday this month, and the test is every first Monday, it moves to Tuesday the 2nd at 10.\""
      "The new day still comes last. Start with the day and time, then give the reason.")))
  (answer "\"This month's fire alarm test is on Tuesday the 2nd at 10, as Monday is a holiday.\""))
```

---

## Practice

```check
(number
  (ask "This made-up email has 4 sentences. (1) Hi all. (2) The kitchen sink leaked last night. (3) A plumber came this morning. (4) Please use the kitchen upstairs until Friday. In which sentence is the main point?")
  (answer 4)
  (wrong-if 2 "The leak is the cause. What the reader must do is in sentence 4: use the kitchen upstairs until Friday.")
  (wrong-if 1 "\"Hi all\" is a greeting. It carries no news.")
  (hint "Which sentence tells the reader what to do?")
  (hint "The leak and the plumber are the story behind it."))
```

---

```check
(choice
  (ask "In the email above, what would be a better order?")
  (right "Greeting, then \"Please use the kitchen upstairs until Friday\", then the leak and the plumber")
  (wrong "Keep it as it is: the story makes sense in time order"
    "It makes sense, but the reader must read it all to find the one thing they must do. Lead with that.")
  (wrong "Leave out the leak and the plumber"
    "The reason helps people accept the change. Keep it, but after the main point.")
  (hint "Main point first, reasons after."))
```

---

```check
(choice
  (ask "A coworker writes: \"Quick question about the report.\" and stops there. What is missing?")
  (right "The main point: the question itself")
  (wrong "Nothing: it is short, and short is good"
    "Short is good only when the message still says something. Here the reader must write back to find out what the question is.")
  (wrong "A longer greeting"
    "A greeting does not help. The reader needs the actual question to answer it.")
  (hint "Can the reader answer this message?"))
```

So: find the one thing your reader must take away, and say it first.
