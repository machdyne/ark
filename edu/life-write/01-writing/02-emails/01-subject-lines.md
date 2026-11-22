# Subject lines

```lesson
(objective "Write a subject line that says what the email is about and what it needs.")
(minutes 15)
(keywords "subject line")
```

You can write a subject line that tells the reader what an email is
about before they open it.

The **subject line** of an email is the short line the reader sees in
their list of emails, before they open it. It is often all they read
when they decide what to open first.

The figure is a made-up list of emails, as a reader sees it. Some
subject lines tell the reader something; some tell them nothing.

```figure
(frame 10 20 300 170 'ink 1.5)
(text 20 38 "From" 'small 'bold)
(text 66 38 "Subject" 'small 'bold)
(line 10 46 310 46 'ink 1)
(text 20 66 "Dana" 'small)
(text 66 66 "Hi" 'small)
(text 20 94 "Sam" 'small)
(text 66 94 "Team meeting moved to 10:30 today" 'small)
(text 20 122 "Lee" 'small)
(text 66 122 "Question" 'small)
(text 20 150 "Ana" 'small)
(text 66 150 "Please sign: April timesheet" 'small)
(text 20 178 "Omar" 'small)
(text 66 178 "Update" 'small)
(caption "A made-up list of emails")
```

```check
(choice
  (ask "In the figure, which subject line lets the reader act without even opening the email?")
  (right "Team meeting moved to 10:30 today")
  (wrong "Question"
    "\"Question\" says there is a question, but not what about. The reader must open it to find out whether it matters today.")
  (wrong "Hi"
    "A greeting says nothing about the email. The reader cannot tell if it is urgent or can wait.")
  (hint "Which one gives the news itself?"))
```

---

## Say what it is about

A good subject line is **specific**: it names the thing, not just the
kind of thing. "Update" could be about anything. "Update: the new
printer comes Monday" is about one thing.

```check
(choice
  (ask "Which subject line is most specific?")
  (right "Room 4 booked for the training on June 3")
  (wrong "Booking"
    "One word leaves the reader guessing which booking, and whether it is done or still needed.")
  (wrong "Important!!!"
    "Saying it is important does not say what it is. The reader still has to open it to find out.")
  (hint "Which one could only be about one thing?"))
```

---

## Say what it needs

When you need the reader to do something, the subject line can say so.
Many workplaces start such a subject with a word like "Please sign:",
"Please reply:" or "For your information:" (often shortened to "FYI").
Then the reader knows at once whether to act.

A date helps when there is one: "Please sign: April timesheet, by
Friday".

```check
(choice
  (ask "Kim needs her manager to approve a made-up order of 6 chairs by Wednesday. Which subject line is best?")
  (right "Please approve by Wed: order for 6 chairs")
  (wrong "Chairs"
    "The manager learns the topic but not that a yes is needed, or by when.")
  (wrong "FYI: chairs"
    "\"FYI\" means the reader need not do anything. But Kim needs an approval, so this would mislead the manager.")
  (hint "Which one says what the manager must do, and by when?"))
```

---

## Put the key words first

A list of emails, and a phone most of all, may show only the first
words of a long subject line and cut off the rest. So keep it short,
and put the words that matter at the start.

"Following on from our talk last week about the move, new desks" may
show only "Following on from our talk last ...". Better: "New desks
for the move: please choose by Friday".

```check
(choice
  (ask "Only the first 25 or so characters of a subject show on Lee's phone. Which subject line still works?")
  (right "Server off Sat 8-10 am: save your work")
  (wrong "As discussed in Tuesday's meeting, the server will be off Sat 8-10 am"
    "On the phone, Lee sees only \"As discussed in Tuesday's ...\". The news is cut off. Put it first.")
  (wrong "A note from the IT team about the weekend"
    "The start shows, but it does not say what happens. Lee learns only that there is a note.")
  (hint "Read only the first few words of each."))
```

---

## Worked example

```example
(example
  (problem "This is made up. Sam's email asks the team to send their vacation dates for August by the 15th. His subject line is \"Vacation\". Make it better.")
  (step "What is it about? Vacation dates for August.")
  (step "What does it need? Each person to send their dates, by the 15th.")
  (step "Key words first, short: \"Please send by the 15th: your August vacation dates\".")
  (answer "\"Please send by the 15th: your August vacation dates\""))
```

```example
(example
  (problem "This is made up. Dana's email tells everyone the coffee machine is fixed. No one needs to do anything. Her subject line is \"Coffee\".")
  (step "What is it about? The coffee machine is fixed.")
  (step (choice (ask "Which subject line is best?")
    (right "\"Coffee machine fixed\"")
    (wrong "\"Please reply: coffee machine\""
      "\"Please reply\" asks for an action, but no one needs to reply. The subject line should only give the news.")))
  (answer "\"Coffee machine fixed\""))
```

---

## Practice

```check
(choice
  (ask "You reply to an old email about a team lunch, but your reply is about a broken window. What should you do with the subject line?")
  (right "Write a new email with its own subject line about the window")
  (wrong "Keep \"Re: Team lunch\": the reader will see the window part when they open it"
    "The reader may file it with the lunch emails, or skip it. A new topic deserves its own subject line.")
  (wrong "Add \"URGENT\" to the old subject"
    "The subject still says \"Team lunch\". The reader cannot tell the email is about a window.")
  (hint "Does the old subject still say what the email is about?"))
```

---

```check
(choice
  (ask "Which is the best subject line for a made-up email that only lets the team know the office opens late on Monday?")
  (right "FYI: office opens at 11 on Monday")
  (wrong "Please reply: Monday"
    "No one needs to reply, and \"Monday\" alone does not say what happens.")
  (wrong "Office"
    "The reader learns the topic but not the news. Put the news in.")
  (hint "Nobody has to act; they only need the news."))
```

---

```check
(choice
  (ask "Why is \"Hi\" a weak subject line?")
  (right "It does not tell the reader what the email is about or what it needs")
  (wrong "It is rude"
    "\"Hi\" is friendly, not rude. The trouble is that it says nothing about the email.")
  (wrong "It is too short"
    "Short can be good: \"Coffee machine fixed\" is short too. \"Hi\" is weak because it carries no information.")
  (hint "Could the reader decide what to do from it?"))
```

So: a good subject line says what the email is about and what it
needs, with the key words first.
