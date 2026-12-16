# One topic and a clear ask

```lesson
(objective "Keep an email to one topic and end it with a clear ask: who does what, by when.")
(minutes 20)
(keywords "clear ask")
```

You can keep an email to one topic, and ask for what you need so
plainly that the reader knows exactly what to do.

## One topic

An email about two unrelated things often gets half an answer. The
reader replies to the first thing and forgets the second. Later, no
one can find the second thing either, because the subject line names
only the first.

So write one email for each topic. Two short emails are easier to
answer than one long one.

```check
(choice
  (ask "Lee writes one made-up email: it asks for the sales numbers for May, and also says the parking lot is closed on Friday. What is the better way?")
  (right "Two emails, each with its own subject line")
  (wrong "One email, with the parking news at the end"
    "The reader may answer about the sales numbers and never reach the parking news. And the subject line can name only one of them.")
  (wrong "One email, with both in the subject line"
    "A long subject line gets cut off, and the replies will still mix the two things. Two emails keep each topic easy to find.")
  (hint "Think about the replies, and finding them later."))
```

---

## Asking clearly

When you want the reader to do something, say it plainly.
A **clear ask** is a request that says **who** does **what**, by **when**.

- Vague: "It would be good to get the numbers at some point."
- Clear: "Dana, please send me the May sales numbers by Thursday noon."

The vague version does not say who, or by when. It may not even read
as a request.

```check
(choice
  (ask "Which of these made-up lines is a clear ask?")
  (right "\"Sam, please book Room 2 for Tuesday's training by the end of today.\"")
  (wrong "\"We might need a room for Tuesday.\""
    "This says a room may be needed, but not who should book it, or by when. Everyone may think someone else will do it.")
  (wrong "\"Can someone sort out the room thing?\""
    "\"Someone\" is no one in particular, and \"the room thing\" does not say what to do. Name the person and the task.")
  (hint "Look for a name, a task and a time."))
```

---

## Where the ask goes

Put the ask where the reader cannot miss it: at the start, as the main
point, with the reasons after. In a longer email you can also say it
again at the end.

Do not hide it in the middle of a paragraph about something else.

```check
(choice
  (ask "Omar's made-up email is 3 paragraphs about a new client. In the middle of the second paragraph he writes \"if you could look over the contract by Friday that would help\". What is wrong?")
  (right "The ask is hidden; it should come first, or stand out on its own")
  (wrong "Nothing: the reader will read every word"
    "Busy readers skim. An ask in the middle of a paragraph is easy to miss, and then the contract is not read by Friday.")
  (wrong "He should not ask for things by email"
    "Email is a fine way to ask. The trouble is only where the ask is.")
  (hint "Where does a skimming reader look?"))
```

---

## Make it easy to answer

A clear ask is easy to answer. A question with a yes or a no, or a
choice between two options, gets a quick reply. An open question can
wait for days.

- Hard: "What do you think about the training?"
- Easy: "Can you do the training on Tuesday at 2 or Thursday at 10?"

```check
(choice
  (ask "Which made-up question is easiest to answer quickly?")
  (right "\"Should I order the blue chairs or the grey ones? Both cost the same.\"")
  (wrong "\"Any thoughts on chairs?\""
    "This leaves the reader to start from nothing. Give them the options, and they can answer in a word.")
  (wrong "\"Let me know about the chairs whenever.\""
    "This has no question and no time. The reader does not know what to tell you, or how soon.")
  (hint "Which one can be answered in one or two words?"))
```

---

## Worked example

```example
(example
  (problem "This is made up. Rewrite as a clear ask: \"Hi Jo, the poster for the open house still needs checking, if anyone has time.\" The poster goes to print on Wednesday.")
  (step "Who? Jo, since the email is to Jo.")
  (step "What? Check the poster for the open house.")
  (step "By when? It goes to print on Wednesday, so by Tuesday.")
  (answer "\"Hi Jo, please check the open house poster by Tuesday. It goes to print on Wednesday.\""))
```

```example
(example
  (problem "This is made up. Rewrite as a clear ask: \"The kitchen roster for June still has gaps.\" Each person should take at least one day, and the roster must be full by Friday.")
  (step "Who? Everyone on the team, since the email is to the team.")
  (step "What? Add their name to at least one free day.")
  (step (choice (ask "Which ask is clear?")
    (right "\"Please each add your name to at least one free day on the June kitchen roster by Friday.\"")
    (wrong "\"It would be great to fill the June kitchen roster soon.\""
      "This still does not say who, or by when. \"Soon\" means a different day to each reader.")))
  (answer "\"Please each add your name to at least one free day on the June kitchen roster by Friday.\""))
```

