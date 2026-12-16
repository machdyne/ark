# Feeling steadier

```lesson
(objective "Use slow breathing, preparation and a warm-up to feel steadier before and during a talk.")
(minutes 20)
(keywords "warm-up (for speaking)")
```

You can do a few simple things before and during a talk that help you
feel steadier. None of them switches nerves off, and you do not need
them to go away: the aim is to speak well while you feel them.

## Preparation first

The steadiest thing you can bring to a talk is preparation: a clear
main message, speaking notes you know, and several timed run-throughs.
When you know the talk, there is less to worry about.

Many speakers also learn their first sentence by heart. The start is
when nerves are often strongest, and a sure first sentence gets you
going.

```check
(choice
  (ask "Which helps most with nerves in the week before a talk?")
  (right "Several run-throughs, out loud, with your notes")
  (wrong "Trying not to think about the talk at all"
    "Pushing the talk out of your mind leaves it unprepared, and that gives you more to worry about on the day. Practice builds the feeling that you know what you are doing.")
  (wrong "Writing a longer script"
    "A longer script gives you more to read, not more to stand on. Run-throughs with short notes prepare you to speak.")
  (hint "What makes you feel you know the talk?"))
```

---

## Slow breathing

When you are nervous, you may breathe faster than usual. Many people find that a few slow breaths, with the breath out longer
than the breath in, help them feel calmer.

One way to do it: breathe in through your nose while you count to 4,
then breathe out slowly through your mouth while you count to 6. Do
this 4 or 5 times. If it makes you dizzy, stop and breathe normally.

Follow the bar in the figure for a few breaths.

```figure
(still
  (frame 130 30 60 160 'ink 1.5)
  (caption "In for 4, out for 6"))
(define t (- (seconds) (* 10 (floor (/ (seconds) 10)))))
(define in? (< t 4))
(define level (if in? (/ t 4) (- 1 (/ (- t 4) 6))))
(define n (if in? (+ 1 (floor t)) (+ 1 (floor (- t 4)))))
(rect 132 (- 188 (* 156 level)) 56 (* 156 level) 'cool)
(text 160 22 (if in? "Breathe in" "Breathe out") 'centre 'body 'bold)
(text 230 116 (fmt n 0) 'centre 'big)
```

```check
(choice
  (ask "In this way of breathing, which part is longer?")
  (right "The breath out")
  (wrong "The breath in"
    "Here the breath in is the shorter part: a count of 4. The breath out is slower, a count of 6.")
  (wrong "Holding the breath"
    "This way of breathing has no holding at all: just in for 4, then slowly out for 6.")
  (hint "Watch the bar: does it fill or empty more slowly?"))
```

---

## A warm-up

A **warm-up** for speaking is a few minutes of getting your body and
voice ready just before a talk, as an athlete warms up before a race.
For example:

- shake out your hands and roll your shoulders;
- hum, or say a few lines out loud, to wake your voice;
- say your first sentence out loud, slowly;
- take a few slow breaths.

Do it somewhere quiet if you can: a hallway, an empty room.

```check
(choice
  (ask "Which of these is part of a warm-up for speaking?")
  (right "Humming and saying your first sentence out loud")
  (wrong "Reading your notes silently 10 more times"
    "Silent reading does not wake your voice or loosen your body. A warm-up gets both ready to speak.")
  (wrong "Running up and down stairs until you are out of breath"
    "Being out of breath makes speaking harder. A warm-up is gentle: loosen up, wake the voice, breathe slowly.")
  (hint "A warm-up gets your body and voice ready."))
```

---

## On the day

A few habits take away surprises:

- arrive early, see the room, and stand where you will stand;
- check anything you need: the screen, the microphone, your notes;
- have water nearby, for a dry mouth;
- find one or two friendly faces to look at first.

```check
(choice
  (ask "Why arrive early and stand where you will speak?")
  (right "So the room and the equipment hold no surprises when you start")
  (wrong "So you can leave early if the nerves get too bad"
    "Arriving early is about removing surprises, not about leaving. A room you have already seen is one less thing to worry about.")
  (wrong "To practice your whole talk in front of the people as they arrive"
    "Your talk is for later. Arriving early lets you check the room and equipment while there is still time to fix things.")
  (hint "What could go wrong with a room you have never seen?"))
```

---

## During the talk

If your heart races in the middle of a talk:

- pause, and breathe out slowly before the next sentence;
- slow down: many people speed up when they are nervous;
- look at a friendly face;
- take a sip of water.

For many speakers, nerves are strongest at the start and ease once the
talk is under way.

```check
(choice
  (ask "Halfway through a talk, you notice you are rushing. What helps?")
  (right "Pause, breathe out slowly, and start the next sentence more slowly")
  (wrong "Speed up even more to get it over with"
    "Rushing makes the talk harder to follow and can make you feel more flustered. A pause and a slow breath out help you steady.")
  (wrong "Stop and tell the audience you are too nervous to go on"
    "A short pause and a slow breath are usually enough. The audience may not even have noticed.")
  (hint "Which choice slows things down?"))
```

