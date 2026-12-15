# Reread and read aloud

```lesson
(objective "Proofread a message by rereading it after a pause and reading it aloud.")
(minutes 20)
(keywords "proofreading")
```

You can find the mistakes in your own writing before your reader does.

**Proofreading** is reading your writing slowly and carefully to find
and fix mistakes before anyone else sees it: missing words, wrong
words, spelling, and sentences that do not make sense.

It is harder than it sounds. When you read your own writing, you know
what you meant, so your mind often reads that instead of what is on
the page. A missing "not" can slip straight past you.

```check
(choice
  (ask "Why is it hard to spot mistakes in your own writing?")
  (right "You read what you meant to write, not what is there")
  (wrong "You are bad at spelling"
    "Good spellers miss their own mistakes too. The reason is that you know what it should say, so you see that.")
  (wrong "Mistakes are rare in short emails"
    "Short emails have mistakes too. You miss them because your mind fills in what you meant.")
  (hint "What does your mind already know when you read your own words?"))
```

---

## Take a break

Mistakes are easier to see with fresh eyes. If you can, put the
writing down for a while, even a few minutes, and do something else.
Then read it again as your reader would: slowly, and as if for the
first time.

For something important, such as a report, leave it until the next
day if you have time.

```check
(choice
  (ask "Ana finished a made-up report at 4 pm. It is due tomorrow at noon. When is the best time to proofread it?")
  (right "Tomorrow morning, with fresh eyes")
  (wrong "At once, at 4 pm, while it is fresh in her mind"
    "Fresh in her mind is the problem: she will read what she meant. A night's break helps her see what is really there.")
  (wrong "There is no need: she wrote it carefully"
    "Careful writers still make mistakes they cannot see at once. A later read finds them.")
  (hint "When will it look most like someone else's writing to her?"))
```

---

## Read it aloud

Reading aloud slows you down, so you see each word. And you hear
things your eyes skip:

- a missing or doubled word ("the the");
- a sentence so long that you run out of breath;
- a word that sounds wrong, or a tone that sounds cross.

If you cannot read aloud where you are, read in a whisper, or move
your lips.

```check
(choice
  (ask "Which mistake is reading aloud most likely to catch?")
  (right "\"Please send the the form.\"")
  (wrong "A wrong phone number"
    "A wrong number sounds fine read aloud. You find it by checking it against where it came from: the next lesson's topic.")
  (wrong "The wrong file attached"
    "Reading the email aloud does not show what is attached. That needs its own check.")
  (hint "Which one would sound odd when you say it?"))
```

---

## What a spell checker misses

A spell checker finds words that do not exist. It often misses a real
word in the wrong place:

- "from" for "form": "Please sign the from."
- "their" for "there"; "to" for "too";
- "manger" for "manager": both are real words.

Use a spell checker if you have one, but read it yourself as well.

```check
(choice
  (ask "Which made-up mistake would a spell checker miss?")
  (right "\"We meat on Tuesday.\"")
  (wrong "\"We meeet on Tuesday.\""
    "\"Meeet\" is not a word, so a spell checker would mark it. \"Meat\" is a real word, so it gets through.")
  (wrong "\"We meet on Tusday.\""
    "\"Tusday\" is not a word, so a spell checker would catch it. The real-word mistake is the hard one.")
  (hint "Which mistake is still a real word?"))
```

---

## Two reads

It helps to read twice, for two different things:

1. **For sense:** is the main point first? Is the ask clear? Is
   anything missing?
2. **For mistakes:** slowly, word by word, aloud if you can.

Fix the sense first: there is no point polishing a sentence you will
cut.

```check
(choice
  (ask "Why read for sense before reading for small mistakes?")
  (right "You may cut or change sentences, so polish them only after")
  (wrong "Small mistakes do not matter"
    "They do matter: they can change the meaning, or make the reader trust the message less. But fix them last.")
  (wrong "It is quicker to do both at once"
    "Doing both at once means you watch for too much and miss things. Two reads, each with one job, find more.")
  (hint "Would you fix the spelling of a sentence you then delete?"))
```

---

## Worked example

```example
(example
  (problem "This is made up. Proofread: \"Hi Sam, the meeting is now on Thursday at 2 in in Room 4. Please bring you laptop.\"")
  (step "Read it aloud: \"in in\" sounds wrong. Cut one \"in\".")
  (step "\"bring you laptop\" sounds wrong too: it should be \"your\".")
  (step "Read for sense: the main point (the new day) comes first, and the ask is clear.")
  (answer "\"Hi Sam, the meeting is now on Thursday at 2 in Room 4. Please bring your laptop.\""))
```

