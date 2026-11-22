# Headings and short paragraphs

```lesson
(objective "Break a report up with headings and short paragraphs, each led by a topic sentence.")
(minutes 20)
(keywords "heading" "topic sentence")
```

You can break a report into parts a reader can find, and start each
paragraph with its point.

## Headings

A **heading** is a short title over one part of a report. It tells the
reader what that part is about, so they can skim the report and jump
to the part they need.

The figure shows one made-up report two ways. Tick the box to add
headings.

```figure
(define h (toggle 'heads "Headings"))
(frame 70 14 180 200 'ink 1.5)
(if h
    (begin
      (text 80 32 "Summary" 'small 'bold)
      (rect 80 38 150 5 'grey) (rect 80 48 120 5 'grey)
      (text 80 72 "What we found" 'small 'bold)
      (rect 80 78 155 5 'grey) (rect 80 88 140 5 'grey) (rect 80 98 100 5 'grey)
      (text 80 122 "What it costs" 'small 'bold)
      (rect 80 128 150 5 'grey) (rect 80 138 130 5 'grey)
      (text 80 162 "What we suggest" 'small 'bold)
      (rect 80 168 155 5 'grey) (rect 80 178 145 5 'grey) (rect 80 188 90 5 'grey))
    (begin
      (rect 80 26 150 5 'grey) (rect 80 37 120 5 'grey)
      (rect 80 48 155 5 'grey) (rect 80 59 140 5 'grey) (rect 80 70 100 5 'grey)
      (rect 80 81 150 5 'grey) (rect 80 92 130 5 'grey)
      (rect 80 103 155 5 'grey) (rect 80 114 145 5 'grey) (rect 80 125 90 5 'grey)))
(caption (if h "With headings: easy to skim" "No headings: one long block"))
```

```check
(choice
  (ask "A reader of the made-up report wants only the cost. How do headings help?")
  (right "She can skim the headings and jump to \"What it costs\"")
  (wrong "They make the report shorter"
    "Headings add a few words; they do not cut any. They help by showing where each part is.")
  (wrong "They make the report look more formal"
    "Looks are not the point. Headings let the reader find what they need without reading everything.")
  (hint "What does she look for first?"))
```

---

## Headings that say something

A good heading is short and plain and says what is in the part.
"Section 2" or "Other" tells the reader nothing. "What it costs" or
"What we suggest" tells them exactly where they are.

Some writers use questions as headings, such as "How long will it
take?". A reader with that question finds the answer at once.

```check
(choice
  (ask "Which heading best fits a made-up part of a report about when the new software will be ready?")
  (right "When it will be ready")
  (wrong "Part 3"
    "A number shows the order, not the content. A reader who wants the date cannot tell this is the part to read.")
  (wrong "Further considerations"
    "This could be about anything. A heading should name what the part is about.")
  (hint "Which heading tells a skimming reader what is below it?"))
```

---

## Short paragraphs

Keep each paragraph to **one idea**. When the idea changes, start a
new paragraph. A long block of text is hard to read, most of all on a
screen, and readers tend to skip it.

Short paragraphs of a few sentences also leave white space, so the
page looks easier to read, and it is.

```check
(choice
  (ask "A made-up paragraph talks about the cost of a new van, then the driver's hours, then the parking space. What should the writer do?")
  (right "Split it into 3 paragraphs, one for each idea")
  (wrong "Keep it: it is all about the van"
    "The van is the subject of the whole report, but cost, hours and parking are 3 separate ideas. Each gets its own paragraph.")
  (wrong "Make every sentence its own paragraph"
    "Too many tiny paragraphs break up ideas that belong together. One idea, one paragraph.")
  (hint "Count the ideas, not the sentences."))
```

---

## The topic sentence

Start each paragraph with its point. The **topic sentence** is the
sentence that says what a paragraph is about and what it shows. In
work writing, put it first; the sentences after it give the details.

A reader can then read only the first sentence of each paragraph and
still follow the report.

```check
(choice
  (ask "Which made-up sentence would make the best topic sentence for a paragraph about costs?")
  (right "\"The new van costs less to run than the old one.\"")
  (wrong "\"Last year we spent \\$4,000 on fuel and \\$900 on repairs.\""
    "That is a detail. It supports the point, but a reader of first sentences would not know what the numbers show.")
  (wrong "\"Now some numbers.\""
    "This tells the reader numbers are coming, but not what they show. A topic sentence gives the point.")
  (hint "Which sentence gives the point that the numbers will support?"))
```

---

## Worked example

```example
(example
  (problem "This is made up. Give a paragraph a topic sentence: \"The team took 20 minutes a day to find tools. Labels on the shelves cut that to 5. They cost \\$40.\"")
  (step "What is the paragraph's point? The shelf labels saved time, cheaply.")
  (step "Say it in one sentence, first: \"Labeling the shelves saved the team time for little money.\"")
  (step "Then the details: the minutes and the cost.")
  (answer "\"Labeling the shelves saved the team time for little money. Finding tools took 20 minutes a day; with labels it takes 5. The labels cost \\$40.\""))
```

```example
(example
  (problem "This is made up. Choose a heading for a part of a report that lists the 3 things the writer suggests the shop do next.")
  (step "What is the part about? What the writer suggests.")
  (step (choice (ask "Which heading fits?")
    (right "What we suggest")
    (wrong "Conclusion and other remarks"
      "This is vague and long. A reader looking for the suggestions cannot be sure they are here.")))
  (answer "What we suggest"))
```

---

## Practice

```check
(number
  (ask "A made-up paragraph has 9 sentences. Sentences 1-3 are about the cost, 4-6 about the time it takes, and 7-9 about who does the work. How many paragraphs should it be?")
  (answer 3)
  (from "9/3")
  (wrong-if 9 "One sentence a paragraph breaks up ideas that belong together. Group by idea: cost, time, who.")
  (wrong-if 1 "One paragraph holds 3 ideas here. Give each idea its own paragraph.")
  (hint "One paragraph for each idea.")
  (hint "Cost, time, and who does the work."))
```

---

```check
(choice
  (ask "In a work report, where should the topic sentence of a paragraph go?")
  (right "First")
  (wrong "Last, as a conclusion"
    "A point saved for the end is missed by a skimming reader. At work, put it first, as with the main point of the whole message.")
  (wrong "Anywhere, as long as it is there"
    "A reader who reads only the first sentence of each paragraph needs the point there.")
  (hint "Where does a skimming reader look in each paragraph?"))
```

---

```check
(choice
  (ask "Which made-up heading is weakest?")
  (right "Miscellaneous")
  (wrong "Who does the work"
    "This tells the reader exactly what the part is about. It is a good heading.")
  (wrong "How long will it take?"
    "A question heading is fine: a reader with that question finds the answer here.")
  (hint "Which one could be over almost anything?"))
```

So: headings let a reader find their way, and short paragraphs that
start with a topic sentence let them follow it.
