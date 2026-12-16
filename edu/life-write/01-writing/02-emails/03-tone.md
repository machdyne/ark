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

# Lecture

## Only the words

When you talk to someone, they hear your voice and see your face. A
smile tells them a short answer is friendly.

In writing, the reader has only the words. Everything else, they have
to guess.

Here is a made-up case. Ravi's team leader moves his shift. Ravi
replies with one word: "Noted." He means "sure, no problem". His
leader reads it as "fine, if I must".

```figure
(still
  (circle 80 80 18 'grey)
  (text 80 150 "said aloud" 'centre 'small)
  (frame 190 70 100 40 'ink 1.5)
  (text 240 150 "written" 'centre 'small))
(if (>= (said) 1) (text 240 190 "no face, no voice" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (text 80 124 "Noted :)" 'centre 'small 'bold)
    (text 240 95 "Noted." 'centre 'small 'bold)))
```

---

## What tone is

The tone of a piece of writing is how it sounds to the reader.
Friendly or cold. Calm or angry. Sure or unsure.

You do not set the tone with one switch. It comes from the words you
choose, one by one.

At work, the tone that works best is usually in one place on each of
these lines: friendly, calm and sure.

```figure
(still
  (line 90 70 230 70 'grey 1)
  (line 90 120 230 120 'grey 1)
  (line 90 170 230 170 'grey 1)
  (text 82 74 "cold" 'small 'right) (text 238 74 "friendly" 'small)
  (text 82 124 "angry" 'small 'right) (text 238 124 "calm" 'small)
  (text 82 174 "unsure" 'small 'right) (text 238 174 "sure" 'small))
(if (>= (said) 2)
  (begin
    (circle 202 70 6 'ink)
    (circle 209 120 6 'ink)
    (circle 202 170 6 'ink)))
```

---

## Polite and direct

The goal is polite and direct. Say please and thank you, and say
plainly what you need.

Too blunt: "Send me the stock count by three."

Polite and direct: "Please send me the stock count by three today.
Thank you!"

Being direct is not being rude. Most readers are glad to know exactly
what you need, and by when.

```figure
(if (>= (said) 1)
  (begin
    (text 30 70 "Send me the stock count by 3." 'small)
    (text 290 92 "an order" 'small 'right)))
(if (>= (said) 2)
  (begin
    (frame 24 116 272 46 'ink 1.5)
    (text 32 134 "Please send me the stock count" 'small 'bold)
    (text 32 152 "by 3 today. Thank you!" 'small 'bold)))
(if (>= (said) 3) (text 160 200 "direct is not rude" 'centre 'small))
```

---

## What sounds like shouting

Some things sound harsher in writing than you mean.

Words in capital letters read as shouting.

A row of exclamation marks reads as angry.

And phrases like "as I already said" or "as per my last email" read as
cross. They tell the reader they should have known.

```figure
(if (>= (said) 1) (text 160 70 "THE DEADLINE IS FRIDAY." 'centre 'body 'bold))
(if (>= (said) 2) (text 160 110 "Friday!!!" 'centre 'body))
(if (>= (said) 3) (text 160 150 "As I already said, Friday." 'centre 'body))
(if (>= (said) 1) (text 160 200 "all louder than you meant" 'centre 'small))
```

---

## Just say it again

People do ask things you have already answered. It is annoying, but
pointing it out does not help.

Repeat it plainly instead. "The deadline is Friday at five. I've put
it in the shared calendar too."

It costs you nothing, and the reader will not feel told off. Next
time, they will still ask when they are unsure, instead of guessing.

```figure
(still (text 160 40 "Asked again?" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (frame 24 70 272 46 'ink 1.5)
    (text 32 88 "The deadline is Friday at 5." 'small 'bold)
    (text 32 106 "It's in the shared calendar too." 'small 'bold)))
(if (>= (said) 2) (text 160 160 "plain, calm, no blame" 'centre 'small))
```

---

## Not too unsure

The opposite mistake is to sound unsure. Words like "just", "maybe",
"sorry to bother you" and "I might be wrong, but" make a clear point
sound weak.

