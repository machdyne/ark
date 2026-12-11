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

# Lecture

## One CPU, many programs

Look at a desktop. A clock ticks in the corner while you type in an
editor, and a drawing waits in another window.

Yet this computer has one CPU, and a CPU follows one program at a
time. So how do all three run?

They take turns, so quickly that every one seems to run all the time.
Something has to run those turns. That something is the operating
system.

```figure
(define t (seconds))
(define k (modulo (floor (* 3 t)) 3))
(still
  (frame 10 20 300 150 'ink 1.5))
(sy2-box 24 40 120 60 "editor" (and (>= (said) 2) (= k 0)))
(sy2-box 160 40 70 50 "clock" (and (>= (said) 2) (= k 1)))
(sy2-box 160 110 130 46 "drawing" (and (>= (said) 2) (= k 2)))
(if (>= (said) 1)
  (begin
    (sy2-box 120 190 80 34 "1 CPU" #t)
    (text 230 212 "one at a time" 'left 'tiny)))
```

---

## The four jobs

The operating system, or OS, is the software that shares one computer
among many programs. Zeitlos is the operating system of this computer.

It has four jobs. Sharing: it shares the processor, the memory and the
devices among programs.

Abstraction: it hides the hardware's details behind simple ways to use
it. Protection: it keeps a faulty program from harming the others.

And services: it gives programs what most of them need, such as files,
windows, the network and the time.

```figure
(define jobs '("sharing" "abstraction" "protection" "services"))
(sy2-box 100 20 120 34 "Zeitlos" #t)
(for-range 0 4
  (lambda (i)
    (if (or (and (= i 0) (>= (said) 1)) (and (> i 0) (< i 3) (>= (said) 2)) (and (= i 3) (>= (said) 3)))
      (begin
        (sy2-box (+ 6 (* 78 i)) 100 74 34 (list-ref jobs i) #f)
        (line (+ 43 (* 78 i)) 100 160 56 'ink 1)))))
(if (>= (said) 3) (text 160 180 "files, windows, network, time" 'centre 'small))
```

---

## Sharing

Sharing the CPU means turns. The OS lets one program run for a short
slice of time, then switches to the next one.

The slices are so short that a person never notices. The clock, the
editor and the drawing each seem to have the whole machine.

The OS shares memory and devices too. Each program gets its own part
of memory, and many windows share the one screen.

```figure
(define t (seconds))
(define names '("editor" "clock" "drawing"))
(define now (modulo (floor (* 2 t)) 3))
(for-range 0 3
  (lambda (i)
    (text 70 (+ 50 (* 30 i)) (list-ref names i) 'right 'small)
    (for-range 0 12
      (lambda (j)
        (if (= (modulo j 3) i)
          (rect (+ 80 (* 18 j)) (+ 38 (* 30 i)) 16 16 (if (= j (modulo (floor (* 2 t)) 12)) 'warm 'grey)))))))
(text 190 140 "time" 'centre 'tiny)
(arrow 80 132 300 132 'ink 1)
(if (>= (said) 1) (text 160 170 "too short to notice" 'centre 'small))
(if (>= (said) 2)
  (sy2-membar 30 190 260 18 0 100 '((0 30 "editor" grey) (30 50 "clock" paper) (50 85 "drawing" grey))))
```

---

## Abstraction

Abstraction means hiding the details of something behind a simpler way
to use it.

A program asks to write a file. That is all. It does not need to know
how an SD card's commands work.

It does not even need to know where the file goes: to the card, to a
USB stick, or into memory. The OS takes care of each one, and the
program saves the same way to all of them.

```figure
(sy2-box 100 20 120 34 "app: save" #f)
(if (>= (said) 1)
  (begin
    (arrow 160 56 160 84 'ink 1.5)
    (sy2-box 60 86 200 34 "OS: write a file" #t)))
(if (>= (said) 2)
  (begin
    (arrow 110 122 60 160 'ink 1.5)
    (arrow 160 122 160 160 'ink 1.5)
    (arrow 210 122 260 160 'ink 1.5)
    (sy2-box 10 162 90 34 "SD card" #f)
    (sy2-box 115 162 90 34 "USB stick" #f)
    (sy2-box 220 162 90 34 "memory" #f)
    (text 160 222 "one simple way in" 'centre 'small 'bold)))
```

---

## Protection

Protection means a faulty program cannot damage the others.

