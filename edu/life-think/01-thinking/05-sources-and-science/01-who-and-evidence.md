# Who says so, and how do they know?

```lesson
(objective "Ask who made a source, why, and what evidence it gives.")
(minutes 20)
(keywords "source (of information)")
```

You can judge a claim by asking where it comes from and what backs it
up.

A **source** is where a piece of information comes from: a book, a
news report, a website, a video, a person. Before you trust a claim,
ask 3 questions about its source:

1. **Who** made it? Do they know the subject?
2. **Why** did they make it? To inform, to sell, to persuade, to
   entertain?
3. **What evidence** do they give? **Evidence** is anything that
   supports a claim and that others can check: measurements, records,
   data, documents.

```check
(choice
  (ask "A made-up page says a juicer \"makes you healthier\". It is on the juicer maker's own site. Which question matters most here?")
  (right "Why did they make it: they want to sell juicers")
  (wrong "Who made it: it is the maker, so it must be accurate"
    "The maker knows its juicer, but it also gains if you buy one. That gives it a reason to make the claim either way.")
  (wrong "No question: a website would not say it unless it were true"
    "Websites can say almost anything. Ask who made it, why, and with what evidence.")
  (hint "What does the maker want you to do?"))
```

---

## Evidence or just a claim?

Saying something firmly is not evidence. "Experts agree" without
naming any experts is not evidence. "I read it somewhere" is not
evidence.

Good evidence can be checked: "The town's records show the bridge was
built in 1910" points you to where you can look.

```check
(choice
  (ask "Which statement gives evidence you could check?")
  (right "\"The school's own attendance records for March show 92% attendance.\"")
  (wrong "\"Everyone knows attendance is great this year.\""
    "\"Everyone knows\" is an appeal to popularity, not evidence. Nothing here can be checked.")
  (wrong "\"Trust me, attendance has never been better.\""
    "\"Trust me\" asks for belief without giving anything to check.")
  (hint "Which one tells you where to look?"))
```

---

## Worked example

```example
(example
  (problem "A made-up video says a new phone \"lasts 3 days on one charge\". It was made by a well-known reviewer who bought the phone, and shows the phone being used over 3 days with the battery level on screen. Judge the source.")
  (step "Who: a reviewer who tests phones, so knows the subject.")
  (step "Why: to inform viewers; the reviewer bought the phone, so was not given it to praise.")
  (step "Evidence: the test is shown and could be repeated.")
  (answer "A fairly strong source; still, one test of one phone is a small amount of evidence."))
```

```example
(example
  (problem "A post says a cafe \"is closing next week\", with no name and no link. Judge it.")
  (step "Who: unknown. Why: unknown.")
  (step (choice (ask "What evidence does it give?")
    (right "None that can be checked")
    (wrong "Enough: it is very specific" "Being specific is not evidence. Nothing tells you where to check.")))
  (answer "Weak: check with the cafe itself before you believe or share it."))
```

---

## Practice

```check
(choice
  (ask "Which source is likely the most reliable on how long to cook a chicken safely?")
  (right "A government food-safety agency's page")
  (wrong "A post by someone with many followers"
    "Many followers is popularity, not expertise. A food-safety agency has experts and checks its advice.")
  (wrong "An advert for an oven"
    "An advert's goal is to sell. It may be right, but a food-safety agency has no product to sell you.")
  (hint "Who are the experts, with nothing to sell?"))
```

---

```check
(choice
  (ask "A made-up news story says \"Sources say the stadium will close.\" What is the weakness?")
  (right "It does not say who the sources are or what evidence they have")
  (wrong "It is from the news, so it is reliable"
    "News stories vary. Unnamed sources give you no way to judge who knows what.")
  (wrong "Stadiums never close"
    "That is a claim of your own, not a judgment of the source. The problem is that you cannot check the story.")
  (hint "Can you tell who said it?"))
```

So: ask who made a source, why, and what evidence you could check.

# Lecture

## Where did that come from?

A message pops up on your phone: "Drinking Zorbo Fizz before a test makes
you score higher." Zorbo Fizz is a made-up drink, but messages like this
are real and everywhere.

Should you believe it? You cannot test every claim yourself. Nobody
can.

What you can do is ask about where it came from. Three questions do
most of the work: who made it, why they made it, and what evidence
they give.

```figure
(still (frame 30 34 260 40 'ink 1))
(text 160 58 "Zorbo Fizz: you score higher" 'centre 'small)
(if (>= (said) 1) (text 160 100 "test it yourself? not always" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 140 "Who?" 'centre 'body 'bold)
    (text 160 168 "Why?" 'centre 'body 'bold)
    (text 160 196 "What evidence?" 'centre 'body 'bold)))
```

---

## Who made it?

A source is where a piece of information comes from: a book, a news
report, a website, a video, a person.

The first question is who made it, and whether they know the subject.
A food-safety agency knows about cooking chicken safely. A doctor
knows about medicine. A famous singer may not.

Watch out for popularity. A post with a million likes is popular, not
expert. Many followers tells you many people watch. It does not tell
you the person is right.

```figure
(still (text 160 36 "Who?" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 40 90 "food-safety agency" 'small)
    (text 280 90 "knows" 'right 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 40 130 "a million likes" 'small)
    (text 280 130 "popular" 'right 'small)
    (text 160 185 "popular is not expert" 'centre 'small 'bold)))
```

