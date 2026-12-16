# Notes you can use

```lesson
(objective "Take notes in your own words and turn them into questions.")
(minutes 20)
```

Good notes are not just a record of the lesson: they are something you
can test yourself on later.

When you copy word for word, you can write without thinking about what
it means. When you put an idea in your own words, you have to work out
what it means first. Write short notes in your own words, and leave
room for questions.

```check
(choice
  (ask "The teacher says: \"Plants use sunlight to make food from water and air.\" Which note is in your own words?")
  (right "Plants make their own food, and they need light, water and air to do it")
  (wrong "Plants use sunlight to make food from water and air"
    "That is the teacher's sentence, copied exactly. Saying it your own way makes you think about what it means.")
  (wrong "Plants, sunlight, food"
    "Those are only words from the sentence. They do not say how they go together, so later they will not tell you much.")
  (hint "Look for the note that says the same idea in different words."))
```

---

## A page with a question column

One way to set out a page is to keep a column on the left for
questions. Walter Pauk described a page like this in his book *How to
Study in College*.

- During the lesson, write notes on the right.
- After the lesson, write a question in the left column beside each
  part.
- At the bottom, write 1 or 2 sentences that sum up the page.

Later, cover the right side and answer the questions from memory.

```figure
(frame 40 20 240 200 'ink 1.5)
(line 124 20 124 175 'ink 1)
(line 40 175 280 175 'ink 1)
(text 82 38 "Questions" 'small 'centre 'bold)
(text 202 38 "Notes" 'small 'centre 'bold)
(text 82 60 "What do" 'tiny 'centre)
(text 82 70 "plants need" 'tiny 'centre)
(text 82 80 "to make food?" 'tiny 'centre)
(for-range 0 5 (lambda (i) (line 134 (+ 56 (* i 14)) 270 (+ 56 (* i 14)) 'grey 1)))
(text 82 130 "Where does" 'tiny 'centre)
(text 82 140 "it happen?" 'tiny 'centre)
(for-range 0 3 (lambda (i) (line 134 (+ 128 (* i 14)) 270 (+ 128 (* i 14)) 'grey 1)))
(text 160 192 "Summary" 'small 'centre 'bold)
(line 60 206 260 206 'grey 1)
(caption "Cover the notes, then answer the questions")
```

```sources
(source "Walter Pauk, How to Study in College (Houghton Mifflin)")
```

```check
(choice
  (ask "What is the question column for?")
  (right "To test yourself later, by covering the notes and answering")
  (wrong "To write down questions you want to ask the teacher, and nothing else"
    "You can do that too, but the main use is to quiz yourself: cover the notes and answer from memory.")
  (wrong "To copy the headings from the board"
    "Headings tell you the topic. Questions ask for the idea, so you can test yourself on it.")
  (hint "Think of retrieval practice."))
```

---

## Highlighting

The 2013 review rated highlighting as **low** in usefulness. Marking a
line is quick, and it can feel like work, but it does not make you
recall anything.

If you highlight, use the marks to choose what to turn into questions.
Then test yourself on the questions.

```sources
(source "Dunlosky and others, Improving Students' Learning With Effective Learning Techniques, Psychological Science in the Public Interest 14(1), 2013: highlighting and underlining")
```

```check
(choice
  (ask "Mo has highlighted half of his textbook chapter. What should he do next?")
  (right "Turn the main highlighted ideas into questions and test himself")
  (wrong "Highlight the rest, so nothing is missed"
    "More highlighting is more of a method that helps little. The marks are only useful if he does something with them.")
  (wrong "Reread only the highlighted parts until they look familiar"
    "Looking familiar is the illusion of knowing. He needs to recall the ideas, not just see them again.")
  (hint "How can he make the marks into retrieval practice?"))
```

---

## From notes to questions

