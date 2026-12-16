# Testing instructions

```lesson
(objective "Test instructions by watching a test reader follow them, and fix the places where they get stuck.")
(minutes 20)
(keywords "test reader")
```

You can find the gaps in your own instructions by watching someone
follow them.

## Why you cannot see the gaps

When you know a job well, you do some steps without thinking. So when
you write the steps down, you leave some out, and you cannot see what
is missing: your own memory fills the gap as you read.

A reader who has never done the job has no such memory. They get
stuck at exactly the places you skipped.

```check
(choice
  (ask "Sam has opened the shop for 5 years. His made-up steps for opening up leave out \"turn off the alarm\". Why did he miss it?")
  (right "He does it without thinking, so he did not notice it was missing")
  (wrong "He wanted to keep the steps short"
    "Short is good, but not at the cost of a step the reader needs. He missed it because it is automatic for him.")
  (wrong "Everyone knows to turn off an alarm"
    "A new employee may not know there is an alarm, or where it is. What is obvious to Sam is not obvious to them.")
  (hint "Think about steps you do every day without thinking."))
```

---

## A test reader

The best way to find the gaps is a **test reader**: someone who has
not done the task, who follows your instructions exactly as written
while you watch. They should be like the real readers: a new employee
for steps meant for new employees.

```check
(choice
  (ask "Kim wrote made-up steps for new employees on using the cash register. Who makes the best test reader?")
  (right "Someone who started this week and has not used the register yet")
  (wrong "Her manager, who wrote the old steps"
    "Her manager knows the register well, so his memory will fill the same gaps as Kim's. Choose someone like the real readers.")
  (wrong "Kim herself, reading them once more"
    "Kim knows what she meant, so she will read past the gaps again. A fresh reader finds them.")
  (hint "Who is most like the people the steps are for?"))
```

---

## Watch, do not help

While the test reader works, **watch and keep quiet**. Note every place
where they:

- stop or look unsure;
- ask a question;
- guess, or do something you did not mean.

If you explain out loud, you hide the gap: the real readers will not
have you there to explain.

```check
(choice
  (ask "The test reader stops at step 4 and asks, \"Which button is Submit?\" What should the writer do?")
  (right "Note it as a gap to fix in the writing")
  (wrong "Point to the button so the test can go on"
    "Then the test shows nothing about step 4. The real readers will not have the writer beside them. Note it first.")
  (wrong "Tell the test reader to look harder"
    "The question shows the steps are unclear there. The fix belongs in the writing, not in the reader.")
  (hint "The test is of the instructions, not of the reader."))
```

---

## Fix the gaps

Every place a test reader got stuck is a gap in the instructions, not
a fault in the reader. Fix each one:

- add the step that was missing;
- say where a button or a part is;
- explain a word the reader did not know;
- say what they should see, so they know a step worked.

Then test again, with a new reader if you can.

```check
(choice
  (ask "The test reader pressed the wrong button in step 3, because two buttons are both labeled \"OK\". What is the best fix?")
  (right "Say which one: \"Press the OK button at the bottom right.\"")
  (wrong "Add \"Be careful\" to step 3"
    "\"Be careful\" does not tell the reader which button to press. Say where it is.")
  (wrong "Leave it: the next reader may get it right"
    "If one reader went wrong, others may too. Fix the step so no one has to guess.")
  (hint "What did the reader need to know to choose the right button?"))
```

---

## With no test reader

If no one can test them, test them yourself, as strictly as you can:

- wait a day, so the job is less fresh in your mind;
- then follow the steps **word for word**, doing only what they say,
  on the real machine or form.

This finds fewer gaps than a real test reader, but more than reading
them through once.

```check
(choice
  (ask "No one can test Lee's made-up steps today. What is the best thing he can do?")
  (right "Wait a day, then follow them word for word himself, doing only what they say")
  (wrong "Read them through quickly once more"
    "A quick read lets his memory fill the gaps again. Doing each step exactly as written shows where one is missing.")
  (wrong "Send them out as they are"
    "Then the first real readers become the test readers, without him there to see where they get stuck.")
  (hint "Which way is closest to a real reader following them?"))
```

---

## Worked example

```example
(example
  (problem "This is made up. A test reader follows Ana's steps for the copier: \"1. Put the paper in. 2. Press Copy.\" They put the page on the glass the wrong way up and get blank pages. On this copier the page goes face down, top edge to the left, and copies come out on the left. Fix the steps.")
  (step "Where did the reader go wrong? Step 1: which way up the paper goes.")
  (step "Add what they need to know: face down, on the glass, top edge to the left.")
  (step "Say what they should see, so they know it worked.")
  (answer "\"1. Lift the lid. 2. Put the page face down on the glass, top edge to the left. 3. Close the lid. 4. Press Copy. A copy comes out on the left.\""))
```

