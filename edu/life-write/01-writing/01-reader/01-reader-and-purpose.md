# Your reader and your purpose

```lesson
(objective "Name the reader and the purpose of a piece of writing, and what the reader needs to know or do.")
(minutes 15)
(keywords "purpose (of writing)")
```

Before you write anything at work, you decide who will read it and
what it is for.

At work, you seldom write for yourself. Someone else reads it: a
coworker, a manager, a customer. Each of them knows different things
and wants different things from you.

A customer does not know your shop's own words for things. A coworker
who was at the meeting does not need the whole story again. So the
same news is written differently for each.

```check
(choice
  (ask "Pat runs a made-up bike shop. A customer's repair will be 2 days late. What should Pat's message to the customer say?")
  (right "That the bike will be ready 2 days later, and the new day")
  (wrong "The part number of the missing part, and the supplier's name"
    "That matters to Pat and the staff, not to the customer. The customer wants to know when the bike will be ready.")
  (wrong "Everything that happened in the shop this week"
    "The customer did not ask for the shop's week. Too much they do not need hides the one thing they do need.")
  (hint "Think as the customer: what do you want to know about your bike?"))
```

---

## Purpose

The **purpose** of a piece of writing is what you want it to do for
the reader. Most work writing has one of 3 purposes:

- to **tell**: the reader should know something (the office is shut on Friday);
- to **ask**: the reader should do something (send a form by Monday);
- to **record**: the reader can look it up later (what a meeting decided).

Knowing your purpose tells you what to put in and what to leave out.

```check
(choice
  (ask "\"Please send me your hours for last week by Thursday.\" What is the purpose of this message?")
  (right "To ask the reader to do something")
  (wrong "To tell the reader a piece of news"
    "The message gives no news. It wants an action from the reader: send the hours by Thursday.")
  (wrong "To record what happened last week"
    "It is about last week's hours, but the message itself does not record them. It asks the reader to send them.")
  (hint "After reading it, what should the reader do?"))
```

---

## What the reader needs

Once you know the reader and the purpose, ask: **what must this
reader know or do after reading?** Put that in. Leave out what the
reader knows already, or does not need.

A useful test is to say it in one sentence first, to yourself: "I want
Dana to know the meeting moved to 3 o'clock."

```check
(choice
  (ask "Lee writes to the whole team that the printer is fixed. Which detail does the team need?")
  (right "That they can print again from now on")
  (wrong "The name of the person who fixed it and how long it took"
    "That may be interesting, but the team's question is simple: can I print? Lead with what they need.")
  (wrong "A list of every printer the office has had"
    "The team does not need the printer's history to use it today.")
  (hint "What will the team do differently after reading?"))
```

---

## 3 questions before you write

Before you start, answer 3 questions:

1. Who will read this?
2. What do they know already?
3. What should they know or do after reading it?

The answers take a minute. They save the reader much more than a
minute.

```check
(choice
  (ask "Kim must write to a new employee about where to park. Which question tells Kim to explain where the parking lot is?")
  (right "What do they know already?")
  (wrong "Who will read this?"
    "That question names the reader: a new employee. It is the next question that shows the gap: they do not know where the parking lot is yet.")
  (wrong "What should they know or do after reading it?"
    "That question gives the goal: park in the right place. But it is \"what do they know already\" that shows they need directions.")
  (hint "A new employee has not seen the building yet."))
```

---

## Worked example

```example
(example
  (problem "This is made up. Ana's team leader asks her to tell a client that a delivery of chairs will come on Tuesday, not Monday. Answer the 3 questions.")
  (step "Who will read it? The client: someone outside the company.")
  (step "What do they know already? That the chairs were due on Monday. They do not know about the change.")
  (step "What should they know or do? Know the new day: Tuesday. Perhaps tell Ana if Tuesday is a problem.")
  (answer "Reader: the client. Purpose: to tell, and to ask them to reply only if Tuesday does not suit them."))
```

```example
(example
  (problem "This is made up. Omar wants his manager to approve 1 day off next Friday. Answer the 3 questions.")
  (step "Who will read it? Omar's manager.")
  (step "What do they know already? Omar's job and the team's plans, but not that he wants Friday off.")
  (step (choice (ask "So what is the purpose of Omar's message?")
    (right "To ask: the manager should approve the day or say no")
    (wrong "To record that Omar is away on Friday"
      "Nothing is decided yet, so there is nothing to record. Omar needs an answer from his manager first.")))
  (answer "Reader: his manager. Purpose: to ask for a yes or no on Friday off."))
```

