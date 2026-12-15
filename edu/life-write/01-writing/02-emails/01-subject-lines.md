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

# Lecture

## The line they see first

Before anyone reads your email, they see one line of it: the subject
line, in their list of emails.

On a busy morning, that line is often all they read when they decide
what to open first, what to leave for later, and what to skip.

Here is a made-up list. Five emails, five subject lines. Which ones
tell you anything?

```figure
(still
  (frame 10 20 300 170 'ink 1.5)
  (text 20 38 "From" 'small 'bold)
  (text 66 38 "Subject" 'small 'bold)
  (line 10 46 310 46 'ink 1))
(if (>= (said) 2)
  (begin
    (text 20 66 "Dana" 'small) (text 66 66 "Hi" 'small)
    (text 20 94 "Sam" 'small) (text 66 94 "Team meeting moved to 10:30 today" 'small)
    (text 20 122 "Lee" 'small) (text 66 122 "Question" 'small)
    (text 20 150 "Ana" 'small) (text 66 150 "Please sign: April timesheet" 'small)
    (text 20 178 "Omar" 'small) (text 66 178 "Update" 'small)))
(if (< (said) 2) (text 160 120 "one line, before opening" 'centre 'small 'bold))
```

---

## Some say nothing

"Hi" is friendly, but it says nothing about the email. Is it urgent?
Can it wait? You have to open it to find out.

"Question" and "Update" are not much better. They name a kind of
email, not what it is about.

"Team meeting moved to ten thirty today" is different. You can act on
it without opening the email at all.

```figure
(still
  (frame 10 20 300 170 'ink 1.5)
  (text 20 38 "From" 'small 'bold)
  (text 66 38 "Subject" 'small 'bold)
  (line 10 46 310 46 'ink 1)
  (text 20 66 "Dana" 'small) (text 66 66 "Hi" 'small)
  (text 20 94 "Sam" 'small) (text 66 94 "Team meeting moved to 10:30 today" 'small)
  (text 20 122 "Lee" 'small) (text 66 122 "Question" 'small)
  (text 20 150 "Ana" 'small) (text 66 150 "Please sign: April timesheet" 'small)
  (text 20 178 "Omar" 'small) (text 66 178 "Update" 'small))
(if (= (said) 0) (frame 60 54 40 18 'ink 2))
(if (= (said) 1)
  (begin
    (frame 60 110 74 18 'ink 2)
    (frame 60 166 60 18 'ink 2)))
(if (>= (said) 2) (frame 60 82 244 18 'ink 2))
(caption "A made-up list of emails")
```

---

## Name the thing

A good subject line is specific. It names the thing, not just the kind
of thing.

"Update" could be about anything. "Update: the new printer comes
Monday" can only be about one thing.

Shouting does not help. "Important!!!" says the email matters, but not
what it is. The reader still has to open it to find out.

```figure
(text 40 60 "Update" 'body)
(if (>= (said) 1) (text 40 95 "Update: new printer Monday" 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 40 150 "Important!!!" 'body)
    (text 40 175 "important what?" 'small)))
```

---

## Say what it needs

When you need the reader to do something, the subject line can say so.

Many workplaces start such a subject with a few words: "Please sign",
"Please reply", or "FYI", short for "for your information". FYI means
the reader need not do anything.

Then the reader knows at once whether to act, before reading a word of
the email.

A date helps when there is one. "Please sign: April timesheet, by
Friday."

```figure
(still (text 160 30 "what it needs" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 40 70 "Please sign:" 'small 'bold)
    (text 40 92 "Please reply:" 'small 'bold)
    (text 40 114 "FYI:" 'small 'bold)
    (text 180 114 "no action" 'small)))
(if (>= (said) 2) (text 160 150 "act or not? known at once" 'centre 'small))
(if (>= (said) 3) (text 160 195 "Please sign: April timesheet, by Fri" 'centre 'small))
```

---

## The wrong label misleads

Kim needs her manager to approve a made-up order of six chairs by
Wednesday.

