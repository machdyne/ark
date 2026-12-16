# Names, numbers and a checklist

```lesson
(objective "Check names, numbers, dates, links and attachments against their source before sending, with a short checklist.")
(minutes 20)
(keywords "checklist")
```

You can catch the small mistakes that cost the most: a wrong name, a
wrong number, a missing file.

## Check against the source

Some mistakes matter more than others. A typo in a word is a small
slip. A wrong price, a wrong date or a misspelled name can cost money,
time or goodwill.

Reading aloud will not find these: a wrong number sounds just as good
as a right one. Check each one **against its source**: the price list,
the calendar, the person's own email. Not against your memory.

```check
(choice
  (ask "Omar writes a made-up quote to a customer: \"The price is \\$1,530.\" How should he check it?")
  (right "Compare it, digit by digit, with the price on the price list")
  (wrong "Read it aloud to hear if it sounds right"
    "\\$1,350 and \\$1,530 both sound like fine prices. Only the price list can tell him which is right.")
  (wrong "Trust his memory: he typed it a minute ago"
    "Swapped digits are easy to type and hard to see. Check against the source, not memory.")
  (hint "Where did the number come from in the first place?"))
```

---

## Numbers that add up

When a message has a total, add up the parts again yourself. When it
says "3 options", count that there are 3. A reader who finds one wrong
number may not trust the others.

```check
(number
  (ask "A made-up order lists a lamp at \\$12, a bulb at \\$8 and a shade at \\$15, with \"Total: \\$34\". What should the total be, in dollars?")
  (answer 35)
  (from "12+8+15")
  (true "12 + 8 + 15 = 35")
  (wrong-if 34 "That is the total the order gives. Add the parts again: 12 + 8 + 15.")
  (hint "Add the 3 prices.")
  (hint "12 + 8 = 20. Then add 15."))
```

---

## Names and dates

- **Names:** copy a person's name from something they wrote, such as
  their email. People notice when their name is misspelled.
- **Dates:** when you give a day and a date, such as "Tuesday, June
  9", check both on a calendar. If they do not match, the reader
  cannot tell which one you meant.

```check
(choice
  (ask "A made-up email says \"See you on Monday, June 9\". The calendar shows June 9 is a Tuesday. What is the problem?")
  (right "The reader cannot tell whether you mean Monday or June 9")
  (wrong "No problem: the reader will work it out"
    "They may guess wrong, and come on the wrong day. Check both against the calendar before sending.")
  (wrong "Only that it should say \"Tuesday\""
    "Maybe, or maybe the date is wrong and Monday, June 8 was meant. Only you know: check, and fix whichever is wrong.")
  (hint "Which day will the reader come?"))
```

---

## Links, files and who it goes to

Before you press Send, check:

- **Attachments:** if you write "attached", is the file attached, and
  is it the right file? One habit that helps: attach the file first,
  then write.
- **Links:** click each link to see that it opens the right page.
- **Who gets it:** the right person in "To"; "Reply all" only when
  everyone needs your reply.

```check
(choice
  (ask "Kim writes \"Please see the attached plan\" in a made-up email. What should she do before sending?")
  (right "Check that the plan is attached, and that it is the right version")
  (wrong "Nothing: she wrote that it is attached"
    "Writing \"attached\" does not attach anything. A missing file means a second email, and a delay.")
  (wrong "Add the plan after sending, in a second email"
    "That works, but it is the mistake this check prevents. Attach it before you send.")
  (hint "Saying it is attached is not the same as attaching it."))
```

---

## A checklist

You will not remember every check every time. A **checklist** is a
short list of things to check, which you go through one by one and
tick off. Airline pilots go through checklists before a flight for
this reason: memory slips, a list does not.

A checklist for an email might be:

1. The main point is first, and the ask is clear.
2. Names, numbers and dates match their source.
3. The attachment is there; the links work.
4. It goes to the right people.
5. I have read it once more, slowly.

```check
(choice
  (ask "Why use a checklist, rather than just remembering the checks?")
  (right "Memory slips, most of all when you are busy; a list does not")
  (wrong "It makes the email longer"
    "The checklist is for you, not the reader. It is not sent.")
  (wrong "It replaces proofreading"
    "A checklist includes proofreading as one of its items. It makes sure no check is forgotten.")
  (hint "When are you most likely to forget a step?"))
```

---

## Worked example

```example
(example
  (problem "This is made up. Check this email before it goes: \"Hi Dana, the training is on Wednesday, March 4 at 10. The cost is \\$40 a person, so \\$100 for the 3 of us. The plan is attached.\" The calendar shows March 4 is a Wednesday.")
  (step "Day and date: Wednesday, March 4 matches the calendar.")
  (step "The numbers: \\$40 a person for 3 people is \\$120, not \\$100. Fix the total.")
  (step "The attachment: open the email's attachments and check that the plan is there.")
  (answer "Change \\$100 to \\$120, and attach the plan if it is missing."))
```

