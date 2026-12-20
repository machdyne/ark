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

# Lecture

## One CPU, many programs

A Zeitlos computer has one CPU. Yet many processes are alive at once:
the desktop, a clock, an editor, the file system, and more.

With one CPU, only one process can be running at any moment. So where
are all the others?

Most of them are not even waiting for the CPU. They are waiting for
something else.

```figure
(define names '("desktop" "clock" "editor" "fs" "usb" "net"))
(define k (if (>= (said) 1) (modulo (floor (* 2 (seconds))) 6) -1))
(for-range 0 6
  (lambda (i)
    (sy2-box (+ 30 (* 90 (modulo i 3))) (+ 50 (* 50 (floor (/ i 3)))) 80 30 (list-ref names i) (= i k))))
(if (>= (said) 1) (text 160 165 "running: only one at a time" 'centre 'small))
(if (>= (said) 2) (text 160 195 "the rest: waiting" 'centre 'body 'bold))
```

---

## Three states

Each process is in one of three main states. The running state means it
is on the CPU now.

The ready state means it could run, and is waiting for its turn on the
CPU.

The blocked state means it is waiting for something to happen, such as
a key press, data from the card, or a message. A blocked process does
not use the CPU at all.

```figure
(sy2-box 220 70 80 40 "running" #t)
(text 260 130 "on the CPU" 'centre 'small)
(if (>= (said) 1)
  (begin
    (sy2-box 20 70 80 40 "ready" #f)
    (text 60 130 "its turn next" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (sy2-box 120 160 80 40 "blocked" #f)
    (text 160 150 "waits for an event" 'centre 'small)))
```

---

## Ready or blocked?

Ready and blocked are both waiting, so people mix them up. The question
is: waiting for what?

A ready process is waiting for the CPU. It has work to do, like a
shopper in line at a checkout.

A blocked process is waiting for an event. Even if the CPU were free,
it would have nothing to do until the event comes, like someone at home
waiting for a parcel.

```figure
(still (text 160 44 "waiting for what?" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (sy2-box 30 70 110 36 "ready" #f)
    (text 85 130 "waits for" 'centre 'small)
    (text 85 148 "the CPU" 'centre 'small 'bold)
    (for-range 0 3 (lambda (i) (circle (+ 50 (* 16 i)) 175 5 'grey)))
    (frame 100 166 30 20 'ink 1.5)))
(if (>= (said) 2)
  (begin
    (sy2-box 180 70 110 36 "blocked" #f)
    (text 235 130 "waits for" 'centre 'small)
    (text 235 148 "an event" 'centre 'small 'bold)
    (frame 222 164 26 22 'ink 1.5)
    (line 222 175 248 175 'ink 1)
    (text 235 208 "key, data, message" 'centre 'small)))
```

---

## Round the cycle

Follow one editor round the cycle. The kernel chooses it to run: ready
to running.

Its turn is used up, and another process gets the CPU: running back to
ready.

Chosen again, it finds nothing to do until a key comes. So it waits:
running to blocked.

Then the key comes. The editor becomes ready, and waits for its turn
once more.

```figure
(define s (min 3 (said)))
(sy2-box 20 70 80 40 "ready" (or (= s 1) (= s 3)))
(sy2-box 220 70 80 40 "running" (= s 0))
(sy2-box 120 160 80 40 "blocked" (= s 2))
(arrow 102 80 218 80 'ink (if (= s 0) 3 1))
(text 160 72 "chosen" 'centre 'small)
(arrow 218 102 102 102 'ink (if (= s 1) 3 1))
(text 160 124 "turn used up" 'centre 'small)
(arrow 250 112 190 158 'ink (if (= s 2) 3 1))
(text 232 148 "waits" 'left 'small)
(arrow 130 158 70 112 'ink (if (= s 3) 3 1))
(text 88 148 "event" 'right 'small)
(text 160 40 (list-ref '("chosen to run" "turn used up" "waits for a key" "the key comes") s) 'centre 'body 'bold)
```

---

## The usual slip

Here is the slip. When the key comes, it is tempting to think the
editor jumps straight back to running.

It cannot. Another process may be on the CPU right now. So the woken
editor goes to ready, and waits to be chosen.

There is no arrow from blocked to running. Every way onto the CPU goes
through ready.

```figure
(still
  (sy2-box 20 70 80 40 "ready" #f)
  (sy2-box 220 70 80 40 "running" #f)
  (sy2-box 120 160 80 40 "blocked" #f)
  (arrow 102 80 218 80 'ink 1)
  (arrow 218 102 102 102 'ink 1)
  (arrow 250 112 190 158 'ink 1)
  (arrow 130 158 70 112 'ink 1))
(line 200 168 240 114 'bad 2)
(text 262 150 "?" 'centre 'big 'bold)
(if (>= (said) 1)
  (begin
    (line 210 130 236 150 'bad 2)
    (line 236 130 210 150 'bad 2)
    (arrow 130 158 70 112 'ink 3)))
(if (>= (said) 2) (text 160 40 "onto the CPU: only from ready" 'centre 'body 'bold))
```

