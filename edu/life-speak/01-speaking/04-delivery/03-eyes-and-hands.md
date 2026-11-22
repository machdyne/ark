# Eyes and hands

```lesson
(objective "Look at listeners across the whole room and use hands to help, not distract.")
(minutes 20)
(keywords "eye contact" "gesture")
```

You can include everyone in the room with your eyes, and let your
hands help your words instead of fighting them.

**Eye contact** is looking at the people you speak to. In a talk, a
simple way is: one thought, one person. Look at one listener while you
say a sentence or a thought, then move to another listener for the
next.

Customs differ: in some places, and for some people, long direct eye
contact feels rude or uncomfortable. Looking at faces, or just above
the eyes, works too. What matters is that listeners feel you are
talking to them.

```check
(choice
  (ask "Which is \"one thought, one person\"?")
  (right "Look at one listener for a sentence, then at another for the next")
  (wrong "Stare at one person for the whole talk"
    "That leaves everyone else out, and the one person may feel uneasy. Move to a new listener with each thought.")
  (wrong "Look quickly from face to face, a second each"
    "Darting eyes look nervous, and no one feels spoken to. Stay with one person for a whole thought.")
  (hint "How long do you stay with each person?"))
```

---

## The whole room

It is easy to look only at the friendliest face, or only at one side
of the room. Spread your eyes across all of it: left, middle and
right, front and back.

The figure shows a room from above. Move the slider to go through the
first 6 sentences of a talk.

```figure
(still
  (for-range 0 4 (lambda (r)
    (for-range 0 4 (lambda (c)
      (dot (+ 34 (* 18 c)) (+ 30 (* 18 r)) 'ink)
      (dot (+ 124 (* 18 c)) (+ 30 (* 18 r)) 'ink)
      (dot (+ 232 (* 18 c)) (+ 30 (* 18 r)) 'ink)))))
  (circle 160 168 8 'ink)
  (text 160 194 "You" 'centre 'small 'bold)
  (text 60 16 "left" 'centre 'tiny)
  (text 160 16 "middle" 'centre 'tiny)
  (text 260 16 "right" 'centre 'tiny))
(define k (slider 'sentence 1 6 1 "Sentence" 1))
(define tx (list-ref '(52 268 160 70 250 142) (- k 1)))
(define ty (list-ref '(84 30 66 30 84 30) (- k 1)))
(arrow 160 158 tx (+ ty 8) 'ink 1.5)
(ring tx ty 7 'ink 2)
(caption (string-append "Sentence " (fmt k 0) ": "
  (list-ref '("left, front" "right, back" "middle" "left, back" "right, front" "middle, back") (- k 1))))
```

```check
(choice
  (ask "Noor (made up) looks only at her friend in the front row on the left. What happens?")
  (right "The rest of the room, especially the back and the right, feels left out")
  (wrong "Nothing: one friendly face is all she needs"
    "A friendly face can help at the start, but the rest of the room feels unseen. Move across the whole room, front and back.")
  (wrong "Her friend will stop listening"
    "Her friend may be fine. The problem is everyone else, who never feels spoken to.")
  (hint "Who never gets looked at?"))
```

---

## Gestures

A **gesture** is a movement of your hands or arms that helps you say
something:

- holding up 3 fingers for "3 reasons";
- showing a size with your hands: "about this big";
- pointing at a picture or an object you are talking about;
- open hands, to welcome a question.

Make gestures a little bigger than in a chat, so the back row sees
them, and let them come with your words.

```check
(choice
  (ask "Which of these is a gesture that helps the talk?")
  (right "Holding up 2 fingers as you say \"my second point\"")
  (wrong "Clicking a pen on and off"
    "Clicking a pen is a movement, but it adds nothing to what you say, and listeners watch the pen instead. A gesture helps the words.")
  (wrong "Keeping your hands in your pockets the whole time"
    "That is not a gesture at all. Hands at rest are fine, but a gesture is a movement that helps you say something.")
  (hint "Which movement adds to what is being said?"))
```

---

## Hands at rest

Between gestures, let your hands rest: loosely at your sides, or
lightly together in front of you, or holding your card.

What distracts is fidgeting: clicking a pen, playing with hair,
jingling keys in a pocket, twisting a ring. Listeners watch the
movement instead of listening. Empty your pockets before you start.

```check
(choice
  (ask "Before a talk, Tom (made up) puts his keys and coins in his bag. Why?")
  (right "So he cannot jingle them while he speaks")
  (wrong "So they do not get lost"
    "That may be true, but the reason here is the talk: keys in a pocket invite fidgeting, and listeners hear and watch it.")
  (hint "What do nervous hands do with things in pockets?"))
```

---

## Standing

Stand with your weight on both feet, about hip-width apart. Rocking,
swaying or pacing up and down without a reason pulls eyes away from
your words.

Moving is fine when it has a reason: stepping toward the audience to
take a question, or walking to an object you want to show.

```check
(choice
  (ask "Which kind of moving helps a talk?")
  (right "Walking to the table to pick up the tool you are about to show")
  (wrong "Swaying from foot to foot the whole time"
    "Swaying has no reason, so it pulls eyes away from your words. Stand still on both feet, and move only with a reason.")
  (wrong "Pacing up and down to use up energy"
    "Pacing without a reason distracts. If you have energy to spare, put it into your voice and your gestures.")
  (hint "Which movement has a reason?"))
```

---

## Worked example

```example
(example
  (problem "Plan eyes and hands for the made-up line: \"There are 3 reasons to take the train.\"")
  (step "Eyes: say the whole sentence to one listener, on the right side of the room.")
  (step "Hands: hold up 3 fingers on \"3 reasons\".")
  (step "Then pause, and look at someone on the left for the first reason.")
  (answer "One listener for the sentence, 3 fingers for \"3 reasons\", a pause, then a new listener."))
```

```example
(example
  (problem "Ivy (made up) talks about a big pumpkin from the school garden. What gesture fits \"It was this big\"?")
  (step "The words point to a size.")
  (step (choice (ask "Which gesture?")
    (right "Hold both hands apart to show the size")
    (wrong "Point at the ceiling" "Pointing up does not show a size. The words ask for the hands to show how big.")))
  (answer "Hands held apart to show the size."))
```

---

## Practice

```check
(choice
  (ask "What should you do with your eyes while you read a number from your card?")
  (right "Look down to read it, then look up at a listener to say it")
  (wrong "Keep looking at the card while you say the whole sentence"
    "Then the sentence goes into the card. Glance down to read, then look up to speak.")
  (wrong "Never look at the card, even if you forget the number"
    "Your card is there to use. Glance at it, then speak to the room.")
  (hint "Read down, speak up."))
```

---

## Try it

Away from the screen, put 3 objects around a room -- a cushion on the
left, a cup in the middle, a book on the right -- as listeners.

Do a run-through of your talk, giving each sentence to one object and
moving around all 3. Use at least 2 gestures where they fit. If you
can, record a video and watch your hands.

```check
(choice
  (ask "In your recording, your hands keep tugging at your sleeve. What is a good fix?")
  (right "Rest your hands at your sides, or hold your card, between gestures")
  (wrong "Hold your hands behind your back for the whole talk"
    "That stops the tugging, but it also stops every gesture. Let your hands rest where they can still move when you need them.")
  (hint "Where can hands rest and still be ready to move?"))
```

So: give each thought to one listener across the whole room, use
gestures that help your words, and let your hands rest in between.
