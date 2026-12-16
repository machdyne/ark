# Listening and repeating

```lesson
(objective "Listen to a whole question, repeat or rephrase it for the room, and answer it briefly.")
(minutes 20)
(keywords "question time" "rephrase (a question)")
```

You can take a question calmly: hear all of it, make sure the room
heard it, and give a short, clear answer.

**Question time** is the part after a talk when the audience asks
questions. It is often called Q&A, for "questions and answers".

Plan for it like the rest of the talk:

- say when you will take questions: "I'll take questions at the end";
- write down 3 or 4 questions you think people may ask, and practice
  short answers out loud.

```check
(choice
  (ask "What is a good way to get ready for question time?")
  (right "List the questions people are likely to ask, and practice short answers")
  (wrong "Hope no one asks anything"
    "Many audiences do ask questions, so hoping is not a plan. Guess the likely questions and practice answers to them.")
  (wrong "Put every possible answer into the talk itself"
    "That makes the talk too long and pushes out your key points. Keep extra facts ready for questions instead.")
  (hint "Which choice gets you ready for questions?"))
```

---

## Listen to the whole question

When someone asks a question:

- look at them, and let them finish;
- do not start planning your answer halfway through;
- do not interrupt, even if you think you know where it is going.

It is fine to pause for a moment before you answer. A short pause
shows that you are thinking about the question.

```check
(choice
  (ask "Halfway through a question, you think you know what is coming. What should you do?")
  (right "Keep listening until the person has finished")
  (wrong "Start answering, to save time"
    "The end of a question often changes it. If you jump in, you may answer a question nobody asked.")
  (wrong "Look at your notes for the answer while they talk"
    "Then you miss the rest of the question, and the person feels unheard. Listen first, then think.")
  (hint "Can you be sure how a question ends before it does?"))
```

---

## Repeat it for the room

In a big room, not everyone may hear a question from the audience,
especially one asked from the front, by someone facing away from the
rest of the room. So repeat it, or **rephrase** it: say it
again in your own words, shorter and clearer.

"So the question is: how much does it cost to join?"

This does 3 jobs: everyone hears the question, the asker can tell you
if you got it wrong, and you get a few seconds to think.

```figure
(define k (slider 'step 1 4 1 "Step" 1))
(sp-box 80 14 160 34 "1. Listen to it all" (= k 1))
(sp-box 80 68 160 34 "2. Repeat or rephrase" (= k 2))
(sp-box 80 122 160 34 "3. Answer briefly" (= k 3))
(sp-box 80 176 160 34 "4. Check it answered" (= k 4))
(arrow 160 48 160 66 'ink 1.5)
(arrow 160 102 160 120 'ink 1.5)
(arrow 160 156 160 174 'ink 1.5)
```

```check
(choice
  (ask "A person in the front row asks a long, rambling question. What do you do next?")
  (right "Rephrase it in one short sentence for the whole room")
  (wrong "Answer it straight away, only to that person"
    "People farther back may not have heard it, and then your answer makes no sense to them. Rephrase it for the room first.")
  (wrong "Ask them to repeat the whole thing louder"
    "That takes time and may embarrass them. Rephrasing it yourself, shortly, does the job.")
  (hint "Who else needs to hear the question?"))
```

---

## When you are not sure what they mean

If you do not understand a question, ask. "Do you mean the cost to
join, or the cost of the trips?" Answering the wrong question wastes
everyone's time.

```check
(choice
  (ask "Someone asks: \"What about the weekends?\" You are not sure what they mean. What is the best reply?")
  (right "\"Do you mean whether the club meets on weekends, or whether trips are on weekends?\"")
  (wrong "Guess, and give a long answer about something to do with weekends"
    "If you guess wrong, the answer does not help, and the asker has to ask again. A short question back sorts it out.")
  (wrong "\"That's not a clear question.\""
    "That puts the asker down. A friendly question back helps both of you.")
  (hint "Which reply finds out what they mean?"))
```

---

## Answer briefly

A good answer is short: answer the question that was asked, link it
to your main message if you can, and stop. Speak to the whole room,
not only to the person who asked.

Then check: "Does that answer your question?"

```check
(choice
  (ask "Asked \"When does the club meet?\", which answer is best?")
  (right "\"Fridays at 4, in room 12. Does that answer it?\"")
  (wrong "A 5-minute story about how the club started, ending with the time"
    "The asker wanted one fact. A long story before it loses the room and leaves less time for other questions.")
  (wrong "\"It's all in my talk, weren't you listening?\""
    "Even if you said it in the talk, someone missed it. Answer politely: others may have missed it too.")
  (hint "Which answer gives the fact, then checks?"))
```

