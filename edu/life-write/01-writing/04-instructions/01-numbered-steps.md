# Numbered steps

```lesson
(objective "Write instructions as a numbered list, in order, one action a step, with what to have ready first.")
(minutes 20)
(keywords "numbered list")
```

You can write instructions that a reader can follow one step at a
time, without getting lost.

## Steps in order

When the reader must do things in a certain order, write them as a
**numbered list**: a list whose items are numbered 1, 2, 3 and so on,
in the order they are done. The numbers show the order, and they help
the reader find their place again after looking away.

When the order does not matter, such as a list of things to bring, a
list with bullets (dots) is enough.

```check
(choice
  (ask "Which of these made-up lists should be a numbered list?")
  (right "How to restart the shop's card reader")
  (wrong "What to bring to the training day"
    "You can pack the things in any order, so numbers would suggest an order that is not there. Bullets suit it.")
  (wrong "The names of the people on the team"
    "Names have no order to follow. A numbered list is for steps that must be done one after another.")
  (hint "Which one has steps that must come in order?"))
```

---

## One action a step

Give each step **one action**. A step with 3 actions in it is easy
to half-do: the reader does the first, looks back, and skips the
second.

- Too much in one step: "Turn off the reader, unplug it, and wait 10 seconds."
- One action each:
  1. Turn off the reader.
  2. Unplug it.
  3. Wait 10 seconds.

```check
(number
  (ask "This made-up step has how many actions? \"Open the lid, take out the old roll, and put in the new one.\"")
  (answer 3)
  (wrong-if 1 "It is one sentence, but the reader does 3 things: open the lid, take out the old roll, put in the new one.")
  (wrong-if 2 "Count the verbs: open, take out, put in. That is 3 actions, so 3 steps.")
  (hint "Count the things the reader does.")
  (hint "Open ..., take out ..., put in ..."))
```

---

## Start with the action

Start each step with what to **do**: "Press", "Open", "Type". Then the
reader sees the action at once. Where it helps, say what they should
see next, so they know it worked: "Press the green button. The light
turns on."

A caution goes **before** the step it is about, not after. "Unplug
it first" is too late once the lid is open.

```check
(choice
  (ask "Which made-up step is written best?")
  (right "\"Press Save. A box shows \"Saved\".\"")
  (wrong "\"The Save button, which is at the top, should now be pressed.\""
    "The action is hidden at the end, and no one is told to do it. Start with the verb: \"Press Save.\"")
  (wrong "\"Press Save, then Close, then go back to the main screen.\""
    "This is 3 actions in one step. Split it, so the reader can keep their place.")
  (hint "Look for a step that starts with what to do and has one action."))
```

---

## What to have ready

Before step 1, say what the reader needs: tools, a password, a form,
how long it takes. Then they will not stop halfway to go and find
something.

- *You need:* the new ink cartridge, and about 5 minutes.

```check
(choice
  (ask "A made-up set of steps says in step 6: \"Type the code from the letter your manager gave you.\" What would have helped?")
  (right "Saying before step 1 that the reader needs the letter with the code")
  (wrong "Putting the code in bold in step 6"
    "Bold does not help a reader who does not have the letter with them. Tell them before they start.")
  (wrong "Nothing: they can stop and go and find it"
    "Stopping halfway can leave the job half-done, and the reader may lose their place. Say what is needed first.")
  (hint "When should the reader find out what they need?"))
```

---

## Worked example

```example
(example
  (problem "This is made up. Rewrite as numbered steps: \"To book the meeting room, go to the booking page and pick a day, then choose a time and type your name, and press Book.\" When it works, the room shows your name.")
  (step "Find the actions: go to the page, pick a day, choose a time, type your name, press Book.")
  (step "Give each its own step, starting with the verb.")
  (step "Say what the reader sees at the end, so they know it worked.")
  (answer "1. Go to the booking page. 2. Pick a day. 3. Choose a time. 4. Type your name. 5. Press Book. The room shows your name."))
```

```example
(example
  (problem "This is made up. Steps to clean the coffee machine's filter: (A) Rinse the filter under running water. (B) Turn the machine off. (C) Take out the filter. (D) Put the filter back.")
  (step "What must happen first? The machine is turned off before anything is taken out: B.")
  (step "Then the filter comes out (C), is rinsed (A), and goes back (D).")
  (step (choice (ask "So which order is right?")
    (right "B, C, A, D")
    (wrong "C, A, D, B"
      "Turning the machine off last means the filter was taken out while it was on. Turning off comes first.")))
  (answer "B, C, A, D"))
```

---

## Practice

