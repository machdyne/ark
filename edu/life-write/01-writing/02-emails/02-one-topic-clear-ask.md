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