---

## Worked example

```example
(example
  (problem "After a made-up talk on a library that lends tools, someone asks: \"I was wondering, because I've never borrowed one, and my neighbor said it's hard, so, how do you actually get a tool?\" Handle it.")
  (step "Listen to it all, without interrupting.")
  (step "Rephrase for the room: \"So the question is: how do you borrow a tool?\"")
  (step "Answer briefly: \"Book it online with your library card, then pick it up at the desk.\"")
  (step "Check: \"Does that answer it?\"")
  (answer "Listen, rephrase, answer briefly, check."))
```

```example
(example
  (problem "Someone asks about a made-up school trip: \"Is it, like, a whole day, or do we come back for lunch, or what?\"")
  (step "You listen to the whole question.")
  (step (choice (ask "Which is the best rephrase?")
    (right "\"So the question is: how long is the trip?\"")
    (wrong "\"So the question is about lunch, and food in general, and what people like to eat.\"" "A rephrase should be shorter and clearer than the question, not wander off it.")))
  (answer "\"So the question is: how long is the trip?\" Then answer briefly and check."))
```

---

## Practice

```check
(choice
  (ask "Why rephrase a question before you answer it?")
  (right "So everyone hears it, the asker can correct you, and you have time to think")
  (wrong "To make the asker feel they asked it badly"
    "A good rephrase is friendly, not a correction. It helps the room hear it and gives you a moment to think.")
  (wrong "To use up the time left"
    "Rephrasing should be short. It helps the room, not the clock.")
  (hint "Think of the 3 jobs it does."))
```

---

## Try it

Away from the screen, give your talk to a friend or family member, and
ask them to think of 3 questions.

For each question: listen to the end, rephrase it out loud in one
sentence, answer in under 30 seconds, and check that it answered them.

```check
(choice
  (ask "Your friend says one of your answers went on too long. What is the best fix?")
  (right "Answer the question asked, link it to your message, and stop")
  (wrong "Talk faster in your answers"
    "Speaking faster crams the same long answer into less time, and makes it harder to follow. Say less, not faster.")
  (hint "What are the parts of a brief answer?"))
```

So: listen to the whole question, rephrase it for the room, answer
briefly, and check.

# Lecture

## After "Thank you"

You say "Thank you," and a hand goes up. This is question time: the
part after a talk when the audience asks questions. People often call
it Q and A, for questions and answers.

Some speakers dread it, because they cannot script it. But question
time is good news. It means someone was listening, and wants more.

```figure
(still
  (line 40 200 280 200 'ink 1)
  (circle 160 70 10 'ink)
  (line 160 80 160 120 'ink 3)
  (text 160 40 "\"Thank you.\"" 'centre 'small 'bold))
(for-range 0 5
  (lambda (i) (circle (+ 60 (* 50 i)) 178 8 'grey)))
(define up (and (>= (said) 0) (> (seconds) 1.5)))
(if up
  (begin
    (line 210 170 216 146 'ink 2)
    (text 216 136 "?" 'centre 'body 'bold)))
(if (>= (said) 1) (text 160 215 "someone wants more" 'centre 'small))
```

---

## Plan for it

You can plan for question time, like the rest of the talk. First, tell
people when you will take questions: "I'll take questions at the end."

Then write down three or four questions you think people may ask, and
practice short answers out loud.

This is also where your extra facts can live. A fact that did not fit
in the talk may be just right for a question.

```figure
(still (text 160 36 "plan for questions" 'centre 'body 'bold))
(sp-box 40 60 240 34 "\"Questions at the end\"" (= (said) 0))
(if (>= (said) 1) (sp-box 40 110 240 34 "3 or 4 likely questions" (= (said) 1)))
(if (>= (said) 2) (sp-box 40 160 240 34 "extra facts, ready" #t))
```

---

## Listen to the whole question

When someone asks a question, look at them and let them finish. Do not
interrupt, even if you think you know where it is going.

Why? Because the end of a question often changes it. "How much does the
trip cost..." sounds clear. But it may go on: "...for brothers and
sisters who come too?"

Jump in early, and you answer a question nobody asked.

```figure
(still (frame 20 60 280 80 'ink 1))
(text 34 90 "\"How much does the trip cost..." 'small)
(if (>= (said) 1) (text 34 120 "...for brothers and sisters?\"" 'small 'bold))
(if (>= (said) 2) (text 160 190 "let them finish" 'centre 'body 'bold))
```

---

## A pause is fine

When the question ends, it is fine to pause for a moment before you
answer. A short pause shows you are thinking about what they asked.

It also stops you from planning your answer while they are still
talking. Listen first. Then think.

