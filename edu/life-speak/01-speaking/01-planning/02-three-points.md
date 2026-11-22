# Three key points

```lesson
(objective "Choose three key points that support a main message, and link them with signposts.")
(minutes 20)
(keywords "key point (of a talk)" "signpost (in a talk)")
```

You can hold up a main message with a few strong ideas, and help
listeners follow them one by one.

A **key point** is one of the few main ideas that support your main
message. Each key point is a reason, a step or a part of the message.
In a short talk, each key point gets its own short piece of time.

```figure
(sp-box 40 14 240 40 "Main message" #t)
(sp-box 8 150 96 36 "Key point 1" #f)
(sp-box 112 150 96 36 "Key point 2" #f)
(sp-box 216 150 96 36 "Key point 3" #f)
(arrow 56 148 120 58 'ink 1.5)
(arrow 160 148 160 58 'ink 1.5)
(arrow 264 148 200 58 'ink 1.5)
(caption "Each key point holds up the message")
```

```check
(choice
  (ask "Your main message is \"Our town needs a bike lane on Main Street.\" Which is a key point for it?")
  (right "A bike lane makes riding to school safer.")
  (wrong "Bikes were invented a long time ago."
    "That may be true, but it does not help listeners agree that the town needs a bike lane. A key point supports the main message.")
  (wrong "Our town needs a bike lane on Main Street."
    "That is the main message itself. Key points are the ideas that support it, such as reasons why.")
  (hint "Which choice gives a reason for the bike lane?"))
```

---

## Why three?

Many speakers plan 3 key points for a short talk. That is a habit, not
a law: 2 or 4 can work too. But 3 is few enough for listeners to keep
in mind, and enough to cover a subject from more than one side.

With 10 key points in a 3-minute talk, each one gets only a few
seconds, and listeners may remember few of them.

```check
(choice
  (ask "Kim (made up) plans 8 key points for a 2-minute talk. What is the best advice?")
  (right "Choose the 3 strongest and drop the rest")
  (wrong "Keep all 8 and speak faster"
    "Faster speech does not help listeners keep 8 ideas. Fewer, stronger points give each one time to stick.")
  (wrong "Keep all 8, since more points prove more"
    "More points can bury the best ones. A few clear ideas are easier to keep in mind than many rushed ones.")
  (hint "How much time would each of 8 points get in 2 minutes?"))
```

---

## Does it help the message?

Test each key point with one question: **does this help my main
message?** If it does not, cut it, however interesting it is. You can
keep it for the questions after the talk.

```check
(choice
  (ask "Main message: \"Everyone in our class can learn to cook one simple meal.\" Which key point does NOT belong?")
  (right "Some restaurants charge a lot for one dinner.")
  (wrong "Pasta with tomato sauce takes only a few ingredients."
    "This shows a simple meal is easy to make, so it supports the message.")
  (wrong "You can learn by watching someone at home cook once."
    "This shows that anyone can learn, so it supports the message.")
  (hint "Which choice is interesting but has nothing to do with learning to cook?"))
```

---

## An order that makes sense

Put your key points in an order listeners can follow. Some orders
that often work:

- **Time:** first, next, last (how to fix a tire).
- **Problem, cause, answer:** what is wrong, why, and what to do.
- **Weakest to strongest:** end with your best reason.

```check
(choice
  (ask "You explain how to plant a tree. Which order fits best?")
  (right "Time order: dig the hole, set the tree in, fill and water")
  (wrong "Weakest to strongest reason"
    "A how-to talk is a set of steps, not a set of reasons. Steps make most sense in the order you do them.")
  (wrong "Any order: listeners can sort it out"
    "Listeners cannot go back and reread a talk. An order that makes sense does the sorting for them.")
  (hint "Is this talk a set of reasons or a set of steps?"))
```

---

## Signposts

A reader can see where a new section starts. A listener cannot. A
**signpost** is a few words that tell listeners where they are in a
talk:

- "My first reason is ..."
- "Now, the second step ..."
- "The last thing to know is ..."

Signposts can feel too plain when you plan them. To a listener, they
are the headings of your talk.

```check
(choice
  (ask "Which sentence is a signpost?")
  (right "\"That brings me to my second point: cost.\"")
  (wrong "\"Bikes cost less than cars to run.\""
    "This is part of a key point, not a signpost. A signpost tells listeners that a new part of the talk is starting.")
  (wrong "\"Thank you all for coming tonight.\""
    "This is polite, but it does not show listeners where they are in the talk.")
  (hint "Which sentence tells listeners that something new is starting?"))
```

---

## Worked example

```example
(example
  (problem "Main message (made up): \"Our club should take its trip by train, not by car.\" Plan 3 key points and their signposts.")
  (step "Ask what supports the message: cost, safety, time together.")
  (step "Test each: does it help the message? All 3 do.")
  (step "Order: weakest to strongest, so end with the best reason.")
  (step "Signposts: \"First, the cost ...\", \"Second, safety ...\", \"And most of all ...\"")
  (answer "Key points: cost, safety, time together, joined by signposts."))
```

```example
(example
  (problem "Main message (made up): \"You can bake bread at home with 4 ingredients.\" Choose the order for the 3 key points: mix, let it rise, bake.")
  (step "These are steps, not reasons.")
  (step (choice (ask "So which order?")
    (right "Time order: mix, let it rise, bake")
    (wrong "Strongest first: bake, mix, let it rise" "Steps are not stronger or weaker. Listeners follow a recipe best in the order they would do it.")))
  (answer "Time order: mix, let it rise, bake."))
```

---

## Practice

```check
(choice
  (ask "What is a key point for?")
  (right "To support the main message")
  (wrong "To fit in as many facts as you can"
    "Facts that do not help the message crowd it out. Each key point is there to hold the message up.")
  (wrong "To give a second, different message"
    "Two messages pull a talk apart. Key points serve one message.")
  (hint "Think of the figure: what do the key points hold up?"))
```

---

```check
(choice
  (ask "Why do signposts matter more in a talk than in writing?")
  (right "Listeners cannot see headings or go back to reread")
  (wrong "Talks are longer than writing"
    "Many talks are short. The difference is that listeners hear each word once and cannot look back.")
  (wrong "Signposts make a talk sound more polite"
    "Signposts are not about politeness. They show listeners where they are, the way headings do on a page.")
  (hint "What can a reader do that a listener cannot?"))
```

---

## Try it

Take the main message you wrote in the last lesson. Away from the
screen:

1. Write 3 key points that support it, and test each one: does this
   help my message?
2. Put them in an order, and add a signpost to the start of each.
3. Say the 3 signposts out loud, one after the other.

```check
(choice
  (ask "While you test your key points, one turns out to be fun but off the subject. What do you do?")
  (right "Cut it, or keep it in case someone asks about it")
  (wrong "Keep it in: a fun fact wakes people up"
    "A fun fact that does not help the message pulls listeners away from it. Save it for later, when it might fit.")
  (hint "Does it help the main message?"))
```

So: a short talk rests on about 3 key points that support its main
message, in a sensible order, each one marked by a signpost.