---

## Practice

```check
(choice
  (ask "Notes from a meeting are sent to everyone, so they can see later what was decided. What is their main purpose?")
  (right "To record")
  (wrong "To ask"
    "The notes may list jobs, but their main use is to be looked up later. That is a record.")
  (wrong "To persuade"
    "The notes do not try to change anyone's mind. They keep what was decided, so people can check it later.")
  (hint "When will people read the notes again?"))
```

---

```check
(choice
  (ask "You write the same news, \"the server will be off on Sunday\", to two readers: the IT team and the customers. What should change between the two messages?")
  (right "The words and details: the IT team needs the technical plan, the customers need only what it means for them")
  (wrong "Nothing: the news is the same, so the message should be the same"
    "The news is the same, but the readers are not. The IT team runs the work; the customers only need to know what they cannot do on Sunday.")
  (wrong "Only the greeting at the top"
    "A greeting is a small part. What each reader needs to know is different, so the body changes too.")
  (hint "What does each reader do with the news?"))
```

---

```check
(choice
  (ask "Which of these comes first, before you write a word?")
  (right "Deciding who will read it and what they need")
  (wrong "Choosing a long, formal word to start with"
    "Long words do not help the reader. Knowing the reader and their need comes first; the words come after.")
  (wrong "Writing it all, then thinking about who reads it"
    "You can change things after, but without a reader in mind you may write the wrong message. Decide first.")
  (hint "The 3 questions come before the writing."))
```

So: before you write, name your reader and your purpose, and decide
what that reader must know or do after reading.

# Lecture

## Someone else reads it

At school, you often write for a teacher who has to read every word.
At work, nobody has to. People read what helps them, and skim or skip
the rest.

And at work you seldom write for yourself. Someone else reads it: a
coworker, a manager, a customer.

So good work writing starts before the first word, with two choices:
who is this for, and what is it for?

```figure
(still (text 160 36 "who reads it?" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (wr-block 30 90 80 40 "coworker" 'grey)
    (wr-block 120 90 80 40 "manager" 'grey)
    (wr-block 210 90 80 40 "customer" 'grey)))
(if (>= (said) 2) (text 160 190 "who for? what for?" 'centre 'body 'bold))
```

---

## Same news, different readers

Pat runs a made-up bike shop. A part is late, so Ms Reyes's repair will
be two days late.

Pat's mechanic needs the part number and the supplier. Ms Reyes needs
none of that. She needs to know when her bike will be ready.

Each reader knows different things and wants different things. A
customer does not know the shop's own words for things. A coworker who
was at the meeting does not need the whole story again.

So the same news is written differently for each reader.

```figure
(still (text 160 30 "a part is late" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (wr-page 30 70 120 90 5 -1 "mechanic")
    (text 90 180 "part no., supplier" 'centre 'tiny)
    (wr-page 170 70 120 90 2 0 "Ms Reyes")
    (text 230 180 "ready Thursday" 'centre 'tiny)))
(if (>= (said) 3) (text 160 212 "same news, two messages" 'centre 'small 'bold))
```

---

## Three purposes

The purpose of a piece of writing is what you want it to do for the
reader. Most work writing has one of three.

To tell: the reader should know something. The office is shut on
Friday.

To ask: the reader should do something. Send the form by Monday.

To record: the reader can look it up later. What the meeting decided.

```figure
(if (>= (said) 1) (wr-block 30 50 260 40 "tell: know something" 'grey))
(if (>= (said) 2) (wr-block 30 105 260 40 "ask: do something" 'grey))
(if (>= (said) 3) (wr-block 30 160 260 40 "record: look it up later" 'grey))
(if (= (said) 0) (text 160 120 "what is it for?" 'centre 'body 'bold))
```

---

## Purpose decides what goes in

Knowing your purpose tells you what to put in and what to leave out.

Take this message: "Please send me your hours for last week by
Thursday."

It gives no news, so it is not telling. It does not keep last week's
hours, so it is not a record. It wants the reader to do something. It
asks.

And because it asks, it needs exactly two things: what to send, and
by when. Anything more is in the way.

