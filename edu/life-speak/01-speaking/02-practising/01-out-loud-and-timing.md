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

# Lecture

## Eyes are not a voice

Felix, a made-up student, reads his talk silently five times. He feels
ready. Then he stands up in class, and his tongue trips on the second
sentence.

What went wrong? In your head, you skip ahead. You never hear the
sentence that is too long to say in one breath, or the two words that
are hard to say side by side.

Reading in your head trains your eyes. But a talk is heard, so it is
your voice that needs the practice.

```figure
(still
  (sp-box 30 50 110 40 "read silently" #f)
  (sp-box 180 50 110 40 "say it aloud" #f))
(if (>= (said) 1)
  (begin
    (text 85 120 "skips ahead" 'centre 'small)
    (text 85 140 "hears nothing" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (sp-box 180 50 110 40 "say it aloud" #t)
    (text 235 120 "finds the trips" 'centre 'small)
    (text 235 140 "finds the length" 'centre 'small)
    (text 160 200 "a talk is heard" 'centre 'body 'bold)))
```

---

## The run-through

A run-through is saying the whole talk out loud, from start to end, as
if the audience were there.

Stand up, as you will on the day. Start a timer. Then go, from the
first word of the hook to "Thank you."

The whole talk matters. Saying the opening ten times is not a
run-through, because the end gets no practice at all.

```figure
(still
  (text 160 40 "a run-through" 'centre 'body 'bold)
  (sp-box 20 100 52 34 "hook" #f)
  (sp-box 76 100 52 34 "P1" #f)
  (sp-box 132 100 52 34 "P2" #f)
  (sp-box 188 100 52 34 "P3" #f)
  (sp-box 244 100 56 34 "thanks" #f))
(if (>= (said) 1) (text 160 72 "stand, timer, go" 'centre 'small))
(if (>= (said) 2)
  (begin
    (arrow 24 150 296 150 'warm 3)
    (text 160 180 "start to end, every time" 'centre 'small 'bold)))
```

---

## Keep going

In a run-through, do not stop when you stumble. In the real talk you
will not start again, so practice carrying on. Say it another way, pick
up the next sentence, and go.

There is a second reason. If you start from the top every time you slip,
you practice the opening again and again, and the end hardly at all. On
the day, the part you know least is the closing, the part people
remember.

```figure
(still
  (text 160 36 "times each part was practiced" 'centre 'small)
  (line 40 190 280 190 'ink 1)
  (text 70 208 "open" 'centre 'small)
  (text 160 208 "middle" 'centre 'small)
  (text 250 208 "close" 'centre 'small))
(if (>= (said) 1)
  (begin
    (rect 50 70 40 120 'grey)
    (rect 140 140 40 50 'grey)
    (rect 230 176 40 14 'grey)
    (text 160 60 "starting over each time" 'centre 'small 'bold))
  (begin
    (rect 50 120 40 70 'cool)
    (rect 140 120 40 70 'cool)
    (rect 230 120 40 70 'cool)
    (text 160 60 "carrying on" 'centre 'small 'bold)))
```

---

## Fix it afterwards

Fix things after the run-through, not during it. When you finish, make
a quick note of where you got stuck.

Then change that part: a shorter sentence, an easier word, a clearer
signpost. And do another run-through to see if the fix worked.

```figure
(still
  (sp-box 20 90 80 34 "run" #f)
  (sp-box 120 90 80 34 "note" #f)
  (sp-box 220 90 80 34 "fix" #f)
  (arrow 100 107 118 107 'ink 1)
  (arrow 200 107 218 107 'ink 1)
  (path '(260 126 260 160 60 160) 'ink 1)
  (arrow 60 160 60 126 'ink 1))
(sp-box 120 90 80 34 "note" (= (said) 0))
(sp-box 220 90 80 34 "fix" (>= (said) 1))
(if (>= (said) 1) (text 160 190 "then run it again" 'centre 'small))
```

---

## The time limit

The time limit of a talk is the most time you are given. Going over it
is not a small thing. The extra minute comes out of the next speaker's
time, or the audience's.