---

## Worked example

```example
(example
  (problem "Make a plan for the day of a made-up 5-minute talk at 2 o'clock.")
  (step "The days before: several timed run-throughs with the notes, on more than one day.")
  (step "Arrive at 1:40: see the room, check the screen, put water nearby.")
  (step "At 1:50: a warm-up in the hallway, then 5 slow breaths.")
  (step "At 2:00: say the first sentence, learned by heart, slowly.")
  (answer "Prepare over several days, arrive early, warm up, breathe slowly, and start with a sure first sentence."))
```

```example
(example
  (problem "Five minutes before his talk, Sam (made up) feels his heart racing. What can he do now?")
  (step "He cannot add more practice now.")
  (step (choice (ask "So what helps most in the next 5 minutes?")
    (right "A short warm-up, a few slow breaths, and his first sentence out loud")
    (wrong "Rewriting his whole talk" "Changing the talk at the last minute adds new things to remember. A warm-up and slow breaths help him use the practice he has done.")))
  (answer "A warm-up, a few slow breaths, and his first sentence out loud."))
```

---

## Practice

```check
(choice
  (ask "What is the aim of these habits?")
  (right "To help you speak well while you still feel some nerves")
  (wrong "To make nerves vanish for good"
    "No habit promises that. Nerves may still come; these habits help many people feel steadier and speak well anyway.")
  (wrong "To hide your nerves by talking faster"
    "Speed makes a talk harder to follow. The aim is to feel steadier, and to slow down, not to rush.")
  (hint "Do the habits switch nerves off?"))
```

---

## Try it

Away from the screen, try the whole routine once:

1. 5 slow breaths: in for 4, out for 6.
2. A short warm-up: shake out your hands, hum, say your first sentence.
3. A full run-through of your talk, with a timer.

Notice how you feel before and after the breathing.

```check
(choice
  (ask "You try the slow breaths, and you feel a little dizzy. What should you do?")
  (right "Stop and breathe normally")
  (wrong "Breathe in faster and deeper"
    "Faster, deeper breathing can make dizziness worse. Stop and let your breathing go back to normal.")
  (hint "Dizziness is a sign to stop the exercise, not to push harder."))
```

So: prepare well, breathe slowly, warm up, and arrive early, and you
can speak well even while you feel nervous.

# Lecture

## The real aim

Here is a promise this lesson will not make: that your nerves will
vanish. Nothing switches them off for good.

But you do not need them to go away. The aim is to speak well while you
feel them. And there are simple things, before and during a talk, that
help many people feel steadier.

```figure
(still (text 160 40 "the aim" 'centre 'body 'bold))
(sp-box 40 70 240 34 "nerves gone" #f)
(if (>= (said) 0) (line 40 87 280 87 'ink 2))
(if (>= (said) 1) (sp-box 40 140 240 34 "speak well, nerves and all" #t))
```

---

## Preparation first

The steadiest thing you can bring to a talk is preparation. A clear
main message. Speaking notes you know. Several timed run-throughs, out
loud, on more than one day.

When you know the talk, there is simply less to worry about. Trying not
to think about it does the opposite: you arrive unprepared, and then
there is a lot to worry about.

```figure
(still (text 160 36 "the steadiest thing" 'centre 'body 'bold))
(sp-box 40 60 240 30 "a clear message" #f)
(sp-box 40 100 240 30 "notes you know" #f)
(sp-box 40 140 240 30 "timed run-throughs" #f)
(if (>= (said) 1) (text 160 200 "know it: less to worry about" 'centre 'small 'bold))
```

---

## A sure first sentence

Many speakers learn their first sentence by heart. There is a good
reason. The start is when nerves are often strongest.

A first sentence you know cold gets you going. By the time you reach
your first key point, you are already talking, and talking is easier to
keep doing than to start.

```figure
(still
  (line 40 180 280 180 'ink 1)
  (text 160 206 "time in the talk" 'centre 'small)
  (text 40 40 "nerves" 'small))
(graph 40 50 240 130 0 10 0 10)
(if (>= (said) 1)
  (begin
    (rect 40 50 40 130 'grey)
    (text 100 70 "first sentence" 'small 'bold)))
(plot (lambda (x) (+ 2 (* 7 (exp (* -0.35 x))))) 'ink 2)
```

---

## Slow breathing

When you are nervous, you may breathe faster. Many people find that a
few slow breaths help, with the breath out longer than the breath in.

Breathe in through your nose while you count to four. Then breathe out
slowly through your mouth while you count to six. Do it four or five
times.