```example
(example
  (problem "This is made up. Proofread: \"Please check the attached prices and tell me if their right.\"")
  (step "Read it aloud slowly, word by word.")
  (step (choice (ask "Which word is wrong?")
    (right "\"their\": it should be \"they're\" (they are)")
    (wrong "\"attached\": it should be \"attacked\""
      "\"Attached\" is right: the prices come with the email. The wrong word is \"their\", which should be \"they're\".")))
  (answer "\"Please check the attached prices and tell me if they're right.\""))
```

---

## Practice

```check
(number
  (ask "How many wrong words are in this made-up line? \"Please sign the from and send it too me by Friday.\"")
  (answer 2)
  (wrong-if 1 "Look again. \"From\" should be \"form\", and \"too\" should be \"to\". That is 2.")
  (wrong-if 0 "Every word is a real word, which is why a spell checker may pass it. But \"from\" should be \"form\", and \"too\" should be \"to\".")
  (hint "Read it aloud, slowly.")
  (hint "Look at \"from\" and \"too\"."))
```

---

```check
(choice
  (ask "You have 1 minute before a made-up email must go. What is the best quick proofread?")
  (right "Read it once, slowly and in a whisper, before you press Send")
  (wrong "Skip it: 1 minute is not enough"
    "Even a 30-second read can catch a missing word or a wrong name. It is worth doing.")
  (wrong "Run the spell checker only"
    "A spell checker often misses real words in the wrong place. A slow read finds those.")
  (hint "What finds the most in a short time?"))
```

---

```check
(choice
  (ask "Which of these does proofreading look for?")
  (right "Missing words, wrong words and sentences that do not make sense")
  (wrong "Only spelling"
    "Spelling is part of it, but a missing \"not\" or a confusing sentence matters more. Proofreading catches all of these.")
  (wrong "Only whether the reader will like it"
    "That is a question of tone and content. Proofreading is about finding mistakes on the page.")
  (hint "Think of the whole list from the first step."))
```

So: take a break, read for sense, then read slowly and aloud for
mistakes, because a spell checker cannot do it for you.

# Lecture

## One missing word

Tomas works at a made-up firm called Fennwick Tiles. A customer asks
whether her order will be ready on Monday. It will not: a part of it is
still on a ship.

Tomas writes back quickly: "Your order will be ready on Monday." He
meant to write "will not be ready". He reads it over, sees nothing
wrong, and sends it.

On Monday the customer drives an hour to collect it. One missing word
cost her a morning, and cost Fennwick Tiles a customer.

```figure
(still (frame 24 40 272 40 'ink 1))
(if (>= (said) 1)
  (text 36 65 "Your order will be ready on Monday." 'small))
(if (>= (said) 2)
  (begin
    (text 36 120 "meant:" 'small)
    (text 36 145 "will not be ready" 'small 'bold)
    (text 160 200 "one word, a lost morning" 'centre 'small 'bold)))
(if (= (said) 0) (text 160 140 "will it be ready?" 'centre 'body))
```

---

## Why your own mistakes hide

Proofreading is reading your writing slowly and carefully to find and
fix mistakes before anyone else sees them. Missing words, wrong words,
spelling, and sentences that do not make sense.

It is harder than it sounds, and not because people are careless.
When you read your own writing, you know what you meant. So your mind
often reads that, instead of what is on the page.

That is why Tomas saw nothing wrong. His mind put the "not" back in.
Good spellers and careful writers miss their own mistakes too.

```figure
(still (text 160 40 "proofreading" 'centre 'big 'bold))
(if (>= (said) 0) (text 160 70 "find mistakes before they do" 'centre 'small))
(if (>= (said) 1)
  (begin
    (frame 30 100 120 40 'ink 1)
    (text 90 124 "on the page" 'centre 'small)
    (frame 170 100 120 40 'ink 1)
    (text 230 124 "what you meant" 'centre 'small)
    (arrow 230 145 230 170 'ink 1.5)
    (text 230 188 "you read this" 'centre 'small 'bold)))
```

---

## Fresh eyes

So the first trick is to make your writing look like someone else's.
The way to do that is time.

If you can, put it down, even for a few minutes, and do something else.
Then read it again as your reader would: slowly, as if for the first
time.

For something important, such as a report, leave it until the next
day. Ana finishes a report at four in the afternoon; it is due at noon
tomorrow. Reading it straight away, she will read what she meant. Read
tomorrow morning, it will look new, and its mistakes will show.

```figure
(still (text 160 64 "time makes it new" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 80 100 "write" 'centre 'body)
    (arrow 120 96 200 96 'ink 1.5)
    (text 240 100 "reread" 'centre 'body)
    (text 160 86 "a break" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 80 160 "4 pm" 'centre 'small)
    (text 240 160 "next morning" 'centre 'small 'bold)))
```

---

## Read it aloud

The second trick is to read it aloud. Reading aloud slows you down, so
you see each word. And your ears catch things your eyes skip.