```example
(example
  (problem "This is made up. Lee is about to reply to an email sent to 40 people, to tell only the sender that he can come.")
  (step "Who needs the reply? Only the sender.")
  (step (choice (ask "Which button should Lee use?")
    (right "Reply, to the sender only")
    (wrong "Reply all"
      "Then 39 people who do not need it get Lee's answer. Reply all is for when everyone needs to read it.")))
  (answer "Reply, to the sender only."))
```

---

## Practice

```check
(number
  (ask "A made-up invoice is for 4 boxes of paper at \\$9 each. What should its total be, in dollars?")
  (answer 36)
  (from "4*9")
  (true "4 * 9 = 36")
  (wrong-if 13 "That adds 4 and 9. There are 4 boxes at \\$9 each, so multiply: 4 times 9.")
  (hint "4 boxes, each \\$9."))
```

---

```check
(choice
  (ask "Which made-up mistake is a checklist most likely to stop?")
  (right "Sending an email that says \"attached\" with no file")
  (wrong "Choosing a weak word in a sentence"
    "That is a question of style, which you fix while writing. A checklist catches the steps you forget: like attaching the file.")
  (wrong "Choosing the wrong purpose for the email"
    "You choose the purpose before you write. A checklist is for the last checks before Send, the steps that are easy to forget.")
  (hint "Which mistake comes from forgetting a step?"))
```

---

```try
(try (app "text")
  (task "Open text with the button below, or from the dock. Press Ctrl+N and type your own short checklist for sending an email: 3 to 5 lines. Press Ctrl+S, type the name checklist.txt and press Enter. Then come back to this lesson.")
  (check (text
    (ask "What name did you save your checklist under?")
    (accept "checklist.txt")
    (accept "checklist")
    (hint "The task gave the name: checklist, then .txt."))))
```

So: check names, numbers, dates, links and files against their
sources, and use a short checklist so that nothing is forgotten.

# Lecture

## Small slips, big costs

Not all mistakes are equal. A typo in a word is a small slip. Most
readers see what you meant and read on.

But a wrong price, a wrong date or a misspelled name is different. It
can cost money, a wasted trip, or a customer's goodwill.

This lesson is about those mistakes: the small ones that cost the
most.

```figure
(still
  (text 80 60 "recieve" 'centre 'body)
  (text 80 86 "small slip" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 230 60 "price" 'centre 'body 'bold)
    (text 230 86 "date" 'centre 'body 'bold)
    (text 230 112 "name" 'centre 'body 'bold)
    (text 230 140 "costly" 'centre 'small)))
(if (>= (said) 2) (text 160 196 "check these most" 'centre 'small 'bold))
```

---

## Reading aloud will not find them

Leon writes a made-up quote to a customer: the price is two thousand
four hundred and ten dollars.

Read it aloud, and it sounds fine. But so would two thousand one
hundred and forty. A wrong number sounds just as good as a right one.

The only way to know is to check it against its source. Here, the
price list. Digit by digit. Not against your memory of typing it a
minute ago.

```figure
(still (text 160 60 "Quote: 2,410" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 100 "or 2,140?" 'centre 'body)
    (text 160 122 "both sound fine" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (frame 70 146 180 46 'ink 1.5)
    (text 160 166 "price list" 'centre 'small)
    (text 160 184 "2,140" 'centre 'small 'bold)))
```

---

## Numbers that add up

When a message has a total, add up the parts again yourself.

A made-up order lists paint at eighteen dollars, brushes at nine, and
tape at six. Total: thirty-four.

Add it again. Eighteen and nine is twenty-seven. And six is
thirty-three, not thirty-four.

It is only one dollar. But a reader who finds one wrong number may not
trust the others.

```figure
(still (text 160 36 "the order" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 100 70 "paint" 'small) (text 220 70 "18" 'small 'right)
    (text 100 92 "brushes" 'small) (text 220 92 "9" 'small 'right)
    (text 100 114 "tape" 'small) (text 220 114 "6" 'small 'right)
    (line 100 124 224 124 'ink 1)
    (text 100 144 "total" 'small 'bold)))
(if (= (said) 1) (text 220 144 "34" 'small 'right 'bold))
(if (>= (said) 2)
  (begin
    (text 220 144 "33" 'small 'right 'bold)
    (text 160 176 "18 + 9 + 6 = 33" 'centre 'small)))
(if (>= (said) 3) (text 160 204 "one wrong number, less trust" 'centre 'small))
```

---

## Names

People notice when their name is spelled wrong. It tells them you did
not take much care.

So copy a person's name from something they wrote themselves, such as
the end of their email. Do not type it from memory.

