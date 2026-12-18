# Ways to test yourself

```lesson
(objective "Use flashcards, a blank page and practice questions to test yourself, checking each answer.")
(minutes 20)
(keywords "flashcard" "free recall")
```

You can test yourself in many ways, with nothing more than paper and a
pen. Here are 3 that work, and one rule for all of them.

A **flashcard** is a small card with a question or a word on the front
and the answer on the back. To use one, read the front and give the
answer, out loud or on paper. Only then turn it over and check.

Saying "I know this one" and flipping it is not enough. Give the whole
answer first.

```sources
(source "Dunlosky and others, Improving Students' Learning With Effective Learning Techniques, Psychological Science in the Public Interest 14(1), 2013: practice testing")
(source "Brown, Roediger and McDaniel, Make It Stick (Harvard University Press, 2014), chapter 2")
```

```check
(choice
  (ask "Kim looks at a flashcard, thinks \"I know that\", and turns it over. What should she do instead?")
  (right "Say or write the full answer before she turns it over")
  (wrong "Turn it over faster, to get through more cards"
    "Going faster without answering skips the part that helps. The memory gets stronger when she actually pulls the answer out.")
  (wrong "Nothing: thinking she knows it is the same thing"
    "Feeling that you know is not the same as being able to say it. That is the illusion of knowing.")
  (hint "What makes it retrieval practice and not just looking?"))
```

---

## A blank page

Take a blank page. Write the name of a topic at the top. Then write
down everything you remember about it, without looking at anything.

Writing all you can remember, in any order, is called **free recall**.
It shows you what you know and what is missing. When you run out, open
your notes and add what you missed, in another color.

```sources
(source "Roediger and Karpicke, Test-Enhanced Learning, Psychological Science 17(3), 2006")
```

```check
(choice
  (ask "After a free recall page, what should you do with the parts you missed?")
  (right "Check your notes and add them, then try recalling them again later")
  (wrong "Nothing: the page was only to see what you know"
    "Seeing what is missing is half of it. The gaps tell you exactly what to study, and to test again later.")
  (wrong "Start again by rereading the whole chapter"
    "You already know which parts you missed. Going back to just those is quicker and works better.")
  (hint "What does the blank page show you that rereading does not?"))
```

---

## Practice questions

Questions are everywhere: at the end of a chapter, on old quizzes, in
learn. You can also write your own. Turn each heading in your notes
into a question, and answer it later without looking.

```check
(choice
  (ask "A heading in Omar's notes says \"Why the Moon has phases\". Which question can he make from it?")
  (right "Why does the Moon seem to change shape during a month?")
  (wrong "Is the Moon interesting?"
    "That question has no answer to check. A good question asks for the idea under the heading.")
  (wrong "What page is the Moon on?"
    "That asks where the idea is, not what it is. Ask for the idea itself, so you have to recall it.")
  (hint "Turn the heading itself into a question with a real answer."))
```

---

## The rule: check every answer

Testing yourself helps most when you then check whether you were right.
If you were wrong, you find out what is right, and you do not keep a
wrong idea.

```example
(example
  (problem "You have 12 new words to learn for Spanish class.")
  (step "Make a flashcard for each word: the English word on the front, the Spanish on the back.")
  (step "Go through the pile. Say each answer, then check it.")
  (step "Put the cards you got right on one side. Go through the ones you missed again.")
  (step "Keep going until you have got each card right once.")
  (answer "Then put them away, and test yourself on all 12 again in a day or two."))
```

```sources
(source "Dunlosky and others, Improving Students' Learning With Effective Learning Techniques, Psychological Science in the Public Interest 14(1), 2013: practice testing")
```

```check
(choice
  (ask "Why check each answer after you test yourself?")
  (right "So a wrong answer gets fixed instead of being practiced")
  (wrong "Checking does not matter; only the testing does"
    "Testing helps even without checking. But if you are wrong and never find out, you may keep the wrong answer.")
  (wrong "To count your score"
    "A score can be nice to know, but the point is to fix what you got wrong.")
  (hint "What happens to a wrong answer that nobody notices?"))
```

