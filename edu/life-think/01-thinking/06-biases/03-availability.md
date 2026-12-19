# Availability

```lesson
(objective "Notice how events that are easy to remember seem more common than they are.")
(minutes 15)
(keywords "availability heuristic")
```

You can tell when something seems common just because it is easy to
picture.

A heuristic is a quick rule of thumb. The **availability heuristic**
is judging how common or likely something is by how easily examples
come to mind.

It often works: things you meet often are easy to recall. But things
can be easy to recall for other reasons: they were vivid, recent,
frightening, or in the news. Then they seem more common than they are.

```sources
(source "Tversky, A. and Kahneman, D. (1974), \"Judgment under Uncertainty: Heuristics and Biases\", Science 185, section on availability")
(source "Kahneman, D. (2011), Thinking, Fast and Slow")
```

```check
(choice
  (ask "After seeing a dramatic film about a shark attack, Mo feels swimming in the sea is very dangerous. What is going on?")
  (right "The vivid film makes shark attacks easy to picture, so they seem more likely")
  (wrong "The film gave Mo new facts about how often attacks happen"
    "A film shows one dramatic story, not how often attacks happen. It makes the idea easy to recall, not more likely.")
  (wrong "Mo is using a base rate"
    "A base rate would be how often attacks happen among all swims. Mo is going by how easily one comes to mind.")
  (hint "Why does the danger come to mind so easily?"))
```

---

## News and rare events

News reports what is new and unusual. A rare, dramatic accident can be
reported for days, while common, quiet risks are not news at all. So
the news can make rare events easy to recall, and the availability
heuristic then makes them seem common.

To check, look for the base rate: how often does it happen, out of how
many?

```check
(choice
  (ask "A made-up town's paper reports 3 stories about a rare kind of dog bite this month. What is the best question to ask?")
  (right "How many such bites happen in a year, out of how many people?")
  (wrong "Should everyone avoid dogs now?"
    "That jumps from a few vivid stories to a big conclusion. First find out how often bites happen.")
  (wrong "Why did the paper not report more?"
    "The issue is not too few stories. Stories make an event easy to recall; you need the actual rate.")
  (hint "Think base rate."))
```

---

## Worked example

```example
(example
  (problem "Jay thinks more words in English start with the letter K than have K as the third letter, because he can quickly think of many words that start with K. Why might he be misled?")
  (step "Words are easy to search for by their first letter, hard by their third.")
  (step "So K-first words come to mind more easily, whatever their real number.")
  (answer "Ease of recall is not the same as how common something is. (Tversky and Kahneman used questions like this one.)"))
```

---

## Practice

```check
(choice
  (ask "Which is the availability heuristic at work?")
  (right "Thinking burglaries are common because a neighbor's house was burgled last week")
  (wrong "Thinking a coin is due to land heads after 5 tails"
    "That is the gambler's fallacy: expecting chance to even out. Availability is about what comes to mind easily.")
  (wrong "Guessing a price close to a number you just heard"
    "That is anchoring. Availability is judging how common something is by how easily it comes to mind.")
  (hint "Which judgment rests on a recent, vivid example?"))
```

---

```check
(choice
  (ask "What is the best defense against the availability heuristic?")
  (right "Look up how often the thing really happens")
  (wrong "Trust your first feeling about how common it is"
    "The first feeling is exactly what the heuristic produces. Check it against real numbers.")
  (wrong "Avoid the news completely"
    "The news has real value. The fix is to check the base rate, not to stop learning about the world.")
  (hint "Feelings or numbers?"))
```

So: easy to remember is not the same as common; check how often it
really happens.

# Lecture

## After the film

Mo watches a dramatic film about a shark attack. The next week, at the
beach, Mo will not go into the sea.

Nothing about the sea has changed. The film gave Mo no facts about how
often attacks happen. It showed one frightening story.

But now that story comes to mind at once, and it feels like danger.

```figure
(define y (+ 120 (* 4 (sin (* 2 (seconds))))))
(still
  (rect 20 120 280 80 'sky)
  (line 20 120 300 120 'ink 1))
(poly (list 200 y 220 (- y 30) 236 y) 'grey)
(if (>= (said) 1) (text 160 50 "no new facts" 'centre 'small))
(if (>= (said) 2) (text 160 80 "but easy to picture" 'centre 'body 'bold))
```

---

## A rule of thumb

A heuristic is a quick rule of thumb: a shortcut the mind takes
instead of working something out.

The availability heuristic is judging how common or likely something
is by how easily examples come to mind.

We rarely notice we are doing it. The question "How likely?" is
quietly swapped for an easier one: "How easily can I think of a case?"

```figure
(still (text 160 50 "a quick rule of thumb" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 100 "how common = how easy to recall?" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 150 "How likely?" 'centre 'small)
    (arrow 160 158 160 176 'ink 1)
    (text 160 196 "How easily can I think of one?" 'centre 'small 'bold)))
```

---

## Often it works

The shortcut is not foolish. It often works.

Things you meet often are easy to recall. If you can think of many
rainy days this month, it probably was a rainy month.

