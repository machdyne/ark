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