Katrin, Catrin and Katrine are three different names. Only the
person's own email shows which one is theirs.

```figure
(if (>= (said) 1)
  (begin
    (frame 60 40 200 70 'ink 1)
    (text 76 64 "... thanks, see you then." 'small)
    (text 76 90 "Katrin Mollberg" 'small 'bold)
    (text 160 130 "copy it from here" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 70 180 "Katrin" 'centre 'body 'bold)
    (text 160 180 "Catrin" 'centre 'body)
    (text 250 180 "Katrine" 'centre 'body)))
```

---

## Dates

When you give a day and a date, such as "Thursday, the fourteenth",
check both on a calendar.

If they do not match, the reader cannot tell which one you meant. Do
you mean Thursday? Or the fourteenth, which is really a Friday?

Some will come on one day, some on the other. Only you know which is
right, so check before you send.

```figure
(still
  (text 160 40 "made-up month" 'centre 'small)
  (text 70 64 "M" 'centre 'small) (text 100 64 "T" 'centre 'small)
  (text 130 64 "W" 'centre 'small) (text 160 64 "T" 'centre 'small 'bold)
  (text 190 64 "F" 'centre 'small) (text 220 64 "S" 'centre 'small)
  (text 250 64 "S" 'centre 'small)
  (grid 55 70 7 3 30 'ink))
(text 160 205 "Thursday the 14th?" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (rect 176 101 28 28 'grey)
    (text 190 120 "14" 'centre 'small 'bold)
    (text 190 180 "a Friday" 'centre 'small)))
```

---

## Files, links and who gets it

Three more things to check before you press Send.

Attachments. If you write "attached", is the file there, and is it the
right version? One habit helps: attach the file first, then write.

Links. Click each one, and see that it opens the right page.

And who gets it. The right person in "To". "Reply all" only when
everyone needs your answer.

```figure
(if (>= (said) 1) (wr-block 30 50 260 40 "attached? right version?" 'grey))
(if (>= (said) 2) (wr-block 30 102 260 40 "links open the right page" 'grey))
(if (>= (said) 3) (wr-block 30 154 260 40 "right people; reply all if needed" 'grey))
```

---

## A checklist

You will not remember every check every time, least of all when you
are busy. So write them down.

A checklist is a short list of things to check, which you go through
one by one, and tick off. Airline pilots use checklists before a
flight for this reason: memory slips, a list does not.

Here is one for an email. The main point is first and the ask is
clear. Names, numbers and dates match their source. The file is
attached and the links work. It goes to the right people. And you
have read it once more, slowly.

```figure
(define (item y words on)
  (begin
    (frame 30 (- y 12) 14 14 'ink 1)
    (if on (begin (line 32 (- y 5) 36 y 'ink 2) (line 36 y 43 (- y 11) 'ink 2)))
    (text 54 y words 'small)))
(if (>= (said) 2)
  (begin
    (item 60 "main point first, clear ask" #t)
    (item 90 "names, numbers, dates checked" #t)
    (item 120 "file attached, links work" #t)
    (item 150 "the right people" #t)
    (item 180 "read once more, slowly" #t)))
(if (< (said) 2) (text 160 110 "memory slips; a list does not" 'centre 'small 'bold))
```

---

## One example, slowly

Here is a made-up email to check. "Hi Joel, the first aid course is on
Tuesday the seventh, at nine. It costs fifty-five dollars a person, so
one hundred and fifty for the three of us. The booking form is
attached." The calendar shows the seventh is a Tuesday.

First, the day and date. Tuesday the seventh matches the calendar.
Good.

Second, the numbers. Fifty-five times three is one hundred and
sixty-five, not one hundred and fifty. Fix the total.

Third, the attachment. Look at the email itself, and check the form is
really there.

```figure
(text 30 40 "Course: Tuesday the 7th, at 9" 'small)
(text 30 60 "55 a person, 3 of us: 150" 'small)
(text 30 80 "The booking form is attached." 'small)
(if (>= (said) 1) (text 30 120 "day and date: match" 'small))
(if (>= (said) 2)
  (begin
    (text 30 144 "55 x 3 = 165, not 150" 'small 'bold)
    (frame 24 48 200 17 'ink 1.5)))
(if (>= (said) 3) (text 30 168 "the form: is it there?" 'small))
```

---

## In short

The mistakes that cost the most are names, numbers, dates, links and
files.

Check each one against its source, not your memory. And use a short
checklist, so nothing is forgotten when you are in a hurry.

Next, you will check some made-up totals and emails yourself.

```figure
(still
  (text 160 70 "names  numbers  dates" 'centre 'body 'bold)
  (text 160 96 "links  files" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 140 "check against the source" 'centre 'body)
    (text 160 166 "use a checklist" 'centre 'body)))
```
