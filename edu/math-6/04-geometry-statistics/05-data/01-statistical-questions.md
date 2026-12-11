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

# Lecture

## Two questions

Here are two questions. "How old am I?" And: "How old are the students
in my school?"

The first one has one answer. You just know it, or you look it up.

The second one has many answers. Some students are 11, some are 12,
some are 13. To answer it, you must collect data.

```figure
(text 160 50 "How old am I?" 'centre 'body 'bold)
(text 160 80 "How old are the students in my school?" 'centre 'small 'bold)
(if (>= (said) 1) (text 160 130 "one answer: 11" 'centre 'body))
(if (>= (said) 2) (text 160 175 "many answers: 11, 12, 13, ..." 'centre 'body))
(if (>= (said) 2) (text 160 205 "collect data" 'centre 'small 'bold))
```

---

## A statistical question

A question like the second one has a name. It is a statistical
question.

A statistical question is one you answer by collecting data. And you
expect the data to vary.

So the test is simple. Would you expect different answers?

```figure
(text 160 50 "statistical question:" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 160 95 "answered by collecting data" 'centre 'body)
    (text 160 120 "that you expect to vary" 'centre 'body)))
(if (>= (said) 2) (text 160 180 "different answers?" 'centre 'big 'bold))
```

---

## Variability

When data values differ from each other, the data have variability.

Here are the ages of some students, one dot each. They do not all sit
in one place. They spread out.

A statistical question expects this spread. Its answer must say how
the values vary, not just give one number.

```figure
(define vals '(10 11 11 11 12 12 12 12 12 13 13 13 14))
(define n (if (>= (said) 1) (min 13 (+ 1 (floor (* 3 (seconds))))) 0))
(number-line 40 280 170 9 15 1 1)
(define (take l k) (if (or (< k 1) (null? l)) '() (cons (car l) (take (cdr l) (- k 1)))))
(m6p4-dots (take vals n) 'cool)
(text 160 210 "age (years)" 'centre 'small)
(if (>= (said) 2) (text 160 40 "the ages spread out" 'centre 'body 'bold))
```

---

## One thing, or many?

Here is a good clue. A question about one thing, at one time, usually
has one answer.

A question about many things usually expects variability. So does a
question about one thing, asked many times.

"How long does my walk to school take each day this month?" The walk is
the same, but the time changes from day to day.

```figure
(text 80 50 "one thing, once" 'centre 'small 'bold)
(text 80 70 "one answer" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 240 50 "many, or many times" 'centre 'small 'bold)
    (text 240 70 "answers vary" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (number-line 40 280 170 10 20 1 2)
    (m6p4-dots '(11 12 12 13 13 13 14 14 15 17) 'cool)
    (text 160 210 "minutes to walk to school" 'centre 'small)))
```

---

## Careful with the clues

Here is a common slip. "What was the temperature at noon at our school
each day in May?" Some people say no, because it is about one place.

But one place can still give many values. Each day in May gives its own
temperature. So it is statistical.

And "How tall is our classroom door?" is not statistical. The door has
one height, even though other doors may differ.

```figure
(text 160 40 "noon temperature, each day in May" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (for-range 0 10 (lambda (i)
      (let ((h (+ 20 (* 12 (+ 1 (sin (* 1.7 i)))))))
        (rect (+ 60 (* 20 i)) (- 140 h) 14 h 'cool))))
    (line 50 140 270 140 'ink 1.5)
    (text 160 160 "many values: statistical" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (frame 60 175 30 50 'ink 1.5)
    (text 240 205 "one door: one height" 'centre 'small)))
```

---

## Make it statistical

You can turn a one-answer question into a statistical one.

"How many pets does Ana have?" has one answer. Ana has one number of
pets.

So ask about many people instead: "How many pets do the students in
Ana's class have?" Now the answers will vary.

```figure
(text 160 50 "How many pets does Ana have?" 'centre 'small)
(if (>= (said) 1) (text 160 75 "one answer" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (text 160 115 "How many pets do the students" 'centre 'small)
    (text 160 132 "in Ana's class have?" 'centre 'small)
    (number-line 60 260 200 0 5 1 1)
    (m6p4-dots '(0 0 0 1 1 1 1 2 2 3 5) 'cool)))
```

---

## An example, slowly

Lee asks: "What is the weight of each apple in this bag?" Is that a
statistical question?

Think: is it about one thing, or many? It is about many apples.

Do apples all weigh the same? No. So Lee should expect the answers to
vary.

So yes, it is a statistical question. Lee's answer should describe how
the weights vary.

```figure
(define (apple x r) (circle x 90 r 'bad) (line x (- 90 r) (+ x 3) (- 82 r) 'ink 1.5))
(apple 60 14)
(apple 105 18)
(apple 150 12)
(apple 195 16)
(apple 245 20)
(if (>= (said) 1) (text 160 140 "many apples" 'centre 'small))
(if (>= (said) 2) (text 160 165 "different weights" 'centre 'small))
(if (>= (said) 3) (text 160 205 "statistical" 'centre 'big 'bold))
```

---

## In short

A statistical question is one you answer by collecting data that you
expect to vary.

Data values that differ show variability. The answer to a statistical
question must describe it.

To test a question, ask: would I expect different answers?

```figure
(number-line 40 280 150 9 15 1 1)
(m6p4-dots '(10 11 11 12 12 12 13 13 14) 'cool)
(if (>= (said) 0) (text 160 50 "collect data that varies" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 200 "different answers?" 'centre 'body 'bold))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.SP.A.1: recognize a statistical question as one that anticipates variability in the data related to the question and accounts for it in the answers")
```