```check
(choice
  (ask "Made-up steps to send a parcel: (A) Weigh the parcel. (B) Pack the item in a box. (C) Print the label. (D) Stick the label on the box. Which order is right?")
  (right "B, A, C, D")
  (wrong "A, B, C, D"
    "You cannot weigh the parcel before the item is packed: the box and packing add weight. Pack first, then weigh.")
  (wrong "B, C, D, A"
    "The label often shows the postage, which depends on the weight. Weigh before you print the label.")
  (hint "What must be done before you can weigh it?"))
```

---

```check
(choice
  (ask "Where should the warning \"Unplug the machine first\" go in a made-up set of steps for clearing a paper jam?")
  (right "Before the step that opens the machine")
  (wrong "At the end, as a note"
    "By the end, the reader has already opened the machine. A caution must come before the step it is about.")
  (wrong "In the middle of the step that pulls the paper out"
    "That is too late: the machine is open by then. Put it before the step that opens it.")
  (hint "When does the reader need to know?"))
```

---

```check
(number
  (ask "A made-up step says: \"Log in, open Settings, and click Printers.\" Rewritten one action a step, how many steps is that?")
  (answer 3)
  (wrong-if 1 "One sentence, but 3 actions: log in, open Settings, click Printers. Each gets its own step.")
  (hint "Count the verbs."))
```

So: number the steps, give each one action that starts with a verb,
and say first what the reader needs.

# Lecture

## Reading while doing

Instructions are read in a special way. The reader is not sitting
still. They read a bit, look away, do it, and look back.

Picture Rosa, on her first day at a made-up bookshop called Quillabee
Books. The card reader has frozen, a customer is waiting, and she has a
note from her manager.

Every time she looks back at the note, she has to find her place
again. Good instructions make that easy.

```figure
(still (wr-page 40 50 110 130 7 -1 "the note"))
(if (>= (said) 1)
  (begin
    (frame 200 80 80 60 'ink 1.5)
    (text 240 115 "reader" 'centre 'small)
    (text 240 160 "frozen" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (arrow 156 100 194 100 'ink 1)
    (arrow 194 125 156 125 'ink 1)
    (text 175 205 "look, do, look back" 'centre 'small 'bold)))
```

---

## A numbered list

When things must be done in a certain order, write them as a numbered
list. The items are numbered one, two, three, in the order they are
done.

The numbers do two jobs. They show the order. And they help the reader
find their place again: "I was on step three."

When the order does not matter, like a list of things to bring to a
training day, use bullets instead. Numbers there would suggest an
order that is not there.

```figure
(still (text 90 40 "in order" 'centre 'small 'bold))
(text 40 70 "1. Turn off" 'small)
(text 40 92 "2. Unplug" 'small)
(text 40 114 "3. Wait" 'small)
(if (>= (said) 1) (arrow 150 92 128 92 'ink 1.5))
(if (>= (said) 2)
  (begin
    (text 240 40 "any order" 'centre 'small 'bold)
    (text 200 70 "- a pen" 'small)
    (text 200 92 "- lunch" 'small)
    (text 200 114 "- your badge" 'small)))
```

---

## One action a step

Give each step one action. A step with three actions in it is easy to
half-do. The reader does the first, looks away, looks back, and skips
the second.

Here is Rosa's note, as her manager first wrote it: "Turn off the
reader, unplug it, and wait ten seconds."

Split it, and it becomes three steps. Turn off the reader. Unplug it.
Wait ten seconds. Each one is done, and then the next.

```figure
(if (>= (said) 1)
  (begin
    (frame 24 34 272 50 'ink 1)
    (text 36 54 "Turn off the reader, unplug it," 'small)
    (text 36 72 "and wait 10 seconds." 'small)))
(if (>= (said) 2)
  (begin
    (text 40 120 "1. Turn off the reader." 'small)
    (text 40 145 "2. Unplug it." 'small)
    (text 40 170 "3. Wait 10 seconds." 'small)))
(if (= (said) 0) (text 160 130 "one action, one step" 'centre 'body 'bold))
```

---

## Count the verbs

How do you spot a step with too much in it? Count the things the
reader does.

"Open the lid, take out the old roll, and put in the new one." It is
one sentence. But there are three actions: open, take out, put in.

So it is three steps. The sentence was tidy, but the reader's hands do
three separate things.

```figure
(still (frame 24 40 272 50 'ink 1))
(text 36 60 "Open the lid, take out the old" 'small)
(text 36 78 "roll, and put in the new one." 'small)
(if (>= (said) 1)
  (begin
    (text 70 130 "open" 'centre 'body 'bold)
    (text 160 130 "take out" 'centre 'body 'bold)
    (text 250 130 "put in" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 185 "3 actions: 3 steps" 'centre 'small 'bold))
```

---

## Start with the verb