So the rule gets the right answer whenever how easy something is to
recall follows how common it is.

```figure
(still
  (text 160 40 "often met" 'centre 'small 'bold)
  (arrow 160 50 160 80 'ink 1)
  (text 160 100 "easy to recall" 'centre 'small 'bold))
(if (>= (said) 1)
  (for-range 0 7
    (lambda (i) (line (+ 70 (* 30 i)) 130 (+ 64 (* 30 i)) 150 'cool 2))))
(if (>= (said) 2) (text 160 200 "works when the two match" 'centre 'small 'bold))
```

---

## When it misleads

But things can be easy to recall for other reasons. They may be vivid,
or recent, or frightening, or in the news.

Then they seem more common than they are. A shark attack is all four.
A drive to the shops is none of them.

```figure
(still (text 160 40 "easy to recall, because:" 'centre 'small 'bold))
(text 90 80 "vivid" 'centre 'small)
(text 230 80 "recent" 'centre 'small)
(text 90 110 "frightening" 'centre 'small)
(text 230 110 "in the news" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 165 "seems more common" 'centre 'body 'bold)
    (text 160 195 "than it is" 'centre 'body 'bold)))
```

---

## What the news reports

News reports what is new and unusual. That is its job.

A rare, dramatic accident can be reported for days. Common, quiet
risks are not news at all, because they happen every day.

So the news can make rare events the easiest to recall. And then the
availability heuristic makes them feel common.

```figure
(define (bar x h lab)
  (rect x (- 170 h) 50 h 'grey)
  (frame x (- 170 h) 50 h 'ink 1)
  (text (+ x 25) 190 lab 'centre 'small))
(still (line 40 170 280 170 'ink 1.5))
(if (>= (said) 1)
  (begin
    (bar 70 120 "rare")
    (bar 200 10 "common")
    (text 160 40 "made-up: news stories" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 212 "most told, not most common" 'centre 'small))
```

---

## Ask for the base rate

To check, look for the base rate: how often does it happen, out of how
many?

Say a made-up town's paper runs 3 stories this month about a rare kind
of dog bite. That feels like a lot.

But suppose the town has 40,000 people, and sees about 2 such bites a
year. That is 2 out of 40,000: one person in 20,000.

```figure
(still (text 160 40 "how often, out of how many?" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 90 "3 stories this month" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 130 "2 bites a year, 40,000 people" 'centre 'small)
    (text 160 165 "1 in 20,000" 'centre 'big 'bold)))
```

---

## The letter K, slowly

Here is one from Tversky and Kahneman's work. Pick a word at random
from an English book. Is it more likely to start with K, or to have K
as its third letter?

Most people say: start with K. They can think of many quickly: kite,
kind, kettle.

But we search words by their first letter. Searching by the third
letter is hard. Try it: ask, like, make.

In fact, in ordinary English text, K turns up more often as the third
letter. Ease of recall is not the same as how common.

```figure
(still (text 160 40 "K first, or K third?" 'centre 'big 'bold))
(if (>= (said) 1) (text 86 90 "kite, kind, kettle" 'centre 'small))
(if (>= (said) 1) (text 86 110 "easy" 'centre 'small 'bold))
(if (>= (said) 2) (text 240 90 "ask, like, make" 'centre 'small))
(if (>= (said) 2) (text 240 110 "hard to search" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 180 "K third: more often" 'centre 'body 'bold))
```

```sources
(source "Tversky and Kahneman (1973), Availability, Cognitive Psychology 5")
```

---

## Telling biases apart

A neighbor's house was burgled last week, and now you think burglaries
are common. That is availability: one recent, vivid case.

Guessing a price close to a number you just heard is different. That
is anchoring. Expecting heads after five tails is the gambler's
fallacy.

Availability is about what comes to mind easily.

```figure
(still (text 160 40 "which bias?" 'centre 'body 'bold))
(text 30 90 "a recent burglary" 'small)
(text 290 90 "availability" 'right 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 30 125 "a price near a number" 'small)
    (text 290 125 "anchoring" 'right 'small)
    (text 30 160 "due for heads" 'small)
    (text 290 160 "gambler's fallacy" 'right 'small)))
(if (>= (said) 2) (text 160 205 "availability: what comes to mind" 'centre 'small 'bold))
```

---

## The defense

The defense is simple to say: look up how often the thing really
happens.

Trusting your first feeling will not help. The first feeling is
exactly what the shortcut produces.

And avoiding the news is not the answer either. The news has real
value. Keep it, and check its stories against the base rate.

```figure
(still (text 160 60 "look up how often" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 120 "not: trust the first feeling" 'centre 'small))
(if (>= (said) 2) (text 160 150 "not: avoid the news" 'centre 'small))
```

---

## In short

Easy to remember is not the same as common.

When something feels likely, ask why it comes to mind so easily. Then
check how often it really happens.

```figure
(still (text 160 80 "easy to remember" 'centre 'body 'bold))
(still (text 160 105 "is not the same as common" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 170 "check how often" 'centre 'small))
```
