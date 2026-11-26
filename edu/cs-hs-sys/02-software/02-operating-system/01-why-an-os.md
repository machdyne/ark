# Why an operating system

```lesson
(objective "Name the four jobs of an operating system and say when a computer needs none.")
(standards "3A-CS-01" "3A-CS-02")
(minutes 15)
(keywords "operating system" "bare metal" "abstraction" "system software")
```

A CPU follows one program at a time, yet your computer runs a desktop,
a clock and a text editor together; this lesson is about the software
that makes that possible.

The **operating system** (OS) is the software that shares one computer
among many programs. It shares the processor, the memory and the
devices; it hides the details of the hardware; it keeps a faulty
program from stopping the others; and it gives programs the services
most of them need. Zeitlos is the operating system of this computer.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: When an Operating System Is Needed")
```

```check
(choice
  (ask "A computer shows a clock while you type in an editor. With one CPU, how can both programs run?")
  (right "The operating system shares the CPU between them, a little at a time")
  (wrong "Each program has its own CPU"
    "This computer has one CPU core. Programs take turns on it, so quickly that both seem to run all the time.")
  (wrong "The clock is not a program, so it needs no CPU"
    "The clock is a program like any other, and it needs the CPU to draw its hands.")
  (hint "What does an operating system share?"))
```

---

## The four jobs

| Job | What it means |
|---|---|
| sharing | the CPU, memory and devices, among many programs |
| abstraction | simple ways to use the hardware, without its details |
| protection | one faulty program cannot damage the others |
| services | files, windows, the network, the time |

**Abstraction** is hiding the details of something behind a simpler
way to use it. A program asks to write a file. It does not need to know
how an SD card's commands work, or whether the file goes to the card, a
USB stick or memory.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: When an Operating System Is Needed; Drivers")
```

```check
(choice
  (ask "A program saves a drawing in the same way to the SD card or to a USB stick. Which job of the operating system is that?")
  (right "Abstraction")
  (wrong "Protection"
    "Protection keeps programs from harming each other. Here the program is spared the details of two kinds of storage.")
  (wrong "Sharing"
    "Nothing is being shared between programs here. One simple way to save hides two very different devices.")
  (hint "Which job hides the details of the hardware?"))
```

```check
(choice
  (ask "A drawing app has a bug and crashes, and the rest of the desktop goes on working. Which job did the operating system do?")
  (right "Protection")
  (wrong "Services"
    "Services are things programs ask for, such as files. Keeping the rest running after one program fails is protection.")
  (wrong "Abstraction"
    "Abstraction hides hardware details. This is about keeping one program's failure away from the others.")
  (hint "Which job is about faulty programs?"))
```

---

## When there is none

Not every computer has an operating system. A small board that reads a
sensor and switches a pump runs one program, written for its hardware,
from the moment it is powered on. That is running on **bare metal**:
directly on the hardware, with no operating system. For one task on a
small device it is often the better choice: less to go wrong, and less
to understand.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: When an Operating System Is Needed")
```

```check
(choice
  (ask "Which of these most likely runs on bare metal?")
  (right "A thermostat chip that reads a temperature and switches a heater")
  (wrong "A desktop computer with a browser, a mail program and a music player"
    "Many programs, files and a network at once: that is exactly what an operating system is for.")
  (wrong "A phone"
    "A phone runs many apps, stores files and shares a screen. It has an operating system.")
  (hint "Bare metal suits one program doing one job."))
```

---

## Levels again

The operating system is **system software**: software that runs other
software. The apps you use are application software. Both run on the
hardware, which they reach through the levels below them.

```figure
(sy2-stack 30 30 260 40 '("apps: draw, text, web" "operating system: Zeitlos" "hardware: CPU, memory, devices") 1)
(text 160 170 "each level uses the one below" 'centre 'small)
(text 160 186 "and hides it from the one above" 'centre 'small)
```

```check
(choice
  (ask "The text editor needs a key that was pressed. Which level does it ask?")
  (right "The operating system, which gets the key from the hardware")
  (wrong "The keyboard hardware, directly"
    "An app works through the level below it. The operating system handles the keyboard and passes keys on to the right program.")
  (wrong "The other apps"
    "Other apps do not know about your key. The operating system decides which program gets it.")
  (hint "Look at the order of the levels."))
```

---

## Practice

```check
(choice
  (several)
  (ask "Which are jobs of an operating system?")
  (right "Sharing the CPU and memory among programs")
  (right "Hiding hardware details behind simple calls")
  (right "Keeping one program from damaging another")
  (wrong "Writing the programs that run on it"
    "People write programs. The operating system runs and serves them.")
  (hint "Three of the four jobs are here."))
```

```check
(text
  (ask "What is running directly on the hardware, with no operating system, called? (two words)")
  (accept "bare metal")
  (accept "on bare metal")
  (accept "bare-metal")
  (hint "The program runs on the bare ___."))
```

So: an operating system shares the computer, hides its hardware,
protects programs from each other and serves them; a single small job
can run on bare metal without one.
