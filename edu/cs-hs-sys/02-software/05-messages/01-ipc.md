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
