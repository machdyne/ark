# Notes, not a script

```lesson
(objective "Turn a talk into speaking notes of a few words per part, and say why notes beat reading a script.")
(minutes 20)
(keywords "script (of a talk)" "speaking notes")
```

You can give a talk from a few words on a card, instead of reading
every word from a page.

A **script** is a talk written out word for word. Writing one can help
you plan. But reading a script aloud to an audience usually goes badly:

- your eyes stay on the page, not on the people;
- written sentences are often longer than spoken ones, and sound stiff;
- if you look up, you lose your place.

```check
(choice
  (ask "Tom (made up) reads his whole talk from a page, word for word. What is the most likely problem?")
  (right "He hardly looks at the audience, and he sounds as if he is reading")
  (wrong "He will forget what to say"
    "With every word in front of him, forgetting is not the risk. The trouble is that reading pulls his eyes and his voice away from the audience.")
  (wrong "Nothing: reading means he cannot make a mistake"
    "He can still lose his place, and a read talk often sounds flat. Listeners can tell when a speaker is reading to them rather than talking to them.")
  (hint "Where are Tom's eyes while he reads?"))
```

---

## Speaking notes

**Speaking notes** are a few words for each part of a talk: just
enough to remind you what comes next. You say the sentences in your
own words, a little differently each time, as you do in a conversation.

The figure shows made-up speaking notes for a 3-minute talk about
borrowing tools from a library.

```figure
(rect 24 14 272 196 'paper)
(frame 24 14 272 196 'ink 1.5)
(text 38 38 "OPEN: hold up drill" 'left 'small 'bold)
(text 54 56 "\"How often do you use one?\"" 'left 'small)
(text 54 74 "Message: try the library first" 'left 'small)
(text 38 102 "1. FREE: library card only" 'left 'small 'bold)
(text 38 126 "2. EASY: book online, pick up" 'left 'small 'bold)
(text 38 150 "3. WHAT: drills, ladders, tents" 'left 'small 'bold)
(text 38 178 "END: check library before you buy" 'left 'small 'bold)
(text 54 196 "Thank you" 'left 'small)
(caption "One card: a few words a part")
```

```check
(choice
  (ask "Which line belongs in speaking notes?")
  (right "2. EASY: book online, pick up")
  (wrong "Secondly, I would like to explain to all of you that it is very easy to borrow a tool."
    "That is a full sentence from a script. Notes need only the few words that remind you of it.")
  (wrong "Be good"
    "That tells you nothing about what comes next in the talk. Notes name the part and its main idea.")
  (hint "Look for a few words that name a part and its idea."))
```

---

## What to write in full

Some things are worth writing out word for word, even on a card of
notes:

- your first sentence, so you can start without searching for words;
- your last sentence, so the talk ends cleanly;
- a quotation, a name or a number that must be exactly right.

Many speakers learn their first and last sentences by heart. Learning
the whole talk word for word is risky: one forgotten word can leave
you stuck. Learn the order of the parts instead.

```check
(choice
  (ask "Which of these is worth writing out word for word on your notes?")
  (right "A number you must get exactly right, such as a price")
  (wrong "Every sentence of your second key point"
    "A whole key point written out turns your notes back into a script. Write a few words, and say it in your own words.")
  (wrong "Nothing at all: notes should only be single words"
    "A few things must be exact, such as a number or a quotation. Write those out in full.")
  (hint "What could go wrong if you said it in slightly different words?"))
```

---

## Notes you can read

Your notes must be easy to read at a glance, while standing up:

- big, clear writing, with space between the lines;
- one small card per part, or one sheet, not many pages;
- cards numbered, in case you drop them;
- practice with the same notes you will use on the day.

```check
(choice
  (ask "Why number your note cards?")
  (right "So you can put them back in order quickly if they get mixed up")
  (wrong "So the audience knows how many are left"
    "The numbers are for you, not for the audience. If the cards fall, numbers put them back in order fast.")
  (wrong "Because every talk must have numbered parts"
    "Talks do not have to be numbered. Card numbers are a simple guard against a mix-up.")
  (hint "What happens if you drop 5 cards?"))
```

---

## Worked example

```example
(example
  (problem "Turn this made-up script line into a note: \"My third reason is that the train lets us all sit together, play games, and talk, which we cannot do in 4 separate cars.\"")
  (step "Find the part: the third key point.")
  (step "Find its idea in a few words: time together, which cars do not give.")
  (step "Write it short: \"3. TOGETHER: games, talk (not 4 cars)\"")
  (answer "3. TOGETHER: games, talk (not 4 cars)"))
```

```example
(example
  (problem "Turn this made-up script line into a note: \"To finish, please remember: before you buy a tool, check the library first.\"")
  (step "This is the last sentence. You may write it in full, or a short form of it.")
  (step (choice (ask "Which is the better note?")
    (right "END: check library before you buy")
    (wrong "END: a summary of everything I said in the talk about tools, costs and libraries" "That is longer than the sentence it stands for. A note is shorter than what you will say.")))
  (answer "END: check library before you buy"))
```