```figure
(still
  (sp-box 20 90 80 34 "listen" #f)
  (sp-box 120 90 80 34 "pause" #f)
  (sp-box 220 90 80 34 "think" #f)
  (arrow 100 107 118 107 'ink 1)
  (arrow 200 107 218 107 'ink 1))
(sp-box 120 90 80 34 "pause" (= (said) 0))
(if (>= (said) 1) (sp-box 20 90 80 34 "listen" #t))
```

---

## Repeat it for the room

In a big room, not everyone hears a question from the audience. Often
the person asking sits at the front, facing away from everyone else.

So repeat it, or rephrase it: say it again in your own words, shorter
and clearer. "So the question is: how much does it cost to join?"

That does three jobs at once. Everyone hears the question. The asker
can tell you if you got it wrong. And you get a few seconds to think.

```figure
(still (text 160 40 "not everyone heard it" 'centre 'small))
(if (>= (said) 1) (sp-box 20 60 280 36 "\"So the question is: ...?\"" #t))
(if (>= (said) 2)
  (begin
    (sp-box 20 140 90 34 "all hear" #f)
    (sp-box 115 140 90 34 "you check" #f)
    (sp-box 210 140 90 34 "you think" #f)
    (text 160 210 "three jobs at once" 'centre 'small 'bold)))
```

---

## Not sure what they mean?

Sometimes you do not understand a question. Then ask. "Do you mean the
cost to join, or the cost of the trips?"

That is not rude. Answering the wrong question is what wastes
everyone's time.

```figure
(still (text 160 40 "\"What about the weekends?\"" 'centre 'small))
(if (>= (said) 0)
  (begin
    (arrow 160 52 90 90 'ink 1)
    (arrow 160 52 230 90 'ink 1)
    (sp-box 20 94 130 34 "meet then?" #f)
    (sp-box 170 94 130 34 "trips then?" #f)))
(if (>= (said) 1) (text 160 180 "ask: \"Do you mean...?\"" 'centre 'body 'bold))
```

---

## Answer briefly

A good answer is short. Answer the question that was asked. Link it to
your main message if you can. Then stop.

Speak to the whole room, not only to the person who asked. Others may
have wondered the same thing.

Then check: "Does that answer your question?"

```figure
(sp-box 80 14 160 34 "1. Listen to it all" #f)
(sp-box 80 68 160 34 "2. Repeat or rephrase" #f)
(sp-box 80 122 160 34
  (if (= (said) 0) "answer, link, stop" (if (= (said) 1) "to the whole room" "3. Answer briefly"))
  (<= (said) 1))
(sp-box 80 176 160 34 "4. Check it answered" (>= (said) 2))
(arrow 160 48 160 66 'ink 1.5)
(arrow 160 102 160 120 'ink 1.5)
(arrow 160 156 160 174 'ink 1.5)
```

---

## An example, slowly

Back to Sara and her swap shop. After the talk, someone asks: "So I was
thinking, because my cousin's school had one and it got really messy,
and, well, who is going to look after it?"

Sara listens to the end, without jumping in.

She rephrases: "So the question is: who will run the swap shop?"

She answers briefly: "Two volunteers each Friday, and I'm one of them.
That keeps it tidy, and it keeps it free."

Then she checks: "Does that answer it?" The asker nods. Next question.

```figure
(still (frame 20 20 280 200 'ink 1))
(if (= (said) 0) (text 34 50 "\"...who is going to look after it?\"" 'small))
(if (>= (said) 1) (text 34 50 "Listen: to the end" 'small))
(if (>= (said) 2) (text 34 80 "\"Who will run the swap shop?\"" 'small))
(if (>= (said) 3)
  (begin
    (text 34 110 "Answer: 2 volunteers, Fridays" 'small)
    (text 34 128 "link: tidy, and free" 'small)))
(if (>= (said) 4) (text 34 160 "Check: \"Does that answer it?\"" 'small 'bold))
```

---

## In short

Listen to the whole question. Rephrase it for the room. Answer briefly,
and check.

Four small steps, and question time becomes one more part of your talk
that you have planned for.

```figure
(sp-box 60 14 200 34 "1. Listen to it all" (>= (said) 0))
(sp-box 60 68 200 34 "2. Repeat or rephrase" (>= (said) 0))
(sp-box 60 122 200 34 "3. Answer briefly" (>= (said) 0))
(sp-box 60 176 200 34 "4. Check it answered" (>= (said) 0))
(arrow 160 48 160 66 'ink 1.5)
(arrow 160 102 160 120 'ink 1.5)
(arrow 160 156 160 174 'ink 1.5)
```
