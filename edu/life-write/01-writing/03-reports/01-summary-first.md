# The summary first

```lesson
(objective "Write a short summary at the top of a report that a busy reader could stop after.")
(minutes 20)
(keywords "summary (of a report)")
```

You can write the few lines at the top of a report that tell a busy
reader everything they must know.

A report is a longer piece of writing that sets out the facts about
one subject, often so that someone can decide something. The person
who decides is often the busiest reader of all.

So a report starts with a **summary**: a few sentences at the top
that give the main point, the facts that matter most, and what the
reader should do. Some workplaces call it an "executive summary".

```figure
(frame 70 20 180 200 'ink 1.5)
(wr-block 80 30 160 50 "Summary" 'cool)
(rect 88 58 144 5 'grey)
(text 160 100 "the details:" 'small 'centre)
(rect 88 112 120 5 'grey)
(rect 88 124 144 5 'grey)
(rect 88 136 130 5 'grey)
(rect 88 160 144 5 'grey)
(rect 88 172 110 5 'grey)
(rect 88 184 140 5 'grey)
(caption "A report: the summary on top, the details below")
```

```check
(choice
  (ask "A manager reads only the summary of a made-up report and then stops. What should she still know?")
  (right "The main point, the key facts, and what she is asked to do")
  (wrong "Only what the report is about"
    "A summary is more than a title. If she stops after it, she should know the answer, not only the question.")
  (wrong "How the report was written, step by step"
    "How the work was done is a detail for those who want it. The summary gives the result and what to do.")
  (hint "Think of the summary as the whole report, very short."))
```

---

## What goes in

A summary answers the reader's questions in a few lines:

- What did you find, or what is the answer?
- Which one or two facts or numbers matter most?
- What do you suggest, or what do you need from the reader?

What does **not** go in: the history of the work, how you did it, and
every detail. Those come later in the report.

```check
(choice
  (ask "Which line belongs in the summary of a made-up report on a slow checkout line?")
  (right "\"Opening a second register at lunch would cut the wait from about 12 minutes to about 5.\"")
  (wrong "\"I started this work in March, after several talks with the team.\""
    "That is the history of the work. It does not help the reader decide anything, so it goes later or nowhere.")
  (wrong "\"I timed customers with a stopwatch on 10 different days.\""
    "That is how the work was done. It belongs in the body, for readers who want to check the numbers.")
  (hint "Which line gives a finding and what to do?"))
```

---

## Short enough to read alone

A summary is short: often 3 to 5 sentences, a few lines at most. It
must make sense on its own, without the rest of the report. Do not
write "see below" for the key point; give it.

```check
(choice
  (ask "Which made-up summary makes sense on its own?")
  (right "\"The new boxes cost \\$0.20 more each but cut broken items by half. I suggest we switch from July.\"")
  (wrong "\"This report looks at the boxes. The findings are in section 3.\""
    "This sends the reader away to find the answer. A summary gives the answer itself.")
  (wrong "\"There were several issues, which are discussed below in detail.\""
    "The reader learns only that there are issues, not what they are or what to do.")
  (hint "Which one could the reader act on without reading further?"))
```

---

## Write it last, put it first

You cannot sum up a report you have not finished. So write the
summary **last**, when you know what the report says. Then put it
**first**, at the top.

```check
(choice
  (ask "When is the best time to write the summary of a report?")
  (right "After the rest of the report is done")
  (wrong "Before anything else, to plan the report"
    "A plan helps, and you can jot one down first. But the summary must match what you found, which you know only at the end.")
  (wrong "There is no need: the reader can work out the main point"
    "A busy reader may not read far enough to work it out. The summary does that work for them.")
  (hint "What must you know before you can sum something up?"))
```

---

## Worked example

```example
(example
  (problem "This is made up. Tom checked the office's 3 printers. One is broken and costs more to fix than a new one (\\$300 to fix, \\$250 new). The other two work. Write the summary.")
  (step "The main point: replace the broken printer rather than fix it.")
  (step "The key fact: fixing it costs \\$300; a new one costs \\$250.")
  (step "The ask: approve buying a new printer.")
  (answer "\"Please approve buying a new printer to replace our broken one. A new one costs \\$250; fixing the old one would cost \\$300. Our other 2 printers work.\""))
```

```example
(example
  (problem "This is made up. Jo looked at why the shop's website gets few orders on phones. The pay button is hidden below the screen on small phones. Moving it up takes the web designer 1 day, and Jo wants it done this week.")
  (step "The main point: the pay button is hidden on small phones.")
  (step (choice (ask "Which summary is best?")
    (right "\"On small phones, the pay button is hidden below the screen. Moving it up takes 1 day of the designer's time. I suggest we do it this week.\"")
    (wrong "\"I looked at the website on many phones over two weeks, using several browsers.\""
      "This is how Jo did the work. The summary needs what she found and what to do.")))
  (answer "\"On small phones, the pay button is hidden below the screen. Moving it up takes 1 day of the designer's time. I suggest we do it this week.\""))
```

