# Plain words

```lesson
(objective "Swap long or special words for plain ones, and explain jargon the reader may not know.")
(minutes 20)
(keywords "plain language" "jargon")
```

You can choose words every reader knows, and explain the special words
you cannot avoid.

**Plain language** is writing that its readers can understand the
first time they read it: common words, short sentences, and a clear
order. It is not childish. It is writing that respects the reader's
time.

In the US, the Plain Writing Act of 2010 requires federal agencies to
use clear writing that the public can understand in the documents
they write for it, and the *Federal Plain Language Guidelines* show
how.

```check
(choice
  (ask "What makes writing plain language?")
  (right "Its readers understand it the first time they read it")
  (wrong "It uses only words of one syllable"
    "Plain language uses common words, but a word like \"tomorrow\" is plain and has 3 syllables. The test is whether the reader understands it at once.")
  (wrong "It leaves out all the details"
    "Plain language keeps the details the reader needs. It says them in words the reader knows.")
  (hint "The test is about the reader, not the words alone."))
```

```sources
(source "Plain Writing Act of 2010, Public Law 111-274 (United States)")
(source "Federal Plain Language Guidelines, plainlanguage.gov (US Plain Language Action and Information Network)")
```

---

## Short words for long ones

Many long words have a short, common word that means the same. The
short word is quicker to read and harder to misread.

| Long | Plain |
|---|---|
| utilize | use |
| commence | start |
| purchase | buy |
| approximately | about |
| facilitate | help |
| sufficient | enough |

Long words do not make writing sound smarter. They make it slower.

```check
(choice
  (ask "Which made-up sentence is in plain language?")
  (right "\"Please use the side door until Friday.\"")
  (wrong "\"Please utilize the side door until Friday.\""
    "\"Utilize\" means \"use\", but it is longer and less common. The plain word says the same thing faster.")
  (wrong "\"Personnel are requested to utilize the lateral entrance until Friday.\""
    "Every long word here has a plain one: staff, please, use, side door. The meaning is the same, but harder to get.")
  (hint "Which one could any reader read at once?"))
```

---

## Jargon

**Jargon** is the special words of a trade or a workplace, which
people inside it know and people outside it often do not. To a
builder, a "joist" is plain; to a customer it may be a mystery.

Jargon is fine when every reader knows it: it is short and exact.
When some readers may not know it, swap it for plain words, or explain
it the first time you use it.

```check
(choice
  (ask "A made-up shop worker writes to a customer: \"Your item is OOS; we'll ship once we get the restock.\" What is the problem?")
  (right "\"OOS\" is jargon the customer may not know; write \"out of stock\"")
  (wrong "It is too short"
    "Short is fine. The trouble is a letter code the customer may never have seen.")
  (wrong "\"Ship\" is jargon"
    "Most customers know \"ship\" means \"send\". \"OOS\" is the word only the staff use.")
  (hint "Which word would only the staff know?"))
```

---

## Short forms

Abbreviations (short forms, such as "ETA" for "estimated time of
arrival", made from the first letters) are often jargon too.
If a reader may not know one, write it out in full the first time,
with the short form after it in parentheses. Then use the short form.

- "The new point-of-sale (POS) system starts Monday. The POS ..."

Or simply write it out each time, if it is used only once or twice.

```check
(choice
  (ask "A made-up email to new employees uses \"HR\" for the first time. Which is best?")
  (right "\"Human Resources (HR) will send you a form.\"")
  (wrong "\"HR will send you a form.\""
    "Many people know HR, but a new employee may not. Writing it out once costs 2 words and leaves no one guessing.")
  (wrong "\"H.R. will send you a form.\""
    "Dots do not explain what the letters stand for. Write it out the first time.")
  (hint "What do the letters stand for?"))
```

---

## Worked example

```example
(example
  (problem "This is made up. Make plain: \"Kindly commence utilization of the new forms approximately one week from today.\"")
  (step "Swap the long words: commence = start, utilization = using, approximately = about.")
  (step "\"Kindly\" can be \"please\": it is the common word.")
  (step "Read it again as a new reader would.")
  (answer "\"Please start using the new forms in about a week.\""))
```

```example
(example
  (problem "This is made up. A plumber writes to a customer: \"The P-trap under your sink is cracked.\"")
  (step "\"P-trap\" is jargon: plumbers know it, many customers do not.")
  (step (choice (ask "What is the best fix?")
    (right "Explain it: \"The curved pipe under your sink (the P-trap) is cracked.\"")
    (wrong "Leave it: the customer can look it up"
      "The customer should not need to look anything up to understand their own repair. Explain it in a few words.")))
  (answer "\"The curved pipe under your sink (the P-trap) is cracked.\""))
```

---

## Practice

```check
(choice
  (ask "What is the plain word for \"sufficient\"?")
  (right "Enough")
  (wrong "Sufficiently"
    "That is the same long word with an ending. The plain word is \"enough\".")
  (wrong "Several"
    "\"Several\" means a few. \"Sufficient\" means as much as is needed: \"enough\".")
  (hint "\"We have ___ chairs for everyone.\""))
```

---

```check
(choice
  (ask "When is jargon fine to use?")
  (right "When every reader knows it")
  (wrong "Never: always use plain words"
    "Among people who all know it, jargon is short and exact. It is a problem only when some readers do not know it.")
  (wrong "Whenever it sounds more expert"
    "Sounding expert does not help a reader who cannot follow. Use it only when every reader knows it.")
  (hint "Think about who reads it."))
```

---

```check
(choice
  (ask "Which made-up line is plainest for a customer?")
  (right "\"We will call you about 2 days before we come.\"")
  (wrong "\"We will facilitate contact approximately 48 hours prior to arrival.\""
    "Every long word has a plain one: call, about, before. The plain version says the same thing.")
  (wrong "\"Our CSR will reach out ahead of the ETA.\""
    "\"CSR\" and \"ETA\" are jargon the customer may not know. Say who calls and when.")
  (hint "Which one could any customer read at once?"))
```

So: use the common word, and explain jargon or swap it out when your
reader may not know it.
