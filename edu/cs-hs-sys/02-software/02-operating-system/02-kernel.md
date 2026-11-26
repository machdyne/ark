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