```example
(example
  (problem "Your notes say: The water cycle: water evaporates from seas and lakes, forms clouds, falls as rain or snow, and flows back to the seas and lakes.")
  (step "Pick out each idea: water evaporates; clouds form; rain or snow falls; water runs back.")
  (step "Write a question for the whole: What are the steps of the water cycle, in order?")
  (step "Write a question that asks why: Why does water not run out, even though it keeps raining?")
  (answer "Two questions you can answer later, with the notes covered."))
```

```check
(choice
  (ask "Which question, made from notes on the water cycle, asks the most of your memory?")
  (right "What are the steps of the water cycle, in order?")
  (wrong "Is the water cycle about water?"
    "That can be answered without remembering anything from the notes. A good question asks for the ideas.")
  (wrong "Did we learn about the water cycle on Tuesday?"
    "That asks when you learned it, not what you learned.")
  (hint "Which one makes you recall the ideas themselves?"))
```

---

## Practice

```check
(choice
  (ask "What is the best way to use your notes before a test?")
  (right "Cover them and answer your own questions, then check")
  (wrong "Read them through 3 times"
    "Rereading makes notes look familiar, which is the illusion of knowing. Cover them and recall instead.")
  (wrong "Copy them out neatly again"
    "Copying keeps the answers in front of you. Answering questions with the notes covered is retrieval practice.")
  (hint "Use the question column."))
```

---

## This week

In one class this week, leave a column for questions on your notes
page. After class, write a question beside each part. Two days later,
cover the notes and answer them.

So: write notes in your own words, add questions, and use them to test
yourself.

# Lecture

## Notes to use

Good notes are not just a record of the lesson.

They are something you can test yourself on later. That is what makes
them worth writing.

```figure
(still
  (frame 100 40 120 150 'ink 1.5)
  (for-range 0 8 (lambda (i) (line 112 (+ 60 (* 16 i)) 208 (+ 60 (* 16 i)) 'grey 2))))
(text 160 210 (if (>= (said) 1) "something to test yourself on" "a record of the lesson") 'centre 'small 'bold)
(if (>= (said) 1) (text 256 120 "?" 'centre 'big 'bold))
```

---

## In your own words

Here is something a teacher might say: bees carry pollen from flower
to flower, which helps plants make seeds.

If you copy it word for word, you can write it without thinking about
what it means.

If you put it in your own words, you have to work out what it means
first. That thinking is the point.

```figure
(still
  (frame 30 36 260 52 'ink 1.5)
  (text 160 52 "the teacher says" 'centre 'small 'bold)
  (text 160 68 "Bees carry pollen from flower to flower," 'centre 'tiny)
  (text 160 80 "which helps plants make seeds." 'centre 'tiny))
(if (>= (said) 1)
  (begin
    (frame 30 98 260 44 'ink 1)
    (text 160 114 "copied word for word" 'centre 'small)
    (text 160 132 "the same words: no thinking needed" 'centre 'tiny)))
(if (>= (said) 2)
  (begin
    (frame 30 152 260 56 'ink 2.5)
    (text 160 168 "in your own words" 'centre 'small 'bold)
    (text 160 184 "Bees move pollen between flowers." 'centre 'tiny)
    (text 160 198 "That helps many plants make seeds." 'centre 'tiny)))
```

---

## Short, with room

Keep your notes short. You are writing down ideas, not every word.

And leave room on the page. You will come back to add questions.

```figure
(still
  (frame 60 40 200 160 'ink 1.5)
  (line 136 60 248 60 'grey 2) (line 136 74 220 74 'grey 2) (line 136 88 236 88 'grey 2)
  (line 136 116 244 116 'grey 2) (line 136 130 200 130 'grey 2)
  (line 136 158 230 158 'grey 2) (line 136 172 210 172 'grey 2)
  (text 160 216 "short notes" 'centre 'small))
(if (>= (said) 1)
  (begin
    (frame 68 52 60 136 'cool 1.5)
    (text 98 114 "room for" 'centre 'tiny)
    (text 98 126 "questions" 'centre 'tiny)))
```

