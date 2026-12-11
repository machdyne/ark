# Programs working together

```lesson
(objective "Compare messages, pipes and shared memory as ways for processes to work together.")
(standards "3A-CS-02")
(minutes 20)
(keywords "inter-process communication" "pipe" "shared memory")
```

A text editor asks the file system for a file; the window manager tells
an app that a key was pressed. Processes must work together, and this
lesson compares the ways they can.

**Inter-process communication** (IPC) is any way for processes to pass
data or requests to each other. Operating systems offer three main
kinds:

- **Messages**: small pieces of data sent from one process to another
  through the kernel.
- A **pipe**: a one-way stream of bytes from one process to another.
  Unix shells chain commands with pipes, each feeding its output to the
  next.
- **Shared memory**: a region that two processes can both read and
  write.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: Communication Between Processes")
```

```check
(choice
  (ask "In a Unix shell, ls | wc counts the lines that ls prints. What joins ls to wc?")
  (right "A pipe: a one-way stream of bytes from ls to wc")
  (wrong "Shared memory that both read and write"
    "ls only writes and wc only reads, one way, as a stream. That is a pipe.")
  (wrong "A file that ls saves and wc opens later"
    "Nothing is saved: the bytes flow from one to the other as they are made.")
  (hint "The | sign is named after it."))
```

---

## The trade-offs

| | Speed | Danger |
|---|---|---|
| messages | a trip through the kernel | little: nothing is shared |
| pipe | a stream; good for text | one direction only |
| shared memory | fastest: no copying | both can change the data at once |

Shared memory is fast, but the processes must coordinate, so that
neither changes data the other is using. Otherwise there are race
conditions.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: Communication Between Processes; Doing Several Things at Once")
```

```check
(choice
  (ask "Two processes share memory, and both add to a total in it. What can go wrong?")
  (right "A race condition: one's update can be lost")
  (wrong "Nothing: shared memory is the safest way"
    "It is the fastest, not the safest. With no coordination, two updates can overlap and one is lost.")
  (wrong "The kernel copies the total, so each sees a different value"
    "With shared memory nothing is copied. Both work on the same bytes, which is the danger.")
  (hint "Remember the counter from the last unit."))
```

---

## Zeitlos uses messages

The Zeitlos kernel offers one way: messages. It has no shared-memory
call and no pipes. Apps use messages to ask the kernel, the window
manager, the drivers and each other to do things. (The POSIX shell's
pipes join its own built-in commands, inside the one POSIX process.)

```sources
(source "Zeitlos docs: messaging.md, Overview")
(source "Zeitlos docs: posix.md, Pipes")
```

```check
(choice
  (ask "A Zeitlos app wants the window manager to open a window for it. How does it ask?")
  (right "It sends the window manager a message")
  (wrong "It writes into the window manager's memory"
    "That would be shared memory, which Zeitlos does not offer, and the MPU drops writes outside a program's own block.")
  (wrong "It opens a pipe to the window manager"
    "The Zeitlos kernel has no pipes. Messages are the one way.")
  (hint "Zeitlos has one way for programs to ask each other."))
```

---

## Why messages fit a microkernel

In a microkernel, the file system, the drivers and the network are
separate programs. Messages are how everything reaches them: a program
that wants a file sends `fs` a message and gets one back. Nothing is
shared, so a crash in one program cannot leave shared data half
changed.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: Kernel Designs")
(source "Zeitlos docs: kernel.md, The kernel (introduction)")
```

```check
(choice
  (ask "Why do messages suit a microkernel such as Zeitlos?")
  (right "The services are separate programs, and messages let them work together without sharing data")
  (wrong "Messages are faster than any other way"
    "Shared memory is faster. Messages are chosen for safety and simplicity.")
  (wrong "A microkernel cannot run programs"
    "It runs them all: the services are programs, which is why they need messages.")
  (hint "Where does the file system run in a microkernel?"))
```

---

## Practice

```check
(choice
  (several)
  (ask "Which are kinds of inter-process communication?")
  (right "Messages")
  (right "Pipes")
  (right "Shared memory")
  (wrong "A context switch"
    "A context switch moves the CPU between processes; it passes no data from one to another.")
  (hint "Three ways to pass data between processes."))
```

```check
(text
  (ask "What is the name for a one-way stream of bytes from one process to another?")
  (accept "pipe")
  (accept "a pipe")
  (hint "Water flows one way through it."))