---

## Practice

```check
(choice
  (ask "Where does the summary of a report go?")
  (right "At the top, before everything else")
  (wrong "At the end, as a conclusion"
    "Some school essays end with a conclusion, but a busy reader may never reach the end. At work, the summary goes on top.")
  (wrong "Wherever it fits best in the middle"
    "In the middle, a reader must hunt for it. Put it first, where every reader starts.")
  (hint "Where does every reader start reading?"))
```

---

```check
(choice
  (ask "A made-up summary says: \"Several matters were looked into and some options considered.\" What is wrong with it?")
  (right "It says nothing: no finding, no fact, no ask")
  (wrong "It is too short"
    "Short is right for a summary. The trouble is that its words carry no information.")
  (wrong "Nothing: it is polite and formal"
    "Polite and formal is not enough. The reader still does not know what was found or what to do.")
  (hint "Could the reader decide anything from it?"))
```

---

```check
(choice
  (ask "Which made-up detail should stay out of the summary and go in the body?")
  (right "The names of the 4 suppliers who were asked for prices")
  (wrong "The cheapest price found, and which supplier gave it"
    "That is the finding the reader needs, so it belongs in the summary.")
  (wrong "That the reader must choose a supplier by Friday"
    "That is the ask. It belongs in the summary, where the reader cannot miss it.")
  (hint "Which one could the reader do without, if they stopped early?"))
```

So: write the summary last and put it first, with the main point, the
key facts and the ask.

# Lecture

## The busiest reader

A report is a longer piece of writing that sets out the facts about one
subject. Often it exists so that someone can decide something.

The person who decides is often the busiest reader of all. They may
have ten reports this week, and meetings in between.

Many of them will read the top of your report and stop. So the top has
to carry the whole thing.

```figure
(still (wr-page 50 40 120 160 10 -1 "report"))
(if (>= (said) 1) (text 250 150 "10 this week" 'centre 'small))
(if (>= (said) 2)
  (begin
    (line 40 70 180 70 'ink 2)
    (text 250 75 "stop here" 'centre 'small 'bold)))
```

---

## A summary on top

So a report starts with a summary: a few sentences at the top that give
the main point, the facts that matter most, and what the reader should
do.

Some workplaces call it an executive summary, because it is written for
the people who decide.

Below it come the details, for anyone who wants to check or learn
more. But someone who stops after the summary should still know the
answer, not only the question.

```figure
(still (frame 70 20 180 200 'ink 1.5))
(wr-block 80 30 160 50 "Summary" 'cool)
(rect 88 58 144 5 'grey)
(if (>= (said) 2)
  (begin
    (text 160 100 "the details:" 'small 'centre)
    (rect 88 112 120 5 'grey)
    (rect 88 124 144 5 'grey)
    (rect 88 136 130 5 'grey)
    (rect 88 160 144 5 'grey)
    (rect 88 172 110 5 'grey)
    (rect 88 184 140 5 'grey)))
```

---

## What goes in

A summary answers three questions, in a few lines.

What did you find, or what is the answer?

Which one or two facts or numbers matter most?

And what do you suggest, or what do you need from the reader?

```figure
(if (>= (said) 1) (wr-block 30 40 260 40 "the answer" 'grey))
(if (>= (said) 2) (wr-block 30 95 260 40 "1 or 2 key facts" 'grey))
(if (>= (said) 3) (wr-block 30 150 260 40 "the ask" 'grey))
(if (= (said) 0) (text 160 120 "three questions" 'centre 'body 'bold))
```

---

## What stays out

Some things feel important to you, because you lived through them. The
history of the work. How you did it. Every detail you found.

Take a made-up report on a slow checkout line. "I started this work in
March, after several talks with the team." That is history.

"I timed customers with a stopwatch on ten different days." That is
method. It belongs in the body, for readers who want to check.

"Opening a second register at lunch would cut the wait from about
twelve minutes to about five." That is a finding and an ask. That goes
on top.

```figure
(still (text 160 30 "a slow checkout line" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 30 70 "started in March" 'small)
    (text 290 70 "history" 'right 'small)))
(if (>= (said) 2)
  (begin
    (text 30 105 "timed on 10 days" 'small)
    (text 290 105 "method" 'right 'small)))
(if (>= (said) 3)
  (begin
    (frame 24 130 272 54 'ink 1.5)
    (text 36 152 "2nd register at lunch:" 'small 'bold)
    (text 36 172 "wait 12 min down to 5" 'small 'bold)
    (text 160 210 "summary" 'centre 'small 'bold)))
```