---

## A question column

One way to set out a page is to keep a column on the left for
questions. Walter Pauk described a page like this in his book, How to
Study in College.

During the lesson, write short notes on the right, in your own words.

```figure
(still
  (frame 40 30 240 184 'ink 1.5)
  (line 124 30 124 176 'ink 1)
  (line 40 176 280 176 'ink 1)
  (text 82 48 "Questions" 'small 'centre 'bold)
  (text 202 48 "Notes" 'small 'centre 'bold))
(if (>= (said) 1)
  (begin
    (for-range 0 5 (lambda (i) (line 134 (+ 66 (* i 14)) 270 (+ 66 (* i 14)) 'grey 1)))
    (for-range 0 3 (lambda (i) (line 134 (+ 132 (* i 14)) 270 (+ 132 (* i 14)) 'grey 1)))))
```

---

## After the lesson

After the lesson, read your notes and write a question in the left
column beside each part.

At the bottom, write one or two sentences that sum up the page.

```figure
(still
  (frame 40 30 240 184 'ink 1.5)
  (line 124 30 124 176 'ink 1)
  (line 40 176 280 176 'ink 1)
  (text 82 48 "Questions" 'small 'centre 'bold)
  (text 202 48 "Notes" 'small 'centre 'bold)
  (for-range 0 5 (lambda (i) (line 134 (+ 66 (* i 14)) 270 (+ 66 (* i 14)) 'grey 1)))
  (for-range 0 3 (lambda (i) (line 134 (+ 132 (* i 14)) 270 (+ 132 (* i 14)) 'grey 1))))
(text 82 72 "What do bees" 'tiny 'centre)
(text 82 82 "carry, and why" 'tiny 'centre)
(text 82 92 "does it matter?" 'tiny 'centre)
(text 82 138 "Which plants" 'tiny 'centre)
(text 82 148 "need them?" 'tiny 'centre)
(if (>= (said) 1)
  (begin
    (text 160 192 "Summary" 'small 'centre 'bold)
    (line 60 204 260 204 'grey 1)))
```

---

## Cover and answer

Later, cover the right side with a sheet of paper.

Read each question and answer it from memory, out loud or on scrap
paper. Then uncover the notes and check.

This is retrieval practice: recalling before you look. Your notes have
become a quiz you made yourself.

```figure
(define t (seconds))
(define cx (if (>= (said) 1) 125 (- 279 (* 154 (clamp (/ t 1.5) 0 1)))))
(still
  (frame 40 30 240 184 'ink 1.5)
  (line 124 30 124 176 'ink 1)
  (line 40 176 280 176 'ink 1)
  (text 82 48 "Questions" 'small 'centre 'bold)
  (text 202 48 "Notes" 'small 'centre 'bold)
  (for-range 0 5 (lambda (i) (line 134 (+ 66 (* i 14)) 270 (+ 66 (* i 14)) 'grey 1)))
  (for-range 0 3 (lambda (i) (line 134 (+ 132 (* i 14)) 270 (+ 132 (* i 14)) 'grey 1)))
  (text 82 72 "What do bees" 'tiny 'centre)
  (text 82 82 "carry, and why" 'tiny 'centre)
  (text 82 92 "does it matter?" 'tiny 'centre)
  (text 82 138 "Which plants" 'tiny 'centre)
  (text 82 148 "need them?" 'tiny 'centre))
(rect cx 31 (- 279 cx) 144 'grey)
(frame cx 31 (- 279 cx) 144 'ink 1)
(if (>= (said) 1)
  (begin
    (rect 150 98 110 20 'paper)
    (text 205 112 "answer, then check" 'centre 'tiny)))
(if (>= (said) 2)
  (begin
    (rect 150 128 110 20 'paper)
    (text 205 142 "a quiz you made" 'centre 'small 'bold)))
```