So time every run-through. A phone, a kitchen clock, or a stopwatch will
do. You cannot guess the length of a talk; you have to hear it.

```figure
(still (clock-dial 160 116 70))
(clock-ticking 160 116 70 3 0)
(if (>= (said) 1) (text 160 214 "time every run-through" 'centre 'small 'bold))
```

---

## An example, slowly

Here is a made-up case. Nadia's limit is three minutes, which is one
hundred and eighty seconds.

Her run-through: opening, twenty-five seconds. Key points, fifty-five,
sixty and fifty. Closing, twenty-five.

Add them up: two hundred and fifteen seconds. That is thirty-five
seconds over the limit.

```figure
(still (text 160 36 "Nadia: limit 3 minutes" 'centre 'small 'bold))
(sp-timeline 40 150 240 240
  (if (>= (said) 1)
    '(("Open" 25) ("P1" 55) ("P2" 60) ("P3" 50) ("End" 25))
    '())
  180)
(if (>= (said) 2) (text 160 214 "215 s: 35 s over" 'centre 'small 'bold))
```

---

## Cut, don't rush

So what does Nadia do? She does not plan to talk faster. Rushed words
are hard to follow, and many speakers speed up on the day anyway.

Instead, she cuts. She drops a side story from her second point, thirty
seconds, and one detail from her third, fifteen. Now the talk takes one
hundred and seventy seconds.

That leaves ten seconds to spare, and that is good. On the day, a laugh,
a pause or a slow start can add time. Aim a little under the limit.

```figure
(still (text 160 36 "change what you say, not how fast" 'centre 'small 'bold))
(sp-timeline 40 150 240 240
  (if (>= (said) 1)
    '(("Open" 25) ("P1" 55) ("P2" 30) ("P3" 35) ("End" 25))
    '(("Open" 25) ("P1" 55) ("P2" 60) ("P3" 50) ("End" 25)))
  180)
(if (>= (said) 1) (text 160 62 "170 s: under the limit" 'centre 'small))
(if (>= (said) 2) (text 160 80 "10 s to spare" 'centre 'small 'bold))
```

---

## Too short?

Sometimes a run-through is far too short. Then add an example to one of
your key points: a story, a picture, a number.

Do not add a new key point to fill the time. That would give listeners
more to remember, not more to understand.

```figure
(still (sp-box 60 30 200 34 "Key point 2" #f))
(if (>= (said) 0)
  (begin
    (arrow 160 66 160 96 'ink 1)
    (sp-box 90 100 140 30 "+ an example" #t)))
(if (>= (said) 1)
  (begin
    (sp-box 90 160 140 30 "+ a new point" #f)
    (line 90 160 230 190 'ink 2)
    (line 90 190 230 160 'ink 2)))
```

---

## More than once

One run-through finds problems. A few more fix them.

Practice on more than one day, not all on the night before. Ask a friend
or someone at home to listen, then to tell you your main message. If
they can, the talk works. If not, you know what to fix.

And if you have a phone, record yourself and listen back. It feels
strange at first, but you will hear things you never noticed.

```figure
(still (text 160 36 "a few run-throughs" 'centre 'body 'bold))
(define n (if (>= (said) 1) 4 1))
(for-range 0 n
  (lambda (i)
    (frame (+ 30 (* 68 i)) 70 56 40 'ink 1)
    (text (+ 58 (* 68 i)) 95 (string-append "day " (fmt (+ i 1) 0)) 'centre 'small)))
(if (>= (said) 1) (text 160 150 "a friend: \"your message was...\"" 'centre 'small))
(if (>= (said) 2) (text 160 180 "record it, listen back" 'centre 'small))
```

---

## In short

Practice out loud, start to end, standing up. Do not stop when you
stumble; fix it after.

Time every run-through, and cut until the talk fits a little under the
limit.

```figure
(sp-box 40 50 240 34 "out loud, start to end" (= (said) 0))
(sp-box 40 110 240 34 "time it, cut to fit" (>= (said) 1))
```