---

## It must stand alone

A summary is short: often three to five sentences. And it must make
sense without the rest of the report.

"This report looks at the boxes. The findings are in section three."
That sends the reader away to hunt for the answer.

Compare: "The new boxes cost twenty cents more each but cut broken
items by half. I suggest we switch from July." The reader could act on
that without turning the page.

So never write "see below" for the key point. Give it.

```figure
(if (>= (said) 1)
  (begin
    (frame 24 30 272 54 'ink 1)
    (text 36 52 "This report looks at the boxes." 'small)
    (text 36 72 "Findings: section 3." 'small)
    (text 290 100 "hunt for it" 'right 'small)))
(if (>= (said) 2)
  (begin
    (frame 24 120 272 54 'ink 1.5)
    (text 36 142 "New boxes: 20c more, half the" 'small)
    (text 36 162 "breakages. Switch from July." 'small)
    (text 290 190 "act on it" 'right 'small 'bold)))
(if (= (said) 0) (text 160 120 "3 to 5 sentences" 'centre 'body 'bold))
```

---

## Write it last, put it first

You cannot sum up a report you have not finished. So write the summary
last, when you know what the report says.

Then put it first, at the top.

This is the opposite of many school essays, which build up to a
conclusion at the end. A busy reader may never reach the end. At work,
the conclusion goes on top.

```figure
(still (wr-page 40 50 100 140 8 -1 "write"))
(still (wr-page 180 50 100 140 8 0 "read"))
(if (= (said) 0) (rect 48 160 84 8 'ink))
(if (>= (said) 1) (arrow 132 164 196 66 'ink 1.5))
(if (>= (said) 2) (text 160 214 "the conclusion on top" 'centre 'small 'bold))
```

---

## Tom's printers, slowly

Here is a made-up case. Tom checked the office's three printers. One
is broken. Fixing it would cost three hundred dollars; a new one costs
two hundred and fifty. The other two work.

The main point: replace the broken printer rather than fix it.

The key fact: fixing costs three hundred, new costs two hundred and
fifty.

The ask: approve buying a new printer.

Put together, the ask goes first: "Please approve buying a new printer
to replace our broken one. A new one costs 250 dollars; fixing the old
one would cost 300. Our other two printers work."

```figure
(still (text 160 30 "3 printers, 1 broken" 'centre 'small 'bold))
(if (>= (said) 1) (text 30 60 "point: replace, not fix" 'small))
(if (>= (said) 2) (text 30 82 "fact: new 250, fix 300" 'small))
(if (>= (said) 3) (text 30 104 "ask: approve a new one" 'small))
(if (>= (said) 4)
  (begin
    (frame 24 120 272 80 'ink 1.5)
    (text 34 140 "Please approve a new printer." 'small 'bold)
    (text 34 160 "New: 250 dollars. Fixing: 300." 'small)
    (text 34 180 "The other 2 printers work." 'small)))
```

---

## Words that say nothing

Here is a summary that looks the part: "Several matters were looked
into and some options considered."

It is short, polite and formal. And it says nothing. No finding, no
fact, no ask. The reader could not decide anything from it.

Here is a test. Read only your summary. Could your manager make the
decision now? If not, something is missing.

```figure
(still (frame 24 40 272 54 'ink 1))
(text 36 62 "Several matters were looked" 'small)
(text 36 82 "into and some options considered." 'small)
(if (>= (said) 1)
  (begin
    (text 60 130 "finding?" 'small)
    (text 140 130 "fact?" 'small)
    (text 210 130 "ask?" 'small)))
(if (>= (said) 2) (text 160 190 "could they decide now?" 'centre 'small 'bold))
```

---

## The details still matter

The summary does not replace the report. Some readers will want to
check your numbers, or see the names of the four suppliers you asked
for prices. That is what the body is for.

The summary is the whole report, very short. The body is the proof.

Next, you will sort what goes on top from what goes below, and choose
good summaries.

```figure
(still (frame 70 20 180 200 'ink 1.5))
(wr-block 80 30 160 50 "the whole, short" 'cool)
(rect 88 58 144 5 'grey)
(if (>= (said) 0)
  (begin
    (rect 88 112 120 5 'grey)
    (rect 88 124 144 5 'grey)
    (rect 88 136 130 5 'grey)
    (rect 88 160 144 5 'grey)))
(if (>= (said) 1) (text 160 200 "the proof" 'centre 'small 'bold))
```