---

## Practice

```check
(number
  (ask "A made-up email says: \"Please send your timesheet by Friday. Also, the fridge will be cleaned out on Friday, and the timesheet form has a new box for overtime.\" How many topics does it have?")
  (answer 2)
  (wrong-if 3 "The new box is part of the timesheet topic. There are 2 topics: the timesheet and the fridge.")
  (wrong-if 1 "The fridge has nothing to do with timesheets. That makes 2 topics.")
  (hint "Group the sentences by what they are about.")
  (hint "Timesheet, timesheet form, fridge."))
```

---

```check
(choice
  (ask "\"Please send the report.\" Which part of a clear ask is missing?")
  (right "By when, and which report")
  (wrong "Nothing: it says please, and what to do"
    "\"Please\" is polite, but the reader does not know which report or how soon. Without a time, it can wait forever.")
  (wrong "The reason for the report"
    "A reason can help, but a clear ask needs who, what and when. Here \"what\" is unclear and \"when\" is missing.")
  (hint "Who does what, by when?"))
```

---

```try
(try (app "text")
  (task "Open text with the button below, or from the dock. Write a short made-up email to a coworker asking for one thing. Start with a clear ask: their name, what to do, and by when. Add one sentence with the reason. Then come back to this lesson.")
  (check (choice
    (ask "Which 3 things did your clear ask name?")
    (right "Who, what, and by when")
    (wrong "The reason, the history, and a greeting"
      "Those can help, but a clear ask is who does what, by when. Check that your first sentence has all three.")
    (wrong "Only what to do"
      "Without a name and a time, the reader may not know it is for them, or how soon. Add both."))))
```

So: one topic an email, and a clear ask that says who does what, by
when.

# Lecture

## Half an answer

Here is a made-up email. Tomas, at a small bakery, writes to Hana in
the office.

First he asks her for the price quote for a new oven. Then, in the
last line, he adds that the delivery van will be in the garage on
Friday.

Hana replies about the oven quote. She never mentions the van. Did she
see it? Did she tell the drivers? Tomas cannot tell.

```figure
(still
  (frame 30 30 260 120 'ink 1.5)
  (text 40 50 "To: Hana" 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 40 78 "Please send the oven quote." 'small)
    (text 40 100 "Also, the van is in the" 'small)
    (text 40 118 "garage on Friday." 'small)))
(if (>= (said) 2)
  (begin
    (text 40 180 "Re: oven quote ... done!" 'small 'bold)
    (text 40 204 "and the van?" 'small)))
```

---

## Lost twice

An email about two things often gets half an answer. The reader
replies to the first thing and forgets the second.

And it is lost a second time later. The subject line names only the
oven quote. Next week, nobody searching for the van will find it.

So write one email for each topic. Two short emails are easier to
answer, and easier to find, than one long one.

```figure
(still (text 160 36 "one topic, one email" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (frame 40 60 240 30 'ink 1)
    (text 50 80 "Subject: Oven quote" 'small)))
(if (>= (said) 2)
  (begin
    (frame 40 120 240 30 'ink 1.5)
    (text 50 140 "Subject: Oven quote by Thu" 'small 'bold)
    (frame 40 166 240 30 'ink 1.5)
    (text 50 186 "Subject: Van away on Friday" 'small 'bold)))
```

---

## Who, what, by when

When you want the reader to do something, say it plainly. A clear ask
says three things.

Who does it. A name, not "someone".

What they do. The task itself, not "the oven thing".

And by when. A day, or a day and a time.

```figure
(if (>= (said) 1) (wr-block 20 70 86 60 "who" 'grey))
(if (>= (said) 2) (wr-block 117 70 86 60 "what" 'grey))
(if (>= (said) 3) (wr-block 214 70 86 60 "by when" 'grey))
(if (< (said) 1) (text 160 105 "a clear ask" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 170 "all three, in one sentence" 'centre 'small))
```

---

## Vague and clear

Listen to the vague version: "It would be good to get the oven quote
at some point."

It does not say who should send it, or when. It may not even sound
like a request. Hana could read it as a passing thought.

Now the clear version: "Hana, please send me the oven quote by
Thursday noon."

Hana's name, the task, and the time. Nobody has to guess.

