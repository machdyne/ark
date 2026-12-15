# Cutting words

```lesson
(objective "Cut filler and repeated words from a sentence without losing its meaning.")
(minutes 20)
(keywords "filler")
```

You can make a sentence shorter by cutting the words that do no work,
and keep everything it means.

Every word costs your reader a little time. A word that adds no
meaning costs time and gives nothing back. Cut it, and the words that
matter stand out.

> Before (15 words): "I just wanted to quickly let you know that I have now finished the report."
>
> After (5 words): "I have finished the report."

The reader learns the same thing from both.

```check
(choice
  (ask "What is lost when \"I just wanted to quickly let you know that I have now finished the report\" becomes \"I have finished the report\"?")
  (right "No meaning: the reader learns the same thing")
  (wrong "The politeness"
    "Nothing in the cut words was polite: \"just\" and \"quickly\" only make it longer. You can still add \"Thanks for waiting\" if you want warmth.")
  (wrong "The fact that the report is done now"
    "\"I have finished\" already says it is done. \"Now\" adds nothing.")
  (hint "Does the short version still say the report is done?"))
```

```sources
(source "William Strunk Jr. and E. B. White, The Elements of Style: its rule to leave out needless words")
```

---

## Filler

**Filler** is a word or phrase that makes a sentence longer without
adding meaning. Some common filler phrases, and what they mean:

| Filler | Plain |
|---|---|
| in order to | to |
| due to the fact that | because |
| at this point in time | now |
| in the event that | if |
| please be advised that | (nothing) |

Words like "just", "really", "basically" and "very" are often filler
too.

```check
(number
  (ask "\"Due to the fact that\" (5 words) becomes \"because\" (1 word). How many words does that save?")
  (answer 4)
  (from "5-1")
  (true "5 - 1 = 4")
  (wrong-if 5 "\"Because\" is still 1 word, so 5 become 1: 4 are saved.")
  (hint "Take the new count from the old one."))
```

---

## Saying it twice

Some phrases say the same thing twice. Cut one half.

- "each and every" means "each" (or "every");
- "end result" means "result";
- "free gift" means "gift";
- "past history" means "history";
- "first and foremost" means "first".

```check
(choice
  (ask "Which made-up phrase says the same thing twice?")
  (right "\"The final outcome of the vote\"")
  (wrong "\"The final vote of the day\""
    "Here \"final\" tells you which vote: the last one of several. It does work, so it stays.")
  (wrong "\"The outcome of the vote\""
    "This has no extra word. \"Outcome\" and \"vote\" mean different things.")
  (hint "Is there an outcome that is not final?"))
```

---

## Do not cut the meaning

Cut words that do nothing, not words that do something. Keep:

- every fact the reader needs: names, numbers, dates;
- the ask, and its deadline;
- "please" and "thank you": they set the tone, so they are not filler.

Brief is good; so short that the reader must write back to ask is not.

```check
(choice
  (ask "Which cut of \"Please send me the signed form by 5 today\" goes too far?")
  (right "\"Send form.\"")
  (wrong "\"Please send the signed form by 5 today.\""
    "Only \"me\" went, and the reader still knows what to do and when. This cut is fine.")
  (wrong "It cannot be cut at all"
    "\"Me\" could go, since the reader knows who is asking. But \"Send form.\" cuts the deadline, the word signed, and the please.")
  (hint "Which one has lost the deadline and the please?"))
```

---

## Worked example

```example
(example
  (problem "This is made up. Cut: \"We are writing to you at this point in time in order to let you know that the office is closed on Monday.\" (23 words)")
  (step "Cut the opening that only says a message is coming: \"We are writing to you ... to let you know that\".")
  (step "\"At this point in time\" and \"in order to\" go with it.")
  (step "What is left is the news: \"The office is closed on Monday.\"")
  (answer "\"The office is closed on Monday.\" (6 words)"))
```

```example
(example
  (problem "This is made up. Cut: \"Due to the fact that the van is in for repair, deliveries will basically be a little bit late this week.\" (21 words)")
  (step "\"Due to the fact that\" becomes \"because\".")
  (step "\"Basically\" adds nothing the reader can use, and \"a little bit\" says the same as \"a little\".")
  (step (choice (ask "Which version keeps all the meaning?")
    (right "\"Because the van is in for repair, deliveries will be a little late this week.\"")
    (wrong "\"Deliveries late.\""
      "This drops the reason, how late, and for how long: \"this week\". Keep what the reader needs.")))
  (answer "\"Because the van is in for repair, deliveries will be a little late this week.\" (15 words)"))
```

---

## Practice

