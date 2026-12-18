# One thing at a time

```lesson
(objective "Explain why doing two things at once makes your work slower and less accurate.")
(minutes 15)
(keywords "multitasking" "switch cost")
```

You work faster and make fewer mistakes when you do one thing at a
time.

Trying to do 2 or more things at once, like homework while chatting
with friends on a phone, is called **multitasking**. It can feel like
doing both at once. But when 2 tasks both need you to think, your mind
mostly switches back and forth between them.

Every switch costs something. The time lost, and the extra mistakes,
when you change from one task to another are called a
**switch cost**. Experiments find switch costs even when people know
the switch is coming.

```sources
(source "Monsell, Task Switching, Trends in Cognitive Sciences 7(3), 2003")
```

```check
(choice
  (ask "When you do homework while chatting, what is your mind mostly doing?")
  (right "Switching back and forth between the two")
  (wrong "Doing both fully at the same time"
    "It can feel that way, but when both tasks need thinking, the mind mostly switches between them, and each switch costs something.")
  (wrong "Getting better at both, because it is working harder"
    "Switching does not train you to do both well. Each switch costs time and adds mistakes.")
  (hint "What is a switch cost?"))
```

---

## Small costs add up

One switch costs only a little. But a message every few minutes means
many switches in an hour, and each one pulls you away from what you
were doing.

```check
(number
  (ask "Ella checks her phone 4 times every 15 minutes while she studies for 1 hour. How many switches away from her work is that?")
  (answer 16) (unit "switches") (from "4 * 4")
  (wrong-if 4 "That is in 15 minutes. An hour has 4 lots of 15 minutes.")
  (wrong-if 60 "That counts minutes, not switches. She switches 4 times in each 15 minutes.")
  (hint "How many 15-minute parts are in 1 hour?")
  (hint "4 parts, with 4 switches in each."))
```

---

## What to do

These are simple habits, not research results, but they cut down
switches:

- Put your phone in another room, or turn off its sounds while you
  study.
- Close everything on the screen that is not your task.
- Work for a set time, then take a short break, and check messages
  then.

```example
(example
  (problem "Finn has 30 minutes of math homework and keeps getting messages.")
  (step "He puts his phone in the kitchen, with its sounds off.")
  (step "He works on the math for 25 minutes, one problem at a time.")
  (step "Then he takes a 5-minute break and reads his messages.")
  (answer "One task at a time, and messages saved for the break."))
```

```check
(choice
  (ask "Which plan has the fewest switches?")
  (right "Phone in another room, work for 25 minutes, then a break")
  (wrong "Phone on the desk, but only answer the important messages"
    "Each message still pulls you away to decide if it is important. That is a switch too.")
  (wrong "Music videos playing beside the homework, to stay relaxed"
    "Videos keep pulling your eyes and mind away. Each glance is a small switch.")
  (hint "Which plan keeps the other things out of reach?"))
```

---

## How learn does it

learn has no streaks, points, reminders or notifications. It shows one
step at a time, and nothing else competes for the screen.

```check
(choice
  (ask "Why does learn show one step at a time, with no reminders or notifications?")
  (right "So nothing pulls your attention away from what you are learning")
  (wrong "Because it cannot show more than one thing"
    "learn can show text and a figure together. Leaving out reminders and alerts is on purpose.")
  (wrong "To make the lessons take longer"
    "Leaving distractions out does not make a lesson longer. Each one would only cost you a switch.")
  (hint "What does a notification do to your attention?"))
```

---

## Practice

```check
(choice
  (ask "Noah says he studies better with a video on, because he can do both. What does the research on switching say?")
  (right "Switching between tasks costs time and adds mistakes")
  (wrong "He is right: the brain does 2 thinking tasks at once easily"
    "When both need thinking, the mind mostly switches between them, and every switch has a cost.")
  (wrong "Switching costs nothing if you are used to it"
    "Experiments find switch costs even when people know the switch is coming.")
  (hint "What do the experiments on switch costs find?"))
```

---

## This week

For 3 study sessions this week, put your phone in another room. At the
end of each one, write down how much you got done.

So: doing one thing at a time avoids switch costs, so you work faster
and make fewer mistakes.

# Lecture

## Both at once?

Ines does her homework with her phone beside her. A message comes in.
She answers it, and goes back to her homework. Another message comes.

It feels like doing both at once. It even feels efficient.

But you work faster, and make fewer mistakes, when you do one thing at
a time. Here is why.

```figure
(still
  (frame 40 60 100 70 'ink 1.5)
  (text 90 100 "homework" 'centre 'small 'bold)
  (frame 200 70 60 50 'ink 1.5)
  (text 230 100 "phone" 'centre 'small))
(if (< (modulo (seconds) 3) 1) (text 230 60 "ping!" 'centre 'small 'bold))
(if (>= (said) 1) (text 160 170 "it feels like both at once" 'centre 'small))
(if (>= (said) 2) (text 160 200 "one at a time: faster" 'centre 'body 'bold))
```

---

## Multitasking

Trying to do two or more things at once is called multitasking.

But when two tasks both need you to think, your mind does not really
do both together. It mostly switches back and forth between them.

Homework, chat, homework, chat: one, then the other, very fast.

```figure
(define on (modulo (floor (/ (seconds) 0.8)) 2))
(still
  (frame 40 70 100 50 'ink 1.5)
  (text 90 100 "homework" 'centre 'small 'bold)
  (frame 180 70 100 50 'ink 1.5)
  (text 230 100 "chat" 'centre 'small 'bold)
  (text 160 40 "multitasking" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (frame (if (= on 0) 36 176) 66 108 58 'warm 3)
    (text 160 160 "your mind switches" 'centre 'small)))
(if (>= (said) 2) (text 160 190 "one, then the other" 'centre 'small 'bold))
```

