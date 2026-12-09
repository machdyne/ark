# Statistical questions

```lesson
(objective "Tell a statistical question from one with a single answer, such as \"How old are the students in my school?\" and \"How old am I?\", by whether the answers vary.")
(standards "6.SP.A.1")
(minutes 20)
(keywords "statistical question" "variability")
```

Some questions have one answer, and some have many answers that differ: you can tell them apart.

"How old am I?" has one answer. You can just look it up.

"How old are the students in my school?" has many answers. Students are 11, 12, 13 or other ages. To answer it, you collect data and describe it.

A **statistical question** is a question you answer by collecting data that you expect to vary.

```check
(choice
  (ask "Which is a statistical question?")
  (right "How many hours do the students in my class sleep on a school night?")
  (wrong "How many hours did I sleep last night?" "This has one answer, about one person on one night. Nothing varies.")
  (wrong "How many hours are in a day?" "Every day has 24 hours. The answer never varies, so no data are needed.")
  (hint "Would you expect different answers from different people?"))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.SP.A.1: recognize a statistical question as one that anticipates variability in the data related to the question and accounts for it in the answers")
```

---

## Variability

Data values that differ from each other show **variability**. A statistical question expects variability, and its answer must say how the values vary.

"How tall are the players on our team?" expects variability: players have different heights. So one height cannot answer it. You need all the heights, or a way to sum them up.

```check
(choice
  (ask "Why is \"How tall is our classroom door?\" not a statistical question?")
  (right "The door has one height, so there is no variability to describe.")
  (wrong "It is about length, not about people." "Questions about lengths can be statistical: \"How long are the pencils in this box?\" The door has only one height.")
  (wrong "Doors are all the same height." "Doors can differ. But this question asks about one door, which has one height.")
  (hint "How many answers can the question have?"))
```

---

## One answer or many?

Questions about one thing at one time usually have one answer. Questions about many things, or one thing many times, usually expect variability.

"How many minutes does it take me to walk to school each day this month?" is statistical. The same walk takes different times on different days.

```check
(choice
  (ask "Is \"What was the temperature at noon at our school each day in May?\" a statistical question?")
  (right "Yes: the temperature varies from day to day.")
  (wrong "No: it is about one place." "One place can still give many values. Each day in May gives its own noon temperature.")
  (hint "Count the answers: one, or one for each day?"))
```

---

## A worked example

```example
(example
  (problem "Change \"How many pets does Ana have?\" into a statistical question.")
  (step "Ana has one number of pets. That question has one answer.")
  (step "Ask about many people instead, whose answers will vary.")
  (answer "How many pets do the students in Ana's class have?"))
```

```check
(choice
  (ask "Which is a statistical question about books?")
  (right "How many books did each student in grade 6 read this summer?")
  (wrong "How many pages does this book have?" "One book has one number of pages. There is no variability.")
  (wrong "Who wrote this book?" "That has one answer, and it is not a number you collect from many sources.")
  (hint "Look for many people or many things."))
```

---

## Practice

```check
(choice
  (several)
  (ask "Which are statistical questions? Choose all that are right.")
  (right "How long are the songs on this album?")
  (right "How many letters are in the first names of the students in my class?")
  (wrong "How many letters are in my first name?" "That is about one name, so it has one answer.")
  (wrong "How far is it from my house to the library?" "One trip between two fixed places has one distance.")
  (hint "Which questions expect answers that differ?"))
```

```check
(choice
  (ask "Lee asks, \"What is the weight of each apple in this bag?\" What does Lee expect?")
  (right "Variability: the apples will weigh different amounts.")
  (wrong "One answer for the whole bag." "Lee asks about each apple, and apples differ. That is a statistical question.")
  (hint "Do apples all weigh the same?"))
```

A statistical question expects answers that vary, and the data's variability is part of its answer.
