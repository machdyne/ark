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

# Lecture

## Understood the first time

Plain language is writing that its readers can understand the first
time they read it. Common words, short sentences, a clear order.

Plain does not mean childish. It does not mean leaving out details,
either. The details stay, in words the reader knows.

It is writing that respects the reader's time. They should not have to
read a line twice, or look anything up, to know what you mean.

```figure
(still
  (text 160 60 "plain language" 'centre 'big 'bold)
  (text 160 100 "understood the first time" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 140 "not childish" 'centre 'small)
    (text 160 160 "details kept" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "no second reading" 'centre 'small 'bold))
```

---

## A law about it

This is not only a matter of taste. In the United States, the Plain
Writing Act of 2010 requires federal agencies to write documents for
the public in clear language that people can understand.

The Federal Plain Language Guidelines show writers how. Much of what
follows is the same advice.

```figure
(still
  (frame 90 40 140 120 'ink 1.5)
  (text 160 80 "Plain Writing" 'centre 'small 'bold)
  (text 160 100 "Act of 2010" 'centre 'small 'bold)
  (text 160 130 "United States" 'centre 'small))
(if (>= (said) 1) (text 160 196 "clear writing for the public" 'centre 'small))
```

---

## Short words for long ones

Many long words have a short, common word that means the same.

Utilize means use. Commence means start. Purchase means buy.

Approximately means about. Facilitate means help. Sufficient means
enough.

The short word is quicker to read, and harder to misread.

```figure
(still
  (text 60 40 "long" 'small 'bold)
  (text 200 40 "plain" 'small 'bold)
  (line 40 48 280 48 'ink 1)
  (text 60 72 "utilize" 'small)
  (text 60 96 "commence" 'small)
  (text 60 120 "purchase" 'small)
  (text 60 144 "approximately" 'small)
  (text 60 168 "facilitate" 'small)
  (text 60 192 "sufficient" 'small))
(if (>= (said) 1)
  (begin
    (text 200 72 "use" 'small 'bold)
    (text 200 96 "start" 'small 'bold)
    (text 200 120 "buy" 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 200 144 "about" 'small 'bold)
    (text 200 168 "help" 'small 'bold)
    (text 200 192 "enough" 'small 'bold)))
```

---

## Not smarter, just slower

Some people use long words to sound clever or official. It does not
work that way.

Listen to this made-up notice: "Personnel are requested to utilize the
lateral entrance until Friday."

Every long word in it has a plain one. "Please use the side door until
Friday." Same meaning, half the effort, and nobody wonders what a
lateral entrance is.

```figure
(if (>= (said) 1)
  (begin
    (text 30 70 "Personnel are requested to" 'small)
    (text 30 88 "utilize the lateral entrance" 'small)
    (text 30 106 "until Friday." 'small)))
(if (>= (said) 2)
  (begin
    (frame 24 130 272 54 'ink 1.5)
    (text 36 152 "Please use the side door" 'small 'bold)
    (text 36 172 "until Friday." 'small 'bold)))
```

---

## Jargon

Jargon is the special words of a trade or a workplace. People inside
it know them. People outside often do not.

To a mechanic, "the CV boot is split" is plain and exact. To the
customer, it may mean nothing at all.

Jargon is fine when every reader knows it: among mechanics, it saves
time. When some readers may not know it, swap it for plain words, or
explain it the first time.

```figure
(still
  (line 160 40 160 170 'grey 1)
  (text 85 50 "inside" 'centre 'small 'bold)
  (text 235 50 "outside" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 85 100 "CV boot split" 'centre 'small)
    (text 85 120 "clear" 'centre 'small)
    (text 235 100 "CV boot split" 'centre 'small)
    (text 235 120 "???" 'centre 'small)))
(if (>= (said) 2) (text 160 205 "all readers know it? then fine" 'centre 'small 'bold))
```

---

## Short forms

Short forms made from first letters are often jargon too. "ETA" for
"estimated time of arrival" is one.

If a reader may not know one, write it out in full the first time,
with the short form after it in parentheses. Then use the short form.

"Every product has a stock keeping unit (SKU) number. The SKU is on the
label." If you use it only once, simply write it out.

```figure
(still (text 160 60 "ETA ?" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 110 "full words first, then (short form)" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 30 150 "stock keeping unit (SKU) ..." 'small 'bold)
    (text 30 172 "The SKU is on the label." 'small)))
```

---

## One example, slowly

A made-up line from a warehouse notice: "Kindly ensure sufficient
packaging is utilized prior to dispatch."

First, find the long words, and swap them. Sufficient is enough.
Utilized is used. Prior to is before. Dispatch is sending.

Second, "kindly ensure" is a stiff way to say "please".

Third, read it again as a new reader would. "Please use enough packing
before you send it."

```figure
(text 30 40 "Kindly ensure sufficient packaging" 'small)
(text 30 58 "is utilized prior to dispatch." 'small)
(if (>= (said) 1)
  (begin
    (text 40 90 "sufficient: enough" 'small)
    (text 40 108 "utilized: used" 'small)
    (text 180 90 "prior to: before" 'small)
    (text 180 108 "dispatch: send" 'small)))
(if (>= (said) 2) (text 40 134 "kindly ensure: please" 'small))
(if (>= (said) 3)
  (begin
    (frame 20 152 280 50 'ink 1.5)
    (text 30 172 "Please use enough packing" 'small 'bold)
    (text 30 192 "before you send it." 'small 'bold)))
```

---

## Explaining a word

Sometimes the special word is worth keeping. The reader may need it
later, to order a part or to talk to someone else.

Then explain it in a few words, the first time. A made-up bike shop
writes: "The small part that joins your back gear changer to the frame,
called the hanger, is bent."

The customer now knows what is wrong, and the word to use when they
call back.

```figure
(still
  (ring 120 140 40 'ink 2)
  (ring 120 140 6 'ink 1.5)
  (line 120 140 220 140 'grey 2))
(if (>= (said) 1)
  (begin
    (rect 128 134 14 12 'ink)
    (arrow 200 70 142 130 'ink 1.5)
    (text 200 60 "the hanger" 'small 'bold)))
(if (>= (said) 2) (text 160 205 "plain words, and the name" 'centre 'small))
```

---

## In short

Write so your reader understands the first time.

Use the common word, not the long one. And when your reader may not
know a special word, swap it out, or explain it once.

Next, you will swap some long words for plain ones yourself.

```figure
(still (text 160 70 "understood the first time" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 120 "the common word" 'centre 'body)
    (text 160 150 "jargon: swap it or explain it" 'centre 'body)))
```

```sources
(source "Plain Writing Act of 2010, Public Law 111-274 (United States)")
(source "Federal Plain Language Guidelines, plainlanguage.gov (US Plain Language Action and Information Network)")
```