---

## Waiting without wasting

Why block at all? An editor could check the keyboard over and over:
has a key come yet? Has one come now?

That would keep it running, and waste the CPU on asking the same
question thousands of times.

Instead, a well-written editor tells the kernel it is waiting, and
blocks. When the key arrives, the kernel wakes it.

```figure
(define n (floor (* 40 (seconds))))
(still
  (text 85 44 "checking" 'centre 'small 'bold)
  (text 235 44 "blocking" 'centre 'small 'bold))
(text 85 80 "key yet? no." 'centre 'small)
(text 85 104 (string-append "asked " (fmt n 0) " times") 'centre 'small)
(if (>= (said) 1) (text 85 140 "CPU wasted" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (sy2-box 190 64 90 32 "blocked" #f)
    (text 235 120 "the kernel" 'centre 'small)
    (text 235 138 "wakes it" 'centre 'small)
    (text 235 170 "CPU free for others" 'centre 'small 'bold)))
```

---

## Why one CPU is enough

So most processes spend most of their time blocked. An editor does
nothing until a key comes. A clock does nothing until the next second.

Say 20 processes are open. 17 are blocked, 1 is running, and 2 are
ready. Only 3 of them want the CPU at all.

That is how one slow CPU can serve many programs: only a few need it at
any moment.

```figure
(define (kind i) (cond ((= i 0) 'ink) ((< i 3) 'warm) (else 'grey)))
(still
  (for-range 0 20
    (lambda (i)
      (let ((x (+ 30 (* 26 (modulo i 10)))) (y (+ 60 (* 30 (floor (/ i 10))))))
        (rect x y 20 20 (kind i))
        (frame x y 20 20 'ink 1)))))
(if (>= (said) 1)
  (begin
    (rect 40 140 14 14 'ink)
    (text 60 152 "running: 1" 'left 'small)
    (rect 140 140 14 14 'warm)
    (text 160 152 "ready: 2" 'left 'small)
    (rect 40 166 14 14 'grey)
    (text 60 178 "blocked: 17" 'left 'small)))
(if (>= (said) 2) (text 160 210 "only 3 want the CPU" 'centre 'body 'bold))
```

---

## States in ps

On Zeitlos, the kernel shell's ps command shows a state for each
process.

The word run means running or ready: it can use the CPU. blk means
blocked. load means its program is still being loaded. And die means
it has ended, and the kernel is about to clean up.

Why does ps not tell running from ready? Because which one is on the
CPU changes hundreds of times a second. By the time you read it, it has
changed.

```figure
(still
  (text 160 40 "ps, for example" 'centre 'small 'bold)
  (frame 70 50 180 110 'ink 1.5)
  (for-range 0 5
    (lambda (i)
      (text 90 (+ 72 (* 19 i)) (list-ref '("fs" "net" "clock" "editor" "game") i) 'left 'body)
      (text 230 (+ 72 (* 19 i)) (list-ref '("blk" "blk" "blk" "blk" "run") i) 'right 'body))))
(if (>= (said) 1)
  (begin
    (text 160 182 "run: running or ready   blk: blocked" 'centre 'small)
    (text 160 200 "load: loading   die: ending" 'centre 'small)))
(if (>= (said) 2) (frame 86 134 148 20 'warm 2))
```

```sources
(source "Zeitlos source: sw/os/kernel.c, k_proc_dump() (the ps command)")
```

---

## In short

A process is running, ready or blocked. On one CPU, only one runs at a
time.

A woken process goes to ready, never straight to running.

Most processes are blocked most of the time, which is why one CPU can
serve many. Zeitlos's ps shows run, blk, load and die.

Next, the practice: naming states, and reading ps.

```figure
(define s (modulo (floor (/ (seconds) 1.5)) 4))
(sy2-box 20 70 80 40 "ready" (or (= s 1) (= s 3)))
(sy2-box 220 70 80 40 "running" (= s 0))
(sy2-box 120 160 80 40 "blocked" (= s 2))
(arrow 102 80 218 80 'ink (if (= s 0) 3 1))
(arrow 218 102 102 102 'ink (if (= s 1) 3 1))
(arrow 250 112 190 158 'ink (if (= s 2) 3 1))
(arrow 130 158 70 112 'ink (if (= s 3) 3 1))
(if (>= (said) 2) (text 160 40 "run  blk  load  die" 'centre 'body 'bold))
```