Say the drawing app has a bug and crashes. Without protection, it might
scribble over the editor's memory, or freeze the whole machine.

With it, the drawing app alone stops. The editor and the clock go on
working, and so does the desktop.

```figure
(define t (seconds))
(define crash (and (>= (said) 1) (= 1 (modulo (floor (/ t 2)) 2))))
(sy2-box 20 50 90 50 "editor" #f)
(sy2-box 120 50 80 50 "clock" #f)
(sy2-box 210 50 90 50 (if crash "crashed" "drawing") crash)
(if crash
  (begin
    (line 214 54 296 96 'bad 2)
    (line 296 54 214 96 'bad 2)))
(if (>= (said) 2)
  (begin
    (frame 14 44 192 62 'good 2)
    (text 110 130 "still working" 'centre 'small 'bold)))
```

---

## Which job is which?

People often mix up the jobs. So ask what the OS is doing in each case.

Saving the same way to two kinds of storage? Nothing is shared, and
nothing has gone wrong. The hardware is being hidden: that is
abstraction.

The rest of the desktop going on after a crash? That is protection.
Many programs running on one CPU? Sharing. A program asking for the
time? A service.

```figure
(define cases '("same save, any card" "a crash stays put" "turns on one CPU" "asks for the time"))
(define jobs '("abstraction" "protection" "sharing" "services"))
(for-range 0 4
  (lambda (i)
    (if (or (and (= i 0) (>= (said) 1)) (and (> i 0) (>= (said) 2)))
      (begin
        (text 20 (+ 60 (* 40 i)) (list-ref cases i) 'left 'small)
        (arrow 170 (+ 56 (* 40 i)) 196 (+ 56 (* 40 i)) 'ink 1)
        (text 204 (+ 60 (* 40 i)) (list-ref jobs i) 'left 'small 'bold)))))
(if (= (said) 0) (text 160 120 "what is the OS doing?" 'centre 'body))
```

---

## Bare metal

Not every computer has an operating system.

A small board that reads a sensor and switches a pump runs one program,
written for its hardware, from the moment it is powered on.

That is running on bare metal: directly on the hardware, with no
operating system.

For one task on a small device, it is often the better choice. There
is less to go wrong, and less to understand. A thermostat chip is a
good example.

```figure
(define t (seconds))
(define on (= 1 (modulo (floor (/ t 2)) 2)))
(if (>= (said) 1)
  (begin
    (sy2-box 20 60 80 40 "sensor" #f)
    (arrow 102 80 128 80 'ink 1.5)
    (sy2-box 130 50 70 60 "board" #t)
    (arrow 202 80 228 80 'ink 1.5)
    (sy2-box 230 60 70 40 (if on "pump on" "pump off") on)))
(if (>= (said) 2)
  (sy2-stack 90 140 140 26 '("one program" "hardware") -1))
(if (>= (said) 3) (text 160 228 "no OS: less to go wrong" 'centre 'small 'bold))
```

---

## Levels again

The operating system is system software: software that runs other
software. The apps you use are application software.

So there are levels. Apps at the top, the operating system in the
middle, and the hardware at the bottom.

Each level uses the one below. When the editor needs a key that was
pressed, it does not ask the keyboard. It asks the operating system,
which got the key from the hardware and passes it to the right
program.

```figure
(define hi (if (>= (said) 2) (- 2 (modulo (floor (seconds)) 3)) (if (>= (said) 1) -1 1)))
(sy2-stack 30 30 260 40 '("apps: draw, text, web" "operating system: Zeitlos" "hardware: CPU, memory, devices") hi)
(if (>= (said) 2) (text 160 170 "key: hardware, then OS, then app" 'centre 'small 'bold))
```

---

## In short

An operating system shares one computer among many programs.

Its four jobs are sharing, abstraction, protection and services.

A single small job can run on bare metal, with no OS at all.

Next, the practice: naming the job the OS is doing.

```figure
(define jobs '("sharing" "abstraction" "protection" "services"))
(sy2-box 100 20 120 34 "the OS" #t)
(if (>= (said) 1)
  (for-range 0 4
    (lambda (i)
      (sy2-box (+ 6 (* 78 i)) 90 74 34 (list-ref jobs i) (= i (modulo (floor (seconds)) 4))))))
(if (>= (said) 2) (text 160 180 "bare metal: one job, no OS" 'centre 'small))
```
