# Process states

```lesson
(objective "Say whether a process is running, ready or blocked, and read the states in Zeitlos's ps.")
(standards "3A-CS-02")
(minutes 20)
(keywords "running state" "ready state" "blocked state")
```

At any moment most processes are not running at all, and knowing why
explains how one slow CPU can serve many programs.

Each process is in one of a few states:

- The **running state**: on the CPU now. With one CPU, only one
  process is running at a time.
- The **ready state**: able to run, and waiting for its turn on the
  CPU.
- The **blocked state**: waiting for something to happen, such as a
  key press, data from the card or a message, and not using the CPU at
  all.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: Processes")
```

```check
(choice
  (ask "A text editor is open, and nobody has touched the keyboard for a minute. What state is it most likely in?")
  (right "Blocked, waiting for a key")
  (wrong "Running, checking the keyboard again and again"
    "A well-written editor does not check over and over; it waits, and the kernel wakes it when a key comes.")
  (wrong "Ready, waiting for its turn on the CPU"
    "Ready means it has work to do. With no key pressed, the editor has nothing to do.")
  (hint "Is there anything for the editor to do?"))
```

---

## Moving between states

```figure
(define s (slider 'ev 0 3 0 "Event" 1))
(text 160 30 (list-ref '("1 it is chosen to run" "2 its turn is used up" "3 run again, it waits for a key" "4 the key comes") s) 'centre 'body 'bold)
(sy2-box 20 90 80 40 "ready" (or (= s 1) (= s 3)))
(sy2-box 220 90 80 40 "running" (= s 0))
(sy2-box 120 180 80 40 "blocked" (= s 2))
(arrow 100 100 218 100 'ink (if (= s 0) 3 1))
(text 160 94 "chosen to run" 'centre 'tiny)
(arrow 218 122 102 122 'ink (if (= s 1) 3 1))
(text 160 136 "turn used up" 'centre 'tiny)
(arrow 250 132 190 178 'ink (if (= s 2) 3 1))
(text 262 160 "waits" 'left 'tiny)
(arrow 130 178 70 132 'ink (if (= s 3) 3 1))
(text 58 160 "it came" 'right 'tiny)
(caption "The heavy box is the state the process goes into.")
```

Move the slider through four events. A blocked process never goes
straight back to running: when what it waited for happens, it becomes
ready, and waits for its turn.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: Processes")
```

```check
(choice
  (ask "A blocked process gets the data it was waiting for. What state does it go to?")
  (right "Ready")
  (wrong "Running"
    "Another process may be on the CPU. The woken process must wait for its turn, so it goes to ready.")
  (wrong "It stays blocked until it is chosen"
    "Blocked means waiting for an event. Once the event happens, it is no longer blocked.")
  (hint "Follow the arrow out of blocked."))
```

---

## Why most processes are blocked

Most processes spend most of their time blocked. A text editor does
nothing until a key comes; a clock does nothing until the next second.
So one slow CPU can serve many programs: only a few need it at any
moment.

```check
(number
  (ask "12 processes are open. 10 are blocked and 1 is running. How many are ready?")
  (answer 1) (from "12 - 10 - 1")
  (wrong-if 2 "The running process is not ready: it is already on the CPU. 12 - 10 - 1 leaves 1.")
  (wrong-if 11 "Blocked processes are not ready: they wait for an event, not for the CPU.")
  (hint "Every process is in exactly one state."))
```

---

## States in Zeitlos's ps

The kernel shell's `ps` shows a state for each process:

| ps shows | means |
|---|---|
| run | running or ready: it can use the CPU |
| blk | blocked |
| load | its program is still being loaded |
| die | ended; the kernel is about to clean up |

`ps` does not tell running from ready. Both are "can run"; which one of
them is on the CPU changes hundreds of times a second.

```sources
(source "Zeitlos source: sw/os/kernel.c, k_proc_dump() (the ps command)")
(source "Zeitlos docs: kernel.md, Launching in the background")
```

```try
(try (app "term")
  (task "Open term from the dock and click CONSOLE. Type ps and press Enter. Count how many lines say blk and how many say run. Then close the window and come back here.")
  (check (choice (ask "Which state did most processes show?")
    (right "blk")
    (wrong "run" "Look again: most programs are waiting for keys, messages or timers, so they show blk. Only a few can use the CPU at that moment.")
    (wrong "die" "die is only for a process that has just ended. Most are alive and waiting.")
    (hint "Most programs, most of the time, wait."))))
```

---

## Practice

```check
(choice
  (ask "Which change of state can never happen directly?")
  (right "Blocked to running")
  (wrong "Ready to running"
    "That is the kernel's choice: a ready process is chosen to run.")
  (wrong "Running to blocked"
    "A running process that starts to wait for a key goes straight to blocked.")
  (wrong "Running to ready"
    "When its time is up, a running process goes back to ready.")
  (hint "A woken process must first wait for its turn."))
```

```check
(text
  (ask "A process is waiting for data from the SD card. In ps, what state does it show? (three letters)")
  (accept "blk")
  (wrong-if "run" "run means it can use the CPU. Waiting for the card, it cannot: it is blocked.")
  (hint "Blocked, in three letters."))
```

So: a process is running, ready or blocked; most are blocked most of the
time, and Zeitlos's ps shows them as run, blk, load and die.
