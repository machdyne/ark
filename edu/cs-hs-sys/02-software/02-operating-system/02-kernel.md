# The kernel

```lesson
(objective "Compare a monolithic kernel with a microkernel, with Zeitlos as the example of a microkernel.")
(standards "3A-CS-02")
(minutes 20)
(keywords "kernel" "driver" "monolithic kernel" "microkernel" "file system" "message (between programs)")
```

The biggest choice in designing an operating system is how much of it
belongs in its core, and Zeitlos makes that core small.

The **kernel** is the core of the operating system: the part that is
always in memory, runs with full control of the machine, and decides
which program runs and what memory each may use. Programs ask the
kernel when they need something only it may do.

A **driver** is the part of the system that operates one particular
device. It knows which device registers to write, in what order, and
what the answers mean. The rest of the system uses the device through a
simpler interface.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: Booting; Drivers; Kernel Designs")
```

```check
(choice
  (ask "Which part of the system knows the exact commands that an SD card understands?")
  (right "The SD card's driver")
  (wrong "Every app that saves a file"
    "Apps save files through a simple interface. Only the driver needs to know the card's commands.")
  (wrong "The CPU"
    "The CPU runs instructions. The knowledge of the card's commands is written in the driver's code.")
  (hint "A driver operates one particular device."))
