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