---

## Practice

```check
(choice
  (ask "Which of these is free recall?")
  (right "Writing everything you remember about volcanoes on a blank page")
  (wrong "Matching words to their meanings on a worksheet"
    "A worksheet like that shows you the answers to pick from. Free recall starts from nothing but your memory.")
  (wrong "Reading your notes on volcanoes out loud"
    "Reading out loud is still reading. Free recall means writing it without looking.")
  (hint "Free recall starts with a blank page."))
```

```check
(choice
  (ask "Which flashcard habit is best?")
  (right "Keep testing yourself on the cards you missed until you get them right")
  (wrong "Take out the cards you missed, because they are too hard"
    "The cards you miss are the ones you most need. Put them back in, not out.")
  (wrong "Look at the back first, so you learn the answer"
    "Looking first turns the card into reading. Try to answer, then look.")
  (hint "Which cards need the most practice?"))
```

---

## This week

Make 10 flashcards for something you are learning now. Test yourself
on them 3 times this week, saying each answer before you turn the card.

So: flashcards, a blank page and practice questions all make you
recall, and checking each answer fixes your mistakes.

# Lecture

## Paper and a pen

You can test yourself in many ways, with nothing more than paper and a
pen.

Here are three that work: flashcards, a blank page, and practice
questions.

And there is one rule for all of them. You will meet it near the end.

```figure
(still (text 160 40 "paper and a pen" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (frame 34 80 72 46 'ink 1.5)
    (frame 124 70 72 66 'ink 1.5)
    (frame 214 80 72 46 'ink 1.5)
    (text 160 108 "..." 'centre 'body)
    (text 250 109 "?" 'centre 'big 'bold)
    (text 70 158 "flashcards" 'centre 'small)
    (text 160 158 "blank page" 'centre 'small)
    (text 250 158 "questions" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "and one rule for all" 'centre 'small 'bold))
```

---

## Flashcards

A flashcard is a small card. It has a question or a word on the front,
and the answer on the back.

To use one, read the front. Then give the answer, out loud or on
paper.

Only then turn it over and check.

```figure
(still
  (text 80 54 "front" 'centre 'small)
  (frame 30 64 100 64 'ink 2)
  (text 80 102 "dog" 'centre 'big 'bold))
(if (>= (said) 1) (text 80 160 "say: perro" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (arrow 140 96 180 96 'ink 1.5)
    (text 240 54 "back" 'centre 'small)
    (frame 190 64 100 64 'ink 1.5)
    (text 240 102 "perro" 'centre 'big)
    (text 240 160 "check: right" 'centre 'small)))
```

---

## The flashcard mistake

Here is a common mistake. You look at the card, think "I know this
one", and flip it.

That skips the part that helps. The memory grows stronger when you
pull the whole answer out, not when you feel you could.

Feeling that you know is the illusion of knowing again. So give the
whole answer first, every time.

```figure
(still
  (frame 110 60 100 64 'ink 2)
  (text 160 98 "dog" 'centre 'big 'bold)
  (text 160 40 "\"I know this one\"" 'centre 'small))
(if (>= (said) 1)
  (begin
    (line 100 30 220 46 'ink 2)
    (text 160 158 "say the whole answer" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 190 "then turn it over" 'centre 'small))
```

---

## A blank page

The second way needs only a blank page. Write a topic at the top: say,
volcanoes.

Then write down everything you remember about it, in any order,
without looking at anything.

Writing all you can remember like this is called free recall.

```figure
(still
  (frame 80 36 160 156 'ink 1.5)
  (text 160 60 "Volcanoes" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (line 96 84 210 84 'ink 2)
    (line 96 104 190 104 'ink 2)
    (line 96 124 220 124 'ink 2)
    (line 96 144 170 144 'ink 2)))
(if (>= (said) 2) (text 160 214 "free recall" 'centre 'body 'bold))
```

---

## What the page shows you

When you run out, stop. The page now shows you two things: what you
know, and what is missing.

Open your notes and add what you missed, in another color. Those
added lines are exactly what to study next.

