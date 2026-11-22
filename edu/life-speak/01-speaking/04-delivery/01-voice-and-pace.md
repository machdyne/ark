# Voice and pace

```lesson
(objective "Speak loud enough for the back of the room and at a pace listeners can follow, and work out a talk's length from its pace.")
(minutes 25)
(keywords "volume (of a voice)" "pace (of speaking)")
```

You can make sure everyone in the room hears you, and speak at a speed
they can follow.

The **volume** of your voice is how loud it is. The right volume is
the one the person farthest from you can hear without straining. So
speak to the back row, not to the front.

Many speakers are quieter than they think, especially when nervous. If
you are not sure, ask at the start: "Can everyone at the back hear
me?"

```check
(choice
  (ask "You are speaking in a classroom without a microphone. Who should you make sure can hear you?")
  (right "The people in the back row")
  (wrong "The people in the front row"
    "If only the front row hears you, everyone behind them misses the talk. Aim your voice at the people farthest away.")
  (wrong "Yourself: if you can hear it, so can they"
    "You are much nearer your own mouth than anyone else is, so your voice sounds louder to you than to someone across the room.")
  (hint "Who is hardest to reach?"))
```

---

## Loud, not shouting

A strong voice comes from a full breath, not from a tight throat:

- stand up straight, with both feet on the floor;
- take a breath before each sentence, not halfway through;
- open your mouth and look up, not down at your notes.

Shouting strains your voice and sounds angry. Speak firmly, as you
would to a friend across a street.

```check
(choice
  (ask "Your voice keeps fading while you read from your notes. What is the most likely cause?")
  (right "You are looking down, and your voice goes down into the page")
  (wrong "Your notes are too short"
    "Short notes are good: they let you look up. The fading comes from speaking down into the page.")
  (wrong "You need to shout"
    "Shouting strains your voice. Looking up, standing straight and breathing well are usually enough.")
  (hint "Where is your face pointing?"))
```

---

## Pace

The **pace** of speaking is how fast you speak. It is measured in
words per minute. To find your own pace, read part of your talk aloud
for exactly 1 minute, at your normal speed, and count the words.

Your pace and the length of your talk give its time:

**minutes = words ÷ words per minute**

The figure is for a made-up talk of 450 words. Move the slider to
change the pace.

```figure
(define p (slider 'pace 90 180 150 "Pace" 10))
(define m (/ 450 p))
(number-line 30 290 120 0 5 1 1)
(nl-mark m 'warm (string-append (fmt m 1) " min"))
(text 160 60 "450 words" 'centre 'body 'bold)
(caption (string-append "At " (fmt p 0) " words a minute"))
```

```check
(number
  (ask "Suppose you speak at 150 words per minute. How many minutes does a 450-word talk take?")
  (answer 3) (unit "minutes")
  (from "450 / 150")
  (wrong-if 300 "300 is 450 minus 150. Divide the words by the words per minute instead.")
  (hint "Divide the number of words by the words per minute.")
  (hint "450 ÷ 150 = ?"))
```

---

## Change the pace

A talk at one even speed and one even tone is hard to listen to. Let
your pace and your voice change, as they do in a conversation:

- slow down for your main message and anything new or hard;
- stress the key words: "This costs **nothing**.";
- keep your voice up to the end of each sentence, so the last words
  do not fade away.

Many speakers rush, especially when they are nervous. If in doubt,
slow down.

```check
(choice
  (ask "Where in a talk should you slow down?")
  (right "At the main message, and at anything new or hard")
  (wrong "At the jokes, so they last longer"
    "A joke does not need slowing down. The slow parts are the ones listeners must not miss: the main message and the hard ideas.")
  (wrong "Nowhere: one steady speed is best"
    "One speed all the way through is hard to listen to. Slowing down for what matters tells listeners it matters.")
  (hint "Which parts must listeners not miss?"))
```

---

## Worked example

```example
(example
  (problem "Nia (made up) reads her talk aloud for 1 minute and counts 130 words. Her whole talk is 520 words. How long is it?")
  (step "Her pace is 130 words per minute.")
  (step "Minutes = words ÷ words per minute = 520 ÷ 130.")
  (step "520 ÷ 130 = 4 minutes.")
  (answer "4 minutes."))
```

```example
(example
  (problem "Leo (made up) speaks at 120 words per minute. His talk is 600 words, and the limit is 4 minutes. Is it too long?")
  (step "Minutes = 600 ÷ 120.")
  (step (number (ask "How many minutes is that?") (answer 5) (from "600 / 120")
    (wrong-if 480 "480 is 600 minus 120. Divide the words by the pace.")))
  (answer "5 minutes: 1 minute over the limit, so he cuts about 120 words."))
```

---

## Practice

```check
(number
  (ask "Suppose you speak at 140 words per minute. How many words fit in a 3-minute talk?")
  (answer 420) (unit "words")
  (from "140 * 3")
  (wrong-if 143 "That adds 3 to 140. Each of the 3 minutes holds 140 words, so multiply.")
  (hint "Each minute holds 140 words. How many in 3 minutes?"))
```

---

```check
(choice
  (ask "A friend says your talk was hard to follow, though every word was clear. What is the most likely fix?")
  (right "Slow down, and slow down most at the main message")
  (wrong "Speak louder"
    "Your friend could hear every word, so volume is not the trouble. Clear words that are hard to follow often mean too fast.")
  (wrong "Add more key points"
    "More points give listeners even more to keep up with. Slowing down helps them follow what is there.")
  (hint "They could hear you. So what made it hard?"))
```

---

## Try it

Away from the screen:

1. Read part of your talk out loud for exactly 1 minute, with a timer,
   at your normal speed. Count the words: that is your pace.
2. Divide the words of your whole talk by your pace, and compare it
   with your time limit.
3. Stand at one end of a room, and say your first sentence to the far
   wall, loud enough to be heard there, without shouting.

```check
(number
  (ask "Your 1-minute count is 125 words, and your talk is 500 words. How many minutes will it take?")
  (answer 4) (unit "minutes")
  (from "500 / 125")
  (wrong-if 375 "375 is 500 minus 125. Divide the words by the pace.")
  (hint "Minutes = words ÷ words per minute."))
```

So: speak to the back row, find your pace in words per minute, and
slow down for what matters most.