```figure
(text 30 50 "It would be good to get the" 'small)
(text 30 68 "oven quote at some point." 'small)
(if (>= (said) 1) (text 290 92 "who? when?" 'small 'right))
(if (>= (said) 2)
  (begin
    (frame 24 116 272 46 'ink 1.5)
    (text 32 134 "Hana, please send me the oven" 'small 'bold)
    (text 32 152 "quote by Thursday noon." 'small 'bold)))
(if (>= (said) 3)
  (begin
    (text 60 190 "who" 'small 'centre)
    (text 160 190 "what" 'small 'centre)
    (text 260 190 "when" 'small 'centre)))
```

---

## Someone is no one

The most common gap is the who. "Can someone book a room for the
training?"

Everyone on the list reads it. Everyone thinks one of the others will
do it. On the day, there is no room.

Name one person, and they know it is theirs.

```figure
(define (person x y) (begin (circle x y 8 'grey) (rect (- x 10) (+ y 10) 20 24 'grey)))
(still
  (person 70 90) (person 130 90) (person 190 90) (person 250 90)
  (text 160 40 "Can someone book a room?" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 70 150 "you?" 'centre 'small)
    (text 130 150 "her?" 'centre 'small)
    (text 190 150 "him?" 'centre 'small)
    (text 250 150 "me?" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (ring 190 100 26 'ink 2)
    (text 160 196 "Lia, please book Room 3" 'centre 'small 'bold)))
```

---

## Where the ask goes

Put the ask where the reader cannot miss it: at the start, as the main
point, with the reasons after.

In a longer email, you can say it again at the end, so it is the last
thing they read too.

What does not work is an ask hidden in the middle of a paragraph about
something else. A reader who skims goes straight past it.

```figure
(still
  (wr-page 40 50 110 120 7 -1 "Hidden")
  (wr-page 170 50 110 120 7 -1 "Clear")
  (rect 178 62 94 8 'ink))
(if (>= (said) 1) (rect 178 146 94 8 'ink))
(if (>= (said) 2)
  (begin
    (rect 48 104 94 8 'ink)
    (text 95 198 "easy to skip" 'centre 'small)))
```

---

## Easy to answer

A clear ask is also easy to answer. A question with a yes or a no, or
a choice between two options, gets a quick reply.

An open question can sit for days. "What do you think about the
training?" makes the reader start from nothing.

"Can you do the training on Tuesday at two, or Thursday at ten?" can
be answered in one word.

```figure
(if (>= (said) 1)
  (begin
    (text 30 60 "What do you think about" 'small)
    (text 30 78 "the training?" 'small)
    (text 290 100 "slow" 'small 'right)))
(if (>= (said) 2)
  (begin
    (text 30 140 "Tuesday at 2, or" 'small 'bold)
    (text 30 158 "Thursday at 10?" 'small 'bold)
    (text 290 180 "one word" 'small 'right 'bold)))
```

---

## One example, slowly

A made-up email says: "Hi Bea, the price list for the spring fair
still needs a look, if anyone gets a chance." The list goes to the
printer on Monday.

Who? Bea, since the email is to her.

What? Check the price list for the spring fair.

By when? It goes to the printer on Monday, so by Friday.

Put together: "Hi Bea, please check the spring fair price list by
Friday. It goes to the printer on Monday."

```figure
(text 30 40 "the list ... still needs a look," 'small)
(text 30 58 "if anyone gets a chance." 'small)
(if (>= (said) 1) (text 30 90 "who: Bea" 'small))
(if (>= (said) 2) (text 30 110 "what: check the price list" 'small))
(if (>= (said) 3) (text 30 130 "when: by Friday" 'small))
(if (>= (said) 4)
  (begin
    (frame 20 146 280 64 'ink 1.5)
    (text 30 166 "Hi Bea, please check the spring" 'small 'bold)
    (text 30 184 "fair price list by Friday. It" 'small 'bold)
    (text 30 202 "goes to the printer on Monday." 'small 'bold)))
```

---

## In short

One topic an email, so nothing gets half an answer or lost.

And a clear ask, near the top: who does what, by when.

Next, you will sort topics and fix some vague asks yourself.

```figure
(still (text 160 60 "one topic an email" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (wr-block 20 100 86 50 "who" 'grey)
    (wr-block 117 100 86 50 "what" 'grey)
    (wr-block 214 100 86 50 "by when" 'grey)))
```
