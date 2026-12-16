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

# Lecture

## A wall of text

Here is a made-up report. Nadia, at a flower shop called Pellanor
Flowers, has written two pages on whether to buy a second delivery
van.

Her manager wants to know one thing: what will it cost?

But the report is one long block of text. To find the cost, he has to
read from the top, or hunt through it line by line.

```figure
(still
  (frame 70 24 180 170 'ink 1.5)
  (for-range 0 13
    (lambda (i) (rect 80 (+ 36 (* i 12)) (if (= (modulo i 4) 3) 110 155) 5 'grey))))
(if (>= (said) 1) (text 160 212 "where is the cost?" 'centre 'small 'bold))
```

---

## Signposts

A heading is a short title over one part of a report. It tells the
reader what that part is about.

With headings, the manager can skim down the page, see "What it
costs", and jump straight there. He can skip the rest, or read it
later.

Headings add a few words. They do not make a report shorter. They make
it easy to find your way.

```figure
(still (frame 70 24 180 186 'ink 1.5))
(define (part y head n)
  (begin
    (text 80 y head 'small 'bold)
    (for-range 0 n (lambda (i) (rect 80 (+ y 6 (* i 10)) (if (= i (- n 1)) 100 150) 5 'grey)))))
(part 44 "Summary" 2)
(part 86 "What we found" 3)
(part 138 "What it costs" 2)
(part 180 "What we suggest" 2)
(if (>= (said) 1) (frame 74 126 172 40 'ink 2))
```

---

## Headings that say something

A good heading is short, plain, and says what is in its part.

"Section 2" tells the reader the order, not the content. "Other" or
"Further considerations" could be over almost anything.

"What it costs" or "What we suggest" tells them exactly where they are.

Some writers use questions as headings: "How long will it take?" A
reader with that question finds the answer at once.

```figure
(if (>= (said) 1)
  (begin
    (text 40 60 "Section 2" 'body)
    (text 40 88 "Other" 'body)
    (text 280 74 "says nothing" 'small 'right)))
(if (>= (said) 2)
  (begin
    (text 40 128 "What it costs" 'body 'bold)
    (text 40 156 "What we suggest" 'body 'bold)))
(if (>= (said) 3) (text 40 196 "How long will it take?" 'body 'bold))
```

---

## One idea, one paragraph

Inside each part, keep every paragraph to one idea. When the idea
changes, start a new paragraph.

Nadia's draft has one paragraph about the van that covers its price,
the driver's hours, and where to park it. That is one subject, but
three ideas.

Split it into three, and each idea has its own place.

```figure
(if (< (said) 2)
  (begin
    (frame 60 40 200 110 'ink 1.5)
    (for-range 0 8 (lambda (i) (rect 70 (+ 52 (* i 12)) 170 5 'grey)))))
(if (= (said) 1)
  (begin
    (text 160 180 "price, hours, parking" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (wr-block 60 40 200 40 "price" 'grey)
    (wr-block 60 92 200 40 "driver's hours" 'grey)
    (wr-block 60 144 200 40 "parking" 'grey)))
```

---

## Not too long, not too short

A long block of text is hard to read, most of all on a screen. Readers
tend to skip it.

Short paragraphs of a few sentences leave white space between them.
The page looks easier to read, and it is.

But do not go too far. If every sentence is its own paragraph, ideas
that belong together are torn apart. Count the ideas, not the
sentences.

```figure
(define (bars x y n) (for-range 0 n (lambda (i) (rect x (+ y (* i 9)) 70 4 'grey))))
(still
  (frame 20 40 84 150 'ink 1) (frame 118 40 84 150 'ink 1) (frame 216 40 84 150 'ink 1)
  (bars 27 52 14) (bars 125 52 4) (bars 125 102 3) (bars 125 144 4)
  (for-range 0 9 (lambda (i) (rect 223 (+ 52 (* i 15)) 70 4 'grey)))
  (text 62 212 "a wall" 'centre 'small))
(if (>= (said) 1) (text 160 212 "one idea each" 'centre 'small 'bold))
(if (>= (said) 2) (text 258 212 "torn apart" 'centre 'small))
```

---

## The topic sentence

Now the first sentence of each paragraph. In work writing, start with
the paragraph's point.

That first sentence is the topic sentence. It says what the paragraph
is about, and what it shows. The sentences after it give the details.

"The second van would pay for itself in two years." That is a topic
sentence. "Last year we paid eleven thousand dollars for hired vans"
is a detail that supports it.

```figure
(still (frame 40 40 240 100 'ink 1.5))
(if (>= (said) 1)
  (begin
    (rect 50 52 220 8 'ink)
    (for-range 0 4 (lambda (i) (rect 50 (+ 72 (* i 14)) (if (= i 3) 120 210) 5 'grey)))
    (text 160 166 "point first, details after" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 190 "pays for itself in 2 years" 'centre 'small 'bold)
    (text 160 210 "hired vans last year: 11,000" 'centre 'small)))
```

---

## Skimming the first lines

Here is why it matters. A reader can read only the first sentence of
each paragraph, and still follow the whole report.

Busy managers often read just that way: the headings, then the first
lines, then the details only where they care.

A point saved for the end of a paragraph is missed by exactly those
readers.

```figure
(still
  (frame 70 24 180 186 'ink 1.5)
  (text 80 42 "What it costs" 'small 'bold)
  (text 80 128 "What we suggest" 'small 'bold)
  (rect 80 50 155 6 'ink)
  (rect 80 62 150 4 'grey) (rect 80 70 120 4 'grey)
  (rect 80 86 155 6 'ink)
  (rect 80 98 140 4 'grey) (rect 80 106 100 4 'grey)
  (rect 80 136 155 6 'ink)
  (rect 80 148 150 4 'grey) (rect 80 156 130 4 'grey)
  (rect 80 172 155 6 'ink)
  (rect 80 184 120 4 'grey))
(if (>= (said) 1) (text 290 100 "read" 'small 'right 'bold))
```

---

## One example, slowly

Here is a made-up paragraph without a topic sentence. "Drivers waited
twenty-five minutes a day at the loading door. A booking sheet cut that
to five. It cost nothing but a clipboard."

First, what is its point? The booking sheet saved time, almost for
free.

Second, say that in one sentence, and put it first. "A booking sheet
for the loading door saved the drivers time, at almost no cost."

Third, the details follow: the minutes, and the clipboard.

```figure
(text 30 40 "Drivers waited 25 minutes a day." 'small)
(text 30 58 "A booking sheet cut that to 5." 'small)
(text 30 76 "It cost nothing but a clipboard." 'small)
(if (>= (said) 1) (text 160 106 "point: time saved, almost free" 'centre 'small))
(if (>= (said) 2)
  (begin
    (frame 20 124 280 46 'ink 1.5)
    (text 30 142 "A booking sheet saved the drivers" 'small 'bold)
    (text 30 160 "time, at almost no cost." 'small 'bold)))
(if (>= (said) 3) (text 30 196 "then: 25 minutes, 5, a clipboard" 'small))
```

---

## In short

Headings let a reader find their way: short, plain, and saying what is
below them.

Short paragraphs, one idea each, are easy to read.

And a topic sentence first in each paragraph lets a skimming reader
follow the whole report.

```figure
(still (wr-block 40 40 240 40 "headings that say something" 'grey))
(if (>= (said) 1) (wr-block 40 96 240 40 "one idea a paragraph" 'grey))
(if (>= (said) 2) (wr-block 40 152 240 40 "topic sentence first" 'grey))
```
