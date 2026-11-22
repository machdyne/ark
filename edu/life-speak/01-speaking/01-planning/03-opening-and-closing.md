# Opening and closing

```lesson
(objective "Write an opening that wins attention and states the message, and a closing that repeats it.")
(minutes 20)
(keywords "opening (of a talk)" "hook (of a talk)" "closing (of a talk)")
```

You can start a talk so that people want to listen, and end it so that
they remember your main message.

A talk has a shape. The **opening** is its first part: it wins the
audience's attention and tells them what the talk is about. Then come
the key points. The **closing** is the last part: it brings the talk
back to the main message.

Aristotle said that a speech needs at least two parts, a statement and
its proof, and at most four: an introduction, the statement, the
argument and an ending. The shape here is close to his four.

Move the slider to walk through the shape.

```figure
(define k (slider 'part 0 4 0 "Part" 1))
(sp-shape '("Opening" "Key point 1" "Key point 2" "Key point 3" "Closing") k)
(caption (list-ref '("Win attention, give the message"
                     "Signpost, then the first key point"
                     "Signpost, then the second key point"
                     "Signpost, then the third key point"
                     "The message again, then a clear end") k))
```

```sources
(source "Aristotle, Rhetoric, Book 3, chapter 13 (translated by W. Rhys Roberts, 1924)")
```

```check
(choice
  (ask "What are the two jobs of an opening?")
  (right "Win attention, and say what the talk is about")
  (wrong "Thank everyone, and say sorry for being nervous"
    "Thanks are fine, but they do not tell listeners why to listen. An apology points them at your worries instead of your subject.")
  (wrong "Give all the details, so the rest is easy"
    "Details belong in the key points. The opening only gets listeners ready for them.")
  (hint "Look at the first box's caption in the figure."))
```

---

## The hook

The **hook** is the first sentence or two of a talk, chosen to make
listeners want to hear more. Some hooks that often work:

- **A question:** "Have you ever had a flat tire far from home?"
- **A short story of your own:** "Last spring, our class garden grew more beans than we could eat."
- **A thing to see:** hold up the broken toaster you will fix.

A surprising fact makes a hook too, but only if it is true and you
have checked where it comes from. Never make one up.

```check
(choice
  (ask "Which first sentence makes the best hook for a talk on learning to swim?")
  (right "\"Who here remembers the first time they put their face in the water?\"")
  (wrong "\"Um, hi, so my talk is about swimming, I guess.\""
    "This tells listeners the subject but gives them no reason to care. A hook makes them want to hear the next sentence.")
  (wrong "\"Swimming is a sport that some people do.\""
    "This is true but flat: listeners already know it. A hook invites them in, with a question, a story or something to see.")
  (hint "Which sentence makes you think of something of your own?"))
```

---

## The message, early

After the hook, say your main message, and if it helps, name your key
points: "Tonight I want to show you that our club should go by train,
for 3 reasons: cost, safety, and time together."

Then listeners know where the talk is going, and each signpost after
that fits a plan they already have.

```check
(choice
  (ask "Why name the main message near the start of a talk, instead of saving it for a surprise at the end?")
  (right "Listeners can follow each key point when they know where it leads")
  (wrong "So that listeners can leave early"
    "That is not the reason. Knowing the message early helps listeners make sense of everything after it.")
  (wrong "It is a rule that every talk must follow"
    "It is advice, not a rule. A story told for fun may save its ending. A talk that explains or persuades is easier to follow when the message comes early.")
  (hint "Think of a map before a trip."))
```

---

## The closing

The closing brings listeners back to the main message:

1. A signpost: "To sum up ..." or "So ...".
2. The main message again, and the key points in a few words.
3. A last line: what to do, or a picture to remember. Then stop, and
   say "Thank you."

Do not add a new idea in the closing. It would leave listeners
thinking about something you have not explained.

```check
(choice
  (ask "Ali (made up) ends his talk: \"... and that is cost. Oh, and also, cars are noisy. OK, that's it.\" What is wrong with this closing?")
  (right "It adds a new idea and never repeats the main message")
  (wrong "It is too short"
    "A closing can be short. The trouble is what it says: a new idea, and no main message.")
  (wrong "Nothing: the talk is over, so the end does not matter"
    "The end is what listeners hear last, so it can stay with them. Use it for the main message.")
  (hint "What does a closing bring listeners back to?"))
```

---

## Worked example

```example
(example
  (problem "Plan the opening and closing for a made-up talk. Main message: \"Our library lends tools, so try it before you buy.\"")
  (step "Hook: hold up a drill and ask, \"How many times will you use one of these in a year?\"")
  (step "Message and key points: \"You can borrow this from the library, and I will show you how, what it costs, and what you can get.\"")
  (step "Closing: \"So: before you buy a tool, check the library. It is free, it is easy, and it is just down the road. Thank you.\"")
  (answer "Opening: a hook, then the message and key points. Closing: the message again, then a clear end."))
```

```example
(example
  (problem "A made-up talk on a school repair club. The opening is done. Which closing fits?")
  (step "The main message: \"Our school should start a repair club.\"")
  (step (choice (ask "Which closing?")
    (right "\"So, let's start a repair club: it saves money and teaches skills. Join us on Friday. Thank you.\"")
    (wrong "\"Also, did you know some old phones have gold in them? Thanks.\"" "That is a new idea, and the message is gone. A closing brings listeners back to the main message.")))
  (answer "The closing repeats the message and ends clearly."))
```

---

## Practice

```check
(choice
  (ask "Which is the best last sentence for a talk?")
  (right "\"So: check the library before you buy. Thank you.\"")
  (wrong "\"Well, I think I'm out of time, sorry.\""
    "This ends on an apology, not on your message. Plan the last line so that listeners leave with the main message.")
  (wrong "\"Any... um... that's all, I guess?\""
    "Trailing off leaves listeners unsure if you have finished. A clear last line and a \"thank you\" tell them.")
  (hint "Which one repeats a message and ends clearly?"))
```

---

```check
(choice
  (ask "You find a great fact for your hook online, but you cannot find where it came from. What should you do?")
  (right "Leave it out, and use a question or a short story instead")
  (wrong "Use it: it makes a great hook"
    "A hook that turns out to be false makes listeners doubt everything after it. Use only facts you can check.")
  (wrong "Use it, but change the number a little to be safe"
    "Changing a number you cannot check only makes a new unchecked number. Leave it out.")
  (hint "Can you check that it is true?"))
```

---

## Try it

Away from the screen, write the first 2 sentences and the last 2
sentences of the talk you have been planning:

1. A hook, then your main message.
2. "So ..." with your main message again, then a last line.

Say them out loud. Can a friend tell you your main message after
hearing only those 4 sentences?

```check
(choice
  (ask "After your 4 sentences, a friend cannot say what your main message was. What should you fix first?")
  (right "Say the message more plainly in the opening and the closing")
  (wrong "Make the hook longer"
    "A longer hook can push the message further away. The message itself needs to be clearer and said plainly.")
  (hint "Which part is the friend missing?"))
```

So: the opening hooks listeners and gives the message, and the closing
gives the message again and ends clearly.