```check
(number
  (ask "\"In order to book a room, please fill in the form.\" has 11 words. Cut \"in order to\" down to \"to\". How many words are left?")
  (answer 9)
  (from "11-3+1")
  (true "11 - 3 + 1 = 9")
  (wrong-if 8 "\"In order to\" is 3 words, but \"to\" stays: 3 become 1, so 2 are cut. 11 - 2 = 9.")
  (hint "3 words become 1.")
  (hint "11 - 2 = ?"))
```

---

```check
(choice
  (ask "Which word in \"Please read the attached plan and reply by Friday\" is filler?")
  (right "None of them: every word does some work")
  (wrong "\"Please\""
    "\"Please\" sets a polite tone. It is short and it is not filler.")
  (wrong "\"attached\""
    "\"Attached\" tells the reader where the plan is. Without it they may go looking.")
  (hint "Try taking each word out. Is anything lost?"))
```

---

```try
(try (app "text")
  (task "Open text with the button below, or from the dock. Press Ctrl+N for a new page, then type: We are writing to you at this point in time in order to let you know that the office is closed on Monday. Press Ctrl+L to see the word count, then Esc. Cut the sentence down to its news, press Ctrl+L again, and come back to this lesson.")
  (check (number
    (ask "How many words did Ctrl+L count for the first, long sentence?")
    (answer 23)
    (wrong-if 6 "That is the count after cutting. The long sentence, before you cut it, had more.")
    (hint "Count it here if you cannot see it: We / are / writing / to / you ..."))))
```

So: cut filler and words that say the same thing twice, and keep
every fact, the ask and the please.

# Lecture

## Every word costs

Every word you write costs your reader a little time. A word that adds
meaning is worth it. A word that adds nothing costs time and gives
nothing back.

Here is a sentence of fifteen words. "I just wanted to quickly let you
know that I have now finished the report."

And here it is in five. "I have finished the report."

The reader learns exactly the same thing from both. The short one gets
there three times as fast.

```figure
(still (text 160 36 "every word costs" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 30 76 "I just wanted to quickly let you" 'small)
    (text 30 94 "know that I have now finished" 'small)
    (text 30 112 "the report." 'small)
    (text 290 112 "15" 'right 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 30 160 "I have finished the report." 'small 'bold)
    (text 290 160 "5" 'right 'body 'bold)))
(if (>= (said) 3) (text 160 205 "same meaning" 'centre 'small))
```

---

## What did we lose?

People worry that cutting makes them sound rude. But look at what went:
"just", "wanted to", "quickly", "let you know that", "now".

None of those was polite. They only made the sentence longer. "Now"
added nothing either: "I have finished" already says it is done.

If you want warmth, add words that carry it: "Thanks for waiting." That
is a choice. Filler is not.

```figure
(still (text 160 36 "what went" 'centre 'small 'bold))
(text 50 76 "just" 'small)
(text 110 76 "wanted to" 'small)
(text 200 76 "quickly" 'small)
(text 50 100 "let you know that" 'small)
(text 200 100 "now" 'small)
(if (>= (said) 1) (text 160 140 "none of it polite" 'centre 'small))
(if (>= (said) 2) (text 160 185 "warmth: \"Thanks for waiting.\"" 'centre 'small 'bold))
```

---

## Filler phrases

Filler is a word or phrase that makes a sentence longer without adding
meaning. Some phrases are filler in a suit: they sound official, and
say something short.

"In order to" means "to". "Due to the fact that" means "because".

"At this point in time" means "now". "In the event that" means "if".

And "please be advised that" means nothing at all. Start with what
comes after it.

```figure
(still
  (text 40 40 "filler" 'small 'bold)
  (text 220 40 "plain" 'small 'bold)
  (line 30 48 290 48 'ink 1))
(if (>= (said) 1)
  (begin
    (text 40 72 "in order to" 'small) (text 220 72 "to" 'small)
    (text 40 96 "due to the fact that" 'small) (text 220 96 "because" 'small)))
(if (>= (said) 2)
  (begin
    (text 40 120 "at this point in time" 'small) (text 220 120 "now" 'small)
    (text 40 144 "in the event that" 'small) (text 220 144 "if" 'small)))
(if (>= (said) 3)
  (begin
    (text 40 168 "please be advised that" 'small) (text 220 168 "-" 'small)))
```

---

## Small words too

Small words can be filler as well: "just", "really", "basically",
"very".

Try reading a sentence without them. "The new desks are really very
nice" becomes "The new desks are nice." If nothing is lost, they were
filler.

Sometimes something is lost. Then the word was working, and it stays.
The test is always the same: take it out, and see.