```

---

## Two designs

A **monolithic kernel** holds everything in one privileged program:
deciding who runs, memory, drivers, networking and the
**file systems**, the software that keeps named files on a storage
device. Linux is
monolithic. Every part can call every other directly, which is fast,
but a bug in any driver can crash the whole system.

A **microkernel** holds only the essentials: deciding who runs, memory,
messages and interrupts. File systems, drivers and networking run as
ordinary programs. A **message** is a small piece of data that one
program sends another through the kernel; with messages, the parts ask
each other for work.

```figure
(define m (choice 'k '("monolithic" "microkernel") "Design"))
(if (= m 0)
    (begin
      (sy2-box 40 30 240 40 "apps" #f)
      (rect 40 90 240 110 'grey)
      (frame 40 90 240 110 'ink 3)
      (sy2-box 60 110 90 30 "files" #f)
      (sy2-box 170 110 90 30 "network" #f)
      (sy2-box 60 150 90 30 "drivers" #f)
      (sy2-box 170 150 90 30 "who runs" #f)
      (text 160 220 "one big kernel" 'centre 'small))
    (begin
      (sy2-box 20 30 60 40 "apps" #f)
      (sy2-box 90 30 60 40 "fs" #f)
      (sy2-box 160 30 60 40 "usb" #f)
      (sy2-box 230 30 70 40 "net" #f)
      (rect 40 150 240 50 'grey)
      (frame 40 150 240 50 'ink 3)
      (sy2-box 90 162 140 26 "small kernel" #f)
      (arrow 50 72 120 148 'ink 1)
      (arrow 120 72 140 148 'ink 1)
      (arrow 190 72 180 148 'ink 1)
      (arrow 265 72 200 148 'ink 1)
      (text 160 220 "the rest are programs" 'centre 'small)))
(caption "The shaded box is the kernel.")
```

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: Kernel Designs")
```

```check
(choice
  (ask "In a monolithic kernel, the USB driver has a bug that writes over memory. What can happen?")
  (right "The whole system can crash, since the driver is part of the kernel")
  (wrong "Only the USB driver stops; the kernel restarts it"
    "That is what a microkernel makes possible. In a monolithic kernel the driver runs inside the kernel, with all of its power.")
  (wrong "Nothing: drivers cannot write to memory"
    "Drivers must write to memory and to devices to do their work.")
  (hint "Where does the driver run in a monolithic design?"))
```

---

## Zeitlos is a microkernel

The Zeitlos kernel decides who runs, manages memory, passes messages,
routes interrupts and enforces memory protection. It keeps a few small
services of its own, such as the console. The file system, the USB
host and the network are driver programs called `fs`, `usb` and `net`.
They are loaded from flash or the card, share the CPU like any other
program, and are started again if they crash. When `fs` crashes, the
kernel starts it again a second later, at most three times a minute.

The kernel itself must fit in 160 KB of flash.

```sources
(source "Zeitlos docs: kernel.md, The kernel (introduction); The kernel image budget")
(source "Zeitlos docs: fs_driver.md, Restarting")
```

```check
(choice
  (several)
  (ask "Which of these run as their own programs on Zeitlos, outside the kernel?")
  (right "fs, the file system")
  (right "net, the network")
  (right "usb, the USB host")
  (wrong "the part that decides which program runs next"
    "Deciding who runs is one of the essentials. It stays in the kernel, even in a microkernel.")
  (hint "Zeitlos keeps only the essentials in its kernel."))
```

---

## The cost of messages

A microkernel pays for its safety with time: every request to a driver
is a message there and a message back, where a monolithic kernel would
make one function call. Careful design keeps that cost small. In
exchange, each part is small enough to understand on its own.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: Kernel Designs")
```

```check
(choice
  (ask "What does a microkernel trade for being able to restart a crashed driver?")
  (right "Time spent passing messages between the parts")
  (wrong "It needs a second CPU"
    "One CPU is enough: the parts take turns. The cost is the messages between them.")
  (wrong "Nothing: it is faster in every way"
    "A message there and back costs more than one direct call inside a monolithic kernel.")
  (hint "How do the parts of a microkernel ask each other for work?"))
```

---

## Practice

```check
(choice
  (ask "Linux keeps its file systems and drivers inside its kernel. What kind of kernel is that?")
  (right "Monolithic")
  (wrong "Microkernel"
    "A microkernel keeps file systems and drivers outside, as ordinary programs. Linux keeps them in.")
  (hint "One big privileged program."))
```

```check
(number
  (ask "The fs program crashes at 10:00:00. A little after which second does the kernel start it again? Type the seconds past 10:00.")
  (answer 1)
  (wrong-if 0 "The kernel waits a second before it starts fs again.")
  (wrong-if 60 "60 seconds is the window for the limit of three restarts. The first restart comes a second later.")
  (hint "A second later."))
```

```check
(text
  (ask "What is the part of an operating system that is always in memory and decides which program runs?")
  (accept "kernel")
  (accept "the kernel")
  (wrong-if "driver" "A driver runs one device. The core that decides who runs is the kernel.")
  (hint "The core of the operating system."))
```

So: the kernel is the core of the operating system; Zeitlos keeps it
small, as a microkernel, and runs its file system, USB and network as
programs it can restart.

# Lecture

## The core

At the heart of an operating system is its kernel. It is always in
memory, and it runs with full control of the machine.

The kernel decides which program runs, and which memory each program
may use.

Programs cannot do those things for themselves. When they need
something only the kernel may do, they ask it.

```figure
(still
  (sy2-box 30 40 70 30 "app" #f)
  (sy2-box 125 40 70 30 "app" #f)
  (sy2-box 220 40 70 30 "app" #f)
  (rect 30 100 260 40 'grey)
  (frame 30 100 260 40 'ink 3)
  (sy2-box 100 108 120 24 "kernel" #t)
  (sy2-box 30 160 260 30 "hardware" #f))
(if (>= (said) 1) (text 160 212 "decides: who runs, which memory" 'centre 'small))
(if (>= (said) 2)
  (begin
    (arrow 65 72 65 98 'ink 1.5)
    (arrow 160 72 160 98 'ink 1.5)
    (arrow 255 72 255 98 'ink 1.5)))
```

---

## Drivers

Every device needs a driver: the part of the system that operates that
one device.

The driver knows which device registers to write, in what order, and
what the answers mean. You met device registers in the first part of
this course.

Everything else uses the device through a simpler interface. An app
says "save this file". Only the SD card's driver knows the card's own
commands.

```figure
(still (sy2-flow 25 80 66 32 36 '("app" "driver" "SD card") -1))
(if (>= (said) 1)
  (begin
    (text 211 66 "registers" 'centre 'small)
    (frame 125 78 70 36 'warm 2)))
(if (>= (said) 2)
  (begin
    (text 109 140 "save" 'centre 'small 'bold)
    (text 211 140 "card commands" 'centre 'small 'bold)
    (text 160 190 "the details stay in the driver" 'centre 'small)))
```

---

## How much in the core?

So here is the biggest choice in designing an operating system: how
much of it belongs in the kernel?

Deciding who runs and handing out memory must be in the kernel. But
what about drivers, the network, and the file systems, the software
that keeps named files on a storage device?

There are two main answers.

```figure
(still
  (rect 40 70 120 80 'grey)
  (frame 40 70 120 80 'ink 3)
  (sy2-box 55 80 90 26 "who runs" #f)
  (sy2-box 55 114 90 26 "memory" #f)
  (text 100 170 "kernel" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (sy2-box 200 60 90 26 "drivers" #f)
    (sy2-box 200 97 90 26 "network" #f)
    (sy2-box 200 134 90 26 "files" #f)
    (text 180 115 (if (= 0 (modulo (floor (seconds)) 2)) "in?" "out?") 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 205 "two answers" 'centre 'body 'bold))
```

---

## Monolithic

The first answer is a monolithic kernel. Everything goes into one big
privileged program: who runs, memory, drivers, networking and file
systems.

Linux is monolithic. Inside it, every part can call every other part
directly, and that is fast.

```figure
(still
  (sy2-box 40 30 240 36 "apps" #f)
  (rect 40 84 240 110 'grey)
  (frame 40 84 240 110 'ink 3)
  (sy2-box 60 104 90 30 "files" #f)
  (sy2-box 170 104 90 30 "network" #f)
  (sy2-box 60 144 90 30 "usb" #f)
  (sy2-box 170 144 90 30 "who runs" #f))
(text 160 214 "one big kernel" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (arrow 152 119 168 119 'ink 1.5)
    (arrow 105 136 105 142 'ink 1.5)
    (arrow 152 159 168 159 'ink 1.5)))
```

---

## One bug, all down

But every part also runs with the kernel's full power. Say the USB
driver has a bug that writes over the wrong memory.

Nothing stops it. It can scribble over the file system's data, or the
kernel's own tables. The whole system can crash.

And the bigger the kernel grows, the more places such a bug can hide.

```figure
(define t (seconds))
(still
  (rect 40 50 240 110 'grey)
  (frame 40 50 240 110 'ink 3)
  (sy2-box 60 70 90 30 "files" #f)
  (sy2-box 170 70 90 30 "network" #f)
  (sy2-box 170 110 90 30 "who runs" #f))
(sy2-box 60 110 90 30 "usb" #t)
(if (= 0 (modulo (floor (* 2 t)) 2)) (frame 56 106 98 38 'bad 2))
(if (>= (said) 1)
  (begin
    (path (list 105 108 120 96 98 88 140 80 110 72) 'bad 2)
    (path (list 150 118 180 104 200 92 230 112 250 84) 'bad 2)
    (text 160 190 "the whole system can crash" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 214 "bigger kernel, more hiding places" 'centre 'small))
```

---

## Microkernel

The second answer is a microkernel. It keeps only the essentials:
deciding who runs, memory, messages and interrupts.

File systems, drivers and networking run outside it, as ordinary
programs.

They ask each other for work with messages. A message is a small piece
of data that one program sends to another, through the kernel.

```figure
(define ph (/ (modulo (seconds) 2) 2))
(still
  (rect 40 150 240 50 'grey)
  (frame 40 150 240 50 'ink 3)
  (sy2-box 90 162 140 26 "small kernel" #t))
(if (>= (said) 1)
  (begin
    (sy2-box 20 40 60 36 "app" #f)
    (sy2-box 90 40 60 36 "fs" #f)
    (sy2-box 160 40 60 36 "usb" #f)
    (sy2-box 230 40 70 36 "net" #f)
    (text 160 110 "ordinary programs" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (line 50 78 140 160 'ink 1)
    (line 140 160 120 78 'ink 1)
    (circle (if (< ph 0.5) (lerp 50 140 (* 2 ph)) (lerp 140 120 (- (* 2 ph) 1)))
            (if (< ph 0.5) (lerp 78 160 (* 2 ph)) (lerp 160 78 (- (* 2 ph) 1))) 5 'warm)
    (text 248 120 "a message" 'centre 'small 'bold)))
```

---

## Zeitlos is a microkernel

Zeitlos is a microkernel. Its kernel decides who runs, manages memory,
passes messages, routes interrupts and enforces memory protection.

It keeps a few small services of its own, such as the console. The file
system, the USB host and the network are driver programs, called fs,
usb and net.

They are loaded from flash or from the card, and they share the CPU
like any other program. The kernel itself must fit in 160 kilobytes of
flash.

```figure
(still
  (rect 30 110 260 50 'grey)
  (frame 30 110 260 50 'ink 3)
  (sy2-box 46 122 120 26 "Zeitlos kernel" #t)
  (text 160 182 "who runs, memory, messages," 'centre 'small)
  (text 160 200 "interrupts, protection" 'centre 'small))
(if (>= (said) 1)
  (begin
    (sy2-box 184 122 90 26 "console" #f)
    (sy2-box 40 46 60 30 "fs" #f)
    (sy2-box 130 46 60 30 "usb" #f)
    (sy2-box 220 46 60 30 "net" #f)))
(if (>= (said) 2) (text 160 99 "kernel: fits in 160 KB" 'centre 'small 'bold))
```

```sources
(source "Zeitlos docs: kernel.md, The kernel; The kernel image budget")
```

---

## When a driver crashes

Here is the reward. Say fs, the file system program, crashes.

In a monolithic kernel, that could bring down everything. In Zeitlos,
it is one program that stopped. The kernel starts fs again a second
later.

It will not do this without end, though: at most three times a
minute.

```figure
(define t (if (>= (said) 1) (modulo (seconds) 6) 0))
(define up (or (< t 2) (>= t 3)))
(sy2-box 110 50 100 36 "fs" up)
(if (not up)
  (begin
    (line 110 50 210 86 'bad 2)
    (line 110 86 210 50 'bad 2)))
(text 160 114 (cond ((< t 2) "running") ((< t 3) "crashed") (else "started again")) 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (line 40 150 280 150 'ink 1)
    (circle (+ 40 (* 40 t)) 150 4 'warm)
    (line 120 144 120 156 'ink 1.5)
    (text 120 172 "crash" 'centre 'small)
    (line 160 144 160 156 'ink 1.5)
    (text 168 172 "1 s later" 'left 'small)))
(if (>= (said) 2) (text 160 208 "at most 3 restarts a minute" 'centre 'small 'bold))
```

```sources
(source "Zeitlos docs: fs_driver.md, Restarting")
```

---

## The price

A microkernel pays for this safety with time. Asking a driver for work
is a message there and a message back, where a monolithic kernel would
make one direct call.

Careful design keeps that cost small. And in exchange, each part is
small enough to understand on its own.

```figure
(define ph (/ (modulo (seconds) 2) 2))
(still
  (text 30 52 "monolithic" 'left 'small 'bold)
  (sy2-box 40 60 80 28 "caller" #f)
  (sy2-box 200 60 80 28 "files" #f)
  (arrow 122 74 198 74 'ink 1.5)
  (text 160 108 "one call" 'centre 'small)
  (text 30 132 "microkernel" 'left 'small 'bold)
  (sy2-box 40 140 80 28 "app" #f)
  (sy2-box 200 140 80 28 "fs" #f)
  (line 122 154 198 154 'ink 1))
(circle (if (< ph 0.5) (lerp 124 196 (* 2 ph)) (lerp 196 124 (- (* 2 ph) 1))) 154 4 'warm)
(text 160 186 "a message there, one back" 'centre 'small)
(if (>= (said) 1) (text 160 210 "small parts, easy to follow" 'centre 'small 'bold))
```

---

## In short

The kernel is the core of the operating system. It is always in memory,
in full control, and decides who runs and what memory each program may
use.

A monolithic kernel holds everything. A microkernel holds only the
essentials, and the rest run as programs that send messages.

Zeitlos is a microkernel. Its fs, usb and net run as programs that the
kernel can restart.

Next, the practice: kernels, drivers and messages.

```figure
(still
  (rect 40 130 240 44 'grey)
  (frame 40 130 240 44 'ink 3)
  (sy2-box 100 139 120 26 "kernel" #t))
(if (>= (said) 1)
  (begin
    (sy2-box 40 50 70 30 "fs" #f)
    (sy2-box 125 50 70 30 "usb" #f)
    (sy2-box 210 50 70 30 "net" #f)
    (text 160 112 "programs, with messages" 'centre 'small)))
(if (>= (said) 2) (text 160 205 "Zeitlos: a microkernel" 'centre 'body 'bold))
```