```

So: processes work together by messages, pipes or shared memory; the
Zeitlos kernel offers only messages, which keep each program's data its
own.

# Lecture

## Working together

A text editor needs a file. It does not read the card itself. It asks
the file system, another process, to fetch it.

When you press a key, the window manager tells the right app that a
key was pressed.

Processes must pass data and requests to each other all the time. Any
way of doing that is called inter-process communication, or IPC. There
are three main kinds.

```figure
(define ph (/ (modulo (seconds) 2) 2))
(sy2-box 20 40 90 40 "editor" #f)
(sy2-box 210 40 90 40 "fs" #f)
(circle (lerp 114 206 ph) 60 4 'warm)
(text 160 30 "a file, please" 'centre 'tiny)
(if (>= (said) 1)
  (begin
    (sy2-box 20 120 90 40 "wm" #f)
    (sy2-box 210 120 90 40 "app" #f)
    (circle (lerp 114 206 ph) 140 4 'warm)
    (text 160 110 "a key was pressed" 'centre 'tiny)))
(if (>= (said) 2) (text 160 210 "IPC: three kinds" 'centre 'body 'bold))
```

---

## Messages

The first kind is messages. A message is a small piece of data sent
from one process to another, through the kernel.

It works like a letter through the post. The sender hands it to the
kernel, and the kernel delivers a copy to the receiver.

Nothing is shared. The receiver gets its own copy, and the sender
keeps its own data.

```figure
(define ph (/ (modulo (seconds) 3) 3))
(still
  (sy2-box 20 60 80 40 "sender" #f)
  (sy2-box 120 140 80 40 "kernel" #t)
  (sy2-box 220 60 80 40 "receiver" #f))
(define x (if (< ph 0.5) (lerp 60 160 (* 2 ph)) (lerp 160 260 (- (* 2 ph) 1))))
(define y (if (< ph 0.5) (lerp 104 136 (* 2 ph)) (lerp 136 104 (- (* 2 ph) 1))))
(if (>= (said) 0) (frame (- x 8) (- y 5) 16 10 'ink 1.5))
(if (>= (said) 2) (text 160 220 "copied, never shared" 'centre 'small 'bold))
```

---

## Pipes

The second kind is a pipe: a one-way stream of bytes from one process
to another.

Unix shells chain commands with pipes. ls lists files. wc counts the
lines, words and characters it is given. Type ls, a bar, and wc, and
the bar is a pipe. Every line ls prints flows straight into wc, which
counts them.

Nothing is saved in a file in between. The bytes flow as they are made,
and only one way.

```figure
(define t (seconds))
(still
  (sy2-box 20 80 70 40 "ls" #f)
  (sy2-box 230 80 70 40 "wc" #f)
  (frame 92 92 136 16 'ink 1.5))
(text 160 50 "ls | wc" 'centre 'body 'bold)
(if (>= (said) 1)
  (for-range 0 6
    (lambda (i)
      (rect (+ 94 (modulo (+ (* 20 t) (* 23 i)) 128)) 96 6 8 'ink))))
(if (>= (said) 2) (text 160 160 "one way only" 'centre 'small 'bold))
```

---

## Shared memory

The third kind is shared memory: a region that two processes can both
read and write.

It is like a whiteboard in a shared room. Anyone can write on it, and
everyone sees the change at once.

That makes it the fastest kind. Nothing is copied, and the kernel is
not in the way.

```figure
(define t (seconds))
(sy2-box 20 40 80 40 "A" #f)
(sy2-box 220 40 80 40 "B" #f)
(frame 100 120 120 60 'ink 2)
(text 160 112 "shared" 'centre 'small 'bold)
(text 160 155 (fmt (floor (* 2 t)) 0) 'centre 'big 'bold)
(line 60 80 120 120 'ink 1.5)
(line 260 80 200 120 'ink 1.5)
(if (>= (said) 2) (text 160 215 "no copying: fastest" 'centre 'small))
```

---

## The trade-offs

So which kind is best? Each has a cost.

Messages take a trip through the kernel, but the danger is small,
because nothing is shared.

A pipe is a stream, good for text, but it goes in one direction only.

Shared memory is fastest. But both processes can change the data at
once, and that is a real danger.

```figure
(define rows '(("messages" "via kernel" "little") ("pipe" "stream" "one way") ("shared" "fastest" "both write")))
(text 70 40 "kind" 'centre 'small 'bold)
(text 170 40 "speed" 'centre 'small 'bold)
(text 260 40 "danger" 'centre 'small 'bold)
(for-range 0 3
  (lambda (i)
    (if (>= (said) (+ i 1))
      (let ((r (list-ref rows i)) (y (+ 75 (* 40 i))))
        (text 70 y (car r) 'centre 'small)
        (text 170 y (cadr r) 'centre 'small)
        (text 260 y (caddr r) 'centre 'small)))))
```

---

## A lost update, slowly

Here is the danger, slowly. Two processes share a total. It is 5. Each
wants to add 1, so it should end at 7.

Process A reads the total: 5. Before A can write, process B also reads
it: 5.

A adds 1 and writes 6. B adds 1 to its own 5, and also writes 6.

The total is 6, not 7. One update was lost. This is a race condition:
the result depends on who gets there first.

```figure
(text 160 40 (string-append "total: " (cond ((>= (said) 2) "6") (else "5"))) 'centre 'big 'bold)
(sy2-box 20 80 120 34 (cond ((>= (said) 2) "A writes 6") ((>= (said) 1) "A reads 5") (else "A: +1")) (= (said) 1))
(sy2-box 180 80 120 34 (cond ((>= (said) 2) "B writes 6") ((>= (said) 1) "B reads 5") (else "B: +1")) (= (said) 2))
(if (= (said) 0) (text 160 160 "should end at 7" 'centre 'small))
(if (>= (said) 3)
  (begin
    (text 160 160 "6, not 7: one update lost" 'centre 'body 'bold)
    (text 160 190 "a race condition" 'centre 'small)))
```

---

## Fastest is not safest

People often think shared memory is the best kind, because it is the
fastest. It is the fastest, not the safest.

To use it safely, the processes must coordinate, so that neither
changes data the other is using. Without that, race conditions creep
in.

Messages avoid the problem. Each process keeps its own data, and asks
the other to change its own.

```figure
(sy2-box 30 50 120 40 "shared memory" #f)
(text 90 110 "fastest" 'centre 'small 'bold)
(if (>= (said) 1) (text 90 130 "must coordinate" 'centre 'small))
(if (>= (said) 2)
  (begin
    (sy2-box 170 50 120 40 "messages" #t)
    (text 230 110 "safer" 'centre 'small 'bold)
    (text 230 130 "own data each" 'centre 'small)))
```

---

## Zeitlos uses messages

The Zeitlos kernel offers just one way: messages. It has no
shared-memory call, and no pipes.

Apps use messages to ask the kernel, the window manager, the drivers,
and each other to do things.

So when an app wants a window, it sends the window manager a message.
It never writes into the window manager's memory.

```figure
(define ph (/ (modulo (seconds) 2) 2))
(sy2-box 20 60 80 40 "app" #f)
(sy2-box 220 30 90 34 "wm" (>= (said) 2))
(sy2-box 220 80 90 34 "drivers" #f)
(sy2-box 220 130 90 34 "kernel" #f)
(if (>= (said) 1)
  (begin
    (arrow 102 75 218 47 'ink 1)
    (arrow 102 80 218 97 'ink 1)
    (arrow 102 85 218 147 'ink 1)))
(if (>= (said) 2)
  (begin
    (frame (- (lerp 104 210 ph) 8) (- (lerp 74 47 ph) 5) 16 10 'ink 1.5)
    (text 160 210 "a window, please" 'centre 'small 'bold)))
(if (= (said) 0) (text 160 210 "messages only" 'centre 'body 'bold))
```

---

## Why messages fit

Zeitlos is a microkernel. In a microkernel, the file system, the
drivers and the network are not inside the kernel. They are separate
programs.

Messages are how everything reaches them. A program that wants a file
sends fs a message, and gets one back.

Nothing is shared. So a crash in one program cannot leave shared data
half changed.

```figure
(define t (seconds))
(frame 120 160 80 34 'ink 2)
(text 160 182 "kernel" 'centre 'small 'bold)
(if (>= (said) 0)
  (begin
    (sy2-box 20 40 80 34 "fs" #f)
    (sy2-box 120 40 80 34 "drivers" #f)
    (sy2-box 220 40 80 34 "network" #f)))
(if (>= (said) 1)
  (begin
    (sy2-box 120 100 80 34 "app" #t)
    (arrow 130 98 70 78 'ink 1)))
(if (>= (said) 2) (text 160 228 "separate programs, nothing shared" 'centre 'small))
```

---

## In short

Processes work together by inter-process communication.

Messages go through the kernel and share nothing. A pipe is a one-way
stream of bytes. Shared memory is fastest, but risks race conditions.

The Zeitlos kernel offers only messages, which keep each program's
data its own.

Next, the practice: naming the kinds and their costs.

```figure
(sy2-stack 80 40 160 36 '("messages" "pipe" "shared memory") (if (>= (said) 2) 0 (if (>= (said) 1) (modulo (floor (seconds)) 3) -1)))
(if (>= (said) 2) (text 160 190 "Zeitlos: messages only" 'centre 'body 'bold))
```
