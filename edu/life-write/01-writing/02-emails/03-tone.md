# Tone

```lesson
(objective "Choose a polite, direct tone, and spot words that sound rude or unsure in writing.")
(minutes 20)
(keywords "tone (of writing)")
```

You can write emails that sound polite and sure, and spot the words
that make them sound rude or timid.

The **tone** of a piece of writing is how it sounds to the reader:
friendly or cold, calm or angry, sure or unsure. Tone comes from the
words you choose.

When you speak, your face and voice show what you mean. In writing,
the reader has only the words. So a short line you meant as quick can
read as cold or cross.

```check
(choice
  (ask "Dana writes \"Fine.\" in reply to a made-up change of plan. She means \"OK, no problem\". Why might her coworker read it differently?")
  (right "Without her voice or face, one short word can sound cross")
  (wrong "\"Fine\" is a rude word"
    "\"Fine\" is not rude in itself. Spoken with a smile it is friendly. In writing, the reader has to guess the tone.")
  (wrong "Emails should always be long"
    "Short emails are often best. The trouble is a single word that can be read two ways.")
  (hint "What does the reader not have when they read an email?"))
```

---

## Polite and direct

The tone that works at work is usually **polite and direct**: say
please and thank you, and say plainly what you need.

- Too blunt: "Send me the file by 3 today."
- Polite and direct: "Please send me the file by 3 today. Thank you!"

Being direct is not being rude. The reader is glad to know exactly
what you need.

```check
(choice
  (ask "Which made-up line is polite and direct?")
  (right "\"Could you please fix the price on the website by noon? Thanks.\"")
  (wrong "\"Fix the price on the website.\""
    "This is direct, but with no please and no time it reads as an order. Add please, and when.")
  (wrong "\"I'm so sorry, I know you're busy, but I wondered if possibly the price could maybe be looked at?\""
    "This is polite, but the ask is lost in sorrys and maybes. The reader may not see what you need, or by when.")
  (hint "Look for please, and a plain request with a time."))
```

---

## What reads as rude

Some things sound harsher in writing than you mean:

- WORDS IN CAPITAL LETTERS read as shouting.
- Many exclamation marks!!! read as angry or excited.
- "As I already said" or "As per my last email" read as cross, as if
  the reader should have known.

If you need to repeat something, just repeat it plainly: "The meeting
is at 3, in Room 2."

```check
(choice
  (ask "Lee is asked a question he already answered. Which made-up reply keeps a good tone?")
  (right "\"The deadline is Friday at 5. I've put it in the shared calendar too.\"")
  (wrong "\"AS I SAID, THE DEADLINE IS FRIDAY.\""
    "Capital letters read as shouting. The coworker will feel told off, and may not ask the next time they are unsure.")
  (wrong "\"As I already said in my last email, it's Friday.\""
    "This points out that they missed it, which reads as cross. Give the answer plainly; it costs nothing.")
  (hint "Which one simply answers the question?"))
```

---

## Not too unsure

The opposite mistake is to sound unsure. Words like "just", "maybe",
"sorry to bother you", "I might be wrong but" make a clear point sound
weak. One may be fine; a pile of them hides what you need.

- Unsure: "Sorry, I just wondered if maybe we could perhaps meet on Monday at 10 to plan the move?"
- Sure: "Can we meet on Monday at 10 to plan the move?"

```check
(choice
  (ask "Which made-up line sounds sure without being rude?")
  (right "\"I suggest we order the parts today, so they arrive before the job.\"")
  (wrong "\"I'm probably wrong, but maybe we could possibly think about ordering the parts?\""
    "Three unsure words in one line make a good idea sound like a guess. Say it plainly, with its reason.")
  (wrong "\"Order the parts today, obviously.\""
    "\"Obviously\" suggests the reader should have seen it, which reads as rude. Give the reason instead.")
  (hint "Which one gives a plain suggestion and a reason?"))
```

---

## Match the reader

Fit the tone to the reader. With a customer, or someone you have not
written to before, be more formal: a greeting with their name, full
sentences, no slang. With a coworker you know well, you can be more
relaxed. Either way, stay polite and clear.

If an email makes you angry, wait before you reply. Write a draft, and
read it again later before you send it.

```check
(choice
  (ask "A made-up customer you have never met writes to ask when their order will arrive. Which opening fits?")
  (right "\"Dear Ms. Park, thank you for your message. Your order will arrive on Thursday.\"")
  (wrong "\"hey! it'll come thurs :)\""
    "This might suit a friend, but a customer you have not met expects a more formal tone, with capital letters and full words.")
  (wrong "\"To whom it may concern: in reference to the aforementioned order ...\""
    "This is formal, but stiff and long. You know the customer's name, and the answer can come at once.")
  (hint "Polite, with their name, and the answer.")) 
```

---

## Worked example

```example
(example
  (problem "This is made up. Ana needs the stock list by tomorrow at noon, for the order on Friday. Improve the tone of her draft: \"WHY is the stock list STILL not done??? I asked for it last week.\"")
  (step "Take out the capital letters and the extra question marks: they read as shouting.")
  (step "Drop the blame, and say what you need: the stock list, and by when.")
  (step "Add please, and a reason if it helps.")
  (answer "\"Please send me the stock list by tomorrow at noon. I need it for the order on Friday.\""))
```

```example
(example
  (problem "This is made up. Kim needs the form signed by Wednesday. Improve the tone of her draft: \"So sorry to bother you!! I just wondered if maybe, if it's not too much trouble, you could possibly sign the form?\"")
  (step "Take out the extra sorrys, maybes and possiblys: they hide the ask.")
  (step (choice (ask "Which version is polite and sure?")
    (right "\"Could you please sign the form by Wednesday? Thank you.\"")
    (wrong "\"Sign the form.\""
      "Now the unsure words are gone, but so is the please. Polite and direct needs both.")))
  (answer "\"Could you please sign the form by Wednesday? Thank you.\""))
```

---

## Practice

```check
(choice
  (ask "What does a sentence in capital letters usually sound like in an email?")
  (right "Shouting")
  (wrong "Important but calm"
    "Many readers read capitals as a raised voice. To mark something as important, say so in words, or put it first.")
  (wrong "Extra polite"
    "Capital letters do not add politeness. They make the line feel louder.")
  (hint "Think of how it would sound read aloud."))
```

---

```check
(choice
  (ask "Which made-up reply to a coworker's mistake keeps a good tone?")
  (right "\"Thanks for the list. One price is out of date: the lamp is now \\$25. Could you fix it?\"")
  (wrong "\"There's a mistake. Again.\""
    "\"Again\" blames the reader, and the line does not say what the mistake is. Name it and ask for the fix.")
  (wrong "\"Sorry, I'm probably wrong, it's not a big deal, but maybe one price might be off?\""
    "The reader may not even notice there is something to fix. Be kind, but say it plainly.")
  (hint "Thank them, name the mistake, ask for the fix."))
```

---

```check
(choice
  (ask "You are angry about a made-up email from another team. What is the best thing to do?")
  (right "Write a draft, wait, and read it again calmly before you send it")
  (wrong "Reply at once, while the facts are fresh"
    "The facts will still be there later. A reply sent in anger often reads harsher than you mean, and once it is read, it cannot be taken back.")
  (wrong "Reply in capital letters so they see it matters"
    "Capital letters read as shouting, which makes the other team defend themselves instead of fixing the problem.")
  (hint "Once an email has been read, you cannot take it back."))
```

So: aim for polite and direct, leave out the shouting and the pile of
unsure words, and fit the tone to your reader.
