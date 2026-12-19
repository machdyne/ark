# Primary and secondary sources

```lesson
(objective "Tell a primary from a secondary source, and say what each is good for.")
(minutes 15)
(keywords "primary source" "secondary source")
```

You can tell a first-hand source from one that reports on it.

A **primary source** comes from the time or the people it is about: a
diary, a photo taken at the event, a letter, the data from an
experiment, a law as written.

A **secondary source** is made later, from primary sources: a history
book, a news article about a study, an encyclopedia entry, a
documentary.

```sources
(source "Library of Congress, pages for teachers on using primary sources")
```

```check
(choice
  (ask "Which is a primary source about a soccer game?")
  (right "A video recording of the game itself")
  (wrong "A book about the history of the club"
    "A history book is written later, from other sources. That makes it secondary.")
  (wrong "An encyclopedia entry on the sport"
    "An encyclopedia sums up other sources. It is secondary.")
  (hint "Which one comes from the event itself?"))
```

---

## What each is good for

Primary sources are closest to what happened, but they can be one-sided:
one diary shows one person's view. Secondary sources can compare many
primary sources and explain them, but they can also make mistakes in
passing things on.

When a news story says "a study found ...", the story is secondary.
If the claim matters, look for the study itself, or at least check
what it really says.

```check
(choice
  (ask "A news article says a study found that a made-up drink \"doubles energy\". What is the best next step?")
  (right "Find what the study itself says")
  (wrong "Trust the article: it reports a study"
    "The article is secondary. Claims are often simplified or changed in passing on: check the primary source.")
  (wrong "Ignore it: news is always wrong"
    "News is not always wrong. But going to the study itself lets you see exactly what was found.")
  (hint "Which is the primary source here?"))
```

---

## Worked example

```example
(example
  (problem "You want to know what a town's council decided about a new park. Name a primary and a secondary source.")
  (step "Primary: the council's own record of the meeting, written at the time.")
  (step "Secondary: a newspaper article about the decision.")
  (answer "The record is primary; the article is secondary and may leave things out."))
```

---

## Practice

```check
(choice
  (ask "A scientist's lab notebook from her experiments is what kind of source?")
  (right "Primary")
  (wrong "Secondary"
    "The notebook was written at the time, by the person doing the work. That is a primary source.")
  (hint "Was it made at the time, by the person involved?"))
```

---

```check
(choice
  (ask "Which is a secondary source?")
  (right "A school textbook chapter on the history of flight")
  (wrong "A letter a pilot wrote home after her first flight"
    "The pilot wrote it at the time about her own flight: a primary source.")
  (wrong "A photo taken at an early airshow"
    "A photo from the event itself is primary.")
  (hint "Which was made later, from other sources?"))
```

So: primary sources come from the time or the people involved;
secondary sources report and explain them later.

# Lecture

## One game, many sources

On a Saturday, a made-up town's soccer team wins the cup final.

A parent films the whole game. The goalkeeper, Jonas, writes about it
in his diary that night. On Monday, the local paper runs a report. Ten
years later, someone writes a book about the club's history.

All four tell you about the same game. But they are not the same kind
of source.

```figure
(still (th-node 160 46 120 "the cup final"))
(if (>= (said) 1)
  (begin
    (th-node 70 110 100 "video")
    (th-node 250 110 100 "diary")
    (th-node 70 170 100 "news report")
    (th-node 250 170 100 "club history")))
(if (>= (said) 2) (text 160 215 "same game, different kinds" 'centre 'small 'bold))
```

---

## Primary sources

A primary source comes from the time, or from the people, it is about.

The video and Jonas's diary are primary. So are a letter, a photo taken
at an event, the data from an experiment, or a law as it was written.

They are first-hand: closest to what happened.

```figure
(still
  (th-node 70 70 100 "video")
  (th-node 250 70 100 "diary")
  (text 160 36 "primary: first-hand" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 120 "a letter, a photo at the event," 'centre 'small)
    (text 160 140 "experiment data, a law as written" 'centre 'small)))
(if (>= (said) 2) (text 160 190 "closest to what happened" 'centre 'small 'bold))
```

---

## Secondary sources

A secondary source is made later, from primary sources. The newspaper
report and the club history are secondary.

So are a history book, a news article about a study, an encyclopedia
entry, or a documentary.

They report on things, and often explain them.

```figure
(still
  (th-node 70 70 100 "news report")
  (th-node 250 70 100 "club history")
  (text 160 36 "secondary: made later" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 120 "a history book, a news article," 'centre 'small)
    (text 160 140 "an encyclopedia, a documentary" 'centre 'small)))
(if (>= (said) 2) (text 160 190 "report and explain" 'centre 'small 'bold))
```

---

## The question to ask

To sort a source, ask: was it made at the time, by someone involved?