```figure
(still (frame 24 40 272 50 'ink 1))
(if (>= (said) 1)
  (begin
    (text 36 60 "Please send me your hours for" 'small)
    (text 36 78 "last week by Thursday." 'small)))
(if (>= (said) 2) (text 160 130 "purpose: ask" 'centre 'body 'bold))
(if (>= (said) 3)
  (begin
    (text 160 170 "what: your hours" 'centre 'small)
    (text 160 190 "by when: Thursday" 'centre 'small)))
```

---

## What must they know or do?

Once you know the reader and the purpose, ask one more question. What
must this reader know or do after reading? Put that in.

A useful test: say it in one sentence first, to yourself. "I want Dana
to know the meeting moved to three o'clock."

If you cannot say it in one sentence, you are not ready to write. If
you can, that sentence is often your first line.

```figure
(still (text 160 40 "after reading, they ..." 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (frame 24 70 272 40 'ink 1)
    (text 160 95 "Dana: the meeting is at 3." 'centre 'small)))
(if (>= (said) 2) (text 160 160 "one sentence? start there" 'centre 'small 'bold))
```

---

## What to leave out

Lee writes to the whole team that the printer is fixed.

Lee could say who fixed it, how long it took, and which printers the
office has had over the years. Some of that is interesting.

But the team has one question: can I print? The message should answer
it first. "The printer is fixed. You can print again from now on."

Extra details are not free. Each one makes the reader dig for the part
they need.

```figure
(still (text 160 30 "the printer is fixed" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 40 70 "who fixed it" 'small)
    (text 40 90 "how long it took" 'small)
    (text 40 110 "every printer since 2015" 'small)))
(if (>= (said) 2)
  (begin
    (line 34 66 220 66 'grey 1)
    (line 34 86 220 86 'grey 1)
    (line 34 106 220 106 'grey 1)
    (text 160 160 "You can print again now." 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 200 "each extra hides the need" 'centre 'small))
```

---

## Three questions

Put together, that is three questions to answer before you write.

Who will read this?

What do they know already?

What should they know or do after reading it?

The second one is the easiest to forget. If a new employee asks where
to park, they have never seen the building. That question tells you to
explain where the parking lot is.

```figure
(if (>= (said) 1) (text 30 60 "Who will read this?" 'body))
(if (>= (said) 2) (text 30 100 "What do they know already?" 'body))
(if (>= (said) 3) (text 30 140 "What should they know or do?" 'body))
(if (>= (said) 4) (text 160 200 "new here: has not seen it" 'centre 'small 'bold))
(if (= (said) 0) (text 160 120 "before you write" 'centre 'body 'bold))
```

---

## Ana's chairs, slowly

Here is a made-up case. Ana's team leader asks her to tell a client
that a delivery of chairs will come on Tuesday, not Monday.

Who will read it? The client: someone outside the company.

What do they know already? That the chairs were due on Monday. They do
not know about the change.

What should they know or do? Know the new day, Tuesday. And perhaps
tell Ana if Tuesday is a problem.

So the purpose is to tell, with a small ask. The message can be three
lines long.

```figure
(still (text 160 30 "chairs: Tuesday, not Monday" 'centre 'small 'bold))
(if (>= (said) 1) (text 30 64 "Who: the client" 'small))
(if (>= (said) 2) (text 30 88 "Knows: due Monday" 'small))
(if (>= (said) 3) (text 30 112 "After: Tuesday; reply if a problem" 'small))
(if (>= (said) 4)
  (begin
    (frame 24 132 272 76 'ink 1)
    (text 36 152 "Your chairs will come on" 'small)
    (text 36 170 "Tuesday, not Monday. If Tuesday" 'small)
    (text 36 188 "does not suit you, let me know." 'small)))
```

---

## A minute that saves more

The answers take a minute. They save the reader much more than a
minute.

They save you time as well. A message that answers the wrong question
comes back as more messages: "What do you mean?" "When, then?"

Next, you will name readers and purposes yourself.

```figure
(still (text 160 60 "1 minute for you" 'centre 'body 'bold))
(if (>= (said) 0) (text 160 100 "saves more for them" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 160 "\"What do you mean?\"" 'centre 'small)
    (text 160 185 "\"When, then?\"" 'centre 'small)))
```