---

## Every switch costs

Every switch costs something. When you change from one task to
another, you lose a little time, and you make more mistakes.

That cost is called a switch cost.

Experiments find switch costs even when people know the switch is
coming. Being ready for it does not make it free.

```figure
(define segs '(("A" 30 80) ("B" 92 140) ("A" 152 200) ("B" 212 260)))
(still
  (for-range 0 4 (lambda (k)
    (let ((s (list-ref segs k)))
      (frame (list-ref s 1) 80 (- (list-ref s 2) (list-ref s 1)) 30 'ink 1.5)
      (text (/ (+ (list-ref s 1) (list-ref s 2)) 2) 100 (car s) 'centre 'body 'bold))))
  (text 160 60 "A, B: two tasks" 'centre 'small)
  (for-range 0 3 (lambda (k) (rect (+ 81 (* 60 k)) 80 10 30 'grey))))
(if (>= (said) 1) (text 160 146 "grey: the switch cost" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 186 "even when you know it is coming" 'centre 'small))
```

---

## An experiment

Here is how scientists measure it. People see numbers on a screen, one
at a time.

Sometimes the task is: is it odd or even? Other times: is it bigger or
smaller than five?

When the task stays the same, answers come quickly. Right after the
task changes, answers are slower, and there are more mistakes.

```figure
(define k (modulo (floor (/ (seconds) 1.5)) 6))
(define task (if (< (modulo k 4) 2) "odd or even?" "bigger than 5?"))
(still (frame 120 70 80 60 'ink 1.5))
(text 160 112 (list-ref '("7" "2" "9" "4" "3" "8") k) 'centre 'big 'bold)
(if (>= (said) 1) (text 160 56 task 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (text 160 166 "same task: quick" 'centre 'small)
    (text 160 190 "after a switch: slower, more mistakes" 'centre 'small 'bold)))
```

---

## Small costs add up

One switch costs only a little. But they add up.

Say a message comes three times every ten minutes. An hour has six
lots of ten minutes. Six times three is eighteen switches.

Each one pulls you away from what you were doing, and each one costs a
bit of time and care.

```figure
(still
  (frame 30 90 260 30 'ink 1.5)
  (text 30 82 "one hour" 'small 'bold))
(if (>= (said) 1)
  (begin
    (for-range 0 18 (lambda (k)
      (line (+ 37 (* 14.4 k)) 90 (+ 37 (* 14.4 k)) 120 'warm 2)))
    (text 160 150 "3 every 10 minutes" 'centre 'small)
    (text 160 172 "6 x 3 = 18 switches" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 204 "each one costs a little" 'centre 'small))
```

---

## Fewer switches

Here are some simple habits that cut down switches. They are good
sense, not research results.

Put your phone in another room, or turn off its sounds while you
study.

Close everything on the screen that is not your task.

And work for a set time, then take a short break. Check your messages
then.

```figure
(still (text 160 40 "fewer switches" 'centre 'big 'bold))
(if (>= (said) 1) (text 40 90 "phone: another room, sounds off" 'small))
(if (>= (said) 2) (text 40 120 "close what is not your task" 'small))
(if (>= (said) 3)
  (begin
    (text 40 150 "work, then a break" 'small)
    (text 40 174 "messages in the break" 'small 'bold)))
```

---

## An example, slowly

Here is an example. Lina has thirty minutes of science homework, and
her messages keep coming.

First, she puts her phone in the kitchen, with its sounds off.

Then she works on the science for twenty-five minutes, one question at
a time.

Then she takes a five-minute break, and reads her messages.

One task at a time, and messages saved for the break.

```figure
(still
  (frame 30 100 260 30 'ink 1.5)
  (text 30 92 "30 minutes" 'small 'bold))
(if (>= (said) 1) (text 160 60 "phone: in the kitchen" 'centre 'small))
(if (>= (said) 2)
  (begin
    (rect 31 101 215 28 'grey)
    (text 138 152 "25 minutes: science" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (line 246 100 246 130 'ink 1.5)
    (text 268 152 "break" 'centre 'small 'bold)))
(if (>= (said) 4) (text 160 196 "one task at a time" 'centre 'body 'bold))
```

---

## How learn does it

learn is built this way. It has no streaks, no points, no reminders and
no notifications.

It shows one step at a time, and nothing else competes for the screen.

Each of those extras would pull at your attention, and each pull would
cost you a switch.

```figure
(still
  (frame 60 40 200 130 'ink 1.5)
  (text 160 70 "one step" 'centre 'body 'bold)
  (for-range 0 3 (lambda (i) (line 80 (+ 96 (* 16 i)) 240 (+ 96 (* 16 i)) 'grey 2)))
  (text 160 196 "no streaks, points or alerts" 'centre 'small))
(if (>= (said) 1) (text 160 214 "nothing else on the screen" 'centre 'small 'bold))
```

---

## This week

So: one thing at a time avoids switch costs, so you work faster.

This week, put your phone in another room for three study sessions.
Write down what you got done.

```figure
(still (text 160 60 "one thing at a time" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 116 "3 sessions, phone away" 'centre 'body)
    (text 160 166 "write what you got done" 'centre 'small 'bold)))
```

```sources
(source "Rubinstein, Meyer and Evans, Executive Control... in Task Switching (2001)")
(source "Monsell, Task Switching, Trends in Cognitive Sciences (2003)")
```