A scientist's lab notebook, written during her experiments: yes.
Primary.

A letter a pilot wrote home after her first flight: yes. Primary. A
school textbook chapter on the history of flight: no. It was written
later, from other sources. Secondary.

```figure
(still (text 160 40 "made at the time, by someone involved?" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 40 90 "lab notebook" 'small)
    (text 280 90 "primary" 'right 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 40 130 "pilot's letter" 'small)
    (text 280 130 "primary" 'right 'small 'bold)
    (text 40 170 "textbook chapter" 'small)
    (text 280 170 "secondary" 'right 'small 'bold)))
```

---

## What primary sources are good for

Primary sources let you see for yourself, without anyone in between.

But each one shows only part of the picture. Jonas's diary shows the
game as one goalkeeper felt it. A fan of the other team would write a
very different page.

One-sided is not the same as useless. It just means one source is not
enough.

```figure
(still (th-node 160 50 120 "the cup final"))
(arrow 130 64 80 110 'ink 1.5)
(text 80 130 "Jonas's view" 'centre 'small)
(if (>= (said) 1)
  (begin
    (arrow 190 64 240 110 'ink 1.5)
    (text 236 130 "rival fan's view" 'centre 'small)))
(if (>= (said) 2) (text 160 190 "one source is not enough" 'centre 'small 'bold))
```

---

## What secondary sources are good for

A good secondary source can do what no single primary source can. It
can compare many of them, put them in order, and explain them.

But each time something is passed on, it can change. Say a made-up
study finds that some people felt a little less tired after a drink.

An article reports that the drink "boosts energy". A headline turns it
into "doubles energy". Each step changed it a little.

```figure
(still (text 160 36 "compare, order, explain" 'centre 'small 'bold))
(if (>= (said) 1) (th-node 160 80 220 "study: a little less tired"))
(if (>= (said) 2)
  (begin
    (arrow 160 94 160 112 'ink 1)
    (th-node 160 130 220 "article: boosts energy")
    (arrow 160 144 160 162 'ink 1)
    (th-node 160 180 220 "headline: doubles energy")))
```

---

## "A study found"

So when a news story says "a study found", remember that the story is
secondary. The study is the primary source.

If the claim matters to you, look for the study itself. Or at least
check a source that says exactly what the study measured and found.

That is not because news is always wrong. It is not. It is because the
study is where you can see what was really found.

```figure
(still (th-node 160 60 180 "news: a study found"))
(if (>= (said) 1)
  (begin
    (arrow 160 76 160 116 'ink 1.5)
    (th-node 160 132 180 "the study itself")))
(if (>= (said) 2) (text 160 190 "see what was really found" 'centre 'small 'bold))
```

---

## The park, slowly

You want to know what a town council decided about a new park. Name a
primary and a secondary source.

Primary: the council's own record of the meeting, written at the time.

Secondary: a newspaper article about the decision. It is easier to
read, but it may leave things out.

```figure
(still (text 160 40 "the park decision" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 40 100 "meeting record" 'small)
    (text 280 100 "primary" 'right 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 40 140 "news article" 'small)
    (text 280 140 "secondary" 'right 'small 'bold)
    (text 160 190 "easier, but may leave out" 'centre 'small)))
```

---

## It depends on the question

Whether a source is primary depends on what you are asking about.

A school textbook from 1950 is a secondary source about the history
of flight. But it is a primary source about how schools taught in 1950.

Historians use both kinds together: primary sources for the evidence,
secondary ones to see how others have read it.

```figure
(still (th-node 160 50 160 "a 1950 textbook"))
(if (>= (said) 1)
  (begin
    (text 40 110 "about flight" 'small)
    (text 280 110 "secondary" 'right 'small 'bold)
    (text 40 145 "about 1950 schools" 'small)
    (text 280 145 "primary" 'right 'small 'bold)))
(if (>= (said) 2) (text 160 200 "use both together" 'centre 'small 'bold))
```

---

## In short

Primary sources come from the time, or the people, involved. Secondary
sources report and explain them later.

Primary sources are closest, but one-sided. Secondary sources explain,
but can change things as they pass them on. When a claim matters, go
back as close to the source as you can.

```figure
(still
  (text 80 60 "primary" 'centre 'body 'bold)
  (text 240 60 "secondary" 'centre 'body 'bold)
  (text 80 85 "at the time" 'centre 'small)
  (text 240 85 "made later" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 80 130 "closest" 'centre 'small)
    (text 80 150 "one-sided" 'centre 'small)
    (text 240 130 "explains" 'centre 'small)
    (text 240 150 "can change" 'centre 'small)
    (text 160 200 "go back to the source" 'centre 'small 'bold)))
```

```sources
(source "Library of Congress, teachers' pages on using primary sources")
```