---

## Practice

```check
(choice
  (ask "What is the main reason to speak from notes, not a script?")
  (right "You can look at the audience and talk to them in your own words")
  (wrong "Notes are quicker to write"
    "They may be, but that is not the reason. Notes free your eyes and let you talk, not read.")
  (wrong "Scripts are not allowed in most talks"
    "There is no such rule. Notes are simply better for keeping your eyes and voice on the audience.")
  (hint "Think about where your eyes are with each."))
```

---

```check
(choice
  (ask "Jade (made up) wants to learn her whole 5-minute talk word for word. What is the risk?")
  (right "One forgotten word can leave her stuck, because she knows only one way to say it")
  (wrong "There is no risk: a memorized talk is the safest kind"
    "If every word hangs on the word before it, one gap can stop the whole talk. Knowing the order of the parts lets her say each part in her own words.")
  (hint "What happens if she forgets one word in the middle?"))
```

---

## Try it

Away from the screen, make speaking notes for your talk on one card or
half a sheet:

1. Your first sentence in full.
2. A few words for each key point, with its signpost.
3. Your last sentence in full.

Then do a run-through using only the card, with a timer.

```check
(choice
  (ask "In your run-through from the card, you keep forgetting what comes after key point 1. What should you change?")
  (right "Add a word or two to the card that reminds you of key point 2")
  (wrong "Go back to reading a full script"
    "The card just needs a better reminder at that spot. One or two words usually do it.")
  (hint "Notes are there to remind you what comes next."))
```

So: write a script if it helps you plan, but speak from short notes,
with the first and last sentences in full.

# Lecture

## Two speakers

Picture two made-up speakers at a school assembly. Ella reads her talk
from a page, word for word. Ben has one small card with a few words on
it.

Ella's head is down the whole time. Her voice is flat, the way a voice
sounds when it is reading.

Ben looks up. He glances at his card now and then, and talks to the
room as if he were talking to friends. His sentences are not perfect,
but people listen.

```figure
(still
  (line 40 200 280 200 'ink 1)
  (circle 90 100 14 'ink)
  (line 90 114 90 170 'ink 3)
  (line 90 170 80 200 'ink 2)
  (line 90 170 100 200 'ink 2)
  (circle 230 92 14 'ink)
  (line 230 106 230 170 'ink 3)
  (line 230 170 220 200 'ink 2)
  (line 230 170 240 200 'ink 2)
  (text 90 215 "Ella" 'centre 'small)
  (text 230 215 "Ben" 'centre 'small))
(if (>= (said) 1)
  (begin
    (rect 70 128 40 30 'grey)
    (frame 70 128 40 30 'ink 1)
    (line 90 120 90 128 'ink 1)
    (text 90 60 "eyes down" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (frame 246 130 16 22 'ink 1)
    (arrow 248 88 290 70 'ink 1)
    (text 230 50 "eyes up" 'centre 'small)))
```

---

## Why reading goes badly

A script is a talk written out word for word. Reading one aloud usually
goes badly, for three reasons.

First, your eyes stay on the page, not on the people.

Second, written sentences are longer than spoken ones. They look fine
on paper and sound stiff out loud.

Third, if you do look up, you lose your place, and there is an awkward
hunt down the page.

Writing a script can still help you plan. Just do not read it to the
audience.

```figure
(still (text 160 36 "reading a script" 'centre 'body 'bold))
(if (>= (said) 1) (sp-box 40 60 240 34 "eyes on the page" #f))
(if (>= (said) 2) (sp-box 40 110 240 34 "long, stiff sentences" #f))
(if (>= (said) 3) (sp-box 40 160 240 34 "look up, lose your place" #f))
(if (>= (said) 4) (text 160 212 "fine for planning, not for speaking" 'centre 'small 'bold))
```

---

## Speaking notes

Speaking notes are a few words for each part of a talk, just enough to
remind you what comes next.

You say the sentences in your own words. They come out a little
differently each time, the way they do in a conversation. That is not
a problem. It is what makes you sound like a person talking.

```figure
(still
  (frame 40 40 240 150 'ink 1.5)
  (text 160 212 "a few words a part" 'centre 'small))
(text 60 70 "OPEN: ..." 'small 'bold)
(text 60 100 "1. ..." 'small 'bold)
(text 60 125 "2. ..." 'small 'bold)
(text 60 150 "3. ..." 'small 'bold)
(text 60 175 "END: ..." 'small 'bold)
(if (>= (said) 1) (text 270 70 "your own words" 'right 'small))
```

---

## One card

Here is a made-up card for a three-minute talk. Sara wants her school
to start a swap shop for clothes that no longer fit.

At the top: how she opens. Hold up an old sweater, and ask a question.
Then her message, in a few words.

Then one line for each key point, each with its signpost word: free,
less waste, and how it would work.