Start each step with what to do: press, open, type. Then the reader
sees the action at once.

Compare "The Save button, which is at the top, should now be pressed"
with "Press Save". The first hides the action at the end, and never
quite tells anyone to do it.

Where it helps, add what they should see next, so they know it worked.
"Press Save. A box shows Saved."

```figure
(still (text 160 40 "Press   Open   Type" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 36 90 "The Save button, which is at" 'small)
    (text 36 108 "the top, should now be pressed." 'small)
    (text 36 140 "Press Save." 'small 'bold)))
(if (>= (said) 2) (text 36 180 "Press Save. A box shows Saved." 'small 'bold))
```

---

## Warnings come first

A caution goes before the step it is about, not after it.

Say the note for a paper jam ends with "Unplug the machine first". By
the time the reader gets there, the machine is open, and maybe still
switched on.

So put the warning right before the step that opens the machine. The
reader meets it at the moment it matters.

```figure
(if (< (said) 2)
  (begin
    (text 40 50 "1. Open the side door." 'small)
    (text 40 75 "2. Pull out the paper." 'small)))
(if (= (said) 1)
  (begin
    (text 40 110 "Unplug it first!" 'small 'bold)
    (text 220 110 "too late" 'small)))
(if (>= (said) 2)
  (begin
    (text 40 60 "Unplug the machine." 'small 'bold)
    (text 40 85 "1. Open the side door." 'small)
    (text 40 110 "2. Pull out the paper." 'small)
    (text 160 170 "the warning, before" 'centre 'small 'bold)))
```

---

## What to have ready

Before step one, say what the reader needs: tools, a password, a form,
and how long it takes.

Imagine a set of steps that says, at step six, "Type the code from the
letter your manager gave you." The reader is halfway through, and the
letter is in a drawer at home.

Stopping halfway can leave a job half-done. One line at the top saves
it: "You need: the letter with your code, and about five minutes."

```figure
(still (wr-page 30 80 150 120 8 -1 "steps"))
(if (>= (said) 1)
  (begin
    (rect 38 162 134 8 'ink)
    (text 245 160 "step 6:" 'centre 'small)
    (text 245 180 "the code?" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (frame 30 20 260 30 'ink 1.5)
    (text 160 40 "You need: the letter, 5 min" 'centre 'small 'bold)))
```

---

## A booking, slowly

Here is a made-up note: "To book the meeting room, go to the booking
page and pick a day, then choose a time and type your name, and press
Book."

First, find the actions. Go to the page. Pick a day. Choose a time.
Type your name. Press Book. That is five.

Give each its own numbered step, starting with the verb.

Then say what the reader sees at the end, so they know it worked: the
room shows your name.

```figure
(if (= (said) 0)
  (begin
    (frame 24 40 272 70 'ink 1)
    (text 36 60 "Go to the booking page and" 'small)
    (text 36 78 "pick a day, then choose a time," 'small)
    (text 36 96 "type your name, and press Book." 'small)))
(if (>= (said) 1) (text 160 30 "5 actions" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (text 40 60 "1. Go to the booking page." 'small)
    (text 40 82 "2. Pick a day." 'small)
    (text 40 104 "3. Choose a time." 'small)
    (text 40 126 "4. Type your name." 'small)
    (text 40 148 "5. Press Book." 'small)))
(if (>= (said) 3) (text 40 180 "The room shows your name." 'small 'bold))
```

---

## Getting the order right

Sometimes the steps are right but the order is wrong. To fix it, ask:
what must happen first?

Cleaning a coffee machine's filter: you turn the machine off before
you take anything out. Then the filter comes out, is rinsed, and goes
back.

Sending a parcel: pack it before you weigh it, because the box adds
weight. Weigh it before you print the label, because the postage
depends on the weight.

The best check of all is to follow your own steps, exactly as written,
or ask someone new to try them. Next, you will put steps in order
yourself.

```figure
(still (text 160 30 "what must come first?" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 30 70 "off" 'small)
    (arrow 58 66 82 66 'ink 1)
    (text 88 70 "out" 'small)
    (arrow 116 66 140 66 'ink 1)
    (text 146 70 "rinse" 'small)
    (arrow 186 66 210 66 'ink 1)
    (text 216 70 "back" 'small)))
(if (>= (said) 2)
  (begin
    (text 30 120 "pack" 'small)
    (arrow 64 116 88 116 'ink 1)
    (text 94 120 "weigh" 'small)
    (arrow 136 116 160 116 'ink 1)
    (text 166 120 "label" 'small)
    (arrow 206 116 230 116 'ink 1)
    (text 236 120 "stick" 'small)))
(if (>= (said) 3) (text 160 190 "follow them as written" 'centre 'small 'bold))
```
