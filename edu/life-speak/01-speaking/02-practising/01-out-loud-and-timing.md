# Out loud, on time

```lesson
(objective "Practice a talk out loud from start to end, time it, and cut or add to fit the time limit.")
(minutes 20)
(keywords "run-through" "time limit")
```

You can practice a talk the way you will give it: out loud, from start
to end, with a clock running.

Reading your talk in your head is not practice for saying it. In your
head you skip ahead, and you never hear the sentences that trip your
tongue. A **run-through** is saying the whole talk out loud, start to
end, as if the audience were there.

```check
(choice
  (ask "Mia (made up) has read her talk silently 5 times. What is she still missing?")
  (right "Saying it out loud, to hear how it sounds and how long it takes")
  (wrong "Nothing: 5 times is plenty"
    "Silent reading trains your eyes, not your voice. Only saying it out loud shows the hard sentences and the real length.")
  (wrong "A sixth silent reading"
    "Another silent reading teaches the same thing as the first 5. The talk will be heard, so practice it out loud.")
  (hint "How will the audience meet the talk: by reading it, or by hearing it?"))
```

---

## Keep going

In a run-through, do not stop when you stumble. In the real talk you
will not start again, so practice carrying on: pick up the next
sentence and go.

Fix things after the run-through. Make a quick note of where you got
stuck, then change that part and do another run-through.

```check
(choice
  (ask "Halfway through a run-through, you forget a word. What is the best thing to do?")
  (right "Say it another way and carry on, then note the spot afterward")
  (wrong "Stop and start the whole talk again from the top"
    "Starting over trains you to stop, and you practice the opening many times and the end hardly at all. Carry on, as you would in front of people.")
  (wrong "Stop practicing: the talk is not ready"
    "Stumbles are what practice is for. Each run-through finds a spot to fix.")
  (hint "What would you do in front of a real audience?"))
```

---

## The time limit

The **time limit** of a talk is the most time you are given. Going past
it is unfair to the next speaker and to the audience, so time every
run-through with a clock or a stopwatch.

The figure is a timing line, to scale, for a made-up talk with a time
limit of 3 minutes (180 seconds). Move the slider to change how long
key point 2 takes.

```figure
(define p2 (slider 'p2 30 90 70 "Key point 2 (s)" 10))
(define total (+ 30 50 p2 40 30))
(sp-timeline 20 140 280 240
  (list (list "Open" 30) (list "P1" 50) (list "P2" p2) (list "P3" 40) (list "End" 30))
  180)
(caption (string-append "Total " (fmt total 0) " s, limit 180 s"))
```

```check
(number
  (ask "In this talk, the parts take 30, 50, 70, 40 and 30 seconds. How many seconds is it over the 180-second limit?")
  (answer 40) (unit "seconds")
  (from "30 + 50 + 70 + 40 + 30 - 180")
  (wrong-if 220 "220 seconds is the whole talk. Take away the 180-second limit to find how much is over.")
  (hint "First add up all 5 parts.")
  (hint "30 + 50 + 70 + 40 + 30 = 220 seconds. Now take away 180."))
```

---

## Cut or add

When a talk runs over, **cut**: an example, a detail, a side story. Do
not plan to speak faster. Rushed words are hard to follow, and many
speakers speed up on the day anyway.

When a talk is far too short, add an example to a key point, not a new
key point.

Aim a little under the limit: on the day, a laugh, a pause or a slow
start can add time.

```check
(choice
  (ask "Your run-through takes 6 minutes, and the limit is 5. What should you do?")
  (right "Cut an example or detail until a run-through takes under 5 minutes")
  (wrong "Plan to talk faster on the day"
    "Fast talk is harder to follow, and on the day you may speed up anyway. Cut material instead, so you can speak at an easy speed.")
  (wrong "Keep it: no one minds one more minute"
    "The minute comes out of someone else's time: the next speaker's, or the audience's. A time limit is part of the job.")
  (hint "Change what you say, not how fast you say it."))
```

---

## Practice more than once

One run-through finds problems; a few more fix them. Some ways to get
more from each one:

- Practice on more than one day, not all on the night before.
- Stand up, as you will on the day.
- Ask a friend or family member to listen, and to tell you your main
  message afterward.
- Record yourself on a phone, if you have one, and listen back.

```check
(choice
  (ask "After a run-through, you ask a friend to tell you your main message. Why?")
  (right "If they can say it, the talk got it across; if not, you know what to fix")
  (wrong "To check that they were paying attention"
    "It is a test of the talk, not of your friend. If a listener cannot say the message, the talk needs to make it clearer.")
  (wrong "So they can give the talk for you"
    "You give the talk. Your friend's answer tells you whether the message comes through.")
  (hint "What does a listener's answer tell you about your talk?"))
```

---

## Worked example

```example
(example
  (problem "Raj (made up) has a 4-minute limit. His run-through: opening 40 s, key points 80 s, 90 s and 70 s, closing 30 s. Is he under the limit?")
  (step "Add the parts: 40 + 80 + 90 + 70 + 30 = 310 seconds.")
  (step "The limit is 4 minutes: 4 x 60 = 240 seconds.")
  (step "310 - 240 = 70 seconds over. He cuts an example from each key point.")
  (answer "No: 310 seconds is 70 seconds over the 240-second limit."))
```

```example
(example
  (problem "Ana (made up) has a 2-minute limit. Her parts: 20 s, 30 s, 30 s, 30 s, 20 s. Is she under or over the limit, and by how much?")
  (step "Add the parts: 20 + 30 + 30 + 30 + 20 = 130 seconds.")
  (step "The limit: 2 x 60 = 120 seconds.")
  (step (number (ask "So how many seconds over is she?") (answer 10) (from "130 - 120")
    (wrong-if 130 "130 seconds is her whole talk. Take away the 120-second limit.")))
  (answer "She is 10 seconds over, so she cuts a little."))
```

---

## Practice

```check
(number
  (ask "A talk has a 5-minute limit. How many seconds is that?")
  (answer 300) (unit "seconds")
  (from "5 * 60")
  (wrong-if 500 "A minute has 60 seconds, not 100. Multiply 5 by 60.")
  (hint "1 minute is 60 seconds."))
```

---

```check
(choice
  (ask "Which is a real run-through?")
  (right "Standing up and saying the whole talk out loud, start to end, with a timer")
  (wrong "Reading the notes silently on the bus"
    "Silent reading does not show how the talk sounds or how long it takes. A run-through is out loud.")
  (wrong "Saying the opening out loud 10 times"
    "The opening matters, but a run-through goes start to end. Otherwise the end gets no practice at all.")
  (hint "Out loud, and the whole talk."))
```

---

## Try it

Away from the screen, do one run-through of the talk you planned in
unit 1: stand up, start a timer, and say it all out loud without
stopping. Write down the time, and one spot where you stumbled.

Then fix that spot and do a second run-through. Compare the 2 times.

```check
(choice
  (ask "Your second run-through is 30 seconds shorter than the first, without any cuts. What is the most likely reason?")
  (right "You know the talk better, so you hesitate less")
  (wrong "The timer was broken"
    "It could be, but a second run-through is often quicker for a simple reason: you know the talk better and stumble less.")
  (hint "What changed between the first and the second time?"))
```

So: practice out loud from start to end, time every run-through, and
cut until it fits under the limit.