At the bottom: the end, and "Thank you." The whole talk fits on one
card.

```figure
(still
  (rect 30 14 260 200 'paper)
  (frame 30 14 260 200 'ink 1.5))
(if (>= (said) 1)
  (begin
    (text 42 38 "OPEN: hold up old sweater" 'small 'bold)
    (text 56 56 "\"Clothes that don't fit?\"" 'small)
    (text 56 74 "Message: start a swap shop" 'small)))
(if (>= (said) 2)
  (begin
    (text 42 102 "1. FREE: bring one, take one" 'small 'bold)
    (text 42 124 "2. WASTE: keeps clothes out" 'small 'bold)
    (text 42 146 "3. HOW: one table, Fridays" 'small 'bold)))
(if (>= (said) 3)
  (begin
    (text 42 174 "END: let's swap, not buy" 'small 'bold)
    (text 56 194 "Thank you" 'small)))
```

---

## A line, slowly

How do you turn a script line into a note? Take this one from Sara's
script: "My second reason is that a swap shop keeps good clothes out of
the trash, and that is better for everyone."

First, find the part. It is her second key point.

Next, find the idea in a few words: less waste, clothes kept out of the
trash.

Then write it short: "Two, WASTE: keeps clothes out." Five words stand
for a whole sentence. On the day, she will say it a new way, and that
is fine.

```figure
(still (frame 20 30 280 62 'ink 1))
(text 30 50 "\"My second reason is that a swap" 'small)
(text 30 65 "shop keeps good clothes out of the" 'small)
(text 30 80 "trash, and that is better...\"" 'small)
(if (>= (said) 1) (text 160 120 "part: key point 2" 'centre 'small))
(if (>= (said) 2) (text 160 146 "idea: less waste" 'centre 'small))
(if (>= (said) 3)
  (begin
    (arrow 160 156 160 176 'ink 1)
    (sp-box 50 180 220 32 "2. WASTE: keeps clothes out" #t)))
```

---

## What to write in full

A few things are worth writing out word for word, even on a card.

Your first sentence, so you can start without searching for words. And
your last sentence, so the talk ends cleanly.

Also anything that must be exactly right: a number, a price, a name, or
someone's words that you are quoting. Say those slightly wrong, and
they are wrong.

```figure
(still (text 160 36 "write in full" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (sp-box 40 60 240 34 "your first sentence" #f)
    (sp-box 40 110 240 34 "your last sentence" #f)))
(if (>= (said) 2) (sp-box 40 160 240 34 "numbers, names, quotes" #t))
```

---

## Learn the order, not every word

Some speakers try to learn the whole talk by heart. That is risky.
When every word hangs on the word before it, one forgotten word can
leave you stuck, with nowhere to go.

Learn your first and last sentences by heart, if you like. For the rest,
learn the order of the parts. Then, if a word slips away, you just say
the idea another way.

```figure
(still (text 160 36 "word by word" 'centre 'small 'bold))
(for-range 0 8
  (lambda (i)
    (if (not (= i 4))
        (ring (+ 48 (* 32 i)) 80 12 'ink 2))))
(text 176 120 "one gap: stuck" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 160 "the order of the parts" 'centre 'small 'bold)
    (sp-box 20 176 66 30 "open" #f)
    (sp-box 90 176 66 30 "P1" #f)
    (sp-box 160 176 66 30 "P2" #f)
    (sp-box 230 176 66 30 "P3..." #f)))
```

---

## Notes you can read

Your notes must be easy to read at a glance, standing up, with people
watching. So write big and clear, with space between the lines.

Use one card, or one card for each part. Not many pages. Number your
cards, so that if you drop them, they go back in order in seconds.

And practice with the very notes you will use on the day. Then the card
looks familiar, and your eyes know where to find things.

```figure
(still (text 160 36 "easy at a glance" 'centre 'body 'bold))
(if (>= (said) 0)
  (begin
    (frame 40 70 100 70 'ink 1.5)
    (text 50 96 "OPEN: ..." 'small 'bold)
    (text 50 120 "1. ..." 'small 'bold)))
(if (>= (said) 1)
  (begin
    (frame 190 70 50 34 'ink 1)
    (text 215 92 "1" 'centre 'small 'bold)
    (frame 214 112 50 34 'ink 1)
    (text 239 134 "2" 'centre 'small 'bold)
    (frame 238 154 50 34 'ink 1)
    (text 263 176 "3" 'centre 'small 'bold)))
(if (>= (said) 2) (text 90 200 "practice with them" 'centre 'small))
```

---

## In short

Write a script if it helps you plan. But speak from short notes, a few
words a part, in your own words.

Write in full only the first and last sentences, and anything that
must be exact.

```figure
(sp-box 40 60 240 34 "a script for planning" (= (said) 0))
(sp-box 40 110 240 34 "notes for speaking" (= (said) 0))
(if (>= (said) 1) (sp-box 40 160 240 34 "first, last, exact: in full" #t))
```
