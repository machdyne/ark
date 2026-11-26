# Waiting well

```lesson
(objective "Explain why a program that waits should block instead of busy-waiting, and how Zeitlos stays responsive.")
(standards "3A-CS-02")
(minutes 20)
(keywords "busy-waiting" "responsiveness")
```

How a program waits matters as much as how it works: one program that
waits badly slows every other program on the machine.

A program can wait for a key in two ways. It can ask again and again,
"has a key come yet?", in a loop. That is **busy-waiting**: the program
stays ready, and every time slice it gets is spent asking. Or it can
block: tell the kernel what it waits for and use no CPU at all until
the kernel wakes it.

```sources
(source "Zeitlos docs: kernel.md, The scheduler (Waiting means blocking)")
```

```check
(choice
  (ask "Program P busy-waits for a key while 3 other processes have work to do. What does P cost them?")
  (right "A full turn of the CPU in every round, spent doing nothing")
  (wrong "Nothing, since P is only waiting"
    "A busy-waiting program is ready, so the round robin gives it its turns. It spends them asking, and the others wait for it.")
  (wrong "Only the time of one instruction"
    "It loops for its whole slice, every round, until the key comes.")
  (hint "Is a busy-waiting process ready or blocked?"))
```

---

## Measured on Zeitlos

The Zeitlos docs record what busy-waiting cost. Decoding a JPEG picture
in `view` took 7.7 seconds while other programs busy-waited, and 3.1
seconds once they blocked instead. Zeitlos's rule is that a program
that waits must block, in the kernel's message calls or with
`z_proc_wait()`.

```sources
(source "Zeitlos docs: kernel.md, Raising Z_PROCS_MAX past 32 (Blocking rather than spinning is worth more than it looks)")
```

```check
(number
  (ask "The decode went from 7.7 s to 3.1 s. How many seconds were saved?")
  (answer 4.6) (within 0.01) (from "7.7 - 3.1")
  (wrong-if 10.8 "That is the two times added. The saving is the difference.")
  (hint "7.7 - 3.1."))
```

---

## When nobody is ready

If every process is blocked, Zeitlos does not spin either: the kernel
puts the CPU to sleep until the next interrupt. A key press is an
interrupt, so the CPU wakes at once, and the process waiting for the
key becomes ready.

A message works the same way. When a program sends a request and
blocks to wait for the answer, Zeitlos gives the CPU straight to the
program it sent to, instead of going round all the others first. With
one busy program running, a request to the file system then cost about
2 ms instead of about 8 ms.

```sources
(source "Zeitlos docs: kernel.md, The scheduler (Who goes next when a process blocks); Raising Z_PROCS_MAX past 32")
```

```check
(choice
  (ask "All processes are blocked. What does the Zeitlos CPU do?")
  (right "It sleeps until the next interrupt")
  (wrong "It runs the last process again and again"
    "That process is blocked: it has nothing to do. The kernel lets the CPU sleep.")
  (wrong "It turns the computer off"
    "It only waits for an interrupt, such as a key or the tick, and goes on at once.")
  (hint "What wakes a CPU?"))
```

---

## Responsive programs

**Responsiveness** is how quickly a system reacts when something
happens: a key, a click. For a computer that a person uses, it matters
more than the most work done. Zeitlos has a rule for its apps: the main
loop never makes a call that can take longer than about 20 ms. Long work
is done in pieces of about 20 ms, with the app's messages answered in
between, so Esc can stop it at once.

```sources
(source "Zeitlos docs: responsive.md, Staying responsive; The shape of a main loop")
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: Scheduling")
```

```check
(number
  (ask "An app has 1 second of work and does it in pieces of 20 ms, answering keys in between. How many pieces is that?")
  (answer 50) (from "1000 / 20")
  (wrong-if 20 "20 is the length of a piece in ms. 1 second is 1,000 ms.")
  (hint "1,000 ms / 20 ms."))
```

---

## Practice

```check
(choice
  (ask "Which way of waiting for a message is right on Zeitlos?")
  (right "Block in the kernel's receive call until the message comes")
  (wrong "Loop, asking whether a message has come, until one has"
    "That is busy-waiting: every turn the round robin gives the loop is a slice of nothing, taken from everyone.")
  (hint "Waiting means blocking."))
```

```check
(text
  (ask "What is it called when a program waits by checking again and again in a loop? (one word, with a hyphen)")
  (accept "busy-waiting")
  (accept "busy waiting")
  (accept "busywaiting")
  (accept "busy-wait")
  (hint "The program is busy, but only with waiting."))
```

So: a waiting program should block, not busy-wait; Zeitlos sleeps the
CPU when nobody is ready and keeps apps responsive by doing long work in
short pieces.
