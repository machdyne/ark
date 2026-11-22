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