```example
(example
  (problem "This is made up. A test reader of Omar's steps asks: \"What is the VPN?\" at step 2, then stops.")
  (step "The gap: a word the reader does not know. (A VPN, a virtual private network, is a protected link to the office's network from outside it.)")
  (step (choice (ask "What is the best fix?")
    (right "Explain the word in the step, or tell the reader exactly what to click instead")
    (wrong "Tell the test reader what it means and carry on"
      "That helps this one reader, but the next reader will stop at the same word. Fix the writing.")))
  (answer "Explain the word in the step, or name exactly what to click."))
```

---

## Practice

```check
(choice
  (ask "What is the main job of a test reader?")
  (right "To follow the steps exactly, so you can see where they get stuck")
  (wrong "To check the spelling of the steps"
    "Spelling matters, but a test reader's real job is to do the task from your steps, so you see the gaps.")
  (wrong "To say whether they like the steps"
    "Liking them does not show whether they work. Watching someone do the task does.")
  (hint "What do you watch for?"))
```

---

```check
(choice
  (ask "A test reader finishes the task, but at step 5 they paused for a long time before going on. What should you do?")
  (right "Ask what made them unsure, and make step 5 clearer")
  (wrong "Nothing: they finished, so the steps work"
    "A long pause shows a weak spot. A less patient reader might give up or guess wrong there.")
  (wrong "Cut step 5, since it is slow"
    "The step may be needed. Make it clearer instead of taking it out.")
  (hint "A pause is a sign too, not only a mistake."))
```

---

```check
(choice
  (ask "After you fix the gaps a test reader found, what comes next?")
  (right "Test again, with a new reader if you can")
  (wrong "Send them out: the gaps are fixed"
    "A fix can bring a new gap, or the first reader may not have hit them all. A second test shows whether the fixes work.")
  (wrong "Ask the same reader to read the new version"
    "They know the task now, so their memory fills gaps as yours does. A new reader is better.")
  (hint "How do you know the fixes worked?"))
```

So: you cannot see your own gaps, so watch a test reader follow your
steps, fix every place they got stuck, and test again.

# Lecture

## The step you never think about

Greta has closed the same made-up cafe every night for four years. Her
manager asks her to write the closing steps for new staff.

She writes: count the till, turn off the coffee machine, lock the
front door, leave by the back.

She reads it through. It looks complete. But she has left out a step
she does every single night: set the alarm by the back door.

```figure
(still (text 160 36 "Closing the cafe" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 40 70 "Step 1: count the till" 'small)
    (text 40 94 "Step 2: coffee machine off" 'small)
    (text 40 118 "Step 3: lock the front door" 'small)
    (text 40 166 "Step 4: leave by the back" 'small)))
(if (>= (said) 2)
  (begin
    (frame 34 128 252 22 'ink 1.5)
    (text 160 144 "set the alarm: missing" 'centre 'small 'bold)))
```

---

## Why you cannot see the gaps

When you know a job well, you do some steps without thinking. So when
you write the steps down, you leave some out.

Worse, you cannot see what is missing. As you read your own steps,
your memory fills each gap, and the list feels whole.

A reader who has never done the job has no such memory. They get
stuck at exactly the places you skipped.

```figure
(still
  (text 80 50 "you" 'centre 'body 'bold)
  (text 240 50 "new reader" 'centre 'body 'bold)
  (line 160 30 160 200 'grey 1))
(define (steps x hole)
  (for-range 0 5
    (lambda (i)
      (if (= i 2)
        (if hole (frame x (+ 70 (* i 24)) 100 14 'ink 1) (rect x (+ 70 (* i 24)) 100 14 'grey))
        (rect x (+ 70 (* i 24)) 100 14 'ink)))))
(steps 30 #f)
(if (>= (said) 1) (text 80 210 "memory fills it" 'centre 'small))
(if (>= (said) 2)
  (begin
    (steps 190 #t)
    (text 240 210 "stuck here" 'centre 'small 'bold)))
```

---

## A test reader

So you need a test reader: someone who has not done the task, who
follows your steps exactly as written while you watch.

Choose someone like the real readers. For steps meant for new staff,
that means a new member of staff.

Not the manager, who knows the job as well as you. And not yourself
once more: you know what you meant.

```figure
(define (person x y) (begin (circle x y 9 'grey) (rect (- x 11) (+ y 11) 22 28 'grey)))
(still
  (person 70 80) (person 160 80) (person 250 80)
  (text 70 150 "you" 'centre 'small)
  (text 160 150 "manager" 'centre 'small)
  (text 250 150 "new hire" 'centre 'small))
(if (>= (said) 1) (ring 250 95 32 'ink 2))
(if (>= (said) 2)
  (begin
    (line 50 60 90 120 'ink 2) (line 90 60 50 120 'ink 2)
    (line 140 60 180 120 'ink 2) (line 180 60 140 120 'ink 2)))
```

---

## Watch, and keep quiet

While the test reader works, watch, and say nothing. Write down every
place where they stop or look unsure, ask a question, or guess.

A long pause counts too, even if they get it right in the end. A less
patient reader might give up there.