---

## Why did they make it?

The second question is why. People make things to inform, to sell, to
persuade or to entertain.

A page says a juicer "makes you healthier". It is on the juicer maker's
own website. The maker knows its juicer. But it also gains if you buy
one.

That does not make the claim false. It means the maker would say it
either way, true or not. So the claim needs evidence from somewhere
else.

```figure
(still (text 160 36 "Why?" 'centre 'big 'bold))
(text 50 76 "inform" 'small)
(text 130 76 "sell" 'small)
(text 180 76 "persuade" 'small)
(text 50 96 "entertain" 'small)
(if (>= (said) 1)
  (begin
    (frame 40 120 240 34 'ink 1)
    (text 160 142 "juicer site: healthier!" 'centre 'small)))
(if (>= (said) 2) (text 160 190 "would say it either way" 'centre 'small 'bold))
```

---

## What counts as evidence

The third question is the most important. Evidence is anything that
supports a claim and that other people can check: measurements,
records, data, documents.

Many things sound like evidence but are not. Saying something firmly
is not evidence. "Trust me" is not evidence. "I read it somewhere" is
not evidence.

"Experts agree" is not evidence either, unless it names the experts.
Without names, you have no way to check.

```figure
(still (text 160 36 "evidence: can be checked" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 60 90 "\"Trust me.\"" 'small)
    (text 60 115 "\"I read it somewhere.\"" 'small)))
(if (>= (said) 2) (text 60 140 "\"Experts agree.\"" 'small))
(if (>= (said) 1) (text 160 190 "nothing to check" 'centre 'small 'bold))
```

---

## Where to look

Good evidence points you to where you can look. "The town's records
show the bridge was built in 1910." You could go to the records and
see.

"The school's attendance records for March show ninety-two percent."
Again, there is a place to check.

Compare that with "Everyone knows attendance is great this year". It
sounds sure. But nothing in it tells you where to look.

```figure
(still (text 160 36 "points to a place" 'centre 'small 'bold))
(text 40 80 "town records: 1910" 'small)
(if (>= (said) 1) (text 40 110 "March records: 92%" 'small))
(if (>= (said) 2)
  (begin
    (text 40 160 "\"Everyone knows ...\"" 'small)
    (text 280 160 "where?" 'right 'small 'bold)))
```

---

## A phone review, slowly

A made-up video says a new phone lasts three days on one charge. Let's
judge it with the three questions.

Who: a reviewer who tests phones for a living. So they know the
subject.

Why: to inform viewers. The reviewer bought the phone, so they were not
given it in return for praise.

Evidence: the video shows the phone used over three days, with the
battery level on screen. Anyone could repeat the test.

So it is a fairly strong source. But it is still one test of one
phone. Strong, but not the last word.

```figure
(still (text 160 30 "\"3 days on one charge\"" 'centre 'small 'bold))
(if (>= (said) 1) (text 40 70 "Who: tests phones" 'small))
(if (>= (said) 2) (text 40 100 "Why: inform; bought it" 'small))
(if (>= (said) 3) (text 40 130 "Evidence: shown, repeatable" 'small))
(if (>= (said) 4)
  (begin
    (text 160 175 "fairly strong" 'centre 'small 'bold)
    (text 160 195 "but one test, one phone" 'centre 'small)))
```

---

## A post with no name

Now a post: "The corner cafe is closing next week." No name, no link.

Who? Unknown. Why? Unknown. Evidence? None you can check.

It is very specific: a cafe, a week. That can make it feel true. But
being specific is not evidence.

News reports can have the same gap. "Sources say the stadium will
close" does not tell you who the sources are or what they know.

Before you believe a post like this, or share it, check with the cafe
itself.

```figure
(still (frame 30 34 260 40 'ink 1))
(text 160 58 "cafe closing next week" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 60 100 "Who? ?" 'small)
    (text 60 120 "Why? ?" 'small)
    (text 60 140 "Evidence? none" 'small)))
(if (>= (said) 3) (text 160 175 "\"sources say\": who?" 'centre 'small))
(if (>= (said) 4) (text 160 205 "check before you share" 'centre 'small 'bold))
```

---

## Weighing, not sorting

No source is perfect, and few are worthless. The three questions do
not sort sources into true and false. They help you decide how much
weight to give each one.

A food-safety agency, with experts and nothing to sell, gets a lot of
weight. An oven advert might be right, but it is there to sell ovens.

And when a claim matters to you, look for a second source that does
not depend on the first.

Next, you will judge some sources yourself.

```figure
(still (poly '(160 150 150 170 170 170) 'ink))
(text 160 40 "how much weight?" 'centre 'small 'bold)
(if (< (said) 1) (line 60 150 260 150 'ink 1.5))
(if (>= (said) 1)
  (begin
    (line 60 162 260 138 'ink 1.5)
    (rect 70 117 60 40 'grey)
    (frame 70 117 60 40 'ink 1)
    (text 100 107 "agency" 'centre 'small)
    (rect 200 123 40 20 'grey)
    (frame 200 123 40 20 'ink 1)
    (text 220 113 "advert" 'centre 'small)))
(if (>= (said) 2) (text 160 205 "find a second source" 'centre 'small 'bold))
```
