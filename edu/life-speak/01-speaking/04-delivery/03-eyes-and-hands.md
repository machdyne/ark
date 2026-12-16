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

# Lecture

## One thought, one person

Eye contact is looking at the people you speak to. In a talk, there is
a simple way to do it: one thought, one person.

Look at one listener while you say a sentence or a thought. Then move
to another listener for the next one.

That listener feels spoken to, for a moment. And so, one by one, does
everyone else.

```figure
(still
  (for-range 0 3 (lambda (r)
    (for-range 0 4 (lambda (c)
      (dot (+ 40 (* 18 c)) (+ 56 (* 20 r)) 'ink)
      (dot (+ 133 (* 18 c)) (+ 56 (* 20 r)) 'ink)
      (dot (+ 226 (* 18 c)) (+ 56 (* 20 r)) 'ink)))))
  (circle 160 170 8 'ink)
  (text 160 196 "you" 'centre 'small 'bold))
(define k (if (>= (said) 1) (modulo (floor (/ (seconds) 2.5)) 4) 0))
(define tx (list-ref '(58 262 151 76) k))
(define ty (list-ref '(76 56 96 56) k))
(arrow 160 160 tx (+ ty 8) 'ink 1.5)
(ring tx ty 7 'ink 2)
(if (>= (said) 1) (text 160 214 "a new listener each thought" 'centre 'small))
```

---

## Not a stare, not a dart

Two things go wrong. Some speakers stare at one person for the whole
talk. Everyone else is left out, and that one person may feel uneasy.

Others let their eyes dart from face to face, a second each. That looks
nervous, and nobody feels spoken to.

The fix for both is the same: stay with one person for one whole
thought, then move on.

```figure
(still (text 160 36 "how long on each person?" 'centre 'body 'bold))
(sp-box 40 60 240 34 "the whole talk: a stare" (= (said) 0))
(sp-box 40 110 240 34 "a second each: a dart" (= (said) 1))
(sp-box 40 160 240 34 "one whole thought" (= (said) 2))
```

---

## Customs differ

Customs differ. In some places, and for some people, long direct eye
contact feels rude or uncomfortable.

Looking at faces, or just above the eyes, works too. What matters is
that listeners feel you are talking to them, not to the wall or the
floor.

```figure
(still
  (ring 160 100 44 'ink 1.5)
  (ring 144 92 6 'ink 1.5)
  (ring 176 92 6 'ink 1.5)
  (arc 160 108 18 200 340 'ink 1.5))
(if (>= (said) 1)
  (begin
    (line 130 72 190 72 'warm 3)
    (text 160 180 "faces, or just above the eyes" 'centre 'small)
    (text 160 202 "talking to them" 'centre 'small 'bold)))
```

---

## The whole room

It is easy to look only at the friendliest face, or only at one side
of the room. The rest of the room starts to feel unseen.

So spread your eyes across all of it: left, middle and right, front and
back. Watch the ring move through six sentences of a talk.

A friendly face is a good place to start. Just do not stay there.

```figure
(still
  (for-range 0 4 (lambda (r)
    (for-range 0 4 (lambda (c)
      (dot (+ 40 (* 18 c)) (+ 50 (* 18 r)) 'ink)
      (dot (+ 133 (* 18 c)) (+ 50 (* 18 r)) 'ink)
      (dot (+ 226 (* 18 c)) (+ 50 (* 18 r)) 'ink)))))
  (circle 160 180 8 'ink)
  (text 160 206 "you" 'centre 'small 'bold)
  (text 67 36 "left" 'centre 'small)
  (text 160 36 "middle" 'centre 'small)
  (text 253 36 "right" 'centre 'small))
(define k (if (>= (said) 1) (modulo (floor (/ (seconds) 2)) 6) 0))
(define tx (list-ref '(40 280 151 58 262 169) k))
(define ty (list-ref '(104 50 86 50 104 50) k))
(arrow 160 170 tx (+ ty 8) 'ink 1.5)
(ring tx ty 7 'ink 2)
(if (= (said) 0) (text 160 150 "only one side?" 'centre 'small))
```

---

## Read down, speak up

What about your card? Glance down to read it. Then look up at a
listener to say the words.

If you keep your eyes on the card while you talk, the sentence goes
into the card. Your card is there to use. Just read down, then speak
up.

