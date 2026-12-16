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

# Lecture

## The back row

The volume of your voice is how loud it is. And the right volume is
easy to say: it is the one the person farthest from you can hear without
straining.

So speak to the back row, not the front. If the back row hears you,
everyone else does too.

Why not just trust your own ears? Because you are much nearer your own
mouth than anyone else is. Your voice always sounds louder to you than
it does across the room.

```figure
(still
  (circle 40 120 10 'warm)
  (text 40 150 "you" 'centre 'small)
  (for-range 0 4
    (lambda (r)
      (for-range 0 4
        (lambda (c) (circle (+ 110 (* 50 r)) (+ 60 (* 40 c)) 6 'grey))))))
(if (>= (said) 1)
  (begin
    (for-range 0 4
      (lambda (c) (circle 260 (+ 60 (* 40 c)) 6 'ink)))
    (text 260 214 "back row" 'centre 'small 'bold)))
(define w (modulo (* 60 (seconds)) 200))
(if (>= (said) 1) (arc 40 120 (+ 20 w) -20 20 'cool 1))
(if (>= (said) 2) (text 110 214 "louder to you" 'centre 'small))
```

---

## Ask

Many speakers are quieter than they think, especially when they are
nervous.

If you are not sure, ask at the very start: "Can everyone at the back
hear me?" It takes two seconds, and it saves a whole talk that half
the room missed.

```figure
(still (text 160 40 "quieter than you think" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (sp-box 20 90 280 40 "\"Can everyone at the back hear me?\"" #t)
    (text 160 180 "two seconds" 'centre 'small)))
```

---

## Loud, not shouting

A strong voice comes from a full breath, not a tight throat. So stand
up straight, with both feet on the floor.

Take a breath before each sentence, not halfway through it.

And look up. If your face points down at your notes, your voice goes
down into the page.

Shouting is not the answer. It strains your voice and sounds angry.
Speak firmly, the way you would call to a friend across a quiet street.

```figure
(still (text 160 36 "a strong voice" 'centre 'body 'bold))
(sp-box 40 60 240 30 "stand straight" (= (said) 0))
(sp-box 40 100 240 30 "breathe before a sentence" (= (said) 1))
(sp-box 40 140 240 30 "look up" (= (said) 2))
(if (>= (said) 3) (text 160 206 "firm, not shouting" 'centre 'small 'bold))
```

---

## Pace

The pace of speaking is how fast you speak. It is measured in words per
minute.

To find your own pace, take part of your talk and read it aloud for
exactly one minute, at your normal speed. Then count the words. That
number is your pace.

Yours might be one hundred and twenty, or one hundred and fifty. There
is no right number. What matters is that you know yours.

```figure
(still
  (text 160 40 "words per minute" 'centre 'body 'bold)
  (clock-dial 90 130 50))
(clock-hands 90 130 50 12 0 (modulo (floor (* 6 (seconds))) 60))
(if (>= (said) 1)
  (begin
    (text 210 120 "read for 1 minute" 'centre 'small)
    (text 210 140 "count the words" 'centre 'small)))
(if (>= (said) 2) (text 160 214 "that number is your pace" 'centre 'small 'bold))
```

---

## From pace to time

Your pace and the length of your talk give you its time. The minutes
are the words divided by the words per minute.

Say your talk is four hundred and eighty words. At one hundred and
sixty words a minute, that is three minutes.

At one hundred and twenty words a minute, the same talk takes four.
The slower speaker needs a shorter talk to fit the same limit.

```figure
(still (text 160 54 "minutes = words / pace" 'centre 'body 'bold))
(number-line 40 280 140 0 6 1 1)
(if (>= (said) 1)
  (begin
    (text 160 95 "480 words" 'centre 'small 'bold)
    (nl-mark 3 'warm)
    (text 100 196 "at 160: 3 min" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (nl-mark 4 'cool)
    (text 230 196 "at 120: 4 min" 'centre 'small)))
```

---

## An example, slowly

Here is a made-up case. Kofi reads his talk aloud for one minute and
counts one hundred and forty words. That is his pace.

His whole talk is seven hundred words, and the limit is four minutes.

Seven hundred divided by one hundred and forty is five. So the talk
takes five minutes: one minute over.

How much should he cut? One minute at his pace is one hundred and forty
words. So he cuts about that many: an example, or a side story.

He does not plan to talk faster. That is the next idea.

```figure
(still (frame 20 20 280 200 'ink 1))
(text 34 46 "Kofi" 'small 'bold)
(text 34 72 "pace: 140 words a minute" 'small)
(if (>= (said) 1) (text 34 96 "talk: 700 words, limit 4 min" 'small))
(if (>= (said) 2) (text 34 120 "700 / 140 = 5 minutes" 'small 'bold))
(if (>= (said) 3) (text 34 144 "cut 1 minute = 140 words" 'small))
(if (>= (said) 4) (text 34 176 "not: talk faster" 'small))
(if (>= (said) 4) (line 34 172 150 172 'ink 1.5))
```

---

## Change the pace

A talk at one even speed and one even tone is hard to listen to. Let
your pace and your voice change, the way they do in a conversation.

Slow down for your main message, and for anything new or hard. Slowing
down tells listeners: this part matters.

Lean on the key words. "This costs nothing." Hear how the word
"nothing" carries the sentence?

And keep your voice up to the end of each sentence, so the last words
do not fade away.

```figure
(still (text 160 36 "change the pace" 'centre 'body 'bold))
(define (bars x y hs)
  (let loop ((l hs) (i 0))
    (if (pair? l)
      (begin
        (rect (+ x (* 14 i)) (- y (car l)) 10 (car l) 'grey)
        (loop (cdr l) (+ i 1))))))
(bars 40 110 '(20 20 20 20 20 20 20 20 20 20 20 20 20 20 20 20 20))
(text 160 130 "one even speed" 'centre 'small)
(if (>= (said) 1)
  (begin
    (bars 40 200 '(20 24 18 22 40 40 40 22 16 24 20 18 30 34 28 26 24))
    (text 160 215 "slow and strong where it matters" 'centre 'small)))
```

---

## Rushing

The most common slip is rushing. Many speakers speed up when they are
nervous, often without noticing.

Clear words that come too fast are still hard to follow. If a friend
says they heard every word but lost the thread, that usually means too
fast, not too quiet.

So if in doubt, slow down.

```figure
(still
  (text 160 40 "rushing" 'centre 'body 'bold)
  (text 40 66 "nervous: faster and faster" 'small)
  (for-range 0 12
    (lambda (i) (rect (- (+ 40 (* 22 i)) (* 0.5 i i)) 74 10 14 'warm))))
(if (>= (said) 1)
  (begin
    (text 160 124 "heard every word," 'centre 'small)
    (text 160 142 "lost the thread" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 40 170 "slowed down: room to follow" 'small)
    (for-range 0 9
      (lambda (i) (rect (+ 40 (* 24 i)) 178 14 14 'cool)))
    (text 160 214 "if in doubt, slow down" 'centre 'body 'bold)))
```

---

## In short

Speak to the back row, with a full breath, not a shout.

Find your pace in words per minute, and use it to time your talk.

And slow down for what matters most.

```figure
(sp-box 40 50 240 34 "the back row" (= (said) 0))
(sp-box 40 100 240 34 "words / pace = minutes" (= (said) 1))
(sp-box 40 150 240 34 "slow for what matters" (= (said) 2))
```