You hear a missing or doubled word, like "the the". You hear a
sentence so long that you run out of breath. You hear a word that
sounds wrong, or a tone that sounds cross when you did not mean it to.

If you cannot read aloud where you are, whisper, or just move your
lips. It still slows you down.

```figure
(still (text 160 40 "say every word" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 50 90 "\"the the\"" 'small)
    (text 50 115 "out of breath" 'small)
    (text 50 140 "sounds cross" 'small)))
(if (>= (said) 2) (text 160 195 "or whisper it" 'centre 'small 'bold))
```

---

## What a spell checker misses

A spell checker helps. It finds words that do not exist, like "Tusday"
or "meeet".

But it often misses a real word in the wrong place. "Please sign the
from" should be "form". "We meat on Tuesday" should be "meet". And
"manger" for "manager" gets through, because a manger is a real thing.

Use a spell checker if you have one. Then read it yourself as well.

```figure
(still (text 160 36 "spell checker" 'centre 'small 'bold))
(text 40 76 "Tusday" 'small)
(text 220 76 "caught" 'small)
(if (>= (said) 1)
  (begin
    (text 40 110 "sign the from" 'small)
    (text 40 132 "we meat" 'small)
    (text 40 154 "my manger" 'small)
    (text 220 132 "missed" 'small 'bold)))
(if (>= (said) 2) (text 160 200 "then read it yourself" 'centre 'small 'bold))
```

---

## Two reads, two jobs

It helps to read twice, for two different things.

The first read is for sense. Is the main point first? Is the ask
clear? Is anything missing?

The second read is for mistakes: slowly, word by word, aloud if you
can.

Fix the sense first. There is no point polishing the spelling of a
sentence you are about to cut.

```figure
(if (>= (said) 1) (wr-block 30 40 260 50 "read 1: sense" 'grey))
(if (>= (said) 2) (wr-block 30 110 260 50 "read 2: mistakes" 'grey))
(if (>= (said) 3) (text 160 200 "sense first, polish last" 'centre 'small 'bold))
(if (= (said) 0) (text 160 120 "two reads" 'centre 'body 'bold))
```

---

## A message, slowly

Here is a made-up message: "Hi Priya, the the training is now on
Wednesday at 10 in Room 2. Please bring you ID badge."

Read it aloud. "The the" sounds wrong at once. Cut one.

"Bring you ID badge" sounds wrong too. It should be "your". A spell
checker may well pass it, because "you" is a real word.

Now read for sense. The news, the new day, comes first. The ask, bring
your badge, is clear. It is ready to send.

```figure
(if (< (said) 3)
  (begin
    (text 30 50 "Hi Priya, the the training is" 'small)
    (text 30 70 "now on Wednesday at 10 in Room 2." 'small)
    (text 30 90 "Please bring you ID badge." 'small)))
(if (= (said) 1) (text 30 130 "\"the the\": cut one" 'small 'bold))
(if (= (said) 2)
  (begin
    (text 30 130 "\"the the\": cut one" 'small)
    (text 30 155 "\"you\": your" 'small 'bold)))
(if (>= (said) 3)
  (begin
    (text 30 50 "Hi Priya, the training is now on" 'small 'bold)
    (text 30 70 "Wednesday at 10 in Room 2." 'small 'bold)
    (text 30 90 "Please bring your ID badge." 'small 'bold)
    (text 160 160 "ready to send" 'centre 'body)))
```

---

## What reading cannot catch

Some mistakes sound perfectly fine aloud. A wrong phone number reads
as smoothly as the right one. So does the wrong date, if it is a real
date.

And reading the email aloud will not tell you that you attached the
wrong file.

Those need their own check, against where the facts came from. That is
the next lesson.

```figure
(still (text 160 40 "sounds fine, still wrong" 'centre 'small 'bold))
(if (>= (said) 0)
  (begin
    (text 50 90 "phone: 555 0142" 'small)
    (text 50 115 "date: May 13" 'small)))
(if (>= (said) 1) (text 50 140 "the wrong file" 'small))
(if (>= (said) 2) (text 160 195 "check against the source" 'centre 'small 'bold))
```

---

## When you have one minute

Sometimes there is no time for a break. An email must go in a minute.

Then read it once, slowly and in a whisper, before you press Send.
Even thirty seconds can catch a missing word or a wrong name. A slow
read aloud might well have caught Tomas's missing "not".

Next, you will proofread some messages yourself.

```figure
(still (clock-dial 90 120 60))
(clock-ticking 90 120 60 9 59)
(if (>= (said) 1)
  (begin
    (text 240 100 "read once," 'centre 'small)
    (text 240 120 "slowly," 'centre 'small)
    (text 240 140 "in a whisper" 'centre 'small 'bold)))
(if (>= (said) 2) (text 240 190 "then Send" 'centre 'small))
```
