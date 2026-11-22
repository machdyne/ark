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