---

## Highlighting

Many people highlight as they read. A 2013 review of study methods
rated highlighting as low in usefulness.

Marking a line is quick, and it can feel like work. But it does not
make you recall anything.

If you do highlight, use the marks to choose what to turn into
questions. Then test yourself on the questions.

```figure
(still
  (rect 40 60 160 10 'warm) (rect 40 76 160 10 'warm) (rect 40 124 160 10 'warm)
  (for-range 0 8 (lambda (i) (line 40 (+ 50 (* 16 i)) 200 (+ 50 (* 16 i)) 'grey 2))))
(text 160 196 (if (>= (said) 1) "it feels like work: no recall" "2013 review: low usefulness") 'centre 'small)
(if (>= (said) 2)
  (begin
    (arrow 206 72 234 72 'ink 1.5)
    (frame 236 56 50 32 'ink 1.5)
    (text 261 79 "?" 'centre 'big 'bold)
    (text 160 214 "marks into questions" 'centre 'small 'bold)))
```

---

## An example, slowly

Here is an example. Your notes say: the heart pumps blood round the
body. Blood carries oxygen from the lungs to the rest of the body, then
comes back to the heart.

First, pick out each idea: the heart pumps; blood carries oxygen; it
starts at the lungs; it comes back to the heart.

Then write a question for the whole: what does blood carry, and where
does it take it?

And one that asks why: why does the heart have to keep pumping?

A weak question is one you can answer without remembering anything,
like: is this about blood? A good one asks for the ideas themselves.

```figure
(still
  (frame 30 30 260 54 'ink 1.5)
  (text 160 46 "The heart pumps blood round the body." 'centre 'tiny)
  (text 160 60 "Blood carries oxygen from the lungs" 'centre 'tiny)
  (text 160 74 "to the body, then back to the heart." 'centre 'tiny))
(if (>= (said) 1)
  (begin
    (text 45 104 "pumps" 'centre 'tiny)
    (text 92 104 "oxygen" 'centre 'tiny)
    (text 158 104 "from the lungs" 'centre 'tiny)
    (text 250 104 "back to the heart" 'centre 'tiny)))
(if (>= (said) 2) (text 160 132 "Q: what does blood carry, and where?" 'centre 'small))
(if (>= (said) 3) (text 160 156 "Q: why must the heart keep pumping?" 'centre 'small))
(if (>= (said) 4)
  (begin
    (text 160 192 "weak: is this about blood?" 'centre 'small)
    (line 76 188 244 188 'ink 1.5)))
```

---

## This week

So: write notes in your own words, add questions, and use them to test
yourself.

This week, in one class, leave a column for questions on your notes
page. After class, write a question beside each part.

Two days later, cover the notes and answer them. Then check.

```figure
(still
  (frame 30 60 76 50 'ink 1.5) (text 68 90 "own words" 'centre 'small)
  (arrow 108 85 120 85 'ink 1.2)
  (frame 122 60 76 50 'ink 1.5) (text 160 90 "questions" 'centre 'small)
  (arrow 200 85 212 85 'ink 1.2)
  (frame 214 60 76 50 'ink 1.5) (text 252 90 "test" 'centre 'small 'bold))
(if (>= (said) 1) (text 160 150 "one class: a question column" 'centre 'small))
(if (>= (said) 2) (text 160 180 "two days later: cover and answer" 'centre 'small 'bold))
```

```sources
(source "Walter Pauk, How to Study in College (Houghton Mifflin)")
(source "Dunlosky and others, Improving Students' Learning With Effective Learning Techniques, Psychological Science in the Public Interest 14(1), 2013: highlighting and underlining, practice testing")
(source "Henry L. Roediger III and Jeffrey D. Karpicke, Test-Enhanced Learning: Taking Memory Tests Improves Long-Term Retention, Psychological Science 17(3) (2006)")
```