Later, try the blank page again, and test the missing parts first.

```figure
(still
  (frame 80 36 160 156 'ink 1.5)
  (text 160 60 "Volcanoes" 'centre 'body 'bold)
  (line 96 84 210 84 'ink 2)
  (line 96 104 190 104 'ink 2)
  (line 96 124 220 124 'ink 2)
  (line 96 144 170 144 'ink 2)
  (text 160 214 "what you know" 'centre 'small))
(if (>= (said) 1)
  (begin
    (line 96 162 216 162 'warm 2.5)
    (line 96 178 180 178 'warm 2.5)
    (text 250 172 "added" 'small 'bold)))
(if (>= (said) 2) (text 34 172 "next" 'small 'bold))
```

---

## Practice questions

The third way is practice questions. They are everywhere: at the end
of a chapter, on old quizzes, and in learn.

You can also write your own. Turn each heading in your notes into a
question.

Say a heading reads: how plants make food. Your question is: how does
a plant make its food? Later, answer it without looking.

```figure
(still (text 160 40 "questions are everywhere" 'centre 'small 'bold))
(if (>= (said) 1) (text 160 76 "make your own from headings" 'centre 'small))
(if (>= (said) 2)
  (begin
    (frame 40 96 240 30 'ink 1)
    (text 160 116 "How plants make food" 'centre 'small 'bold)
    (arrow 160 130 160 150 'ink 1.5)
    (frame 40 154 240 30 'ink 2)
    (text 160 174 "How does a plant make food?" 'centre 'small 'bold)))
```

---

## The rule: check every answer

Now the one rule for all three ways: check every answer.

Testing yourself helps even without checking. But if you are wrong and
never find out, you may keep practicing the wrong answer.

Checking fixes that. You find out what is right, and the wrong idea
does not stay.

```figure
(still
  (frame 30 60 80 34 'ink 1.5)
  (text 70 82 "answer" 'centre 'small 'bold)
  (arrow 112 77 140 77 'ink 1.5)
  (frame 142 60 80 34 'ink 2)
  (text 182 82 "check" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 160 130 "wrong, never checked:" 'centre 'small)
    (text 160 148 "you practice the mistake" 'centre 'small)))
(if (>= (said) 2) (text 160 196 "checked: it gets fixed" 'centre 'body 'bold))
```

---

## An example, slowly

Here is an example. You have twelve new words to learn for Spanish
class.

Make a flashcard for each word: the English word on the front, the
Spanish on the back.

Go through the pile. Say each answer, then check it. Put the cards you
got right to one side.

Go through the ones you missed again, and again, until you have got
each card right once.

Then put them away. In a day or two, test yourself on all twelve
again.

```figure
(define s (said))
(define todo (if (< s 2) 12 (if (< s 3) 5 0)))
(define done (- 12 todo))
(define (pile x n)
  (for-range 0 (clamp n 0 6)
    (lambda (i) (frame (- x (* 2 i)) (- 100 (* 4 i)) 60 40 'ink 1))))
(still (text 160 40 "12 Spanish words" 'centre 'body 'bold))
(if (>= s 1)
  (begin
    (pile 70 todo)
    (text 100 168 (string-append "to do: " (number->string todo)) 'centre 'small)))
(if (>= s 2)
  (begin
    (pile 200 done)
    (text 230 168 (string-append "right: " (number->string done)) 'centre 'small 'bold)))
(if (>= s 4) (text 160 210 "in a day or two: all 12 again" 'centre 'small 'bold))
```

---

## This week

So: all three ways make you recall, and checking fixes your mistakes.

This week, make ten flashcards and test yourself three times. Answer
before you turn each card.

```figure
(still (text 160 60 "recall, then check" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 120 "make 10 flashcards" 'centre 'body)
    (text 160 160 "3 times: answer, then turn" 'centre 'small 'bold)))
```

```sources
(source "Dunlosky and others, Improving Students' Learning... (2013)")
(source "Brown, Roediger and McDaniel, Make It Stick (2014)")
```