"Chairs" gives the topic, but not that a yes is needed, or by when.

"FYI: chairs" is worse. It tells the manager there is nothing to do.
The email may sit unread until Thursday.

"Please approve by Wed: order for six chairs" gives the action, the
deadline and the topic.

```figure
(still (text 160 30 "approve 6 chairs by Wed" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 30 70 "Chairs" 'small)
    (text 290 70 "no action" 'right 'small)))
(if (>= (said) 2)
  (begin
    (text 30 105 "FYI: chairs" 'small)
    (text 290 105 "misleads" 'right 'small 'bold)))
(if (>= (said) 3)
  (begin
    (frame 24 132 272 36 'ink 1.5)
    (text 160 155 "Please approve by Wed: 6 chairs" 'centre 'small 'bold)))
```

---

## Key words first

A list of emails, and a phone most of all, may show only the first
words of a long subject line. The rest is cut off.

"Following on from our talk last week about the move, new desks" may
show as "Following on from our talk last ...". The news never appears.

Better: "New desks for the move: please choose by Friday". Even if the
end is cut, the reader sees what it is about.

So keep it short, and put the words that matter at the start.

```figure
(still
  (frame 110 30 100 180 'ink 2)
  (line 110 52 210 52 'ink 1)
  (line 110 100 210 100 'ink 1))
(if (>= (said) 1)
  (begin
    (text 118 72 "Following on" 'tiny)
    (text 118 88 "from our ..." 'tiny)))
(if (>= (said) 2)
  (begin
    (text 118 120 "New desks for" 'tiny 'bold)
    (text 118 136 "the move: ..." 'tiny 'bold)))
(if (>= (said) 3) (text 262 125 "news first" 'centre 'small 'bold))
```

---

## Sam's email, slowly

Here is a made-up case. Sam's email asks the team to send their vacation
dates for August by the fifteenth. His subject line is "Vacation".

First, what is it about? Vacation dates for August.

Second, what does it need? Each person to send their dates, by the
fifteenth.

Third, put the key words first, and keep it short: "Please send by the
fifteenth: your August vacation dates".

Now someone who reads only the list knows what to do and by when.

```figure
(text 40 40 "Vacation" 'body)
(if (>= (said) 1) (text 40 80 "about: August dates" 'small))
(if (>= (said) 2) (text 40 104 "needs: send by the 15th" 'small))
(if (>= (said) 3)
  (begin
    (frame 24 130 272 54 'ink 1.5)
    (text 36 152 "Please send by the 15th:" 'small 'bold)
    (text 36 172 "your August vacation dates" 'small 'bold)))
```

---

## News only, no ask

Not every email asks for something. Dana's tells everyone the coffee
machine is fixed. No one needs to do anything.

Her subject line, "Coffee", is too vague. But "Please reply: coffee
machine" would be wrong too. It asks for an action nobody needs to
take.

"Coffee machine fixed" is the whole email in three words. Short is
fine, if it carries the news.

```figure
(text 40 60 "Coffee" 'body)
(if (>= (said) 1)
  (begin
    (text 40 100 "Please reply: coffee machine" 'small)
    (text 40 120 "no one needs to reply" 'small)))
(if (>= (said) 2) (text 160 180 "Coffee machine fixed" 'centre 'body 'bold))
```

---

## A new topic, a new line

One last trap. You find an old email about a team lunch and press
reply. But your reply is about a broken window.

The subject now says "Re: Team lunch". The reader may file it with the
lunch emails, or skip it.

A new topic deserves its own email, with its own subject line about
the window.

Next, you will choose and write subject lines yourself.

```figure
(still (frame 24 40 272 36 'ink 1))
(text 36 63 "Re: Team lunch" 'small)
(if (>= (said) 1) (text 160 105 "about a window?" 'centre 'small))
(if (>= (said) 2)
  (begin
    (frame 24 140 272 36 'ink 1.5)
    (text 36 163 "Broken window in room 2" 'small 'bold)))
```
