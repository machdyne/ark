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
