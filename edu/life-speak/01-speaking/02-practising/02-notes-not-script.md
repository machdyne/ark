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