```figure
(still (text 160 40 "just  really  basically  very" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 30 90 "The new desks are really very nice." 'small)
    (text 30 120 "The new desks are nice." 'small 'bold)))
(if (>= (said) 2) (text 160 180 "take it out, and see" 'centre 'body 'bold))
```

---

## Saying it twice

Some phrases say the same thing twice. "Each and every" means "each".
"End result" means "result". A "free gift": is there any other kind?

"Past history" means "history". "First and foremost" means "first".

Here is the test. "The final outcome of the vote." Is there an outcome
that is not final? No. So "final" goes.

But in "the final vote of the day", "final" tells you which vote: the
last of several. It is working, so it stays.

```figure
(still (text 160 36 "said twice" 'centre 'small 'bold))
(text 40 70 "each and every" 'small)
(text 40 90 "end result" 'small)
(text 40 110 "free gift" 'small)
(if (>= (said) 1)
  (begin
    (text 180 70 "past history" 'small)
    (text 180 90 "first and foremost" 'small)))
(if (>= (said) 2) (text 40 150 "the final outcome: cut" 'small))
(if (>= (said) 3) (text 40 180 "the final vote of the day: keep" 'small 'bold))
```

---

## Do not cut the meaning

Cut words that do nothing. Never cut words that do something.

Keep every fact the reader needs: names, numbers, dates. Keep the ask,
and its deadline.

And keep "please" and "thank you". They set the tone of a message, so
they are not filler. They are short, and they do work.

```figure
(still (text 160 40 "keep" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (wr-block 30 70 125 40 "facts" 'grey)
    (wr-block 165 70 125 40 "the ask" 'grey)))
(if (>= (said) 2) (wr-block 30 130 260 40 "please, thank you" 'grey))
```

---

## Too short

Brief is good. But a message so short that the reader must write back
to ask is not brief. It costs everyone more.

"Please send me the signed form by five today." You could cut "me",
since the reader knows who is asking.

But cut it to "Send form." and the deadline is gone, the word "signed"
is gone, and the please is gone. The reader will either guess or write
back.

```figure
(still (text 30 50 "Please send me the signed form" 'small))
(still (text 30 68 "by 5 today." 'small))
(if (>= (said) 1)
  (begin
    (text 30 100 "Please send the signed form" 'small)
    (text 30 118 "by 5 today." 'small)))
(if (>= (said) 2)
  (begin
    (text 30 150 "Send form." 'small 'bold)
    (text 290 150 "too far" 'right 'small 'bold)
    (text 160 190 "by when? signed? please?" 'centre 'small)))
```

---

## A notice, slowly

Here is a made-up notice from a firm called Pimblewick and Zook: "Please
be advised that, due to the fact that the lift is being repaired, staff
should basically use the stairs at this point in time." That is
twenty-five words.

"Please be advised that" says only that a message is coming. It goes.

"Due to the fact that" becomes "because". "Basically" adds nothing the
reader can use. And "at this point in time" here means "for now".

What is left: "Because the lift is being repaired, staff should use the
stairs for now." Thirteen words, and nothing lost.

Cutting shows something else, too. Now that the sentence is plain, a
gap stands out: for how long? The notice should say.

```figure
(if (< (said) 3)
  (begin
    (text 30 36 "Please be advised that, due to the" 'small)
    (text 30 54 "fact that the lift is being repaired," 'small)
    (text 30 72 "staff should basically use the" 'small)
    (text 30 90 "stairs at this point in time." 'small)
    (text 290 120 "25" 'right 'body 'bold)))
(if (= (said) 1) (text 30 160 "please be advised that: cut" 'small))
(if (= (said) 2)
  (begin
    (text 30 150 "due to the fact that: because" 'small)
    (text 30 170 "basically: cut" 'small)
    (text 30 190 "at this point in time: for now" 'small)))
(if (>= (said) 3)
  (begin
    (text 30 60 "Because the lift is being" 'small 'bold)
    (text 30 78 "repaired, staff should use" 'small 'bold)
    (text 30 96 "the stairs for now." 'small 'bold)
    (text 290 110 "13" 'right 'body 'bold)))
(if (>= (said) 4) (text 160 170 "for how long?" 'centre 'body 'bold))
```

---

## The habit

So, when you reread something you wrote, go word by word and ask: does
this word do any work?

If it does, keep it. If it does not, cut it, and the words that matter
will stand out.

Next, you will cut some sentences yourself, and count what you saved.

```figure
(still (text 160 80 "Does this word" 'centre 'big 'bold))
(still (text 160 106 "do any work?" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 100 160 "yes: keep" 'centre 'body)
    (text 220 160 "no: cut" 'centre 'body)))
```