Keep quiet even when it hurts. If you explain out loud, you hide the
gap. The real readers will not have you beside them.

```figure
(still
  (frame 60 40 200 150 'ink 1.5)
  (text 160 60 "Notes" 'centre 'small 'bold)
  (text 76 90 "step 2: stopped" 'small)
  (text 76 112 "step 3: asked" 'small)
  (text 76 134 "step 4: guessed" 'small))
(if (>= (said) 1) (text 76 156 "step 5: long pause" 'small))
(if (>= (said) 2) (text 160 212 "you say nothing" 'centre 'small 'bold))
```

---

## Every stop is a gap

Each place the reader got stuck is a gap in the steps, not a fault in
the reader. Fix the writing, not the person.

Often the fix is one of four things. Add the step that was missing.
Say where a button or a part is. Explain a word they did not know.

Or say what they should see when a step has worked, so they know they
can go on.

```figure
(if (>= (said) 1)
  (begin
    (wr-block 20 40 134 50 "add the step" 'grey)
    (wr-block 166 40 134 50 "say where" 'grey)
    (wr-block 20 104 134 50 "explain a word" 'grey)))
(if (>= (said) 2) (wr-block 166 104 134 50 "say what you see" 'grey))
(if (= (said) 0) (text 160 100 "fix the writing" 'centre 'body 'bold))
```

---

## Back to the cafe

Greta's test reader is Oskar, who started on Monday. He follows her
steps exactly.

After step three, he walks to the back door and stops. There is a
keypad with a red light. Nothing in the steps mentions it.

Greta adds a step: "At the back door, type the alarm code from the
red folder and press Set. The light turns green. You have one minute
to leave."

```figure
(still (frame 120 50 80 110 'ink 1.5) (text 160 40 "back door" 'centre 'small))
(if (>= (said) 1)
  (begin
    (frame 176 90 18 26 'ink 1)
    (circle 185 98 3 'ink)
    (text 160 190 "a keypad? not in the steps" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (circle 185 98 3 'paper)
    (ring 185 98 3 'ink 1)
    (text 160 212 "new step: set the alarm" 'centre 'small 'bold)))
```

---

## Test again

A fix can bring a new gap. And one reader may not hit every gap. So
after you fix, test again.

Use a new reader if you can. Oskar knows the job now. His memory will
fill gaps, just as yours does.

Each round finds fewer gaps. When a new reader gets through without a
stop, the steps are ready.

```figure
(still
  (text 60 60 "test" 'centre 'body 'bold)
  (text 150 60 "fix" 'centre 'body 'bold)
  (text 245 60 "test again" 'centre 'small 'bold)
  (arrow 85 56 125 56 'ink 1.5)
  (arrow 172 56 202 56 'ink 1.5))
(if (>= (said) 1) (text 245 90 "a new reader" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 40 150 "gaps found:" 'small)
    (rect 140 140 90 12 'grey)
    (rect 140 160 40 12 'grey)
    (rect 140 180 4 12 'grey)))
```

---

## With no one to test

Sometimes nobody can test your steps. Then test them yourself, as
strictly as you can.

Wait a day, so the job is less fresh in your mind. Then follow the
steps word for word, on the real machine or form, doing only what they
say.

It finds fewer gaps than a real test reader. But it finds far more
than reading them through once.

```figure
(if (>= (said) 1)
  (begin
    (text 160 70 "wait a day" 'centre 'body)
    (text 160 100 "follow word for word" 'centre 'body)
    (text 160 130 "only what it says" 'centre 'body)))
(if (>= (said) 2) (text 160 180 "better than one read-through" 'centre 'small 'bold))
```

---

## One example, slowly

Theo writes made-up steps for a label printer: "Load the labels. Press
Print." His test reader loads the roll the wrong way, and the labels
print on the back.

First, where did the reader go wrong? Loading the roll: which way it
goes.

Second, add what they need to know: the shiny side faces up, and the
lid is shut until it clicks.

Third, say what they should see: a label comes out of the front slot.

```figure
(still
  (text 30 40 "Load the labels. Press Print." 'small)
  (text 30 60 "printed on the back!" 'small))
(if (>= (said) 1) (text 30 92 "gap: which way the roll goes" 'small 'bold))
(if (>= (said) 2)
  (begin
    (text 30 124 "Put the roll in, shiny side up." 'small)
    (text 30 144 "Close the lid until it clicks." 'small)
    (text 30 164 "Press Print." 'small)))
(if (>= (said) 3) (text 30 184 "A label comes out at the front." 'small))
```

---

## In short

You cannot see the gaps in your own steps, because your memory fills
them.

So watch a test reader follow them, and keep quiet. Fix every place
they got stuck, in the writing. Then test again.

```figure
(still (text 160 80 "your memory fills the gaps" 'centre 'body))
(if (>= (said) 1) (text 160 130 "watch, fix, test again" 'centre 'big 'bold))
```
