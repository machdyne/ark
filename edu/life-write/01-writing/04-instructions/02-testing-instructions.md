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