```figure
(still
  (frame 40 120 80 50 'ink 1.5)
  (text 80 150 "2. WASTE" 'centre 'small)
  (circle 240 80 10 'ink)
  (circle 240 110 10 'ink))
(define up (or (>= (said) 1) (< (modulo (seconds) 4) 2)))
(if up
  (arrow 140 120 222 92 'ink 2)
  (arrow 140 80 116 118 'ink 2))
(text 160 210 (if up "speak up" "read down") 'centre 'body 'bold)
```

---

## Gestures

A gesture is a movement of your hands or arms that helps you say
something. Hold up three fingers for "three reasons". Show a size with
your hands: "about this big". Point at the picture you are talking
about. Open your hands to welcome a question.

Make your gestures a little bigger than in a chat, so the back row can
see them. And let them come with your words, not before or after.

```figure
(still (text 160 36 "gestures that help" 'centre 'body 'bold))
(sp-box 20 60 135 34 "3 fingers" #f)
(sp-box 165 60 135 34 "\"this big\"" #f)
(sp-box 20 110 135 34 "point at it" #f)
(sp-box 165 110 135 34 "open hands" #f)
(if (>= (said) 1) (text 160 190 "bigger, and with the words" 'centre 'small 'bold))
```

---

## Hands at rest

Between gestures, let your hands rest. Loosely at your sides, lightly
together in front of you, or holding your card.

What distracts is fidgeting: clicking a pen, playing with your hair,
jingling keys, twisting a ring. Listeners watch the movement instead of
listening.

So empty your pockets before you start. Keys and coins in a pocket are
an invitation to nervous hands.

```figure
(still (text 160 36 "between gestures" 'centre 'body 'bold))
(sp-box 40 60 240 34 "at rest: sides, card" (= (said) 0))
(if (>= (said) 1)
  (begin
    (text 160 130 "pen, hair, keys, ring" 'centre 'small)
    (line 90 126 230 126 'ink 2)))
(if (>= (said) 2) (sp-box 40 160 240 34 "empty your pockets" #t))
```

---

## Standing

Stand with your weight on both feet, about hip-width apart.

Rocking, swaying, or pacing up and down for no reason pulls eyes away
from your words.

Moving is fine when it has a reason: walking to the table to pick up
the thing you want to show, or stepping toward someone to take their
question.

```figure
(still
  (line 40 200 280 200 'ink 1))
(define sway (if (= (said) 1) (* 14 (sin (* 3 (seconds)))) 0))
(define cx (+ 160 sway))
(circle cx 80 12 'ink)
(line cx 92 cx 150 'ink 3)
(line cx 150 (- 160 14) 198 'ink 2)
(line cx 150 (+ 160 14) 198 'ink 2)
(if (= (said) 0) (text 160 215 "both feet" 'centre 'small))
(if (= (said) 1) (text 160 215 "swaying pulls eyes" 'centre 'small))
(if (>= (said) 2) (text 160 215 "move with a reason" 'centre 'small 'bold))
```

---

## A line, slowly

Here is a made-up line from a talk: "Our park needs two things: shade
and water."

Eyes: Malik says the whole sentence to one listener, on the right side
of the room.

Hands: on "two things", he holds up two fingers, a little higher than
he would in a chat.

Then he pauses, lets his hands rest, and turns to someone on the left
for the first thing: shade.

```figure
(still (frame 20 20 280 60 'ink 1))
(text 160 46 "\"Our park needs two things:" 'centre 'small)
(text 160 64 "shade and water.\"" 'centre 'small)
(if (>= (said) 1) (text 40 110 "eyes: one listener, right" 'small))
(if (>= (said) 2) (text 40 136 "hands: 2 fingers on \"two\"" 'small))
(if (>= (said) 3)
  (begin
    (text 40 162 "pause, hands rest" 'small)
    (text 40 188 "then: a listener on the left" 'small 'bold)))
```

---

## In short

Give each thought to one listener, and move across the whole room.

Use gestures that help your words. Between them, let your hands rest,
and stand still on both feet.

```figure
(sp-box 40 60 240 34 "one thought, one person" (= (said) 0))
(if (>= (said) 1) (sp-box 40 120 240 34 "gestures, then rest" #t))
```