Try it now with the bar. And if it ever makes you dizzy, stop and
breathe normally.

```figure
(still
  (frame 130 40 60 150 'ink 1.5)
  (text 160 214 "in for 4, out for 6" 'centre 'small))
(define t (- (seconds) (* 10 (floor (/ (seconds) 10)))))
(define in? (< t 4))
(define level (if in? (/ t 4) (- 1 (/ (- t 4) 6))))
(define n (if in? (+ 1 (floor t)) (+ 1 (floor (- t 4)))))
(if (>= (said) 1)
  (begin
    (rect 132 (- 188 (* 146 level)) 56 (* 146 level) 'cool)
    (text 160 30 (if in? "Breathe in" "Breathe out") 'centre 'body 'bold)
    (text 240 120 (fmt n 0) 'centre 'big)))
(if (>= (said) 2) (text 70 120 "dizzy? stop" 'centre 'small))
```

---

## A warm-up

An athlete warms up before a race. A warm-up for speaking is the same
idea: a few minutes of getting your body and voice ready, just before
you speak.

Shake out your hands and roll your shoulders. Hum, or say a few lines
out loud, to wake your voice up. Say your first sentence slowly. Then
take a few slow breaths.

Find somewhere quiet if you can: a hallway, an empty room.

```figure
(still (text 160 36 "a warm-up" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (sp-box 20 60 135 34 "shake, roll" #f)
    (sp-box 165 60 135 34 "hum" #f)
    (sp-box 20 110 135 34 "first sentence" #f)
    (sp-box 165 110 135 34 "slow breaths" #f)))
(if (>= (said) 2) (text 160 190 "somewhere quiet" 'centre 'small))
```

---

## On the day

A few habits take away surprises. Arrive early. See the room, and
stand where you will stand.

Check anything you need: the screen, the microphone, your notes. Have
water nearby, for a dry mouth.

And find one or two friendly faces to look at first. A nod or a smile
from the audience is a good start.

```figure
(still
  (frame 30 30 260 170 'ink 1)
  (rect 130 40 60 30 'grey)
  (text 160 90 "screen" 'centre 'small))
(if (>= (said) 0)
  (begin
    (circle 160 120 8 'warm)
    (text 160 148 "you, early" 'centre 'small)))
(if (>= (said) 1)
  (begin
    (rect 220 114 8 16 'cool)
    (text 240 148 "water" 'centre 'small)))
(for-range 0 6
  (lambda (i) (circle (+ 70 (* 36 i)) 178 6 'grey)))
(if (>= (said) 2)
  (begin
    (circle 106 178 6 'ink)
    (circle 214 178 6 'ink)
    (text 160 214 "friendly faces first" 'centre 'small)))
```

---

## During the talk

Say your heart races in the middle of the talk. Pause, and breathe out
slowly before the next sentence.

Slow down. Many people speed up when they are nervous, and a rushed
talk can make you feel more flustered, not less.

Look at a friendly face. Take a sip of water. Then go on. For many
speakers, nerves are strongest at the start and ease once the talk is
under way.

```figure
(still (text 160 36 "in the middle" 'centre 'body 'bold))
(sp-box 40 60 240 30 "pause, breathe out" (= (said) 0))
(sp-box 40 100 240 30 "slow down" (= (said) 1))
(sp-box 40 140 240 30 "a face, a sip, go on" (= (said) 2))
```

---

## A plan, slowly

Here is a made-up plan. Aylin gives a five-minute talk at ten in the
morning.

In the days before, she does several timed run-throughs with her notes,
on three different days.

On the day she arrives at twenty to ten. She sees the room, checks the
screen, and puts water by her notes.

At ten to ten, she warms up in the hallway, then takes five slow
breaths.

At ten, she says her first sentence, learned by heart, slowly. She is
still a little nervous. She is also ready.

```figure
(still
  (line 60 40 60 210 'ink 1.5))
(if (>= (said) 1) (begin (dot 60 60 'ink) (text 76 64 "days before: run-throughs" 'small)))
(if (>= (said) 2) (begin (dot 60 110 'ink) (text 76 114 "9:40 room, screen, water" 'small)))
(if (>= (said) 3) (begin (dot 60 160 'ink) (text 76 164 "9:50 warm-up, breaths" 'small)))
(if (>= (said) 4) (begin (dot 60 205 'warm) (text 76 209 "10:00 first sentence" 'small 'bold)))
```

---

## In short

Prepare well. Breathe slowly. Warm up, and arrive early.

You will probably still feel some nerves. That is fine. These habits
help you speak well while you feel them.

```figure
(sp-box 40 50 240 34 "prepare, breathe, warm up" (= (said) 0))
(sp-box 40 100 240 34 "arrive early" (= (said) 0))
(if (>= (said) 1) (text 160 180 "speak well while you feel it" 'centre 'body 'bold))
```
