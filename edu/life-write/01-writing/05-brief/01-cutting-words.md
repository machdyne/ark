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
