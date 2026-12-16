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

# Lecture

## The one thing

Every message you write has a job. Most of the time, that job comes
down to one thing the reader must take away, even if they take nothing
else.

That one thing is the main point. Everything else in the message is
there to support it: the reasons, the details, the next steps.

In this picture of a page, the solid bar is the main point. The grey
bars are everything else.

```figure
(still (wr-page 140 60 110 130 8 -1 "A message"))
(if (>= (said) 1)
  (begin
    (rect 148 100 94 8 'ink)
    (text 128 108 "main point" 'small 'right)))
(if (>= (said) 2) (text 128 150 "the rest" 'small 'right))
```

---

## Story order

Here is a made-up message from a small print shop, Fenwax Print, to a
customer named Rosa Vey.

It starts like this. Our big press jammed on Monday. A new part had to
be ordered. It came this morning, and the press works again.

Only then does it say: so your flyers will be ready on Thursday, not
Wednesday.

Every word is true, and the order is the order things happened. But
Rosa had one question: when do I get my flyers? She has to read to the
end to find out.

```figure
(still (text 160 36 "Fenwax Print to Rosa Vey" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 30 72 "Our big press jammed on Monday." 'small)
    (text 30 94 "A new part had to be ordered." 'small)
    (text 30 116 "It came this morning." 'small)))
(if (>= (said) 2)
  (begin
    (text 30 138 "So your flyers will be ready on" 'small 'bold)
    (text 30 160 "Thursday, not Wednesday." 'small 'bold)))
(if (>= (said) 3)
  (begin
    (frame 24 124 272 44 'ink 1.5)
    (text 160 200 "her answer comes last" 'centre 'small)))
```

---

## Why the end is a bad place

Many people write in story order, because that is how they remember
it. But readers do not read that way.

A busy reader may stop after the first line or two. On a phone, the
list of messages often shows only the opening words.

In that short preview, Rosa sees a jammed press. She may think her
order is lost. Or she may think it has nothing to do with her, and
leave it for later.

```figure
(still
  (frame 110 30 100 180 'ink 2)
  (line 110 56 210 56 'ink 1)
  (line 110 110 210 110 'ink 1))
(if (>= (said) 1)
  (begin
    (text 118 74 "Fenwax Print" 'small 'bold)
    (text 118 90 "Our big" 'small)
    (text 118 104 "press jam..." 'small)))
(if (>= (said) 2)
  (begin
    (text 160 140 "lost?" 'centre 'small)
    (text 160 160 "late?" 'centre 'small)
    (text 160 180 "mine?" 'centre 'small)))
```

---

## Main point first

So turn it round. Put the main point first, and the story after it,
for anyone who wants it.

Your flyers will be ready on Thursday, not Wednesday.

Then the reason. Our big press jammed on Monday, and the new part only
came this morning.

Now the preview carries the news. Rosa can plan her week from the
first line.

```figure
(still (text 160 36 "Fenwax Print to Rosa Vey" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (frame 24 54 272 44 'ink 1.5)
    (text 30 72 "Your flyers will be ready on" 'small 'bold)
    (text 30 90 "Thursday, not Wednesday." 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 30 124 "Our big press jammed on Monday," 'small)
    (text 30 146 "and the new part only came" 'small)
    (text 30 168 "this morning." 'small)))
(if (>= (said) 3) (text 160 205 "the preview now holds the news" 'centre 'small))
```

---

## Nothing is lost

Notice what did not change. Every fact is still there: the press, the
part, the new day.

Main point first does not mean leaving out the reasons. Reasons help a
reader accept news, most of all bad news. They simply come second.

The same works for a short reply. An answer to a meeting request can
start with "Yes, Tuesday at two works for me", and then say anything
else.

```figure
(still
  (wr-page 40 50 110 120 7 6 "Story order")
  (wr-page 170 50 110 120 7 0 "Main first"))
(if (>= (said) 1) (text 160 198 "same facts, new order" 'centre 'small 'bold))
```

---

## Find it before you write

Sometimes the trouble is not the order. The writer has not yet decided
what the main point is.

Here is a test. Before you write, finish this sentence: if my reader
remembers one thing, it is ...

If you cannot finish it, you are not ready to write yet. Decide first
what you want to say. Then the writing is quick.

```figure
(if (>= (said) 1)
  (begin
    (text 160 80 "If my reader remembers" 'centre 'body)
    (text 160 104 "one thing, it is ..." 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 160 "cannot finish it? decide first" 'centre 'small))
(if (< (said) 1) (text 160 110 "what is the point?" 'centre 'body))
```

---

## The topic is not the point

A common slip is to start with the topic instead of the point.

"About the stockroom: there has been an issue, as some of you know."
The reader learns what it is about, but not what happened or what to
do.

Compare: "The stockroom is closed until Friday; please order from the
main store." Now the first line is the news.

A topic names the thing. A main point says what is new about it, or
what to do.

```figure
(if (>= (said) 1)
  (begin
    (text 30 50 "About the stockroom: there has" 'small)
    (text 30 68 "been an issue, as some know." 'small)
    (text 290 92 "topic only" 'small 'right)))
(if (>= (said) 2)
  (begin
    (frame 24 112 272 62 'ink 1.5)
    (text 30 132 "The stockroom is closed until" 'small 'bold)
    (text 30 150 "Friday; please order from the" 'small 'bold)
    (text 30 168 "main store." 'small 'bold)))
(if (>= (said) 3) (text 160 205 "topic: the thing   point: the news" 'centre 'small))
```

---

## One example, slowly

Here is a made-up note from Marek to his manager, Ines. "I went
through the Saturday schedule. Pia is away that weekend. Nobody else
is trained on the till. Could you cover the till on Saturday morning?"

First, find the main point. Ines must do something: cover the till on
Saturday morning.

Second, put it first. "Could you cover the till on Saturday morning?"

Third, add the reasons after it. "Pia is away, and nobody else is
trained on it."

The note is shorter now, and Ines can say yes from the first line.

```figure
(text 30 38 "I went through the Saturday schedule." 'small)
(text 30 56 "Pia is away that weekend." 'small)
(text 30 74 "Nobody else is trained on the till." 'small)
(text 30 92 "Could you cover the till Sat morning?" 'small)
(if (>= (said) 1)
  (begin
    (frame 24 80 272 18 'ink 1.5)
    (text 160 122 "main point: the last line" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (frame 20 136 280 76 'ink 1)
    (text 30 158 "Could you cover the till on" 'small 'bold)
    (text 30 176 "Saturday morning?" 'small 'bold)))
(if (>= (said) 3) (text 30 200 "Pia is away; nobody else is trained." 'small))
```

---

## In short

The main point is the one thing your reader must take away.

Find it before you write. Put it first, where even a hurried reader
sees it. Let the reasons follow.

Next, you will find the main point in some made-up messages, and move
it to the front.

```figure
(still (wr-page 105 50 110 120 7 0 "Main point first"))
(if (>= (said) 1) (text 160 200 "find it, put it first" 'centre 'body 'bold))
```