One of them may be fine. A pile of them hides what you need.

Listen: "Sorry, I just wondered if maybe we could perhaps meet on
Monday at ten to plan the move?" Take out the extra words, and you
get: "Can we meet on Monday at ten to plan the move?"

```figure
(if (>= (said) 2)
  (begin
    (text 30 60 "Sorry, I just wondered if maybe" 'small)
    (text 30 78 "we could perhaps meet on Monday" 'small)
    (text 30 96 "at 10 to plan the move?" 'small)
    (line 30 55 72 55 'ink 1.5)
    (line 93 55 121 55 'ink 1.5)
    (line 212 55 247 55 'ink 1.5)
    (line 93 73 142 73 'ink 1.5)
    (frame 24 130 272 46 'ink 1.5)
    (text 32 148 "Can we meet on Monday at 10" 'small 'bold)
    (text 32 166 "to plan the move?" 'small 'bold)))
(if (< (said) 2)
  (begin
    (text 160 80 "just  maybe  sorry" 'centre 'body)
    (text 160 110 "I might be wrong, but" 'centre 'body)))
```

---

## Match the reader

Fit the tone to the reader. With a customer, or someone you have
never written to, be more formal: a greeting with their name, full
sentences, no slang.

With a coworker you know well, you can relax a little. Either way,
stay polite and clear.

Too formal is a mistake too. "In reference to the aforementioned
order" is stiff and slow, when you could simply give the answer.

```figure
(still
  (text 30 50 "Dear Mr. Okafor," 'small 'bold)
  (text 30 68 "thank you for your message." 'small)
  (text 290 90 "customer" 'small 'right))
(if (>= (said) 1)
  (begin
    (text 30 124 "Hi Jen, the room's free at 2." 'small)
    (text 290 146 "coworker" 'small 'right)))
(if (>= (said) 2) (text 160 196 "the aforementioned order ..." 'centre 'small))
```

---

## When you are angry

Sometimes an email makes you angry. That is the worst moment to reply.

Write a draft if it helps. Then wait, and read it again later, calmly,
before you send it.

Once an email has been read, you cannot take it back. A few hours
rarely hurt. A sharp reply can hurt for months.

```figure
(still (frame 60 50 200 90 'ink 1.5))
(if (>= (said) 1)
  (begin
    (text 160 80 "Draft" 'centre 'body 'bold)
    (text 160 110 "not sent" 'centre 'small)))
(if (>= (said) 2) (text 160 180 "wait, read again, then send" 'centre 'small 'bold))
```

---

## One example, slowly

A made-up draft from Ines, who runs a warehouse: "WHY has nobody fixed
the door code??? I reported it TWICE."

First, take out the capitals and the extra question marks. They read
as shouting.

Second, drop the blame, and say what you need: the code for the back
door reset, by Wednesday.

Third, add please, and a reason if it helps: the early shift cannot
get in.

"Please reset the back door code by Wednesday. The early shift can't
get in."

```figure
(text 30 40 "WHY has nobody fixed the door" 'small)
(text 30 58 "code??? I reported it TWICE." 'small)
(if (>= (said) 1) (text 30 90 "no capitals, no ???" 'small))
(if (>= (said) 2) (text 30 110 "no blame; say the need" 'small))
(if (>= (said) 3) (text 30 130 "please, and a reason" 'small))
(if (>= (said) 4)
  (begin
    (frame 20 148 280 50 'ink 1.5)
    (text 30 168 "Please reset the back door code" 'small 'bold)
    (text 30 188 "by Wed. Early shift can't get in." 'small 'bold)))
```

---

## In short

In writing, the reader has only your words, so choose them with care.

Aim for polite and direct. Leave out the shouting, and leave out the
pile of unsure words.

And fit the tone to your reader.

```figure
(still (text 160 70 "polite and direct" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 120 "no shouting" 'centre 'body)
    (text 160 146 "no pile of maybes" 'centre 'body)))
(if (>= (said) 2) (text 160 190 "fit the reader" 'centre 'body 'bold))
```
